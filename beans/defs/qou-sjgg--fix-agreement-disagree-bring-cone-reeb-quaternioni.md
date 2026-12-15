---
# qou-sjgg
$schema: bean/1.0.0
title: 'Fix agreement (disagree): bring-cone-reeb-quaternionic-twist (Bring''s surface)'
status: completed
type: task
priority: normal
created_at: 2026-12-07T23:43:54Z
updated_at: 2026-12-14T23:45:11Z
parent: qou-lfe3
---

Independent proof-narrative-lean-equiv review, 2026-12-07 (epic qou-lfe3), recorded in folio/quantum-observable-universe/brings-surface/bring-cone-reeb-quaternionic-twist.qa.json.

Finding: disagree: lean.ref reeb_twist_ij (BringCone.lean:48) proves only [M_i,M_j]=2M_k; the link being UT(Sigma_4) with Euler number -6 and facts (i)-(iii) (.md:5,:20) are neither formalised nor cited; BringCone.lean:7-9 still says 3-Sasakian.

Fix per result-completeness: narrow the statement or restate/strengthen the Lean until they say the same thing (never weaken the Lean to pass); or restate unproved parts as a conjecture with a bean, or cite with provedIn. Math change: ask the owner on a card before the PR. Agreement verdict afterwards from a reviewer who did not write the fix.

Reconciled 2026-12-14 (milestone drain qou-sfms, batch C): done on main. The block's latest FRESH proof-narrative-lean-equiv verdict in folio/quantum-observable-universe/brings-surface/bring-cone-reeb-quaternionic-twist.qa.json is: pass agent:rc-independent-review-rv-vol3-2026-12-11 2026-12-11; scripts/result-completeness-ratchet.py on main @ba19585 reports no agreement or vacuity finding for it.
