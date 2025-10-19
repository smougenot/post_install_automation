#!/usr/bin/env bash

# Common color definitions
RED='\e[1;91m'
GREEN='\e[1;92m'
BLUE='\e[1;94m'
ORANGE='\e[1;93m'
NO_COLOR='\e[0m'

# Logging functions with colors and prefixes
log() {
    echo -e "$1"
}

log_info() {
    echo -e "${BLUE}[INFO] - $1${NO_COLOR}"
}

log_error() {
    echo -e "${RED}[ERROR] - $1${NO_COLOR}"
}

log_warning() {
    echo -e "${ORANGE}[WARNING] - $1${NO_COLOR}"
}

log_success() {
    echo -e "${GREEN}[SUCCESS] - $1${NO_COLOR}"
}

# Function to check internet connectivity
check_internet() {
  if ! ping -c 1 1.1.1.1 -q &> /dev/null; then
    log_error "No internet connection."
    exit 1
  fi
  log_info "internet connection verified."
}

check_os_is_fedora() {
  if ! grep -q "Fedora" /etc/os-release; then
    log_error "This script is intended for Fedora systems only."
    return 1
  fi
  log_info "Operating system is Fedora $(rpm -E %fedora)."
}

confirm_os_is_fedore() {
  if ! check_os_is_fedora; then
      log_warning "Continue anyway? [y/n]"
      read validation
      if [[ "$validation" != "y" ]]; then
          log_error "Aborted by user"
          exit 0
      fi
  fi
}