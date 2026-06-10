# Enable powerlevel10k instant prompt. Should stay close to the top of
# ~/.zshrc. Initialization code that may require console input (password
# prompts, [y/n] confirmations, etc.) must go above this block; everything
# else may go below.
if [[ -r "${XDG_CACHE_HOME:-${HOME}/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-${HOME}/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# zsh configurations
setopt auto_cd

# history
HISTFILE="${HOME}/.zsh_history"
HISTSIZE=1000000
SAVEHIST=1000000
setopt inc_append_history    # store history immediately after each command
setopt hist_ignore_dups      # ignore consecutive duplicate commands
setopt hist_ignore_space     # ignore commands that start with a space
setopt extended_history      # add timestamps to history

# aliases
if [ -f "${HOME}/.bash_aliases" ]; then
    source "${HOME}/.bash_aliases"
fi
if [ -f "${HOME}/.zsh_aliases" ]; then
    source "${HOME}/.zsh_aliases"
fi

# The following lines were added by compinstall
zstyle :compinstall filename "${ZDOTDIR:-${HOME}}/.zshrc"

autoload -Uz compinit
compinit
# End of lines added by compinstall

# prompt: powerlevel10k if installed (see installers/powerlevel10k.sh),
# otherwise a plain fallback
for p10k_theme in \
    "${HOMEBREW_PREFIX:-/opt/homebrew}/share/powerlevel10k/powerlevel10k.zsh-theme" \
    "${HOME}/.local/share/powerlevel10k/powerlevel10k.zsh-theme"; do
    if [[ -r "$p10k_theme" ]]; then
        source "$p10k_theme"
        break
    fi
done
unset p10k_theme
if (( $+functions[p10k] )); then
    # To customize prompt, run `p10k configure` or edit ~/.p10k.zsh
    [[ -f "${HOME}/.p10k.zsh" ]] && source "${HOME}/.p10k.zsh"
else
    PS1="%n@%m:%~$ "
fi
