#!/bin/bash
set -o pipefail   # honor exit codes when piping
set -o nounset    # fail on unset variables

source "$(dirname "$0")/../common.sh"

log_info "OpenFortiVPN installation started"

# openfortivpn installation
sudo dnf install -y openfortivpn NetworkManager-fortisslvpn-gnome
sudo systemctl restart NetworkManager

mkdir -p ~/.config/openfortivpn/
# client config
# do not overwrite existing config
if [[ -f ~/.config/openfortivpn/config ]]; then
  log_warning "OpenFortiVPN config file already exists at ~/.config/openfortivpn/config, skipping creation."
else
  log_info "Creating OpenFortiVPN config file at ~/.config/openfortivpn/config"
  tee ~/.config/openfortivpn/config > /dev/null << EOF
### configuration file for openfortivpn, see man openfortivpn(1) ###
host = datacenter.energy-pool.eu
port = 443
trusted-cert = e7bd3d2c5628473f2e5b52e0dfa989c7f0df178674af19ead6aace88392a6f28
# username = vpnuser
# password = VPNpassw0rd
EOF
fi
chmod 600 ~/.config/openfortivpn/config

# add sudo capabilities for the openfortivpn binary in a dedicated sudoers file
SUDOERS_FILE="/etc/sudoers.d/openfortivpn"
if [[ -f "$SUDOERS_FILE" ]]; then
  log_warning "Sudoers file for openfortivpn already exists at $SUDOERS_FILE, skipping creation."
else
  log_info "Creating sudoers file for openfortivpn at $SUDOERS_FILE"
  echo "$(whoami) ALL=(ALL) NOPASSWD: /usr/sbin/openfortivpn" | sudo tee -a "$SUDOERS_FILE" > /dev/null
  sudo chmod 440 "$SUDOERS_FILE"
fi

log_warning "Remember to edit the config file at ~/.config/openfortivpn/config to add your username, password before using the VPN."

log_success "OpenFortiVPN installation completed successfully"
