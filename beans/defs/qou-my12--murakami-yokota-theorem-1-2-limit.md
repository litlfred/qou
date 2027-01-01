---
# qou-my12
$schema: bean/1.0.0
title: 'Cited result in Lean: Murakami 1102.3530, Theorem 1.2 (Murakami-Yokota limit for the figure-eight knot near u = 0)'
status: completed
type: task
priority: normal
created_at: 2026-12-27T18:35:00Z
updated_at: 2026-12-27T18:35:00Z
---

Lane R5-N1 of the stabilization milestone (issue #17388). Claim `arxiv-1102.3530v1#theorem:1.2`, cited in `InhomogeneousLeptonLoopResolvent.lean`, rung not-extracted.

**Finding so far (exact formula, 120 digits).** As printed the theorem takes every u near 0 that is not a rational multiple of pi i. For u = 2 pi i (b - 1) with b = 1/(1 + a) and a extremely well approximated by rationals (closer than exp(-c N) for infinitely many N), the terms after j = aN are killed, so J_N stays bounded along those N, while log|J_N|/N is about 0.32 along others. So the limit does not exist for those u.

**Goal.** Prove in Lean (1) that every neighbourhood of 0 contains such a u, not a rational multiple of pi i, where the limit does not exist; (2) the limit for real u, as a consequence of Theorem 1.4 and of the case u = 0. Then an erratum row.

**Done when.** Both are on main with a claim record and an erratum.

2026-12-27: `murakami_yokota_corrected` proved: false as printed for some imaginary u near 0; limit for u = 0, and for real u in modulus. Erratum row and claim record written; the audit says partial. Repository checks running on base bc5eac3444.

2026-12-27: the per-theorem ratchet flagged five modules of the first version (algebraic statements with analytic proofs). The lower bound for a sum of partial products is now a lemma over any ordered commutative ring (`MathlibExt/PartialProducts.lean`), and the other four state the bounds for sines and cosines. Checks run again.

2026-12-27: all 16 ratchets, KG check and paper preflight pass on base bc5eac3444 (head f6a747cab9); decision card posted. Open in the theorem: complex u with non-zero real part. The exponent on the contour is then complex, so it needs the steepest descent path instead of the real growth function used for Theorem 1.4.

2026-12-27: owner card tap 18:40:33Z, "Open it, merge when checks pass" (DR-3398). PR 20951 opened, handed to the merge steward. Close on merge, with the open part (u with non-zero real and imaginary part) moved to its own bean.

2026-12-27: PR 20951 merged into main 19:11Z as 85292dd065. The open part (complex u with non-zero real part) is bean qou-my13.
