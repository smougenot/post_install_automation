#!/usr/bin/env bash
#
# Launch workstation setup just after OS installation
#
############################################

set -o pipefail   # honor exit codes when piping
set -o nounset    # fail on unset variables
SCRIPT_PATH=$(dirname $0)

source "${SCRIPT_PATH}/common.sh"

log_warning "This will overwrite existing files in your system"
log_warning "This will install packages on your system"
log_info "Init workstation? [y/n]"
read validation
if [[ "$validation" != "y" ]]; then
    log_error "Aborted by user"
    exit 0
fi
log_info "Workstation initialization started."

# Check internet connectivity
check_internet

# list all script to run by alphabetical order using find
SCRIPTS=$(find "${SCRIPT_PATH}/src" -name "*.sh" | sort)

# Run each script
for script in $SCRIPTS; do
    log_info "Running script: $script"
    if ! bash "$script" ; then
        log_error "Script $script failed. Aborting."
        exit 1
    fi
done

log_success "Workstation setup completed successfully."