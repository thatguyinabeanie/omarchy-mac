# 1Password CLI SSH agent integration
# Only activates if 1Password CLI is installed

if command -v op &>/dev/null; then
  # Point SSH agent to 1Password's agent socket
  export SSH_AUTH_SOCK="$HOME/.1password/agent.sock"
fi
