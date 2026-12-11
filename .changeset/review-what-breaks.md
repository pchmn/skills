---
"mattpocock-skills": patch
---

`code-review` now looks for what a diff would break (bugs, regressions, drift from the ticket, the repo's own review notes) with one Opus sub-agent that verifies each finding, instead of the Standards and Spec axes. `to-tickets` publishes through the tracker doc and its ticket template only; `triage` drops `.out-of-scope/`; `grilling` asks its rounds where the repo's docs say.
