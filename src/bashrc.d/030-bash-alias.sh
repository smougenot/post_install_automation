
alias ll="ls -al"

if [[ -f ~/bin/create_and_push_tag.sh ]]; then
  alias infra='~/bin/create_and_push_tag.sh'
fi
if [[ -f ~/bin/create_and_push_tag_cd.sh ]]; then
  alias cd_infra='~/bin/create_and_push_tag_cd.sh'
fi

# $1 le domaine e.g redmine.energy-pool.eu
nordvpn_whitelist_domain() {
  local _domain=$1
  echo "nordvpn_whitelist_domain $#"
  if [[ -z "${_domain}" ]]; then
    echo "merci de préciser le nom de domaine"
    return
  fi

  local _ips=$(dig +short ${_domain} | tail -n +2)
  echo "Ajout des IP suivantes pour le domaine ${_domain} : ${_ips}"

  for ip in ${_ips}; do
    nordvpn whitelist add subnet "${ip}/32"
  done
}
