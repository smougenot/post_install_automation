if [[ -f /usr/local/aws-cli/v2/current/bin/aws_completer ]]; then
  complete -C /usr/local/aws-cli/v2/current/bin/aws_completer aws
elif [[ -f /var/lib/snapd/snap/aws-cli/current/bin/aws_completer ]]; then
  complete -C /var/lib/snapd/snap/aws-cli/current/bin/aws_completer aws
fi
