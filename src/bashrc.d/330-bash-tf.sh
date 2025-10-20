# TF

if [[ -d ~/.tfenv/bin ]]; then
  PATH=${PATH}:~/.tfenv/bin
  export PATH

  [[ -d "$HOME/.terraform.d/plugin-cache" ]] || mkdir -p "$HOME/.terraform.d/plugin-cache"

  if [[ -d "$HOME/.terraform.d/plugin-cache" ]]; then
    export TF_PLUGIN_CACHE_DIR="$HOME/.terraform.d/plugin-cache"
  fi
fi

alias tf='terraform'
alias tfi='terraform init'
alias tfmt='terraform fmt'
alias tfv='terraform validate'
alias tfp='terraform plan'
alias tfpc="tfp | grep -v 'tags.*= {\|ep:infra:version'"
alias tfa='terraform apply'
alias tfa_a='terraform apply -auto-approve'
alias tfd='terraform destroy'
alias tfd_a='terraform destroy -auto-approve'
alias tfdocs="terraform-docs asciidoc table --output-file README.adoc --output-template '//TF-DOCS-START\n{{ .Content }}\n//TF-DOCS-END'"
alias tf_clean='for p in /work/ep/src/infra /work/ep/src/infra_shared /work/ep/src/everest; do find "$p" -type d -name ".terraform" -exec  rm -Rf "{}" \; ; done'
