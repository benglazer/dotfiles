# Makefile for building, testing, and linting the dotfiles in Docker.
# Run `make` (or `make help`) for a list of targets.

.DEFAULT_GOAL := help
IMAGE := dotfiles-test

# Post-bootstrap smoke check: stow's dependency is present and the expected
# symlinks were created in $HOME. Shared by `test` and `test-remote`.
SMOKE := set -e; command -v stow >/dev/null; \
	for f in .zshrc .bashrc .gitconfig .vimrc; do test -L "$$HOME/$$f"; done; \
	echo "smoke test passed"

.PHONY: help build build-remote test test-remote run shell lint fmt fmt-check check clean

help:  ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*## ' $(MAKEFILE_LIST) | \
		awk -F':.*## ' '{printf "  \033[36m%-14s\033[0m %s\n", $$1, $$2}'

build:  ## Build the local image (COPY . + bootstrap)
	docker build -t $(IMAGE) .

build-remote:  ## Build from the published bootstrap.sh on main (no cache)
	docker build --no-cache -t $(IMAGE)-remote -f Dockerfile-remote .

test: build  ## Build, then verify the stow symlinks landed
	docker run --rm $(IMAGE) bash -lc '$(SMOKE)'

test-remote: build-remote  ## Same smoke test against the remote build
	docker run --rm $(IMAGE)-remote bash -lc '$(SMOKE)'

run:  ## Interactive shell in the built image
	docker run -it --rm $(IMAGE)

shell:  ## Interactive *login* shell (sources .profile/.zprofile)
	docker run -it --rm $(IMAGE) bash --login

# The bash/ rc files have no shebangs, so tell shellcheck their dialect with
# -s bash (every shebanged script here is bash too). shellcheck can't parse
# zsh, so the zsh/ files get a zsh -n syntax check instead.
lint:  ## shellcheck bash scripts, zsh -n zsh files (runs in Docker, no host install)
	docker run --rm -v "$(PWD):/mnt" -w /mnt koalaman/shellcheck:stable \
		-s bash bootstrap.sh installers/*.sh $(shell find bash -type f)
	docker run --rm -v "$(PWD):/mnt" -w /mnt zshusers/zsh \
		zsh -c 'for f in $(shell find zsh -type f); do zsh -n "$$f" || exit 1; done; echo "zsh syntax OK"'

fmt:  ## Format all shell scripts in place (shfmt -w)
	docker run --rm -v "$(PWD):/mnt" -w /mnt mvdan/shfmt -w bootstrap.sh installers

fmt-check:  ## Check formatting without writing (shfmt -d)
	docker run --rm -v "$(PWD):/mnt" -w /mnt mvdan/shfmt -d bootstrap.sh installers

check: lint fmt-check test  ## Run lint + format check + test (no mutations)

clean:  ## Remove built images
	-docker rmi $(IMAGE) $(IMAGE)-remote 2>/dev/null
