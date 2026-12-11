# ADR collisions

An ADR binds its decision, not how the code carries it out, so changing such a detail is no collision. An agent sorts a collision with the decision before raising it: a reversal stops and waits, an extension the user asked for rewrites the ADR in the same change, a decision that would take a workaround is surfaced like a reversal, and the agent's own choice follows the ADR when keeping it costs nothing. ADRs state a decision rather than an inventory, are rewritten in place while the decision holds, and exclude a choice undone in one PR. `AGENTS.md` points at the glossary and the ADRs without saying when to read them, and names `docs/agents/domain.md` for a collision. (PRs #1, #24)

## Upstream hooks
- `skills/engineering/setup-matt-pocock-skills/agent-skills-block.md`: "says what to do when a change runs into an ADR" under "### Domain docs"
- `skills/engineering/setup-matt-pocock-skills/domain.md`: "## When a change runs into an ADR": the opening paragraph on details, then the four cases, replacing upstream's "## Flag ADR conflicts"
- `skills/engineering/domain-modeling/ADR-FORMAT.md`: "a decision, not an inventory" paragraph under the template; "## Editing an ADR" (merged with upstream's reversal rule: new ADR, old approach under Considered Options, old ADR deleted; upstream dropped the `Status` frontmatter option); "A choice undone in one PR" in the "Hard to reverse" test
- `skills/engineering/domain-modeling/SKILL.md`: "a choice undone in one PR fails this"; "which also covers editing an existing ADR"
- `docs/engineering/domain-modeling.md`: "## A decision, not an inventory"; the "Changed" row of the two-artifacts table; the "Miss any one" paragraph; an "It's working if" bullet

## On conflict
- Keep the fork's opening paragraph and four cases over any single "flag the conflict" rule upstream writes; carry over upstream's wording changes elsewhere in the file.
- If upstream adds its own guidance on editing or superseding ADRs, merge it into "## Editing an ADR" rather than keeping two sections. Upstream's "## When a decision changes" (#1507) was merged this way.

## Verify
- `grep -n "When a change runs into an ADR" skills/engineering/setup-matt-pocock-skills/domain.md` and `grep -n "Editing an ADR" skills/engineering/domain-modeling/ADR-FORMAT.md` both match.
- In a set-up repo, ask for a feature that adds one more case to an ADR: the agent updates the ADR in the same change and says so in one line, without stopping to ask.
- In a set-up repo, ask for a change to a number or a name an ADR quotes: the agent makes it and fixes the ADR's sentence, without stopping to ask.
