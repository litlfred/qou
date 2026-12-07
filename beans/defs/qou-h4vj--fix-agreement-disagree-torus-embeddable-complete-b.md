---
# qou-h4vj
title: 'Fix agreement (disagree): torus-embeddable-complete (Bring''s surface)'
status: todo
type: task
created_at: 2026-12-07T23:44:02Z
updated_at: 2026-12-07T23:44:02Z
parent: qou-lfe3
---

Independent proof-narrative-lean-equiv review, 2026-12-07 (epic qou-lfe3), recorded in folio/quantum-observable-universe/brings-surface/torus-embeddable-complete.qa.json.

Finding: disagree: statement is an iff; torus_embeddable_complete proves only (m-1)(n-1) <= 8 -> (m,n) in embeddablePairs; converse and the embedding criterion missing; docstring says iff.

Fix per result-completeness: narrow the statement or restate/strengthen the Lean until they say the same thing (never weaken the Lean to pass); or restate unproved parts as a conjecture with a bean, or cite with provedIn. Math change: ask the owner on a card before the PR. Agreement verdict afterwards from a reviewer who did not write the fix.
