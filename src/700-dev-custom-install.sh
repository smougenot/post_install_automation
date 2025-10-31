#!/usr/bin/env bash
set -o pipefail   # honor exit codes when piping
set -o nounset    # fail on unset variables

#
# Only install that could not be done via dnf, snap or flatpak
#

source "$(dirname "$0")/../common.sh"

log_info "Development tools installation started"

# Git configuration only if not already set
if git config --global user.name &> /dev/null && git config --global user.email &> /dev/null; then
    log_info "Git global user.name and user.email are already set."
else
    log_info "Setting Git global user.name and user.email."
    # gathering user input could be added here
    read -p "Enter your Git user.name: " git_user_name
    read -p "Enter your Git user.email: " git_user_email
    git config --global user.name "$git_user_name"
    git config --global user.email "$git_user_email"
fi

# sdkman installation
if [[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]]; then
    log "SDKMAN is already installed."
else
    log_info "Installing SDKMAN"
    curl -s "https://get.sdkman.io" | bash
    if [[ $? -eq 0 ]]; then
        log_success "SDKMAN installed successfully."
        # source sdkman for current session
        source "$HOME/.sdkman/bin/sdkman-init.sh"
    else
        log_error "Failed to install SDKMAN."
    fi
fi

# Install Java via SDKMAN
log_info "Installing Java via SDKMAN"
# Current LTS
sdk install java 21.0.8-amzn
# Former LTS
sdk install java 17.0.16-amzn < <(echo "n")
# Next LTS
sdk install java 25-amzn < <(echo "n")

sdk default java 21.0.8-amzn
sdk current java
sdk flush tmp

# Install nvm
log_info "Installing NVM"
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
if [[ $? -eq 0 ]]; then
    log_success "NVM installed successfully."
    # source nvm for current session
    source "$HOME/.nvm/nvm.sh"
else
    log_error "Failed to install NVM."
fi

# Install latest TFenv
log_info "Installing TFenv"
git clone https://github.com/tfutils/tfenv.git ~/.tfenv
if [[ $? -eq 0 ]]; then
    log_success "TFenv installed successfully."
    # source tfenv for current session
    source "$HOME/.tfenv/bin/tfenv"
else
    log_error "Failed to install TFenv."
fi

# Install Python dev tools
log_info "Installing Python development tools"
pip install --user \
    pipenv \
    virtualenv \
    virtualenvwrapper
# install pyenv
log_info "Installing Pyenv"
curl https://pyenv.run | bash
if [[ $? -eq 0 ]]; then
    log_success "Pyenv installed successfully."
    # source pyenv for current session
    export PATH="$HOME/.pyenv/bin:$PATH"
    eval "$(pyenv init --path)"
    eval "$(pyenv virtualenv-init -)"
else
    log_error "Failed to install Pyenv."
fi

log_info "Development tools installation completed successfully."