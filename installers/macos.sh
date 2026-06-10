#!/bin/bash
set -euo pipefail
IFS=$'\n\t'

### References
# https://macos-defaults.com/
# https://gist.github.com/erikh/2260182

### Manual steps
#
# Execute these steps manually before running this script:
# 1. Complete the regular MacOS install process.
# 2. Set up time machine and backup.
#    Open Preferences -> Time Machine -> Options. Check the boxes next to:
#    - Back up while on battery power
#    - Exclude system files and applications
# 3. Set Keyboard repeat rate. Preferences -> Keyboard -> Key repeat rate / Delay until repeat
# 4. Complete manual config steps:
#    a. Set Caps Lock to Control ("Customize modifier keys" in System Settings)
#    b. Enable zoom using Control + two-finger swipe up/down
#       (Accessibility -> Zoom -> Use scroll gesture with modifier keys to zoom)
#       # possible to automate? test defaults below:
#       #     defaults write "com.apple.universalaccess" closeViewScrollWheelToggle 1
#       # Advanced -> Zoomed images moves -> Continuously with pointer
#       #     defaults write "com.apple.universalaccess" closeViewPanningMode 0
#       # Advanced -> Smooth images -> off
#       #     defaults write "com.apple.universalaccess" closeViewSmoothImages 0
#    c. Enable dictation, set to double Fn
#    d. Trackpad: Tracking speed -> fast
# 5. Open Terminal.app and install dotfiles via bootstrap.sh (which runs this script's
#    prerequisites), then run this script.

### Backup defaults

# Save the original state of defaults once; never overwrite an existing backup
if [ ! -f "${HOME}/defaults.orig.txt" ]; then
    defaults read > "${HOME}/defaults.orig.txt"
fi

### Keyboard

# May need to reboot before the following are in effect. Not sure why.
# tab to navigate between controls
defaults write "Apple Global Domain" AppleKeyboardUIMode 2
# disable spell check
defaults write "Apple Global Domain" NSAutomaticSpellingCorrectionEnabled 0
# disable auto-capitalization
defaults write "Apple Global Domain" NSAutomaticCapitalizationEnabled 0
# disable period on double-space
defaults write "Apple Global Domain" NSAutomaticPeriodSubstitutionEnabled 0
# disable "smart" quotes and dashes
defaults write "Apple Global Domain" NSAutomaticQuoteSubstitutionEnabled 0
defaults write "Apple Global Domain" NSAutomaticDashSubstitutionEnabled 0

### Trackpad

# tap-to-click
defaults write "com.apple.AppleMultitouchTrackpad" Clicking 1
# enable Exposé swipe down with three fingers
defaults write "com.apple.dock" showAppExposeGestureEnabled 1
# three-finger swipe left/right navigates back/forward between pages
# (full-screen spaces stay on the four-finger swipe)
defaults write "Apple Global Domain" AppleEnableSwipeNavigateWithScrolls 0
defaults write "com.apple.AppleMultitouchTrackpad" TrackpadThreeFingerHorizSwipeGesture 1
defaults write "com.apple.driver.AppleBluetoothMultitouch.trackpad" TrackpadThreeFingerHorizSwipeGesture 1
# disable Notification Center gesture (two-finger swipe left from right edge)
defaults write "com.apple.AppleMultitouchTrackpad" TrackpadTwoFingerFromRightEdgeSwipeGesture 0
defaults write "com.apple.driver.AppleBluetoothMultitouch.trackpad" TrackpadTwoFingerFromRightEdgeSwipeGesture 0
# disable Launchpad gesture
defaults write "com.apple.dock" showLaunchpadGestureEnabled 0

### Dock

# remove app shortcuts from dock (ignore failure if already empty)
defaults delete com.apple.dock persistent-apps 2>/dev/null || true
# don't show recents in dock
defaults write com.apple.dock show-recents 0
# auto-hide dock
defaults write com.apple.dock autohide 1
# instantly hide
defaults write com.apple.dock "autohide-time-modifier" -float "0"
# instantly show
defaults write com.apple.dock "autohide-delay" -float "0"

killall Dock

### Finder

# show all file extensions
defaults write "Apple Global Domain" AppleShowAllExtensions 1
# don't warn before changing an extension
defaults write "com.apple.finder" FXEnableExtensionChangeWarning 0
# sort folders above files
defaults write "com.apple.finder" _FXSortFoldersFirst 1
# set default search scope to current directory
defaults write "com.apple.finder" FXDefaultSearchScope SCcf
# show hidden files
defaults write "com.apple.finder" AppleShowAllFiles 1
# show path bar
defaults write "com.apple.finder" ShowPathbar 1
# new Finder windows show home
defaults write "com.apple.finder" NewWindowTarget "PfHm"

# doesn't seem to work:
# # default to list view
# defaults write com.apple.finder "FXPreferredViewStyle" -string "Nlsv"

killall Finder
