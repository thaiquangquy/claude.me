---
name: sync-claude
description: Pull the latest claude.me config from GitHub and re-run install.sh. Use when the user asks to sync or update their Claude config.
---

Pull the latest claude.me config from GitHub and re-run the install script to apply any updates.

Run this bash command:
```bash
cd -P ~/.claude/skills/qtq && git pull && bash install.sh
```

After running, confirm to the user which files were updated/symlinked and whether any backups were created.
