---
# qou-f8cs
$schema: bean/1.0.0
title: 'The Chern-Simons invariant of the figure-eight knot is 0'
status: completed
type: task
created_at: 2026-12-27T19:37:06Z
updated_at: 2026-12-27T22:34:13Z
parent: qou-rtxm
---

The page prop:self-dual-higgs-real-volume (knots-particles-confinement/self-dual-higgs-real-volume.md) cites neumann-zagier1985 and neumann2004 for CS(4_1) = 0. Lean on main proves only that an amphichiral value is 0 or half the period.

To do:
1. General: the constant in the formula for the Chern-Simons invariant (chernSimons_formula) modulo pi^2, for a triangulation whose vertices are ordered, and for a solution of the gluing equations with the parity of a system of signs on the gluing.
2. The complement of the figure-eight knot as a complete surgery: cusp with a symplectic basis of curves, Riley group, two regular tetrahedra.
3. Every value of the Chern-Simons invariant of 4_1 is an integer multiple of pi^2, with no use of the amphichirality.
4. The page then links the proof in place of the citation. The constant of Abel's five-term relation in prf:fivetwo-saddle-sum-rule (cited to neumann2004) goes with it: the Lean proof QOU.QBeta.FiveTwoComplexPentagon.rogersL_pentagon is on main.

Claimed 2026-12-27 by "Clear stalled milestone items, part 1" (session_01Qmmkt7PMZNBmBucEeLrTrE).

2026-12-27: all three items PROVED in Lean (complexVolume_eq_rogers_exact, isSymplecticBasis_cusp, figureEight_chernSimons), paper text written, all checks pass. Branch claude/figure-eight-chern-simons-2026-12-27. Card posted; the PR waits for the answer.

2026-12-27: merged in PR #21004. CS(4_1)=0: figureEight_chernSimons; exact constant: prop:chern-simons-exact-constant.
