#!/usr/bin/env sh
# Installs the same extension IDs as devcontainer.json. Used manually or by .vscode/tasks (folder open).
# Requires `code` (VS Code) and/or `cursor` on your PATH.
# Skips in GitHub Codespaces: those extensions are installed from devcontainer.json.
set -e
if [ -n "${CODESPACES-}" ]; then
  echo "install-extensions: skipped in GitHub Codespaces (devcontainer already installs them)."
  exit 0
fi
EXTS="
vscode-icons-team.vscode-icons
dracula-theme.theme-dracula
esbenp.prettier-vscode
ecmel.vscode-html-css
ritwickdey.LiveServer
"
install_with() {
  _cmd="$1"
  if ! command -v "$_cmd" >/dev/null 2>&1; then
    return
  fi
  echo "Using: $_cmd"
  for e in $EXTS; do
    [ -z "$e" ] && continue
    # shellcheck disable=SC2086
    "$_cmd" --install-extension "$e" </dev/null || true
  done
}
install_with code
install_with cursor
echo "Done. Reload the window if the icon theme does not update."
