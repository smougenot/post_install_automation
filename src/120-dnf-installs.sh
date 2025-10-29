#!/usr/bin/env bash
set -o pipefail   # honor exit codes when piping
set -o nounset    # fail on unset variables

source "$(dirname "$0")/../common.sh"

log_info "DNF packages installation started"

# list of packages to install
list=(
    "bash-completion"
    "brave-browser"
    "btop"
    "chromium"
    "containerd.io" 
    "curl"
    "direnv"
    "docker-buildx-plugin" 
    "docker-ce-cli"
    "docker-ce"
    "docker-compose-plugin"
    "filezilla"
    "firefox"
    "flameshot"
    "gh"
    "gimp"
    "git"
    "git-absorb"
    "gnome-extensions-app"
    "gnome-tweaks"
    "google-chrome-stable"
    "gparted"
    "gparted"
    "hdparm"
    "htop"
    "iotop"
    "inkscape"
    "megasync"
    "menulibre"
    "nautilus-megasync"
    "mtr"
    "ncdu"
    "net-tools"
    "nvme-cli"
    "openfortivpn"
    "openldap-clients"
    "peek"
    "pgadmin4"
    "protonvpn"
    "putty"
    "remmina"
    "syncthing-tools"
    "syncthing"
    "tmux"
    "vim"
    "virtualbox-guest-additions"
    "virtualbox"
    "vlc"
    "wget"
    "zip"
    "unzip"   
)

# install each package if not already installed
for pkg in "${list[@]}"; do
    if rpm -q $pkg &> /dev/null; then
        log "The package $pkg is already installed."
    else
        log_info "Installing package: $pkg"
        if sudo dnf install -y $pkg &> /dev/null; then
            log_success "Successfully installed package: $pkg"
        else
            log_error "Failed to install package: $pkg"
        fi
    fi
done

log_success "DNF packages installation completed successfully"