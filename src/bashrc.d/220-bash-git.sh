
# GitHub aliases
if command -v gh &> /dev/null; then
  alias pr='gh pr'
  alias pr_create="pr create --fill --web --label '0 - WIP'"
  alias pr_view="pr view --web"
fi

# git aliases
if [[ ! -f $HOME/.gitconfig ]]; then
  git config --global alias.br branch
  git config --global alias.bra 'branch -a'
  git config --global alias.ci commit
  git config --global alias.cia 'commit --amend'
  git config --global alias.co checkout
  git config --global alias.con config
  git config --global alias.dc 'diff --cached'
  git config --global alias.del 'push origin --delete'
  git config --global alias.df 'diff -w'
  git config --global alias.dfs 'diff --stat -w'
  git config --global alias.ign 'ls-files -o -i --exclude-standard'
  git config --global alias.lg 'log -p'
  git config --global alias.lol 'log --graph --decorate --pretty=oneline --abbrev-commit'
  git config --global alias.lola 'log --graph --decorate --pretty=oneline --abbrev-commit --all'
  git config --global alias.ls 'ls-files'
  git config --global alias.mg 'merge'
  git config --global alias.pl 'pull --rebase --prune'
  git config --global alias.st 'status'
  git config --global alias.wdf 'diff -w --color-words'
  git config --global alias.fp 'fetch --prune'
  git config --global alias.autosquash 'rebase --interactive --autosquash'
  git config --global alias.psc "!sh -c \"git push --set-upstream origin \\$(git rev-parse --abbrev-ref HEAD)\""
  git config --global alias.psf "!sh -c \"git push --set-upstream --force-with-lease origin \\$(git rev-parse --abbrev-ref HEAD)\""
  git config --global alias.rbm 'rebase origin/master'
  git config --global alias.rba 'rebase --abort'
  git config --global alias.rbc 'rebase --continue'
  git config --global alias.dlb "!sh -c \"git branch | grep -v master | grep -v '\\*' | echo xargs -n 1 git branch -D\""
  git config --global alias.dmb "!sh -c \"git checkout master && git branch --merged origin/master | grep -v '\\*' | xargs -n 1 git branch -D\""
  git config --global alias.bclean "!f() { local theBranch=${1-master}; echo \"cleaning local merged into ${theBranch}\"; git co ${theBranch};  git branch --merged ${theBranch} | grep -v \" ${theBranch}$\" | xargs -r git branch -D; }; f"
  git config --global alias.bclist "!f() { local theBranch=${1-master}; echo \"need cleaning remote merged into ${theBranch}\"; git co ${theBranch};  git branch --all --merged ${theBranch} | grep 'remotes/' | grep -v \" ${theBranch}$\" | sort ;  }; f"
  git config --global alias.bclean "!f() { local theBranch=${1-master}; echo \"cleaning remote merged into ${theBranch}\"; git checkout ${theBranch};  git branch --all --merged ${theBranch} | grep 'remotes/' | grep -v \" ${theBranch}$\" | sort | sed 's|remotes/origin/||g' | xargs -r git push origin --delete;  }; f"
fi

# report git aliasses as bash aliases
if command -v git &> /dev/null; then
  if [[ -f $HOME/.gitconfig ]]; then
    git config --list --global | grep 'alias.' | sort | \
      sed 's/alias\.\([^=]*\)=.*/alias g\1="git \1"/g' \
      > ~/.bashrc_git
    source ~/.bashrc_git
  fi

  alias absorb='git absorb --and-rebase'
fi
