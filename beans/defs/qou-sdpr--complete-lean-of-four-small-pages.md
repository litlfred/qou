---
# qou-sdpr
$schema: bean/1.0.0
title: "Four small pages: one Lean theorem for the whole statement (SDP weak duality over ordered rings, torus-knot inflection count, crossed-module inertia, Temperley-Lieb strand)"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T20:30:00Z
updated_at: 2026-12-27T23:40:00Z
---

Claimed by the thread "Prove cited information and knot results in Lean" (R5-N7).

- `prop:sdp-weak-duality`: proved over the reals through the spectral theorem, and lean.ref names part 2 only. New: over every linearly ordered commutative ring, by completing squares without division; one theorem with all parts and optimality.
- `prop:torus-knot-inflections`: "exactly q for 0 <= t < 2 pi" is not in Lean ("there are no others").
- `crossed-module-inertia-central`, `tl-relations-from-self-dual-strand`: lean.ref names one part; one theorem with all parts.

## Done when
- [x] Lean.
- [ ] Pages; second reading (signed 2026-12-27, on one condition); owner card.

2026-12-27: Lean and pages done, standard axioms; issue #21000; head f3b0b01203 on claude/project-thread-g0novz. Card and second reading asked.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at f3b0b01203: the four pages, their proofs and the Lean. All four theorems recompiled from source; standard axioms only (`tl_relations` uses propext and Quot.sound alone).

**sdp-weak-duality, part 1: right.**
- Zero diagonal: the value at s e_j - (M_jj + 1) e_a is -s²(M_jj + 2), so s² = 0 and s = 0. For j = a there is nothing to show, and the formula is still true.
- M' = d M - r rᵀ: the value of M at d w - l e_a is d² wᵀMw - 2d l² + d l² = d · wᵀM'w; the row a of M' is d r_j - d r_j = 0.
- Induction: a zero row i of S has S_ai = S_ia = 0, so it stays zero in S', and row a becomes zero. The count drops. d⟨S,X⟩ = ⟨S',X⟩ + rᵀXr is right.
- Parts 2 and 3, with optimality now in the statement, are right.

**torus-knot-inflections: right.** cos qt = -1 gives t = (2k+1)π/q with k an integer; 0 ≤ t < 2π is k ≥ 0 and 2k + 1 < 2q, that is 0 ≤ k < q; different k give different t. The Lean states the set and its number for the real curve; items 1 and 2 agree with the page sign by sign.

**crossed-module-inertia-central, tl-relations-from-self-dual-strand:** the theorems state all parts of the pages.

**Condition (one clause).** sdp-weak-duality says "a linearly ordered commutative ring" and uses that a product of two positive elements is positive: s² = 0 gives s = 0, and d x ≥ 0 with d > 0 gives x ≥ 0. Lean assumes this (`IsStrictOrderedRing`). The torus-knot page, in the same change, writes it as an extra hypothesis to the same phrase, so here it looks as if it were not assumed. Add "in which the product of two positive elements is positive" to the first sentence. If only this clause changes, the condition is settled without another reading.

2026-12-27 20:35Z: condition settled at head f7fb1908d7 (only that clause added).

2026-12-27 21:05Z: owner approved on a card; PR 21012, checks running.

## Merged

PR #21012, merged 2026-12-27.
