## What it does

`code-review` looks for what the diff between `HEAD` and a fixed point you name (a commit, a branch, a tag, `main`) would break once merged. It hunts four kinds of problem: bugs, regressions in what depends on the change (callers, contracts, public and plugin APIs, stored data), drift from the [ticket](https://www.aihero.dev/ai-coding-dictionary/ticket), and the risks your repo lists for review.

It then reads each changed function a second time with five questions, for the bugs a first reading misses: what if the state changes while it waits (time), does a failure pass for a success or leave something waiting (failure), does a key or a check match too much (scope), what can outside input get around (trust), and what happens empty, at the limit and just past it (limits).

Style is not its job. Your linter checks that, and a review that flags what the linter already enforces buries the findings that matter.

One [sub-agent](https://www.aihero.dev/ai-coding-dictionary/subagent) runs the review on Opus, with a fresh context, whatever model the session runs on. It confirms each finding by reading the code along the failure path, or by running it when that is cheap, before reporting it. A finding it can neither confirm nor rule out is marked plausible.

A diff of docs only gets no review; config is reviewed, since it can break the build.

## When to reach for it

Type `/code-review`, or the agent reaches for it when you ask to review a branch, a PR, work in progress, or anything "since X". [implement](https://aihero.dev/skills-implement) runs it before opening the pull request.

| Your situation | Reach for |
| --- | --- |
| A diff exists and you want to know what it breaks | `code-review` |
| Something is broken and you do not know why | [diagnosing-bugs](https://aihero.dev/skills-diagnosing-bugs) |
| The whole codebase has drifted, not one diff | [improve-codebase-architecture](https://aihero.dev/skills-improve-codebase-architecture) |

## Prerequisites

None. The ticket check needs a ticket: an issue referenced in the commit messages, fetched through the tracker doc that [setup-matt-pocock-skills](https://aihero.dev/skills-setup-matt-pocock-skills) writes, or a path you pass. Without one, that check is skipped without asking you.

The review reads `docs/agents/review.md` and `CODING_STANDARDS.md` when they exist. Put there what an agent would get wrong in your repo and no linter can catch: the cost of a hot path, a process that must never block, a migration rule.

## Common questions

**Why one reviewer instead of separate standards and spec reviews?**

Two reviewers cost twice as much, and the standards half mostly repeated what the linter already checked. One reviewer with a list of what breaks finds the problems a reviewer is for.

**Can I trust the findings?**

More than before, because each one is checked against the code before it is reported and comes with the input or sequence of events that breaks. Still read the failure scenario before you act on a finding.

**Why does it run on Opus?**

[implement](https://aihero.dev/skills-implement) may build on a lighter model, and a review on that same model shares its blind spots. The model is pinned in the sub-agent call rather than in the frontmatter, because a frontmatter override is not documented for a skill another skill invokes.

**Its sub-agent invoked `/code-review` again.**

The brief forbids it: the sub-agent reviews directly and spawns nothing.

**Does it review my uncommitted work?**

No. It diffs `<fixed-point>...HEAD`, which excludes staged and working-tree changes. Commit first.

**Does it replace a review bot?**

No. On four pull requests of one repo where review bots had reported 21 bugs, one review with the five questions found 12 of them, against 8 without. Those questions were written from the same bugs, so expect a smaller gain on new code. Splitting the work between two reviewers found 15 at twice the cost, which is why it stays at one.

## It's working if

- It refuses to start on a bad ref or an empty diff.
- Every finding names a file and line and the concrete input that breaks it.
- No finding is about style the linter enforces.
- With no ticket available, it says the ticket check was skipped instead of inferring requirements from the code.

## Where it fits

`code-review` is the review step near the tail of the build chain: `grill-with-docs → to-spec → to-tickets → implement → code-review → retro`. It also stands alone on any branch or PR you point it at. [retro](https://aihero.dev/skills-retro) tunes it: when a session shows the review missing a class of mistake, `retro` proposes the check or the rule it then reads.
