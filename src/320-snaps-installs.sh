#!/usr/bin/env bash
set -o pipefail   # honor exit codes when piping
set -o nounset    # fail on unset variables

source "$(dirname "$0")/../common.sh"

log_info "snap packages installation started"

# https://code.visualstudio.com/docs/setup/linux#_snap

list=(
    "snap-store"
#    "android-studio --classic"
    "anki-desktop"
    "aws-cli --classic"
    "bitwarden"
#    "clion --classic"
    "code --classic"
#    "datagrip --classic"
    "dbeaver-ce"
    "discord"
    "drawio --classic"
#    "flutter --classic"
#    "flutter-desktop-embedding --classic"
    "freelens --classic"
    "goland --classic"
    "insomnia"
#    "intellij-idea-community --classic"
    "intellij-idea-ultimate --classic"
#    "kotlin --classic"
    "keepassxc --classic"
    "logseq --classic"
    "mqttx"
    "obsidian --classic"
    "postman --classic"
#    "pycharm-community --classic"
    "pycharm-professional --classic"
#    "rubymine --classic"
    "slack --classic"
    "spotify"
)

# Enable snapd
log_info "Ensuring snapd is installed"
sudo dnf install snapd
sudo ln -s /var/lib/snapd/snap /snap

log_info "installing snap packages"
for pkg in "${list[@]}"; do
    # todo do list existing only once
    if snap list | grep -q "^${pkg%% *} "; then
        log "Snap package $pkg is already installed, skipping."
    else
        log_info "Installing snap package: $pkg"
        if sudo snap install $pkg; then
            log_success "Successfully installed snap package: $pkg"
        else
            log_error "Failed to install snap package: $pkg"
        fi
    fi
done

log_info "snap packages installation success"