---
# qou-np2o
$schema: bean/1.0.0
title: 'Derive the second-order n–p remainder (−1.33 % after K2)'
status: completed
type: task
priority: high
parent: qou-mfx1
created_at: 2026-12-08T00:40:00Z
updated_at: 2026-12-12T16:05:00Z
---

Issue #13022. After K2 the scored m_n − m_p is −1.333 % (F_need = 1.013512, second order in q − 1).
Branch `claude/np-second-order-remainder-2026-12-08`; audit `docs/audits/2026-12-08-np-second-order-remainder.md`;
preregistration commit 4723abf27, probe a91fc6eb7.

Result: nucleon count [3] and the EM part move the wrong way; the remainder sits in the tower. Of six recorded tower
readings only L_q = h is within 0.1 % (−0.078 %, diagnostic, selection-against-target per qou-y3bm). Open first:
under premise H a universal tower cancels in the ratio (H0, −2.30 %), so whether the electron class mass carries
the tower must be derived before any L_q choice.

Siblings, no overlap: qou-8ont (weak amplitude, PR 13160), qou-xp08 (Bridge A, PR 13161), qou-af5p (mirror Coulomb).

Done when the tower's place in a degree-0 mass ratio is derived (or put to the owner) and the remainder is closed or
recorded as open with its single input named.

2026-12-08 01:00Z: draft PR #13224. Part 2 (e43a68b2f, prereg 680ccdb1d): L_q not derived (period readings wrong way;
q-step h is first order, excluded); tower placement settled (jet-tower-convergence: tower on binding differences, free
electron none); shunts negative. Remaining second-order homes: t/3, [2]/2, the tower amplitude reading.

2026-12-08 01:05Z: parts 3–4 (f5a803afd). t = 3 − (q−q⁻¹)⁴[3] exactly (nucleon trace fourth order); cell second-order
coefficient exactly 3/2 ([2]/2 + tower), data ≈ 2.73. Charge vertex (#13044) wrong order; associator zero on traces
(Lean trace_twist_invariant). Lean QOU/Nuclear/NPSecondOrderBudget.lean sorry-free. Remainder = a second-order piece the
cell does not yet contain; no corpus candidate supplies it.

2026-12-12: PR #13224 merged 2026-12-11. Done per "recorded as open": the remainder is a second-order piece (≈1.23 ℓ²)
the cell does not contain; t/3, the tower, shunts, charge vertex and associator are excluded. Accounting page:
https://claude.ai/artifact/JWca1WA8z2pHBvAnoh4ahf. Sibling candidates since: PR #13260 (type-B Higgs pole), #13268
(Borromean diquark quadrupole, conditional +0.62 %).
