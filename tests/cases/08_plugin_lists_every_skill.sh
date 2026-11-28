#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../lib/harness.sh"

# Static check: the plugin is named "qtq" (that is the skill prefix) and its
# "skills" list matches the skills/ folders in both directions.

manifest="$ROOT_DIR/.claude-plugin/plugin.json"

name="$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["name"])' "$manifest")"
if [ "$name" = "qtq" ]; then
  ok "plugin is named qtq"
else
  not_ok "plugin is named qtq" "got: $name"
fi

listed="$(python3 -c 'import json,sys; print("\n".join(sorted(p.rsplit("/",1)[1] for p in json.load(open(sys.argv[1]))["skills"])))' "$manifest")"
on_disk="$(cd "$ROOT_DIR/skills" && ls -d */ | tr -d / | sort)"
if [ "$listed" = "$on_disk" ]; then
  ok "plugin.json lists every skill folder"
else
  not_ok "plugin.json lists every skill folder" "listed: $listed / on disk: $on_disk"
fi

[ "$FAIL_COUNT" -eq 0 ]
