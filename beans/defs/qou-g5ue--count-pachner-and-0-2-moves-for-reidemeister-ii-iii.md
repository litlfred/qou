---
# qou-g5ue
$schema: bean/1.0.0
title: 'Folding dictionary (c): which Pachner moves relate the octahedral triangulations across Reidemeister II and III'
status: todo
type: task
priority: normal
tags:
    - pentagon
    - pachner
    - tracks-conj-pachner-pentagon-borromean
created_at: 2026-12-10T19:00:00Z
updated_at: 2026-12-15T12:45:00Z
parent: b9cj
targets:
    - 'conj:pachner-pentagon-borromean'
---

Tracks `conj:pachner-pentagon-borromean` (folding dictionary, owner card selection 2026-12-10 relayed: *"C2 folding dictionary as beans"* — beans only, no new block). Read first: the conjecture carries the M2 audit verdict INTENT-MISMATCH (Pachner invariance forces the difference between decompositions to 0, contradicting its −3/4 claim; `docs/audits/2026-11-28-conjecture-audit-M2.md`), so this work restates the dictionary without the −3/4 identification. Corrected pentagon form (PR #13377): `Φ(v)Φ(u) = Φ(u)Φ(−vu)Φ(v)` for `uv = q·vu`, corpus `Φ_q(z)=∏(1−q^{−k}z)^{−1}`; Lean `QOU.FaddeevKashaevPentagon`. Analysis: coord/dilog-analysis.md §4 C2 (session 01EucfRpNM1Dk25meq51giGy). Photon ruling applies: the photon is `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`, a Hecke element, not a knot diagram.

Task (literature first, then count): the octahedral decomposition places one ideal octahedron, cut into 4 tetrahedra (Yokota; H. Murakami *after Yokota*, held library/arxiv-math-0008027v1 §3.1) or 5 (D. Thurston), at each crossing, triangulating S³ ∖ (K ∪ {2 points}). Determine which sequences of 2↔3, 0↔2 and 4↔4 moves relate the triangulations of diagrams differing by Reidemeister III (the 12-tetrahedra cluster) and Reidemeister II (needs 0↔2, not 2↔3), and so which pentagon/inversion relations the invariance of the state sum uses. Output feeds bean (a)'s restated conjecture.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: hyperbolic volume and 3-manifold invariants: route to the hyperbolic 3-space library thread (card G3).

## 2026-12-15 — hyperbolic library map, G3 hand-off (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
Out of library scope (the library is the Poincare polyhedron theorem for ideal tetrahedral gluings, P1-P5). Unchanged; stays open.
