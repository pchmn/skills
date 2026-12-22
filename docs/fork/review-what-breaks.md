# Review what breaks

`code-review` looks for what a diff would break once merged (bugs, regressions, drift from the ticket, the risks the repo lists in `docs/agents/review.md` or `CODING_STANDARDS.md`), with one Opus sub-agent that verifies each finding before reporting it, and asks five questions of each changed function, on time, failure, scope, trust and limits. Upstream's Standards axis and its Fowler smell baseline are gone: the linter checks style. `to-tickets` publishes through the tracker doc with no local-file branch and no template of its own, and keeps the wide refactor to one line. `triage` drops `.out-of-scope/` and searches closed `wontfix` issues instead.

## Upstream hooks
- `skills/engineering/code-review/SKILL.md`, `docs/engineering/code-review.md`: rewritten whole
- `skills/engineering/code-review/agents/openai.yaml`: `short_description`
- `README.md`, `skills/engineering/README.md`: the `code-review` entry
- `skills/engineering/ask-matt/SKILL.md`: "a review of what the diff would break once merged", "the review notes `/code-review` reads"
- `skills/engineering/to-tickets/SKILL.md`: "**Wide refactors are the exception to vertical slicing**", "### 5. Publish the tickets to the configured tracker"; `<local-ticket-template>` and `<issue-template>` removed
- `docs/engineering/to-tickets.md`: "## Blocking edges", "## The wide-refactor exception"; the local tickets question removed
- `skills/engineering/triage/SKILL.md`, `docs/engineering/triage.md`: "Search closed `wontfix` issues"; `OUT-OF-SCOPE.md` deleted

## On conflict
- `code-review` is fork-owned: take the fork's files, and port an upstream change only when it is about finding or verifying a bug.
- For `to-tickets` and `triage`, take upstream's change and re-apply the fork's sentences; a new upstream use of `.out-of-scope/` or local ticket files is dropped.

## Verify
- `grep -rn "Standards\|smell\|out-of-scope\|local-ticket-template" skills/engineering/{code-review,to-tickets,triage}` matches nothing.
- `grep -c "\*\*\(Time\|Failure\|Scope\|Trust\|Limits\)\*\*" skills/engineering/code-review/SKILL.md` prints `5`.
- `/code-review main` on a branch with a known bug reports it with a failure scenario, and reports nothing about style.
