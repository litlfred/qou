---
# qou-sdgk
$schema: bean/1.0.0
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

**Pull request.** PR #21572 (branch `claude/strands-of-degree-k-2026-12-29`, base main; contains #21515 and #21557). Merged 2026-12-29 19:36Z: every step is in Lean. No merge grant.

**Owner rulings** (rows in `docs/coordination/owner-rulings.md` on the branch): "Say it in S0" 17:36:31Z, "Noetherian" 17:37:59Z (the length-two ring), "Yes, use these three" 17:57:18Z, N1 for "Each fundamental strand" 18:17:00Z, "Keep it" 18:18:45Z (existence rests on quantum SU(2)), weight model "in rmk." 18:19:53Z.

**Done.**
- Pages: `def:fundamental-object` (mixed partials, chain, N0, N2), `prop:fundamental-strand-degree` (n <= k; n = k for k = 2, 3), `def:flavoured-quantum-observable-universe` (W of degree three), the N0 wording across the paper.
- New in `sec:vacuum-forces`: `prop:two-eigenvalue-strand`, `prop:strand-dimension-duality`, `def:` and `prop:exterior-states-of-a-sum`.
- Lean: `MathlibExt/StrandAntisymmetriser.lean`, `MathlibExt/MixedPartialRing.lean`, `FundamentalStrand.lean` on the length-two ring.

- Lean since then: `StrandDimension`, `StrandDuality`, `ExteriorStatesOfASum`, `HiddenCharge`, `RegularRank` (all in `MathlibExt/`, standard axioms).

**Open.**
1. (Done) Follow-up PR #21599, merged 2026-12-29 20:13Z: no field use in `ExactChain`, `VolumeFormChain`, `VolumeFormGrowth`; the three exceptions are deleted.
2. The general form of item 4 of `prop:fundamental-strand-degree` (any non-degenerate coform on two letters) is cited, not proved in Lean.
3. Volume duality between levels i and k - i for 1 < i < k - 1 (first case k = 4).
4. n = k for k >= 4 without a two-eigenvalue crossing: not known here.

**Claim (2027-01-01 16:2xZ, thread "Prove the n = 2 Koszul dual ranks"):** open item 3, volume duality between levels i and k − i (first case k = 4, i = 2), in Lean on top of `MathlibExt/StrandDuality.lean` and `StrandDimension.lean`. Branch `claude/volume-duality-levels-2027-01-01`. Does not touch #22458 (`MathlibExt/KoszulPair/`).
- 2027-01-01 ~16:4xZ, item 3 progress: **retract half proved** for every level (branch `claude/volume-duality-levels-2027-01-01`, `MathlibExt/StrandVolumeRetract.lean`, `VolumePair.retract`, standard axioms, no PR yet): for a strand of degree m + i, closing i strands shows the exterior state at level m is a retract of i antistrands. **The inverse half is open** (first case k = 4, i = 2); this thread works on it next.
- 2027-01-01 ~17:3xZ, item 3: the inverse half (the pairing of level i with level k − i is perfect) is, for vector spaces, Gurevich's theorem that an even Hecke symmetry has a reciprocal Poincaré polynomial (D. I. Gurevich, Algebraic aspects of the quantum Yang–Baxter equation, Leningrad Math. J. 2 (1991) 801–828; cited in P. H. Hai, arXiv:q-alg/9711020, §4). Reduction done on paper: the i-strand snake equals (−b)^{i(k−i)} times the sandwich (Y^i ◁ covol) ≫ (β_{Y^i,Y^i} ▷ Y^{k−i}) ≫ (Y^i ◁ vol), which is antisymmetric on both sides; what is missing is that it is a unit times p_i, which needs a q-Laplace (shuffle) expansion of p_k through p_i and p_{k−i}. Plan: /mnt/project-files/volume-duality-2027-01-01/plan.md.
- 2027-01-01 16:5xZ, item 3: owner tapped "Open PR now, keep going". Retract half is PR #22511 (Lean only). The inverse half is still open; this thread continues on it.
- 2027-01-01 ~18Z, item 3 inverse half, in progress on branch `claude/volume-duality-inverse-2027-01-01` (stacked on #22511, no PR): Lean done for the antisymmetriser built from the right (`antisymmetriser_right`), its one-strand expansion and the braided Plücker relation at the top degree (`laplaceR_top`); 16 ratchets clean. Next: the snake over m strands is a unit times p_m (paper proof in /mnt/project-files/volume-duality-2027-01-01/plan.md).

**2027-01-01 (late), item 3, inverse half at k = 4 done in Lean** (branch `claude/volume-duality-inverse-2027-01-01`, stacked on PR 22511, no PR yet; axioms propext/choice/Quot.sound only):
- `StrandSnakeFour.snake_two`, `StrandSnakeThree.snake_three`: snakes over 2 and 3 strands are units times p₂, p₃ (snake_one already: unit).
- `StrandPairingFour.zigzag_swap`: in a braided category the second zigzag equals the first of the swapped pair up to how the braiding acts on the forms; `blockBraid_two` etc. express block braidings as crossing words.
- `pairing_two`, `pairing_one_three`: after one unit rescaling of the split volume form, both zigzags are the antisymmetrisers. This is the perfect pairing of level i with level 4 − i for i = 1, 2, 3 (level 1–3 uses the existing scale a⁵b³ = 1).
- General k still open (the k = 4 proofs are term-by-term Plücker readings; the general recursion is in plan.md).
