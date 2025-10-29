#!/usr/bin/env 
set -o pipefail   # honor exit codes when piping
set -o nounset    # fail on unset variables

source "$(dirname "$0")/../common.sh"

log_info "DNF update and clean started"

log_info "dnf clean"
sudo dnf clean all

log_info "dnf check"
sudo dnf check

log_info "dnf upgrade"
sudo dnf upgrade -y
sudo dnf autoremove -y

log_success "DNF update and clean completed successfully"
