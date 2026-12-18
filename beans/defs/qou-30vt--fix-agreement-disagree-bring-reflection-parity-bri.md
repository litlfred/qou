---
# qou-30vt
$schema: bean/1.0.0
title: 'Fix agreement (disagree): bring-reflection-parity (Bring''s surface)'
status: completed
type: task
priority: normal
created_at: 2026-12-07T23:43:55Z
updated_at: 2026-12-14T23:45:12Z
parent: qou-lfe3
---

Independent proof-narrative-lean-equiv review, 2026-12-07 (epic qou-lfe3), recorded in folio/quantum-observable-universe/brings-surface/bring-reflection-parity.qa.json.

Finding: disagree: lean.ref hopf_trace_h1_reversing (BringReflectionParity.lean:186) is decide on literal vectors for the H1 sentence only; 'the full isometry group is S_5 x <c>, of order 240' (.md:1) is not formalised.

Fix per result-completeness: narrow the statement or restate/strengthen the Lean until they say the same thing (never weaken the Lean to pass); or restate unproved parts as a conjecture with a bean, or cite with provedIn. Math change: ask the owner on a card before the PR. Agreement verdict afterwards from a reviewer who did not write the fix.

Reconciled 2026-12-14 (milestone drain qou-sfms, batch C): done on main. The block's latest FRESH proof-narrative-lean-equiv verdict in folio/quantum-observable-universe/brings-surface/bring-reflection-parity.qa.json is: pass agent:rc-independent-review-rv-vol3-2026-12-11 2026-12-11; scripts/result-completeness-ratchet.py on main @ba19585 reports no agreement or vacuity finding for it.
