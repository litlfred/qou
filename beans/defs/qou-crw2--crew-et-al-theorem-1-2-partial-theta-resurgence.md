---
# qou-crw2
$schema: bean/1.0.0
title: 'Crew–Fantini–Goswami–Osburn–Wheeler, Theorems 1.2 and 1.4: resurgence of partial theta series'
status: in-progress
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-27T10:35:00Z
updated_at: 2026-12-27T10:35:00Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim ids
`arxiv-2304.07001v3#theorem:1.2`, `#theorem:1.4` (then `#corollary:1.5`), cited in
`appendix-surreals/habiro-tail-archimedean-action.md`, `kashaev-surreal.md`, `st-is-median-resummation.md`.
Builds on the saved median-sum lemmas of the McSpirit–Rolen branch (qou-mr15, not merged).

Source issue found while reading: the radial limits in part (2) need the strange identity (3.9). For
`M = 5, k_1 = 1, k_2 = 2, b = 5, alpha = 1` the twisted mean `2(e(1/5) - e(4/5))` is not zero, so the partial theta
series has no limit there. The remark after the theorem, that the proof does not need the strange identity, holds for part (1).

## Done when

- [ ] inversion formula of the even partial theta series, decay at 0
- [ ] (1) explicit Borel transform, continued along every path that avoids the singular set
- [ ] (2) the median sum is the partial theta series, holomorphic on Re x > 0, with radial limits
- [ ] (3) the limit formula
- [ ] Theorem 1.4 (torus-knot characters)
- [ ] No sorry, standard axioms only, ratchets clean, merged
- 2026-12-27. Theorems 1.2 and 1.4 are proved in Lean (scratch files, axioms propext, Classical.choice, Quot.sound). Theorem 1.2 assumes only the vertical limits which the strange identity gives; Theorem 1.4 assumes nothing. Next: arrange into repository files, checks, card. Corollary 1.5 is open.
