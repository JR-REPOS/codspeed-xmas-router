#!/usr/bin/env bash
# CodSpeed xMas Router entry — run inside a private GitHub Codespace.
# Installs the CLI, downloads the frozen Router project (browser login),
# applies the candidate patch, shows the diff, and asks before submitting.
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

if ! command -v codspeed-xmas >/dev/null 2>&1; then
  echo "Installing codspeed-xmas CLI..."
  curl -fsSL https://xmas.codspeed.io/install.sh | sh
  export PATH="$HOME/.cargo/bin:$PATH"
fi
codspeed-xmas --version

mkdir -p "$HOME/xmas"
cd "$HOME/xmas"
if [ ! -d router ]; then
  echo "Downloading TanStack Router (a login link will be printed — open it and sign in)..."
  codspeed-xmas init router
fi

cd router
if git diff --quiet; then
  echo "Applying candidate patch..."
  git apply "$SCRIPT_DIR/router-candidate.patch" || {
    echo "Patch did not apply cleanly. Check: git status"
    exit 1
  }
else
  echo "Working tree already modified — skipping patch apply."
fi

echo
echo "=== Files submit would send ==="
codspeed-xmas status
echo
echo "=== Diff ==="
codspeed-xmas diff
echo
read -r -p "Submit this to CodSpeed now? [y/N] " answer
case "$answer" in
  y|Y|yes|YES)
    codspeed-xmas submit
    echo
    codspeed-xmas submissions
    ;;
  *)
    echo "Not submitted. Run 'codspeed-xmas submit' here when ready."
    ;;
esac
