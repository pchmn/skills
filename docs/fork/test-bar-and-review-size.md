# Test bar and review size

`/implement` says nothing on what gets a test: the repo's docs do. `to-spec` plans tests only for behaviours that could break without anyone seeing it, with one user story per behaviour. `/implement` leaves the order of work and the choice of tests to run to the agent. `code-review` gives a diff of docs only no review (config is reviewed), and never asks the user for a ticket it cannot find. `tdd` takes the repo's docs on what gets a test as the agreed seams, without asking. (PRs #22, #23, #25)

In one repo, a test per acceptance criterion grew the tests to the size of the code, and two Opus reviewers ran on most diffs. The rule was in `/implement` first, then removed: the repos that use it state a more precise one in their own docs.

## Upstream hooks
- `skills/engineering/implement/SKILL.md`: no bullet on tests
- `skills/engineering/tdd/SKILL.md`: "they are the agreement" in the "**Agreed seams.**" bullet
- `docs/engineering/tdd.md`: "they count as that agreement"
- `skills/engineering/tdd/tests.md`, `skills/engineering/tdd/mocking.md`: deleted; `SKILL.md` keeps one line each on expected values and boundary mocks
- `docs/engineering/implement-spec.md`: "**Does it build test-first?**"; the repo's docs on what gets a test pin the seams
- `skills/engineering/to-spec/SKILL.md`: "could break without anyone seeing it" under "## Testing Decisions"; "one per behaviour the feature adds or changes" under "## User Stories"
- `skills/engineering/code-review/SKILL.md`: "A diff of docs only gets no review" in step 1; "do not ask the user for one" in step 2
- `docs/engineering/implement.md`: "Your repo's docs decide" under "## Which behaviours get a test"
- `docs/engineering/code-review.md`: "A diff of docs only gets no review" under "## What it does"; "skipped without asking you" under "## Prerequisites"

## On conflict
- Keep the test bar and the review sizing; take upstream's rewording around them.

## Verify
- `grep -n "could break without anyone seeing it" skills/engineering/to-spec/SKILL.md` and `grep -n "do not ask the user for one" skills/engineering/code-review/SKILL.md` both match.
