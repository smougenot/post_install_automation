export PYENV_ROOT="$HOME/.pyenv"
if [ -d "$PYENV_ROOT" ]; then
  export PIPENV_VENV_IN_PROJECT=1
  command -v pyenv >/dev/null || export PATH="$PYENV_ROOT/bin:$PATH"
  if command -v pyenv >/dev/null; then
    eval "$(pyenv init -)"
    eval "$(pyenv virtualenv-init -)" 
  fi
fi

#for pkg in pip powerline-shell; do
#  command -v "${pkg}" >/dev/null || pip install --upgrade ${pkg}
#done
