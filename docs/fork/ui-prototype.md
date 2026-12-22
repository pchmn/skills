# UI prototype

A ticket needs a validated prototype when it adds a control, a screen state or a piece of information on screen that neither the design of record nor the app shows yet, unless the user agrees to build it like a named existing element (`Prototype: none, …`); the agent recommends, the user decides. `to-tickets` asks whether it is made on the ticket's branch now, at implementation, or not at all; `triage` asks the same before `ready-for-agent`, once the grilling has settled what the ticket shows; `implement` lists, before building, where each new on-screen element is already shown (a prototype made for earlier work counts only for what it draws) and stops for `/prototype`, or for the user's agreement to copy an existing element, when one is shown nowhere, starts from the ticket's prototype branch, sends a rejected UI back to `/prototype`, and reverts the prototype's commit before the pull request opens; `code-review` reports a UI built without a validated prototype or a `Prototype: none` line that covers it. Where to capture the app comes from the repo's `AGENTS.md`. (PRs #17, #19, #21, #39)

## Upstream hooks
- `skills/engineering/to-tickets/SKILL.md`: "needs a validated prototype" in `<vertical-slice-rules>`, and "A ticket whose prototype is made now" under "### 5. Publish the tickets"
- `skills/engineering/triage/SKILL.md`: "**Check the prototype.**", before "**Apply the outcome:**"
- `skills/engineering/implement/SKILL.md`: "where it is already shown" and "shows only what it draws" in the "**UI no one has seen.**" bullet, "start from it and revert its commit last" in the "**Prototype branch.**" bullet
- `skills/engineering/code-review/SKILL.md`: "UI built without a validated prototype" in the "**Drift from the ticket**" bullet
- `scripts/link-skills.sh`: "Left out on purpose" names `prototype`, so relinking keeps the prototype skill the user installed from `emilkowalski/skills`
- `docs/engineering/to-tickets.md`, `docs/engineering/triage.md`, `docs/engineering/implement.md`, `docs/engineering/code-review.md`: the same rule, under "## Blocking edges", "## Check the prototype", the "**UI no one has seen.**" and "**Prototype branch.**" bullets of "## What one run does"

## On conflict
- Keep the trigger (control, screen state, on-screen information), the `Prototype:` line and its three answers, the user's agreement before a UI is built without a prototype, the coverage list posted before building, the revert before the pull request, and both findings; take upstream's rewording.
- `/prototype` here is whatever prototype skill the user has installed, launched by the user; upstream's own `prototype` skill and its `prototype/<name>` branch are not assumed.

## Verify
- `grep -ln "validated prototype" skills/engineering/{to-tickets,code-review}/SKILL.md` lists both, `grep -n "where it is already shown" skills/engineering/implement/SKILL.md` matches, and `grep -n "UI built without a validated prototype" skills/engineering/code-review/SKILL.md` matches.
- `grep -n "Check the prototype" skills/engineering/triage/SKILL.md` matches.
- `grep -ln "Prototype: none" skills/engineering/{triage,to-tickets,implement,code-review}/SKILL.md` lists all four.
- `grep -nx "  prototype" scripts/link-skills.sh` finds nothing.
