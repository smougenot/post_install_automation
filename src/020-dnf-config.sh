#!/usr/bin/env bash
set -o pipefail   # honor exit codes when piping
set -o nounset    # fail on unset variables

source "$(dirname "$0")/../common.sh"

log_info "DNF configuration statrted..."

# DNF configuration file path
DNF_CONF="/etc/dnf/dnf.conf"
BACKUP_FILE="$DNF_CONF.backup"

# check if the OS is Fedora or prompt to continue
if ! check_os_is_fedora; then
    log_warning "Continue anyway? [y/n]"
    read validation
    if [[ "$validation" != "y" ]]; then
        log_error "Aborted by user"
        exit 0
    fi
fi

# Check if DNF configuration file exists
if [[ ! -f "$DNF_CONF" ]]; then
    log_error "DNF configuration file not found at $DNF_CONF"
    exit 1
fi

# Create backup only if it doesn't exist
if [[ -f "$BACKUP_FILE" ]]; then
    log_error "Backup file already exists at $BACKUP_FILE"
    exit 1
fi
log_info "Creating backup of original DNF configuration..."
if ! sudo cp "$DNF_CONF" "$BACKUP_FILE"; then
    log_error "Failed to create backup file"
    exit 1
fi
log_info "Backup created at $BACKUP_FILE"

# Function to add or update configuration
update_dnf_config() {
    local key=$1
    local value=$2
    
    # Check if setting already exists with the same value
    if grep -q "^${key}=${value}$" "$DNF_CONF"; then
        log_warning "Setting ${key}=${value} already exists"
        return 0
    fi
    
    if grep -q "^${key}=" "$DNF_CONF"; then
        # Update existing setting
        log_info "Updating existing setting: ${key}=${value}"
        if ! sudo sed -i "s/^${key}=.*/${key}=${value}/" "$DNF_CONF"; then
            log_error "Failed to update setting: ${key}"
            return 1
        fi
    else
        # Add new setting
        log_info "Adding new setting: ${key}=${value}"
        if ! echo "${key}=${value}" | sudo tee -a "$DNF_CONF" > /dev/null; then
            log_error "Failed to add setting: ${key}"
            return 1
        fi
    fi
}

log_info "Starting DNF configuration optimization..."

# Array of configurations to add/update
declare -A configs=(
    ["fastestmirror"]="True"
    ["max_parallel_downloads"]="10"
    ["defaultyes"]="True"
    ["keepcache"]="True"
    ["deltarpm"]="True"
)

# Counter for successful changes
changes_made=0
errors=0

# Add/Update DNF optimizations
for key in "${!configs[@]}"; do
    if update_dnf_config "$key" "${configs[$key]}"; then
        ((changes_made++))
    else
        ((errors++))
    fi
done

# Verify if changes were successful
if [ $errors -eq 0 ]; then
    log_success "DNF configuration success"
else
    log_error "DNF configuration errors : $errors errors"
    exit 1
fi 