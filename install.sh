#!/usr/bin/env bash
# Installs the `ai-env` CLI (one script, no git, no clone).
#   curl -fsSL https://raw.githubusercontent.com/mohamedelhelbawyai-glitch/ai_agent_base_system/main/install.sh | bash
# Env: AI_ENV_BIN_DIR (default ~/.local/bin), AI_ENV_REF (default main), AI_ENV_NO_PATH=1 (don't touch shell rc)
set -eu
REPO="mohamedelhelbawyai-glitch/ai_agent_base_system"
REF="${AI_ENV_REF:-main}"
BIN_DIR="${AI_ENV_BIN_DIR:-$HOME/.local/bin}"
URL="https://raw.githubusercontent.com/$REPO/$REF/bin/ai-env"
command -v curl >/dev/null 2>&1 || { echo "error: curl is required" >&2; exit 1; }
mkdir -p "$BIN_DIR"
tmp="$(mktemp "${TMPDIR:-/tmp}/ai-env.XXXXXX")"; trap 'rm -f "$tmp"' EXIT
curl -fsSL "$URL" -o "$tmp" || { echo "error: could not download $URL (private repo or offline?)" >&2; exit 1; }
head -1 "$tmp" | grep -q '^#!' || { echo "error: downloaded file is not a script" >&2; exit 1; }
chmod +x "$tmp"; mv "$tmp" "$BIN_DIR/ai-env"; trap - EXIT
echo "✓ Installed $BIN_DIR/ai-env"
case ":$PATH:" in
  *":$BIN_DIR:"*) ;;
  *)
    if [ "${AI_ENV_NO_PATH:-}" != 1 ]; then
      case "${SHELL:-}" in */zsh) rc="$HOME/.zshrc";; */bash) rc="$HOME/.bashrc"; [ "$(uname)" = Darwin ] && rc="$HOME/.bash_profile";; *) rc="$HOME/.profile";; esac
      line="export PATH=\"$BIN_DIR:\$PATH\""
      grep -qsF "$line" "$rc" || printf '\n# ai-env\n%s\n' "$line" >> "$rc"
      echo "✓ Added $BIN_DIR to PATH in $rc — open a new terminal (or run: source $rc)"
    else
      echo "! $BIN_DIR is not on your PATH. Add:  export PATH=\"$BIN_DIR:\$PATH\""
    fi;;
esac
echo "Next: cd into a project and run:  ai-env install"
