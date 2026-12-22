---
# qou-l71h
$schema: bean/1.0.0
title: 'Folding dictionary (b): Lean — one shaped 2↔3 move as an instance of the quantum-plane pentagon'
status: completed
type: task
priority: normal
tags:
    - pentagon
    - pachner
    - tracks-conj-pachner-pentagon-borromean
created_at: 2026-12-10T19:00:00Z
updated_at: 2026-12-22T22:27:00Z
parent: qou-rtxm
---

Tracks `conj:pachner-pentagon-borromean` (folding dictionary, owner card selection 2026-12-10 relayed: *"C2 folding dictionary as beans"* — beans only, no new block). Read first: the conjecture carries the M2 audit verdict INTENT-MISMATCH (Pachner invariance forces the difference between decompositions to 0, contradicting its −3/4 claim; `docs/audits/2026-11-28-conjecture-audit-M2.md`), so this work restates the dictionary without the −3/4 identification. Corrected pentagon form (PR #13377): `Φ(v)Φ(u) = Φ(u)Φ(−vu)Φ(v)` for `uv = q·vu`, corpus `Φ_q(z)=∏(1−q^{−k}z)^{−1}`; Lean `QOU.FaddeevKashaevPentagon`. Analysis: coord/dilog-analysis.md §4 C2 (session 01EucfRpNM1Dk25meq51giGy). Photon ruling applies: the photon is `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`, a Hecke element, not a knot diagram.

Task: formalise, ring-first, that the five factors of the corrected pentagon correspond one-to-one to the five tetrahedra Δ_k = [p₁…p̂_k…p₅] of a bipyramid, the two sides of the identity to the 2- and 3-tetrahedron sides, with the five Rogers arguments x, y, xy, x(1−y)/(1−xy), y(1−x)/(1−xy) (the five cross-ratios). Build on QOU.FaddeevKashaevPentagon (gradeScale / pentagon_rescaled) and MathlibExt.BlochSuslinAndGoncharovB3 (RogersUnitPair, fiveTermRel). Classical shadow: the five-term relation in the pre-Bloch group (already proved: dehnSuslin₂_fiveTermRel_eq_zero). Literature: Dimofte–Garoufalidis Thm 1.4 (torsion invariant under 2–3), Kashaev–Luo–Vartanov 2016 (shaped triangulations, cited at rem:pachner-2-3-regge-cocycle-and-aw3-remark).

## 2026-12-22 claimed
Claimed by lane 3 of the citation drain (thread "Prove cited results in Lean"). Scope: ring-first cross-ratio form of the 2-3 move; no PR before an owner card.

### Result (proved in Lean, not yet in a PR)
- `QPlane q`: the completed quantum plane `ab = q·ba` is a ring (`qmul` is associative), a series with constant term 1 is a unit, and `e(a)b = b(1-a)e(a)`, `a e(b) = (1-b)e(b)a`, `a e(-ba) = (1+ba)e(-ba)a`.
- Conjugating each factor's argument by the factors to its left gives `A = a, B = b(1-a)` on the left and `U = b, (1-b)C = -ba, (1-b)(1-C)T = a` on the right (`dressed_relations`).
- The cross-ratios of the five tetrahedra of five points on the projective line satisfy the same three relations over any commutative ring (`shape_relations`), with left factors = the tetrahedra sharing the face 024 (omit 1, 3) and right factors = those around the axis 13 (omit 2, 0, 4). The relations determine B, C, T (`dressed_unique`) and every admissible pair is realised (`shape_points`).
- Rogers form: with x = b, y = T the five arguments are x, y, xy, x(1-y)/(1-xy), y(1-x)/(1-xy), where C = xy/(xy-1). Checked by hand, not a Lean statement.
- No -3/4 identification, no volume, no new block. Files: /mnt/project-files/backlog-lanes-2026-12-22-lane3/l71h/. Goes on the next grouped owner card of this thread.

- 2026-12-22: on the grouped owner card in thread "Work the backlog, lane 3 of 3 (evening)" (with dm62, tx5g, n0wz). Strangler diff and paper preflight pass on the local branch; no PR until the owner taps.

- 2026-12-22 (lane 3): in PR #17443 (owner card "Open the PR", DR-1894). Close after the merge.

- 2026-12-22T22:19:36Z: merged in PR #17443 (38b616907a). Closed by thread "Work the backlog, lane 3 of 3 (evening)".
