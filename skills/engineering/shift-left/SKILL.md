---
name: shift-left
description: "Push a mistake you just corrected earlier in the feedback loop with a mechanical guardrail."
disable-model-invocation: true
---

The user has asked to **shift left** on a mistake they just corrected. Propose the earliest **mechanical** guardrail that prevents it next time, instead of adding prose rules.

## Steps

1. **Pin the correction**: Identify the specific mistake the user just corrected in this conversation (or the one they name). If it is ambiguous, ask in one line.

2. **Check what exists**: Read the repo's existing check setup (`package.json` or build scripts, linter and typecheck config, hooks, CI workflow). An existing check that sits unwired or disabled is the finding, not a new check to build.

3. **Climb the guardrail ladder** (pick the highest rung that fits):
   1. **Types / API design**: make the invalid state unrepresentable at compile time.
   2. **Linter rule**: enable a built-in rule, add a restricted import/syntax rule, or write a custom rule in the repo's own linter.
   3. **Test**: a unit, contract, or architecture test that fails on the mistake.
   4. **Hook / script / CI**: a pre-commit hook, script check, or CI gate for workflow or command mistakes.
   5. **Prose (last resort)**: only for genuine judgement calls no tool can check. Call the Skill tool with `writing-for-agents` before proposing any edit to `CODING_STANDARDS.md`, `AGENTS.md`, or a doc, and state why rungs 1 to 4 cannot catch it. Prefer `CODING_STANDARDS.md` (read during review) over `AGENTS.md`.

4. **Propose 0 to 2 guardrails**: Present at most two concrete candidates (rung, exact file and change, what it blocks). If the mistake was a one-off slip or any guardrail would cost more noise than it saves, say there is nothing to shift left and stop. Wait for the user's pick before editing any file.
