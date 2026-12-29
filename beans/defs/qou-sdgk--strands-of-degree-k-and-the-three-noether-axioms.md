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
updated_at: 2026-12-29T18:05:00Z
parent: qou-x2v3
---

**Branch.** `claude/strands-of-degree-k-2026-12-29`, stacked on PR #21557 and PR #21515. No pull request yet: it needs the owner's own tap.

**Owner rulings** (rows in `docs/coordination/owner-rulings.md` on the branch): "Say it in S0" 17:36:31Z, "Noetherian" 17:37:59Z (the length-two ring), "Yes, use these three" 17:57:18Z.

**Done.**
- Pages: `def:fundamental-object` (mixed partials, chain, N0, N2), `prop:fundamental-strand-degree` (n <= k; n = k for k = 2, 3), `def:flavoured-quantum-observable-universe` (W of degree three), the N0 wording across the paper.
- New in `sec:vacuum-forces`: `prop:two-eigenvalue-strand`, `prop:strand-dimension-duality`, `def:` and `prop:exterior-states-of-a-sum`.
- Lean: `MathlibExt/StrandAntisymmetriser.lean`, `MathlibExt/MixedPartialRing.lean`, `FundamentalStrand.lean` on the length-two ring.

**Open.**
1. Lean for growth and the exact chain as fields of a fundamental strand (now the Noetherian condition stands in), and for `prop:fundamental-strand-degree` items 2 to 4.
2. Lean for `prop:strand-dimension-duality` and `prop:exterior-states-of-a-sum`.
3. n = k for k >= 4 without a two-eigenvalue crossing: not known here.
4. Rows N34, N44, N20, F32 of the F and N tables.
