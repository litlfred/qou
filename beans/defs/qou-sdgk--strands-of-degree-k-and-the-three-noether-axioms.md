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
updated_at: 2026-12-29T19:36:00Z
parent: qou-x2v3
---

**Pull request.** PR #21572 (branch `claude/strands-of-degree-k-2026-12-29`, base main; contains #21515 and #21557). Ready to merge since 2026-12-29 19:35Z: every step is in Lean. No merge grant.

**Owner rulings** (rows in `docs/coordination/owner-rulings.md` on the branch): "Say it in S0" 17:36:31Z, "Noetherian" 17:37:59Z (the length-two ring), "Yes, use these three" 17:57:18Z, N1 for "Each fundamental strand" 18:17:00Z, "Keep it" 18:18:45Z (existence rests on quantum SU(2)), weight model "in rmk." 18:19:53Z.

**Done.**
- Pages: `def:fundamental-object` (mixed partials, chain, N0, N2), `prop:fundamental-strand-degree` (n <= k; n = k for k = 2, 3), `def:flavoured-quantum-observable-universe` (W of degree three), the N0 wording across the paper.
- New in `sec:vacuum-forces`: `prop:two-eigenvalue-strand`, `prop:strand-dimension-duality`, `def:` and `prop:exterior-states-of-a-sum`.
- Lean: `MathlibExt/StrandAntisymmetriser.lean`, `MathlibExt/MixedPartialRing.lean`, `FundamentalStrand.lean` on the length-two ring.

- Lean since then: `StrandDimension`, `StrandDuality`, `ExteriorStatesOfASum`, `HiddenCharge`, `RegularRank` (all in `MathlibExt/`, standard axioms).

**Open.**
1. Follow-up PR (owner 2026-12-29 19:25:50Z, "then go fix up field use"): remove `[Field K]` from `MathlibExt/ExactChain`, `VolumeFormChain`, `VolumeFormGrowth` and delete their three entries in `docs/audits/base-ring-exceptions.json` (approved for PR #21572 only).
2. The general form of item 4 of `prop:fundamental-strand-degree` (any non-degenerate coform on two letters) is cited, not proved in Lean.
3. Volume duality between levels i and k - i for 1 < i < k - 1 (first case k = 4).
4. n = k for k >= 4 without a two-eigenvalue crossing: not known here.
