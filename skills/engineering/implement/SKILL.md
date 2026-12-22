---
name: implement
description: "Implement a ticket or a spec end to end: branch, build, review, pull request. Use when the user asks to implement or build an issue (`implement #42`, `implémente 42`) or a spec."
---

Take the work from a ticket (and its spec), a spec or the plan in the conversation to an open pull request. The repo's docs give the conventions, and win where they differ from what follows.

- **UI no one has seen.** Before building, list what the work adds that the user sees or operates, each with where it is already shown: the design of record, the app, or the ticket's prototype (one made for earlier work shows only what it draws). Build an item the ticket's `Prototype: none` line covers as that line says. When any other item is shown nowhere, stop and ask the user to run `/prototype` in this session, then build the variant they choose. If you can name the existing element it copies and where it goes, and the ticket does not say `Prototype: at implementation`, propose that instead, and once the user agrees write it on the ticket as `Prototype: none, <item> like <existing element>, <where>`. A UI the user rejects always goes to `/prototype`. Do not offer design options in the conversation instead.
- **Prototype branch.** When the ticket names one, start from it and revert its commit last: the pull request keeps it in its history, the default branch never gets it.
- **Tests.** Test a behaviour only when it could break without anyone seeing it: logic, a contract between parts, a bug being fixed. Test it once, at the highest level that stays fast. Check what only the screen shows by looking.
- **Other sessions share the repo.** Revert a file with `git restore <path>`, never a whole-tree `git checkout -- .`.
- **Builders.** Spawn subagents only for large parts on separate files that can each be built and checked alone, on a lighter model than yours (`model: "sonnet"` in Claude Code), each started with a fresh context window. A builder owns its part's checks: read its diff, do not run them again.
- **Review.** Before the pull request, call the Skill tool with "code-review" on the branch since its merge-base with the default branch, and fix each finding or record why it stays.
- **Pull request.** Its body tells a human reviewer what changes, how risky the merge is, and each choice they may want to refuse. End on its URL; do not wait for its checks.
