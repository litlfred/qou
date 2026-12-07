---
name: algebra-dispersion-survey
description: 2026-12-03 lit survey: which algebra/embedding gives which heat dispersion family; knot-type→family is a literature gap
metadata:
  type: project
  modified: 2026-12-03T19:45:00.000Z
---
Thread "Survey algebra-to-dispersion correspondence in literature" (2026-12-03). Files: /mnt/project-files/algebra-dispersion-survey/{survey.md,preregistration.md}.
- Finding: family is set by the PAIR (algebra + subgroup/coideal fixed by embedding) + regime: compact→Jacobi/q-Racah/AW, noncompact→Jacobi functions/AW functions (SU_q(1,1)), flat contraction→Bessel/Hahn–Exton (E_q(2)); higher rank Heckman–Opdam / Macdonald–Koornwinder (DAHA).
- No literature maps knot type to dispersion family; torus knots give Rosso–Jones Gaussian/theta sums, hyperbolic only q-holonomic + Selberg.
- Corpus absent: Heckman–Opdam, DAHA, Racah algebra, Pitman, AW function transform. Present: q-Racah, little q-Jacobi, q-tetrahedron, Hecke-level heat kernel.
- Owner chose "Try all" (19:08Z). Issue #11064, PR #11065 (MERGED 2026-12-03 19:31Z), branch claude/project-thread-n8bu3c: remark rem:pair-determines-dispersion-lit + Lean QBesselHeatTraceSingleMode (single heat mode is Hahn-Exton iff a=-q; sorry-free).
- Torus probe: recursion order = A-polynomial L-degree, not torus vs hyperbolic; order-1 inhomogeneous only for T(2,n). Files /mnt/project-files/{torus-recursion-probe,qbessel-heat-criterion}/.
See [[dispersion-per-braid-operation]], [[discrete-analogs-survey]].
