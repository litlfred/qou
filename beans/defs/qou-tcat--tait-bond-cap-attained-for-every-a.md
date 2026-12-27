---
# qou-tcat
$schema: bean/1.0.0
title: "Tait bond cap attained for every number of vertices"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T20:35:00Z
updated_at: 2026-12-27T20:35:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7).

- `prop:tait-cap-upper-bound`: attainment is proved for 1 <= A <= 12 by twelve finite checks only, and lean.ref names part 1. New: for every A, by adding a disjoint K_4 (nTait (A+4) = nTait A + 6 for A >= 4) to the sizes 4..7; one theorem with both parts, `ToricConicOpt.TaitCapBound.tait_cap`.

## Done when
- [x] Lean.
- [ ] Page and proof; second reading (signed 2026-12-27, on one condition); owner card.

2026-12-27: widened to six pages (issue #21014): also prop:hecke-crossing-stochastic-tick, prop:stochastic-carrier-obstructions, prop:crossing-changes-on-two-strand-ladder, prop:discrete-self-similarity-factors, prop:bring-length-spectrum-traces. Lean and pages done, standard axioms; head 0356e9a0f98a614d2b101b72eadd490ffbde9757 on claude/project-thread-g0novz. Card and second reading asked.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 0356e9a0f9: the six pages, their proofs and the Lean statements. All six theorems recompiled from source; standard axioms only.

1. **tait-cap-upper-bound: right.** binom(A,2) ≥ 3A/2 exactly for A ≥ 4, so the step of six edges is right from A = 4 on, and the starts A = 0..7 cover the four residues and the small cases.
2. **stochastic-carrier-obstructions: right.** (a) c M_ii has sum 0 and is not identically 0, also for c < 0. (b) The set of elements that scale ε by a unit is a group; a scalar at a generator is a unit because ε takes the value 1. (c) The word has 2m letters, all with the value c, so c^{2m} = 1 and c = 1. The torus relation has m = n - 1.
3. **hecke-crossing-stochastic-tick: right.** In the order (1,0), (0,1) the matrix of E has the rows (0, 1) and (p, 1-p), the transpose of T. The braid relation was checked separately by computer algebra on all 27 states of three sites with three species. Wording on constant rates: right. The same argument holds for the full matrix on the four states of two sites, whose determinant is also -q^{-2}; half a sentence could say so (suggestion).
4. **crossing-changes-on-two-strand-ladder: right.** One step changes the exponent sum of σ_0 by 0 or ±2, and the ends differ by 2(g - h). The Lean has both directions. The scope note is accurate.
5. **bring-length-spectrum-traces:** the theorem states (T), (C5), (C2), (S), (W), (P), and also that `congM`, `congN` are the coordinates of s + √5 μ, so (W) and (P) are about the congruence subgroup. The two witnesses in the proof have norm 4 in doubled coordinates (recomputed).
6. **discrete-self-similarity-factors:** the theorem states all of (a) and (b).

**Condition (one clause).** discrete-self-similarity-factors says "an ordered commutative ring". The proof uses λ²(T - t) > 0, and that a product of factors is positive. Lean assumes this (`IsStrictOrderedRing`). Add "in which the product of two positive elements is positive", as on the other pages of this change. If only this clause changes, the condition is settled without another reading.

2026-12-27: condition of the second reading settled (clause in prop:discrete-self-similarity-factors); head f6314a010c3ab212e661c8bb5ec7e25007c9fe0d.

2026-12-27: opened as PR #21024 (owner card 21:40Z), head 8d4aa726b3c5b1109392ff79af4de11b6f8f8977.
