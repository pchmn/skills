# Test bar and review size

`/implement` tests a behaviour only when it could break without anyone seeing it, tests each once at the highest level that stays fast, and checks what only the screen shows by looking, and `to-spec` plans tests by the same bar, with one user story per behaviour; it leaves the order of work and the choice of tests to run to the agent. `code-review` gives a diff of docs only no review (config is reviewed), and never asks the user for a ticket it cannot find. `tdd` takes the repo's docs on what gets a test as the agreed seams, without asking. (PRs #22, #23, #25)

In one repo, a test per acceptance criterion grew the tests to the size of the code, and two Opus reviewers ran on most diffs.

## Upstream hooks
- `skills/engineering/implement/SKILL.md`: "Test a behaviour only when it could break without anyone seeing it" in the "**Tests.**" bullet
- `skills/engineering/tdd/SKILL.md`: "they are the agreement" in the "**Agreed seams.**" bullet
- `docs/engineering/tdd.md`: "they count as that agreement"
- `skills/engineering/tdd/tests.md`, `skills/engineering/tdd/mocking.md`: deleted; `SKILL.md` keeps one line each on expected values and boundary mocks
- `docs/engineering/implement-spec.md`: "**Does it build test-first?**"; the repo's docs on what gets a test pin the seams
- `skills/engineering/to-spec/SKILL.md`: "could break without anyone seeing it" under "## Testing Decisions"; "one per behaviour the feature adds or changes" under "## User Stories"
- `skills/engineering/code-review/SKILL.md`: "A diff of docs only gets no review" in step 1; "do not ask the user for one" in step 2
- `docs/engineering/implement.md`: the "**Tests.**" bullet of "## What one run does"; "## Which behaviours get a test"
- `docs/engineering/code-review.md`: "A diff of docs only gets no review" under "## What it does"; "skipped without asking you" under "## Prerequisites"
- `skills/engineering/ask-matt/SKILL.md`, `README.md`, `skills/engineering/README.md`: "each behaviour that could break unseen"

## On conflict
- Keep the test bar and the review sizing; take upstream's rewording around them.

## Verify
- `grep -n "could break without anyone seeing it" skills/engineering/implement/SKILL.md` and `grep -n "do not ask the user for one" skills/engineering/code-review/SKILL.md` both match.
