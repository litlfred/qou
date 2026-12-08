---
# qou-h4vj
$schema: bean/1.0.0
title: 'Fix agreement (disagree): torus-embeddable-complete (Bring''s surface)'
status: in-progress
type: task
priority: normal
created_at: 2026-12-07T23:44:02Z
updated_at: 2026-12-08T00:24:03Z
parent: qou-lfe3
---

Independent proof-narrative-lean-equiv review, 2026-12-07 (epic qou-lfe3), recorded in folio/quantum-observable-universe/brings-surface/torus-embeddable-complete.qa.json.

Finding: disagree: statement is an iff; torus_embeddable_complete proves only (m-1)(n-1) <= 8 -> (m,n) in embeddablePairs; converse and the embedding criterion missing; docstring says iff.

Fix per result-completeness: narrow the statement or restate/strengthen the Lean until they say the same thing (never weaken the Lean to pass); or restate unproved parts as a conjecture with a bean, or cite with provedIn. Math change: ask the owner on a card before the PR. Agreement verdict afterwards from a reviewer who did not write the fix.

2026-12-08: fixed on claude/bring-surface-math-2026-12-08 (head 834386a), independent agreement pass recorded; closes on merge.
