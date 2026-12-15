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
updated_at: 2026-12-14T23:39:02Z
parent: b9cj
---

Tracks `conj:pachner-pentagon-borromean` (folding dictionary, owner card selection 2026-12-10 relayed: *"C2 folding dictionary as beans"* — beans only, no new block). Read first: the conjecture carries the M2 audit verdict INTENT-MISMATCH (Pachner invariance forces the difference between decompositions to 0, contradicting its −3/4 claim; `docs/audits/2026-11-28-conjecture-audit-M2.md`), so this work restates the dictionary without the −3/4 identification. Corrected pentagon form (PR #13377): `Φ(v)Φ(u) = Φ(u)Φ(−vu)Φ(v)` for `uv = q·vu`, corpus `Φ_q(z)=∏(1−q^{−k}z)^{−1}`; Lean `QOU.FaddeevKashaevPentagon`. Analysis: coord/dilog-analysis.md §4 C2 (session 01EucfRpNM1Dk25meq51giGy). Photon ruling applies: the photon is `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`, a Hecke element, not a knot diagram.

Task (literature first, then count): the octahedral decomposition places one ideal octahedron, cut into 4 tetrahedra (Yokota; H. Murakami *after Yokota*, held library/arxiv-math-0008027v1 §3.1) or 5 (D. Thurston), at each crossing, triangulating S³ ∖ (K ∪ {2 points}). Determine which sequences of 2↔3, 0↔2 and 4↔4 moves relate the triangulations of diagrams differing by Reidemeister III (the 12-tetrahedra cluster) and Reidemeister II (needs 0↔2, not 2↔3), and so which pentagon/inversion relations the invariance of the state sum uses. Output feeds bean (a)'s restated conjecture.
