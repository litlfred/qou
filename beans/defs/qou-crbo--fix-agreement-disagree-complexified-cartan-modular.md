---
# qou-crbo
$schema: bean/1.0.0
title: 'Fix agreement (disagree): complexified-cartan-modular-double-hitchin (Bring''s surface)'
status: completed
type: task
priority: normal
created_at: 2026-12-07T23:43:57Z
updated_at: 2026-12-14T23:45:14Z
parent: qou-lfe3
---

Independent proof-narrative-lean-equiv review, 2026-12-07 (epic qou-lfe3), recorded in folio/quantum-observable-universe/brings-surface/complexified-cartan-modular-double-hitchin.qa.json.

Finding: disagree: ComplexifiedCartanModularDoubleHitchinBridge.lean:229 'abbrev BringUnitTangentH1 := (Fin 8 -> Z) x ZMod 6' builds the H1 claim into a definition, so the exactness (:250-279) is trivial; items 1,3,4 not in the referenced decl.

Fix per result-completeness: narrow the statement or restate/strengthen the Lean until they say the same thing (never weaken the Lean to pass); or restate unproved parts as a conjecture with a bean, or cite with provedIn. Math change: ask the owner on a card before the PR. Agreement verdict afterwards from a reviewer who did not write the fix.

Reconciled 2026-12-14 (milestone drain qou-sfms, batch C): done on main. The block's latest FRESH proof-narrative-lean-equiv verdict in folio/quantum-observable-universe/brings-surface/complexified-cartan-modular-double-hitchin.qa.json is: pass agent:rc-independent-review-rr-vol3-2026-12-11 2026-12-11; scripts/result-completeness-ratchet.py on main @ba19585 reports no agreement or vacuity finding for it.
