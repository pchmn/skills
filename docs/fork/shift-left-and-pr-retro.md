# Shift-left and PR retro

Two user-invoked engineering skills for turning corrections and recurring PR review feedback into mechanical guardrails (types, linter rules, tests, hooks) before falling back to prose.

## Fork files
- `skills/engineering/shift-left/`: surgical in-session skill to push a just-corrected mistake up the guardrail ladder
- `skills/engineering/pr-retro/`: periodic audit of recent GitHub PR reviews (2+ PRs) to turn recurring feedback into mechanical checks
- `docs/engineering/shift-left.md`
- `docs/engineering/pr-retro.md`

## Upstream hooks
- `.claude-plugin/plugin.json`: `"./skills/engineering/shift-left"` and `"./skills/engineering/pr-retro"` in `skills`
- `README.md` and `skills/engineering/README.md`: `shift-left` and `pr-retro` entries under "User-invoked"
- `skills/engineering/ask-matt/SKILL.md`: `shift-left` under "## Standalone" and `pr-retro` under "## Codebase health"

## On conflict
- Keep both entries; take upstream's reordering or rewording of the surrounding lists.
- If upstream ships a skill with the same job, compare before keeping two.

## Verify
- `grep -n shift-left .claude-plugin/plugin.json README.md skills/engineering/README.md skills/engineering/ask-matt/SKILL.md` matches in all four.
- `grep -n pr-retro .claude-plugin/plugin.json README.md skills/engineering/README.md skills/engineering/ask-matt/SKILL.md` matches in all four.
