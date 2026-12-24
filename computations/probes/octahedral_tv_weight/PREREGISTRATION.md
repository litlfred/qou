# Preregistration: Turaev-Viro weight of an octahedral cell (bean qou-h1e0, route 2 of 3)

Written 2026-12-05 before any number below is computed. Follows
`docs/audits/2026-12-05-octahedral-cavities-strong-deficit.md` ("next derivable question")
and `docs/audits/2026-12-05-strong-volume-deficit-map.md` section 5 item 2.

## Object (no AME value anywhere)
SU_q(2) pre-fusion layer at the proton pin q0, symmetric (unitary) q-6j symbols from the
Kirillov-Reshetikhin formula, d_j = [2j+1]_q. Octahedron = 6 vertices, 12 edges, 8 faces.
Triangulate by 4 tetrahedra about one diagonal (label k, weight d_k):
  Z_oct(boundary) = sum_k d_k prod_{i=1..4} {k a_i b_i ; e_i b_{i+1} a_{i+1}}.
Boundary labels fixed (finite k range, so no convergence question at real q > 1).
"Opposite corners of the same colour" is read as: the diagonal joining them carries the
trivial label k = 0 (same coset = identified endpoints). Two weights are scored:
  Z_full (sum over k, colour free) and Z_same (k = 0 term only).
Tetrahedron reference weight: W_tet(j) = {j j j; j j j} (all six labels j).
Effective count: n_eff(j) = ln Z_oct / ln W_tet (weights multiply, energies add).

## Predictions (stated before computing)
- P1 (convention check, Pachner 4-4): Z_oct is identical for the three diagonals for generic
  admissible boundary labels, to 1e-30 at 60 dps. If it fails, conventions are wrong and
  nothing below is reported.
- P2 (same colour): Z_same = d_j^-4 for uniform boundary j (since {0 j j; j j j} = +-1/d_j).
- P3 (target is not generic): n_eff(j) is not within 10 percent of 4 for every j in {1,2,3};
  so "about 4 tetrahedron weights" is not a derived property of the cell.
- P4 (T_eff <= A): production T_eff/A = 0.37 at 208Pb and O-c (n = 4) gives 1.06, so the
  bound allows n_eff <= 3.65 there. Report which j respect it.
- P5 (reference): which symmetric tetrahedral symbol, if any, equals rho^2 = [2][3]/[4] or the
  hinge factor [2]^2/([3]^2 [4]) at q0 (identifies what the production tetrahedron weight is).
Selection rule: nothing is chosen by closeness to 4; every j is reported.
