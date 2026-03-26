# Carapace multi-shell completion framework
# Provides 669+ completers for CLI tools out of the box

if command -v carapace &>/dev/null; then
  export CARAPACE_BRIDGES='zsh,bash'
  zstyle ':completion:*' format $'\e[2;37mCompleting %d\e[m'
  source <(carapace _carapace zsh)
fi
