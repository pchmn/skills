# Agent docs

Fork rules for agents: this manifest and its sync settings. (PR #2)

## Upstream hooks
- `AGENTS.md`: "## Fork manifest" section (upstream dropped the `CLAUDE.md` symlink and made `AGENTS.md` the file)
- `.gitignore`: `.claude/*` with `!.claude/skills/`, replacing upstream's `.claude`, so the installed `sync-upstream` is tracked; `.worktrees/`, where `/sync-upstream` and feature branches get their worktrees

## On conflict
- Keep both the upstream text and the fork section.
- `.gitignore`: keep upstream's new entries and the fork's `.claude` and `.worktrees/` lines.

## Verify
- `grep -n "Fork manifest" AGENTS.md` matches.
