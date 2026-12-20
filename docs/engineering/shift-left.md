## What it does

`shift-left` takes a mistake you just corrected in the current [session](https://www.aihero.dev/ai-coding-dictionary/session) and proposes the earliest **[automated check](https://www.aihero.dev/ai-coding-dictionary/automated-check)** that prevents it from happening again. Instead of fixing the instance and moving on, or appending another line to [AGENTS.md](https://www.aihero.dev/ai-coding-dictionary/agents-md), it pushes the guardrail as far left in the feedback loop as the repo allows.

It only proposes, and it biases toward doing nothing. If the mistake was a one-off slip or any guardrail would create more noise than value, it says there is nothing to shift left and stops. Nothing in the repo changes until you pick a candidate.

## When to reach for it

You invoke this by typing `/shift-left`, and the agent won't reach for it on its own.

Reach for it right after correcting the agent on a concrete mistake:

| Situation | Skill to use |
| --- | --- |
| You just corrected one specific mistake and want a mechanical guardrail for it | `/shift-left` |
| You finished a rough session and want a full audit of navigation, tools, checks, and steering files | [retro](https://aihero.dev/skills-retro) |
| You want to spot mistakes that keep repeating across your last 20 pull requests | [pr-retro](https://aihero.dev/skills-pr-retro) |

## The guardrail ladder

`shift-left` checks what the repo already has wired up first, so an existing check that sits disabled or disconnected is the finding rather than a duplicate. Then it climbs the **guardrail ladder** from most reliable to weakest, taking the highest rung that fits:

| Rung | What it catches |
| --- | --- |
| 1. **Types / API design** | Invalid states, missing enum branches, wrong argument shapes |
| 2. **Linter rule** | Banned APIs, forbidden imports, recurring syntactic patterns |
| 3. **Test** | Broken contracts, invariants, or module boundaries |
| 4. **Hook / script / CI** | Workflow or command mistakes before commit or merge |
| 5. **Prose (last resort)** | Genuine judgement calls no tool can enforce, placed in `CODING_STANDARDS.md` over `AGENTS.md` |

The leading idea is that a **mechanical** failure beats a prose rule every time. A type error or lint failure costs zero tokens in the [context window](https://www.aihero.dev/ai-coding-dictionary/context-window) and cannot be forgotten on a long run. Prose only earns a spot when rungs 1 to 4 cannot express the rule.

## Common questions

**Why not run it automatically after every correction?**

Auto-applying guardrails on every slip creates noisy lint rules and bloated steering files. Keeping it [human-in-the-loop](https://www.aihero.dev/ai-coding-dictionary/human-in-the-loop) and capped at two proposals forces a judgement call on whether the mistake is worth a permanent check.

**How is it different from `retro`?**

Scope and timing. [retro](https://aihero.dev/skills-retro) audits a whole session across seven categories (navigation, tool economy, information access, steering files, and checks). `shift-left` is surgical: you run it mid-session right after a single correction, and it only looks at how to block that specific mistake.

## It's working if

- Most accepted candidates land in types, linter config, or tests rather than `AGENTS.md`.
- On one-off mistakes, the skill tells you there is nothing to shift left instead of inventing a rule.
- When a check already existed in the repo but was unwired, the proposal wires it instead of duplicating it.

## Where it fits

`shift-left` is a reach-for-it-anytime standalone you trigger right after correcting the agent during implementation or review.

- [retro](https://aihero.dev/skills-retro) is the whole-session counterpart when you want to improve the agent's environment after a tough build.
- [pr-retro](https://aihero.dev/skills-pr-retro) is the multi-PR counterpart when a mistake only looks worth guarding once it has repeated across several pull requests.

[ask-matt](https://aihero.dev/skills-ask-matt) routes across the whole set when you are unsure which skill the situation needs.
