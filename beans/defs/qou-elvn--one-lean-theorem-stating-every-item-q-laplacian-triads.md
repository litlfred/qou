---
# qou-elvn
$schema: bean/1.0.0
title: "One Lean theorem stating every item: nine pages (q-Laplacian, triad signs over commutative rings, shell collapse, Baer-*)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T02:08:00Z
updated_at: 2026-12-28T02:08:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21134. Pages weight-block-ladder-q-laplacian, little-q-legendre-norm-recurrence, triad-coupling-spectral-sign-law, raising-coupling-range-near-one, one-link-transfer-dissipation-scales, qns-shell-tail-collapse, pure-gauge-pairing-zero-modes, parabolic-pair-family, graded-baer-star-Hq.

## Done when
- [x] Each page has one Lean theorem that states all of its items; all compile, axioms at most propext, Classical.choice, Quot.sound. The triad sign law no longer assumes a field or q² ≠ 1.
- [ ] Second reading (signed 2026-12-28 at 8da87baea1); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 7717cbd337. Signed on one clause. The nine theorems were compared with their pages item by item and compile from source (axioms at most propext, Classical.choice, Quot.sound).

**Clause: `shell_tail_collapse`, item 4, coupling of all pairs.** The page says that every rung beyond the band is suppressed by θ, and its written proof bounds the trajectories u_n(t). The Lean theorem bounds one rung forced by constants β_m, and separately a sequence β that satisfies the equilibrium inequality; no part says u_n(t) ≤ θB for a coupled family of trajectories. For two sources the trajectories are bounded by `rungBound2`, but the decay by θ is stated only for a sequence β. Both trajectory statements are true and are proved in `trajectory_multi_source_uniform` and `trajectory_two_source_collapse` (file `second-readings/shell-tail-trajectories.lean` in the project files, compiled against this head, same axioms). Please add them to item (4) of the theorem.

**Triad sign law.** The change of ring is right. D = X₊X₋ − q²X₋X₊ vanishes on K[ζ], and its two exchange relations are proved with no hypothesis on q, so q² = 1 is included. The two changed sentences of the written proof agree with `commD_ev`, `commD_fieldMinus`, `commD_fieldPlus`, `chainF_ev`, `chainE_ev`. No other file uses the lemmas that were removed or changed.

**Baer star page.** Compared with `def:jackson-depth-filtration`: the integral J, the operators J_1 and J_0, the order of composition in a word, the condition that the last letter is 1, the depth, the span, and the bar involution on coefficients all agree. J_0 is applied only to series with zero constant term, because an admissible non-empty word ends in 1. The theorem holds over any commutative domain with an involution; the page is K = ℚ(q).

Remark, no change needed: the pair condition (1 + γ) max(B_j, B_{j+1}) ≤ θνk_{j+2} of item 4 is in the written proof but not in the statement of the shell page.

**Clause settled, read at 8da87baea1.** Item (4) of `shell_tail_collapse` now states both decay results for the trajectories u_n(t). Only this file and an attestation changed since 7717cbd337 (generated nodes apart); the file compiles, axioms propext, Classical.choice, Quot.sound. Signed, nothing open.
