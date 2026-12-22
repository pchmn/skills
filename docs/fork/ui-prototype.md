# UI prototype

No UI is built that the user has not seen or agreed to. `to-tickets` and `triage` tell the user what a ticket adds on screen that nothing shows yet, agree on a prototype or a copy of something that exists, and write it on the ticket; `implement` checks what the prototype really draws, stops and asks for anything not seen or agreed, starts from the ticket's prototype branch, and reverts the prototype's commit before the pull request opens; `code-review` reports UI the user has not seen or agreed to. Where to capture the app comes from the repo's `AGENTS.md`. (PRs #17, #19, #21, #39)

## Upstream hooks
- `skills/engineering/to-tickets/SKILL.md`: "tell the user what each ticket adds on screen" in `<vertical-slice-rules>`, and "A prototype made now is committed on the ticket's branch" under "### 5. Publish the tickets"
- `skills/engineering/triage/SKILL.md`: "**Check the prototype.**", before "**Apply the outcome:**"
- `skills/engineering/implement/SKILL.md`: the "**UI no one has seen.**" bullet, "start from it and revert its commit last" in the "**Prototype branch.**" bullet
- `skills/engineering/code-review/SKILL.md`: "UI the user has not seen or agreed to", in the sub-agent's brief
- `scripts/link-skills.sh`: "Left out on purpose" names `prototype`, so relinking keeps the prototype skill the user installed from `emilkowalski/skills`
- `docs/engineering/to-tickets.md`, `docs/engineering/triage.md`, `docs/engineering/implement.md`, `docs/engineering/code-review.md`: the same rule, under "## Blocking edges", "## Check the prototype", the "**UI no one has seen.**" and "**Prototype branch.**" bullets of "## What one run does"

## On conflict
- Keep that the user agrees before any unseen UI is built (an agent that judged alone was found out in the pull request), the check of what the prototype really draws, the revert before the pull request, and the review finding; take upstream's rewording. Leave out when to recommend a prototype and how to record the answer: the agent decides that.
- `/prototype` here is whatever prototype skill the user has installed, launched by the user; upstream's own `prototype` skill and its `prototype/<name>` branch are not assumed.

## Verify
- `grep -n "tell the user what each ticket adds on screen" skills/engineering/to-tickets/SKILL.md`, `grep -n "Build only UI the user has seen or agreed to" skills/engineering/implement/SKILL.md` and `grep -n "UI the user has not seen or agreed to" skills/engineering/code-review/SKILL.md` each match.
- `grep -n "Check the prototype" skills/engineering/triage/SKILL.md` matches.
- `grep -nx "  prototype" scripts/link-skills.sh` finds nothing.
