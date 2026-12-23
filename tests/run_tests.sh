#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

printf '[test] shell syntax\n'
bash -n "$ROOT_DIR/install.sh" "$ROOT_DIR/setup.sh" "$ROOT_DIR/sessions.sh" "$ROOT_DIR/scripts/run_tachometer_profile.sh"

if command -v tmux >/dev/null 2>&1; then
  printf '[test] tmux config parse\n'
  # A private socket: without one this would load the config into the user's running tmux server.
  work="$(mktemp -d)"
  isolated=(tmux -S "$work/socket")
  trap '"${isolated[@]}" kill-server 2>/dev/null || true; rm -rf "$work"' EXIT
  grep -vF "run '~/.tmux/plugins/tpm/tpm'" "$ROOT_DIR/tmux.conf" > "$work/tmux.conf"
  "${isolated[@]}" -f /dev/null new-session -d
  "${isolated[@]}" source-file "$work/tmux.conf"
else
  printf '[skip] tmux config parse (tmux not installed)\n'
fi

printf 'Validation passed.\n'
