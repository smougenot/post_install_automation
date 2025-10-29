#!/usr/bin/env bash
set -o pipefail   # honor exit codes when piping
set -o nounset    # fail on unset variables

SCRIPT_PATH=$(dirname $0)

source "${SCRIPT_PATH}/../common.sh"

log_info "user home configuration started"

# Create a directory for user-specific aliases
_dest_dir="$HOME/.bashrc.d"
mkdir -p "$_dest_dir"
cp $SCRIPT_PATH/bashrc.d/*.sh "$_dest_dir/"

# Set up .bashrc to source all scripts in .bashrc.d
_bashrc_file="$HOME/.bashrc"
# Append sourcing logic to .bashrc if not already present
if grep -q "Source custom bash scripts" "$_bashrc_file"; then
    log_warning "Sourcing logic already present in $_bashrc_file"
else
    # Backup existing .bashrc if not already backed up
    if [[ -f "$_bashrc_file" && ! -f "$_bashrc_file.bak" ]]; then
        cp "$_bashrc_file" "$_bashrc_file.bak"
        log_info "Backup of existing .bashrc created at $_bashrc_file.bak"
    fi
    log_info "Appending sourcing logic to $_bashrc_file" 
    cat << EOF >> "$_bashrc_file"

# Source custom bash scripts
if [ -d ~/.bashrc.d ]; then
    for script in ~/.bashrc.d/*.sh; do
    [ -r "\$script" ] && source "\$script"
    done
    unset script
fi
EOF
fi

# Inform the user
log_info "Custom shell configuration has been created in $_dest_dir/"
