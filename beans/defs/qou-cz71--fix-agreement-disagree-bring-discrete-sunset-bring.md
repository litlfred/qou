---
# qou-cz71
$schema: bean/1.0.0
title: 'Fix agreement (disagree): bring-discrete-sunset (Bring''s surface)'
status: todo
type: task
created_at: 2026-12-07T23:43:54Z
updated_at: 2026-12-07T23:43:54Z
parent: qou-lfe3
---

Independent proof-narrative-lean-equiv review, 2026-12-07 (epic qou-lfe3), recorded in folio/quantum-observable-universe/brings-surface/bring-discrete-sunset.qa.json.

Finding: disagree: lean.ref discrete_sunset (BringDiscreteSunset.lean:649) proves item (iv) only; 'The other 25 unordered allowed triples ... are nonzero' and the 7- vs 6-dimensional commutant (.md:19-21) are formalised nowhere.

Fix per result-completeness: narrow the statement or restate/strengthen the Lean until they say the same thing (never weaken the Lean to pass); or restate unproved parts as a conjecture with a bean, or cite with provedIn. Math change: ask the owner on a card before the PR. Agreement verdict afterwards from a reviewer who did not write the fix.
