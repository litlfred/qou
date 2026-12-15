---
# qou-jtje
$schema: bean/1.0.0
title: 'Fix agreement (disagree): sw-classical-jet-exactness (Bring''s surface)'
status: completed
type: task
priority: normal
created_at: 2026-12-07T23:44:01Z
updated_at: 2026-12-14T23:45:17Z
parent: qou-lfe3
---

Independent proof-narrative-lean-equiv review, 2026-12-07 (epic qou-lfe3), recorded in folio/quantum-observable-universe/brings-surface/sw-classical-jet-exactness.qa.json.

Finding: disagree: classical_jet_period_zero (:83-87) takes period = 2 pi i sum residues and the residue-jet identification as hypotheses; exactness on Sigma and vanishing over every closed cycle (.md:7) not formalised; jet is a t-derivative, not z.

Fix per result-completeness: narrow the statement or restate/strengthen the Lean until they say the same thing (never weaken the Lean to pass); or restate unproved parts as a conjecture with a bean, or cite with provedIn. Math change: ask the owner on a card before the PR. Agreement verdict afterwards from a reviewer who did not write the fix.

Reconciled 2026-12-14 (milestone drain qou-sfms, batch C): done on main. The block's latest FRESH proof-narrative-lean-equiv verdict in folio/quantum-observable-universe/brings-surface/sw-classical-jet-exactness.qa.json is: pass agent:rc-independent-review-rr-vol3-2026-12-11 2026-12-11; scripts/result-completeness-ratchet.py on main @ba19585 reports no agreement or vacuity finding for it.
