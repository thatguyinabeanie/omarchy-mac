# Extended aliases — supplements the base aliases.zsh

# Git shortcuts
alias ga='git add'
alias gap='git add -p'
alias gb='git branch'
alias gco='git checkout'
alias gd='git diff'
alias gds='git diff --staged'
alias gl='git log --oneline --graph --decorate -20'
alias gp='git push'
alias gpl='git pull'
alias gs='git status -sb'
alias gss='git stash'
alias gsp='git stash pop'

# Docker shortcuts
alias dc='docker compose'
alias dcu='docker compose up -d'
alias dcd='docker compose down'
alias dcl='docker compose logs -f'
alias dps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'

# Kubernetes shortcuts (if kubectl is installed)
if command -v kubectl &>/dev/null; then
  alias k='kubectl'
  alias kgp='kubectl get pods'
  alias kgs='kubectl get services'
  alias kgd='kubectl get deployments'
  alias kl='kubectl logs -f'
  alias kx='kubectl exec -it'
fi

# File operation safety nets
alias mv='mv -i'
alias cp='cp -i'
alias rm='rm -i'
