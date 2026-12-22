---
"mattpocock-skills": patch
---

`triage` checks, before `ready-for-agent`, that everything the ticket puts on screen is already shown in the design of record, the app or the ticket's prototype, and otherwise asks whether to prototype it. A prototype made now is pushed on the ticket's branch and draws every missing item before the ticket is ready. `triage`, `to-tickets` and `implement` can also propose no prototype for an item that copies an existing element: once the user agrees, the ticket says `Prototype: none, <item> like <existing element>, <where>`, `implement` builds it that way and `code-review` does not report it.
