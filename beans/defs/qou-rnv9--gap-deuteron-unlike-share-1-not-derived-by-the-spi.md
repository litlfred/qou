---
# qou-rnv9
$schema: bean/1.0.0
title: 'GAP: deuteron unlike share 1 not derived by the spin-isospin split (PR 14128)'
status: todo
type: task
priority: normal
created_at: 2026-12-13T15:21:59Z
updated_at: 2026-12-13T15:22:03Z
---

PR #14128, issue #14126, audit docs/audits/2026-12-13-deuteron-unlike-share-from-spin-isospin.md. Prereg committed first (b0d479853).

Result (scope a): the Lean channel split (#13407) gives V10 = (4 w_pn - w_like)/3; the deuteron pair is pure (1,0), so its weight rises by (4-r)/3 = 1.0706, 2H -48.8 -> -45.2 %. A = 3, 4 unchanged by identity. Share 1 (+2.4 %) is NOT derived; the missing ~1.87 is the contact share, not spin-isospin.
Backup R2 (share = probability the pair is in the contact sector): 2H +9.65 %, 3H +7.7, 3He +8.4, 4He -6.3 %; new object (free like pair gives 1/4), fails prereg criterion.
Open (not this bean): derive the contact share for A <= 4 (geometric lone-edge share PR 12136, or R2 count); R2 for A >= 5 needs the G5 per-nucleus spatial symmetry (owner decision). Related: qou-r6r0, qou-h1e0.
