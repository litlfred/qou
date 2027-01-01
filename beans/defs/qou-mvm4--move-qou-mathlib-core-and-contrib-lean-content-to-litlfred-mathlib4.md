---
# qou-mvm4
$schema: bean/1.0.0
title: Move QOU's Mathlib core and contrib Lean content to litlfred/mathlib4
status: todo
type: task
priority: normal
tags:
    - lean-hierarchy
created_at: 2026-12-28T04:30:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-tcg1
blocked_by:
    - qou-au9r
---

Owner, verbatim (2026-12-28T04:24:46Z): "after that is done, we will move any QOU malthib core /
contrib content over to lirlfred/mathlib".

After qou-au9r. Moves the model-free core libraries (MathlibExt / MathlibContrib, and the theme
packages if the owner includes them) into the litlfred/mathlib4 fork, leaving qou depending on the
fork. Scope and route (Lake dependency on the fork, import paths, shims) go to the owner on a card
before any move.
