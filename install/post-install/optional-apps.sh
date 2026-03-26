#!/bin/bash
# Install optional proprietary/AUR apps (1Password, etc.)

# Only run on aarch64
if [ "$(uname -m)" != "aarch64" ]; then
    echo "Skipping optional apps: not aarch64 architecture"
    return 0
fi

# Install 1Password if the installer script exists
if [ -x "$OMARCHY_BIN/omarchy-install-1password" ]; then
    echo "Installing 1Password..."
    "$OMARCHY_BIN/omarchy-install-1password" || {
        echo "Warning: 1Password installation failed. You can install it manually later with:"
        echo "  omarchy-install-1password"
    }
fi

# Offer creative suite installation
if [[ -x "$OMARCHY_BIN/omarchy-install-creative-suite" ]]; then
  if command -v gum &>/dev/null && gum confirm "Install creative apps (Blender, GIMP, OBS, etc.)?"; then
    "$OMARCHY_BIN/omarchy-install-creative-suite"
  fi
fi

# Offer Bottles (Windows app compatibility)
if [[ -x "$OMARCHY_BIN/omarchy-install-bottles" ]]; then
  if command -v gum &>/dev/null && gum confirm "Install Bottles for Windows/macOS app compatibility?"; then
    "$OMARCHY_BIN/omarchy-install-bottles"
  fi
fi

# Offer extended dev tools
if [[ -x "$OMARCHY_BIN/omarchy-install-dev-tools" ]]; then
  if command -v gum &>/dev/null && gum confirm "Install extended dev tools (delta, glow, hyperfine, etc.)?"; then
    "$OMARCHY_BIN/omarchy-install-dev-tools"
  fi
fi

# Offer Kubernetes tools
if [[ -x "$OMARCHY_BIN/omarchy-install-k8s-tools" ]]; then
  if command -v gum &>/dev/null && gum confirm "Install Kubernetes tools (kubectl, helm, k9s, etc.)?"; then
    "$OMARCHY_BIN/omarchy-install-k8s-tools"
  fi
fi

# Offer AI tools
if [[ -x "$OMARCHY_BIN/omarchy-install-ai-tools" ]]; then
  if command -v gum &>/dev/null && gum confirm "Install additional AI coding tools?"; then
    "$OMARCHY_BIN/omarchy-install-ai-tools"
  fi
fi
