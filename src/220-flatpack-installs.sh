#!/usr/bin/env bash
set -o pipefail   # honor exit codes when piping
set -o nounset    # fail on unset variables

source "$(dirname "$0")/../common.sh"

log_info "Flatpak packages installation started"

list=(
    "io.github.martchus.syncthingtray"
    "com.ranfdev.DistroShelf"
    "io.missioncenter.MissionCenter"

)

log_info "flatpak update"
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak update -y

log_info "installing flatpak packages"
for pkg in "${list[@]}"; do
    # todo do list existing only once
    if flatpak list | grep -q "^${pkg} "; then
        log_info "Flatpak package $pkg is already installed, skipping."
    else
        log "Installing flatpak package: $pkg" 
        if flatpak install -y $pkg; then
            log_success "Successfully installed flatpak package: $pkg"
        else
            log_error "Failed to install flatpak package: $pkg"
        fi
    fi
done

log_info "Flatpak packages installation completed successfully"