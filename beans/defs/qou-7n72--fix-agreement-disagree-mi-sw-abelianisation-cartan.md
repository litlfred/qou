---
# qou-7n72
$schema: bean/1.0.0
title: 'Fix agreement (disagree): mi-sw-abelianisation-cartan (Bring''s surface)'
status: completed
type: task
priority: normal
created_at: 2026-12-07T23:43:59Z
updated_at: 2026-12-14T23:45:15Z
parent: qou-lfe3
---

Independent proof-narrative-lean-equiv review, 2026-12-07 (epic qou-lfe3), recorded in folio/quantum-observable-universe/brings-surface/mi-sw-abelianisation-cartan.qa.json.

Finding: disagree: items 1 (bundle triviality) and 2 (unique H,E+- decomposition) not formalised; item 3 is transitivity of two class fields (mi_sw_cartan_reduction.lean:121-149).

Fix per result-completeness: narrow the statement or restate/strengthen the Lean until they say the same thing (never weaken the Lean to pass); or restate unproved parts as a conjecture with a bean, or cite with provedIn. Math change: ask the owner on a card before the PR. Agreement verdict afterwards from a reviewer who did not write the fix.

Reconciled 2026-12-14 (milestone drain qou-sfms, batch C): done on main. The block's latest FRESH proof-narrative-lean-equiv verdict in folio/quantum-observable-universe/brings-surface/mi-sw-abelianisation-cartan.qa.json is: pass agent:rc-independent-review-r4-vol3left-2026-12-11 2026-12-11; scripts/result-completeness-ratchet.py on main @ba19585 reports no agreement or vacuity finding for it.
