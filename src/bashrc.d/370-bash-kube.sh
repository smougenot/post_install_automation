if [[ -d ~/.kube/config ]]; then
  export KUBECONFIG=~/.kube/config
fi

if command -v kubectl &> /dev/null; then
  source <(kubectl completion bash)
fi

if [ -d ~/.kubectx ]; then
  PATH=${PATH}:~/.kubectx/
  export PATH
  if [[ -f ~/.kubectx/completion ]]; then
    ln -sf ~/.kubectx/completion/kubens.bash /etc/bash_completion.d/kubens
    ln -sf ~/.kubectx/completion/kubectx.bash /etc/bash_completion.d/kubectx
  fi
fi
