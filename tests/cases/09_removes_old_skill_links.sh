#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../lib/harness.sh"

home="$(new_fixture_home)"
skills="$home/.claude/skills"
mkdir -p "$skills/blind-spot-pass" "$skills/mine"
ln -s "$ROOT_DIR/skills/blind-spot-pass/SKILL.md" "$skills/blind-spot-pass/SKILL.md"
ln -s "$ROOT_DIR/skills/sync-claude.md" "$skills/sync-claude.md"  # old path, now dangling
echo "local skill" > "$skills/mine/SKILL.md"

run_install "$home"

assert_exit_code 0 "$INSTALL_EXIT" "install.sh exits 0"
assert_path_missing "$skills/blind-spot-pass" "old skill link and its folder are removed"
if [ ! -L "$skills/sync-claude.md" ]; then
  ok "old sync-claude link is removed"
else
  not_ok "old sync-claude link is removed"
fi
assert_regular_file "$skills/mine/SKILL.md" "a skill not linked to this repo is left alone"

run_install "$home"  # re-run must not nest a link inside the repo
assert_symlink_to_repo "$skills/qtq" "." "skills/qtq still links to the repo"
assert_path_missing "$ROOT_DIR/claude.me" "no nested link created in the repo"

finish_case "$home"
