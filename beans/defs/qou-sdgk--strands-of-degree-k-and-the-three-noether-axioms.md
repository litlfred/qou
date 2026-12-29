---
# qou-sdgk
title: 'Strands of degree k and the three Noether axioms (N0 Continuum, N1, N2 One volume)'
status: in-progress
type: task
priority: high
tags:
    - axioms
    - coordinate-free
created_at: 2026-12-29T18:05:00Z
updated_at: 2026-12-29T18:50:00Z
parent: qou-x2v3
---

**Pull request.** PR #21572 (branch `claude/strands-of-degree-k-2026-12-29`, base main; contains #21515 and #21557). Draft: five results have a step proved by hand, listed in its text. No merge grant.

**Owner rulings** (rows in `docs/coordination/owner-rulings.md` on the branch): "Say it in S0" 17:36:31Z, "Noetherian" 17:37:59Z (the length-two ring), "Yes, use these three" 17:57:18Z, N1 for "Each fundamental strand" 18:17:00Z, "Keep it" 18:18:45Z (existence rests on quantum SU(2)), weight model "in rmk." 18:19:53Z.

**Done.**
- Pages: `def:fundamental-object` (mixed partials, chain, N0, N2), `prop:fundamental-strand-degree` (n <= k; n = k for k = 2, 3), `def:flavoured-quantum-observable-universe` (W of degree three), the N0 wording across the paper.
- New in `sec:vacuum-forces`: `prop:two-eigenvalue-strand`, `prop:strand-dimension-duality`, `def:` and `prop:exterior-states-of-a-sum`.
- Lean: `MathlibExt/StrandAntisymmetriser.lean`, `MathlibExt/MixedPartialRing.lean`, `FundamentalStrand.lean` on the length-two ring.

- Lean since then: `StrandDimension`, `StrandDuality`, `ExteriorStatesOfASum`, `HiddenCharge`, `RegularRank` (all in `MathlibExt/`, standard axioms).

**Open.**
1. Lean: exact chain gives the recursion of `RegularRank`; N0, N1, N2 as fields of a fundamental strand in place of the Noetherian condition; the same for quantum SU(2) (`thm:comodule-universe`, `prop:quantum-observable-universe-exists`).
2. Lean: N1 fails for `prop:weight-model`; N1 for `thm:universe-with-given-loop-value`.
3. Volume duality between levels i and k - i for 1 < i < k - 1 (first case k = 4).
4. n = k for k >= 4 without a two-eigenvalue crossing: not known here.
