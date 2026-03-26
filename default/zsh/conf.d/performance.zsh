# Zsh performance optimizations

# Completion caching — regenerate weekly instead of every shell start
autoload -Uz compinit
if [[ -z "$ZSH_COMPDUMP" ]]; then
  ZSH_COMPDUMP="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump-${ZSH_VERSION}"
fi
mkdir -p "$(dirname "$ZSH_COMPDUMP")"

# Only regenerate compdump once per week
if [[ -f "$ZSH_COMPDUMP" ]]; then
  local dump_age=$(( $(date +%s) - $(stat -c %Y "$ZSH_COMPDUMP" 2>/dev/null || stat -f %m "$ZSH_COMPDUMP" 2>/dev/null || echo 0) ))
  if (( dump_age > 604800 )); then
    compinit -d "$ZSH_COMPDUMP"
  else
    compinit -C -d "$ZSH_COMPDUMP"
  fi
else
  compinit -d "$ZSH_COMPDUMP"
fi

# Optional profiling mode: ZSH_PROFILE=1 zsh
if [[ -n $ZSH_PROFILE ]]; then
  zmodload zsh/zprof
fi
