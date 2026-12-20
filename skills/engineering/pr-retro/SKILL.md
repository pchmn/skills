---
name: pr-retro
description: "Audit recent pull request reviews for recurring mistakes and propose mechanical guardrails."
disable-model-invocation: true
---

The user has asked for a **PR retrospective**. Scan recent pull request reviews for mistakes that **recur** across multiple PRs, and propose the earliest **mechanical** guardrail for each.

## Steps

1. **Fetch recent PR reviews**: Default to the last 20 PRs in the current repo (merged and open), or the count/range the user specifies. Use `gh` to collect inline review comments, review bodies, and PR comments from both human reviewers and bots (such as CodeRabbit). Skip approvals, status noise, and purely conversational replies.

2. **Cluster recurring failure modes**: Group comments that point to the same underlying mistake. Drop every mistake that appeared in only one PR. Keep only patterns that recurred across **2 or more distinct PRs**, citing the PR numbers for each.

3. **Check what exists**: Read the repo's existing check setup (`package.json` or build scripts, linter and typecheck config, hooks, CI workflow) plus `CODING_STANDARDS.md` and `AGENTS.md` when present. Note when a check already exists unwired, or when a prose rule already exists and is being ignored.

4. **Climb the guardrail ladder** for each recurring pattern (pick the highest rung that fits):
   1. **Types / API design**: make the invalid state unrepresentable at compile time.
   2. **Linter rule**: enable a built-in rule, add a restricted import/syntax rule, or write a custom rule in the repo's own linter.
   3. **Test**: a unit, contract, or architecture test that fails on the mistake.
   4. **Hook / script / CI**: a pre-commit hook, script check, or CI gate for workflow mistakes.
   5. **Prose (last resort)**: only for genuine judgement calls no tool can check. Call the Skill tool with `writing-for-agents` before proposing any edit to `CODING_STANDARDS.md`, `AGENTS.md`, or a doc, and state why rungs 1 to 4 cannot catch it. Prefer `CODING_STANDARDS.md` (read during review) over `AGENTS.md`.

5. **Report, most frequent first**: For each recurring pattern, show the failure mode, the PR numbers where it appeared, and the proposed guardrail (rung, file, change). If no pattern recurred across 2 or more PRs, say so in one line and stop. Wait for the user to pick candidates before editing any file.
