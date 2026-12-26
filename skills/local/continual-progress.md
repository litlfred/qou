---
name: continual-progress
description: >
  qou overlay of the cat-harness `continual-progress` skill: open the pull
  request at the first commit, push small steps and keep its checklist
  current. Holds only qou's links and its exception for math pull requests.
roles: [reader, collaborator, owner]
user_invocable: true
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# Continual Progress (qou overlay)

**Follow the harness skill first:**
[`cat-harness/skills/conduct/conduct-core/continual-progress.md`](../../cat-harness/skills/conduct/conduct-core/continual-progress.md)
(`skill_fetch("continual-progress")`).
It has the four invariants, the reasons for them and the checklist. This file
holds only what is qou's; where the two differ on a qou rule, this file wins.
Read `content/` in the harness skill as `folio/`.

## In qou

- **A math pull request needs the owner first** (owner card 2026-12-07,
  [`qou-merge-workflow`](qou-merge-workflow.md)). Invariant 1 therefore holds
  from the first commit for process, tooling and docs work only. For math
  work, push the branch, offer the pull request on a decision card and open it
  after the owner's yes.
- **The rules this skill puts into practice** are in
  [`qou-merge-workflow`](qou-merge-workflow.md).
- **Across pull requests**, use [`/coordinate`](coordinate.md): scope map,
  sibling intent, cherry-picks and ledger.
- **The session's work plan** is [`/todo-manager`](todo-manager.md) and the
  beans. The checklist in the pull request is the part of it that others can
  see.
