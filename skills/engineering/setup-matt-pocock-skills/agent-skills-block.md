## Agent skills

### Issue tracker

[one-line summary of where issues are tracked]. See `docs/agents/issue-tracker.md`.

A change with no decision to record and no work to defer, that fits in one commit, skips the ticket and goes straight to a PR. Anything else gets its ticket first.

### Triage labels

[one-line summary of the label vocabulary]. See `docs/agents/triage-labels.md`.

### Domain docs

[one-line summary of layout: "single-context" or "multi-context", naming where the glossary and the ADRs are]. `docs/agents/domain.md` says what to do when a change runs into an ADR.

### Grilling

Ask each round of a grilling session through the `interactive-form` skill, unless the user asks for the terminal.

### Writing

Tickets, pull requests, ADRs, docs and questions use plain words and the glossary's terms: no metaphors, no terms of your own, each thing said once. A title names the concrete thing and what changes about it, so a reader new to the project understands it without opening it.

### Branching

One branch per ticket, `<type>/<issue-number>-<slug>` (`<type>/<slug>` without a ticket), in its own worktree under `.worktrees/`, cut from a fresh `origin/main` (work that builds on another branch, such as a prototype branch, starts from that branch): another session may be working in the main checkout. Commits never land directly on `main`.

### Pull requests

One PR per ticket, against `main`, titled as a conventional commit, since a squash merge takes the title, with a body that follows `.github/pull_request_template.md` when the repo has one. Run the `code-review` skill on the branch before opening it, and fix each finding or say in the PR why it stays.

Everything written to the tracker, the code, the commits and the docs is in English.

### Dependencies

A dependency two packages or more declare (the root counts) takes its version from the default catalog in `pnpm-workspace.yaml`, as `"catalog:"`; one only a single package uses stays pinned in that package.

### Code comments

A comment says what the code cannot (a constraint, a gotcha, a why), in English, on the line it protects, in one line by default, two at most. The reason for a design choice goes in an ADR, not a comment. Nothing already in an ADR, the glossary, the schema or a test name is repeated in one. Declarative config (YAML, JSON, TOML) gets none, unless it hides a coupling with another file, a setting left out on purpose, or a dependency on something outside the file. When in doubt, delete.
