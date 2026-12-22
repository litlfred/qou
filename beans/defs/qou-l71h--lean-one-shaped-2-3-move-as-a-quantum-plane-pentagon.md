---
# qou-l71h
$schema: bean/1.0.0
title: 'Folding dictionary (b): Lean — one shaped 2↔3 move as an instance of the quantum-plane pentagon'
status: in-progress
type: task
priority: normal
tags:
    - pentagon
    - pachner
    - tracks-conj-pachner-pentagon-borromean
created_at: 2026-12-10T19:00:00Z
updated_at: 2026-12-14T23:39:01Z
parent: qou-rtxm
---

Tracks `conj:pachner-pentagon-borromean` (folding dictionary, owner card selection 2026-12-10 relayed: *"C2 folding dictionary as beans"* — beans only, no new block). Read first: the conjecture carries the M2 audit verdict INTENT-MISMATCH (Pachner invariance forces the difference between decompositions to 0, contradicting its −3/4 claim; `docs/audits/2026-11-28-conjecture-audit-M2.md`), so this work restates the dictionary without the −3/4 identification. Corrected pentagon form (PR #13377): `Φ(v)Φ(u) = Φ(u)Φ(−vu)Φ(v)` for `uv = q·vu`, corpus `Φ_q(z)=∏(1−q^{−k}z)^{−1}`; Lean `QOU.FaddeevKashaevPentagon`. Analysis: coord/dilog-analysis.md §4 C2 (session 01EucfRpNM1Dk25meq51giGy). Photon ruling applies: the photon is `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`, a Hecke element, not a knot diagram.

Task: formalise, ring-first, that the five factors of the corrected pentagon correspond one-to-one to the five tetrahedra Δ_k = [p₁…p̂_k…p₅] of a bipyramid, the two sides of the identity to the 2- and 3-tetrahedron sides, with the five Rogers arguments x, y, xy, x(1−y)/(1−xy), y(1−x)/(1−xy) (the five cross-ratios). Build on QOU.FaddeevKashaevPentagon (gradeScale / pentagon_rescaled) and MathlibExt.BlochSuslinAndGoncharovB3 (RogersUnitPair, fiveTermRel). Classical shadow: the five-term relation in the pre-Bloch group (already proved: dehnSuslin₂_fiveTermRel_eq_zero). Literature: Dimofte–Garoufalidis Thm 1.4 (torsion invariant under 2–3), Kashaev–Luo–Vartanov 2016 (shaped triangulations, cited at rem:pachner-2-3-regge-cocycle-and-aw3-remark).

## 2026-12-22 claimed
Claimed by lane 3 of the citation drain (thread "Prove cited results in Lean"). Scope: ring-first cross-ratio form of the 2-3 move; no PR before an owner card.
