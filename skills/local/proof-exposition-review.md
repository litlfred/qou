---
name: proof-exposition-review
roles: [collaborator, owner]
description: >
  qou overlay of the folio-assistant-sci `proof-exposition-review` skill:
  retrospective review of one proof block against the whole current paper,
  to simplify its statement, proof or exposition. Holds only qou's wording
  rule for a witness.
allowed-tools: Read Grep Glob Bash Agent
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# Proof Exposition Review (qou overlay)

**Follow the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/proof-exposition-review.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/proof-exposition-review.md)
(`skill_fetch("proof-exposition-review")`).
It has the passes, the search commands and the report format. This file holds
only what is qou's; where the two differ on a qou rule, this file wins. Read
`content/` in the sci skill as `folio/`.

## What qou changes

- When a `computations/*.witness.json` backs a step, the sentence to add is
  "computationally verified at q_0" (the sci skill says "at the reference
  parameter value").
