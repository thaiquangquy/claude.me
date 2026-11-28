# claude.me

Portable Claude Code configuration — global CLAUDE.md, settings, statusline, and custom skills. Use this repo to bootstrap or sync your Claude Code environment on any machine.

## What's inside

| File | Destination | Purpose |
|------|-------------|---------|
| `CLAUDE.md` | `~/.claude/CLAUDE.md` | Global instructions for Claude (plan format, preferences) |
| `settings.json` | `~/.claude/settings.json` | Theme, statusline command, marketplace registrations |
| `statusline.sh` | `~/.claude/statusline.sh` | Custom statusline: model, context %, git info, rate limits |

## Skills

The skills ship in the `qtq` plugin, so each one is invoked as `/qtq:<name>`.

| Skill | Purpose |
|------|---------|
| `/qtq:sync-claude` | Pull the latest config and re-run the installer |
| `/qtq:commit-and-push` | Commit with conventional commits, push, and return the PR link |
| `/qtq:create-readme` | Generates README.md (banesullivan template) plus a companion DEVELOPMENT.md for dev/contributor instructions, from evidenced project facts |
| `/qtq:blind-spot-pass` | Surfaces unknown unknowns in an unfamiliar domain/module before you start prompting about it |
| `/qtq:brainstorm-and-prototype` | Disposable HTML mockups or ranked option lists to react to before committing to a direction |
| `/qtq:interview-me` | Asks one ranked, architecture-relevant question at a time before implementation |
| `/qtq:reference-reimplement` | Ports semantics (not syntax) from a reference implementation into the target codebase/language |
| `/qtq:implementation-plan` | HTML plan doc ordered by decision-likely-to-change first, mechanical work last |
| `/qtq:implementation-notes` | Keeps a running implementation-notes.md, defaulting to conservative choices on deviations |
| `/qtq:pitch-doc` | Packages a session's prototype/spec/notes into a demo-first doc for buy-in |
| `/qtq:change-quiz` | HTML change report plus a self-graded quiz to verify understanding |
| `/qtq:add-best-practice` | Files a Java best practice noticed in any project into the `java-tutorial` repo's best_practices section and commits/pushes it there |

## Marketplace

`install.sh` links this repo to `~/.claude/skills/qtq`, which Claude Code loads in place as `qtq@skills-dir`. Local edits and `git pull` apply from the next session (or after `/reload-plugins`).

This repo is also a plugin marketplace (`thaiquangquy-skills`), already registered by the `settings.json` it installs. On a machine without a clone, install the bundle with:

```
/plugin install qtq@thaiquangquy-skills
```

Use one route per machine, not both.

To register the marketplace manually (if you manage `settings.json` separately), add to `~/.claude/settings.json`:

```json
{
  "extraKnownMarketplaces": {
    "thaiquangquy-skills": {
      "source": {
        "source": "github",
        "repo": "thaiquangquy/claude.me"
      }
    }
  }
}
```

## pace-line mod

[`mods/pace-line/`](mods/pace-line/README.md) is a Claude Code mod that shows `statusline.sh`'s two lines (model, effort, git stats, context bar, and 5h/7d rate-limit pace) as a band above the prompt, in the terminal and the desktop Code tab:

```
Opus 5.5 (1M) medium |  claude.me (master) 2f +10 -3
████░░░░░░ 42% 1M    |  5h 35% ⇣15% 2h  7d 80% ⇡9% 2d
```

```
/plugin install pace-line --marketplace thaiquangquy/claude.me
```

Options, updating and development: see the [pace-line README](mods/pace-line/README.md).

## Third-party plugins

The marketplace also lists three plugins from [anthropics/claude-plugins-community](https://github.com/anthropics/claude-plugins-community). No copy lives in this repo: each entry is a `git-subdir` source that points at the plugin's folder upstream, so installs and updates always come from upstream's default branch.

| Plugin | Upstream folder |
|---|---|
| `eli5` | [`eli5/`](https://github.com/anthropics/claude-plugins-community/tree/main/eli5) |
| `html-plan` | [`html-plan/`](https://github.com/thaiquangquy/claude-plugins-community/tree/main/html-plan) |
| `next-steps` | [`next-steps/`](https://github.com/anthropics/claude-plugins-community/tree/main/next-steps) |

```
/plugin install html-plan@thaiquangquy-skills
```

To pull the latest upstream version, run `claude plugin update <name>@thaiquangquy-skills`. To pin a plugin to one version, add `"ref": "<tag-or-branch>"` or `"sha": "<commit>"` to its `source` in `.claude-plugin/marketplace.json`.

The marketplace lists [`blast-radius`](https://github.com/anthropics/claude-code-playground/tree/main/claude-code/mods/blast-radius) from [anthropics/claude-code-playground](https://github.com/anthropics/claude-code-playground) the same way. It holds risky shell commands (`rm -rf`, `git reset --hard`, `git clean`, force push, migrations) until you press Proceed or Cancel. It is pinned with `sha`, because a mod runs code on your machine: change the `sha` in `marketplace.json` after reviewing a newer version. To list pending migrations it runs the project's own status command, which loads project code before you answer.

```
/plugin install blast-radius@thaiquangquy-skills
```

## First-time setup (new machine)

```bash
git clone https://github.com/thaiquangquy/claude.me ~/claude.me
bash ~/claude.me/install.sh
```

`install.sh` creates symlinks from `~/.claude/` into this repo. Any pre-existing files are backed up to `~/.claude/backups/` before being replaced.

## Updating an existing machine

Inside Claude Code, run:

```
/qtq:sync-claude
```

Or manually:

```bash
cd ~/claude.me && git pull && bash install.sh
```

## Adding new config

1. Add the file to this repo. A skill goes in `skills/<name>/SKILL.md`
2. Register it: a skill in the `skills` list of `.claude-plugin/plugin.json`, any other file in the `FILES` map in `install.sh`
3. Commit and push
4. Run `/qtq:sync-claude` on all machines

## Editing config on a machine

Since `~/.claude/` files are symlinks back to this repo, edits take effect immediately. Remember to commit and push:

```bash
cd ~/claude.me
git add -p
git commit -m "update: <what changed>"
git push
```
