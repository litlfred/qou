---
# qou-s8r4
$schema: bean/1.0.0
title: 'Redefine β* in def:frobenius-self-pairing-chirality as the mirror and test a(4_1) = 1 − h²'
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
    - tracking
    - mass-endomorphism
created_at: 2026-12-11T00:56:48Z
updated_at: 2026-12-15T12:45:00Z
parent: b9cj
targets:
    - 'def:frobenius-self-pairing-chirality'
---

Owner card 2026-12-11 (verbatim): "Whole prop → conjecture; bean to fix def via mirror (Recommended)".

def:frobenius-self-pairing-chirality sets a_K(β) = τ(β·β*)/τ(1) with β* the antipode image. If the antipode inverts a braid word, β·β* = 1, so a_K ≡ 1 for every braid and the stated figure-eight value 1 − h² cannot follow. conj:chirality-from-frobenius-self-pairing (formerly prop:) is therefore a conjecture.

## Task

Redefine β* as the mirror image of β: each letter σ_i^{±1} is replaced by σ_i^{∓1}, and the order of the letters is kept. Then compute a_{4_1} in the Hecke/Markov trace and test whether 1 − h² (= 4 − [3]_q) follows. Preregister the expected outcome before running any probe. Literature first: mirror and Jones polynomial V_{K*}(t) = V_K(t^{-1}).

## Done when

The definition is fixed (owner card for the definition change), and a(4_1) is proved (narrative proof + Lean) or refuted, after which the conjecture is promoted, narrowed or retired with the owner's consent.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: hyperbolic volume and 3-manifold invariants: route to the hyperbolic 3-space library thread (card G3).

## 2026-12-15 — hyperbolic library map, G3 hand-off (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
Out of library scope (the library is the Poincare polyhedron theorem for ideal tetrahedral gluings, P1-P5). Unchanged; stays open.

_2027-01-01T20:30:00Z_ — Claimed by the QOU project thread "5₂ Kashaev: algebraic route and horn split" (b9cj drain, knot/volume/q-series lane; Carl 2027-01-01 "drain open conjectures milestons"). Settling under the owner relabelling rule of 2027-01-01 (#22398).
