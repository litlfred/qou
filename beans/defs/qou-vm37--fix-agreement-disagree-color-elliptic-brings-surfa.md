---
# qou-vm37
$schema: bean/1.0.0
title: 'Fix agreement (disagree): color-elliptic (Bring''s surface)'
status: completed
type: task
priority: normal
created_at: 2026-12-07T23:43:57Z
updated_at: 2026-12-14T23:45:14Z
parent: qou-lfe3
---

Independent proof-narrative-lean-equiv review, 2026-12-07 (epic qou-lfe3), recorded in folio/quantum-observable-universe/brings-surface/color-elliptic.qa.json.

Finding: disagree: color_elliptic_of_powerSum (color_elliptic.lean:93-96) proves only the difference-quotient elimination; derivation of h_3 from p1=p2=p3=0, smoothness, 50a1, branch sextic and j-variation are absent from the decl.

Fix per result-completeness: narrow the statement or restate/strengthen the Lean until they say the same thing (never weaken the Lean to pass); or restate unproved parts as a conjecture with a bean, or cite with provedIn. Math change: ask the owner on a card before the PR. Agreement verdict afterwards from a reviewer who did not write the fix.

Reconciled 2026-12-14 (milestone drain qou-sfms, batch C): done on main. The block's latest FRESH proof-narrative-lean-equiv verdict in folio/quantum-observable-universe/brings-surface/color-elliptic.qa.json is: pass agent:rc-independent-review-rv-vol3-2026-12-11 2026-12-11; scripts/result-completeness-ratchet.py on main @ba19585 reports no agreement or vacuity finding for it.
