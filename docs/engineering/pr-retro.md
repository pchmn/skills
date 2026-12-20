## What it does

`pr-retro` scans review comments across your recent pull requests, filters for mistakes that **recur** across at least two PRs, and proposes the earliest **[automated check](https://www.aihero.dev/ai-coding-dictionary/automated-check)** to prevent each one. It reads both human reviewer comments and automated review bots (such as CodeRabbit) through `gh`.

Single-PR mistakes are dropped. A one-off review comment can be noise or a local edge case; a mistake flagged across two or more pull requests is a real gap in the repo's guardrails. `pr-retro` only proposes, and edits nothing until you pick a candidate.

## When to reach for it

You invoke this by typing `/pr-retro`, and the agent won't reach for it on its own.

Reach for it periodically (once a week, or every 15 to 20 pull requests) when you want to turn recurring review feedback into permanent checks.

| Situation | Skill to use |
| --- | --- |
| You want to catch mistakes repeating across recent PR reviews | `/pr-retro` |
| You just corrected one mistake in the current session | [shift-left](https://aihero.dev/skills-shift-left) |
| You want a full environment audit of one coding session | [retro](https://aihero.dev/skills-retro) |

## Prerequisites

The repo must be hosted on GitHub with the `gh` CLI authenticated so the skill can fetch recent pull requests and their review comments.

## Recurring patterns and the guardrail ladder

A single [session](https://www.aihero.dev/ai-coding-dictionary/session) cannot tell you whether the agent made the same mistake last week. `pr-retro` bridges that blind spot by clustering review comments across PRs and keeping only **recurring** failure modes (2 or more distinct PRs, each cited by number).

For each pattern, it inspects the repo's existing checks and climbs the **guardrail ladder** from most reliable to weakest:

| Rung | What it catches |
| --- | --- |
| 1. **Types / API design** | Invalid states, missing branches, wrong argument shapes |
| 2. **Linter rule** | Banned APIs, forbidden imports, recurring syntactic patterns |
| 3. **Test** | Broken contracts, invariants, or module boundaries |
| 4. **Hook / script / CI** | Workflow or command mistakes before commit or merge |
| 5. **Prose (last resort)** | Genuine judgement calls no tool can enforce, placed in `CODING_STANDARDS.md` over [AGENTS.md](https://www.aihero.dev/ai-coding-dictionary/agents-md) |

If a prose rule already exists in `AGENTS.md` or `CODING_STANDARDS.md` and keeps getting violated in PRs, `pr-retro` flags that too: a rule the agent repeatedly ignores is a candidate to promote into a **mechanical** check.

## Common questions

**Why require at least two PRs?**

Review comments on a single PR mix real gaps with one-off context. Filtering for two or more distinct PRs keeps the report short and ensures every proposed check pays for its maintenance cost.

**Does it read bot reviews like CodeRabbit as well as human reviews?**

Yes. Bots often flag the same mechanical issues over and over across PRs, which makes them strong signals for a missing linter rule or type constraint.

## It's working if

- Every reported pattern cites at least two specific PR numbers, ranked most frequent first.
- Accepted guardrails stop the same review comments from showing up on later PRs.
- Existing prose rules that kept getting ignored get replaced by failing checks.

## Where it fits

`pr-retro` is periodic maintenance: run it every 15 to 20 pull requests to turn repeated review feedback into permanent checks.

- [shift-left](https://aihero.dev/skills-shift-left) uses the same guardrail ladder right after a single in-session correction.
- [retro](https://aihero.dev/skills-retro) audits one coding session's logs across navigation, tooling, and steering files.

[ask-matt](https://aihero.dev/skills-ask-matt) routes across the whole set when you are unsure which skill the situation needs.
