#!/usr/bin/env bash
set -o pipefail   # honor exit codes when piping
set -o nounset    # fail on unset variables
SCRIPT_PATH=$(dirname $0)

source "${SCRIPT_PATH}/../common.sh"

log_info "DNF repositories configuration"

# check if the OS is Fedora or prompt to continue
if ! check_os_is_fedora; then
    log_warning "Continue anyway? [y/n]"
    read validation
    if [[ "$validation" != "y" ]]; then
        log_error "Aborted by user"
        exit 0
    fi
fi

# Ensure dnf-plugins-core is installed for managing repositories
log_info "Ensuring dnf-plugins-core is installed..."
sudo dnf install dnf-plugins-core

_fedora_version=$(rpm -E %fedora)
_fedora_arch=$(uname -m)
log_info "Detected Fedora version: $_fedora_version"
log_info "Detected architecture: $_fedora_arch" 

# Enable RPM Fusion repositories
log_info "Add RPM Fusion repositories"

sudo dnf install -y \
    https://download1.rpmfusion.org/free/fedora/rpmfusion-free-release-$_fedora_version.noarch.rpm \
    https://download1.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$_fedora_version.noarch.rpm

# Enable PostgreSQL repository
log_info "Add PostgreSQL repository"
sudo dnf install -y \
    https://download.postgresql.org/pub/repos/yum/reporpms/F-$_fedora_version-$_fedora_arch/pgdg-fedora-repo-latest.noarch.rpm

# Enable various repository
log_info "Add various repository"
sudo cp ${SCRIPT_PATH}/yum.repos.d/*.repo /etc/yum.repos.d/

# Enable Docker repository
log_info "Add Docker repository"
sudo dnf config-manager addrepo --overwrite --from-repofile=https://download.docker.com/linux/fedora/docker-ce.repo

# Enable Brave repository
log_info "Add Brave repository"
sudo dnf config-manager addrepo --from-repofile=https://brave-browser-rpm-release.s3.brave.com/brave-browser.repo

log_success "DNF repositories configuration success"
