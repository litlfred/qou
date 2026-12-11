# Preregistration R11: fold-rebound wall from the chiral q-tetrahedron (written ~20:15Z before computing; coordinator relayed "keep deriving")
Corpus: MathlibExt/Electrical/TopologicalFoldingRebound (pleating = vertex identification raises effective conductance,
stiffening S >= 1; hysteresis work = fold energy). Chiral q-tetrahedron conductances (FacetSqrt3Flip): c12 = c03 = 1,
c13 = c02 = q, c01 = c23 = q^-1, at q0.
Note found while setting up: for Morse, the curvature ratio at any fixed energy fraction (e.g. turning point at D) is
independent of a (it is 6 at the D turning point), so it cannot fix a r_e. A length reference is needed: the pleat
identifies two vertices, i.e. separation zero. Reading: S = V''(0)/V''(r_e) = 2 e^{2x} - e^{x}, x = a r_e.
Prediction x^2 = omega_e x_e/B_e (H2 1.994), pass < 10 %.
- R11a: fold over hinge v1v2 identifies the spine v0 ~ v3 (the corpus fold); S = C_eff(v1,v2) after / before.
- R11b: fold identifies the hinge v1 ~ v2; S = C_eff(v0,v3) after / before.
Both reported.

## Result
R11a and R11b: S = 1.00272 (both). The pleat barely stiffens at q0: the tetrahedron's chiral part is q^{+-1}, so the gain is O((q0-1)^2).
x = a r_e = 0.0009, prediction ~ 1e-6 vs 1.994. FAIL by orders of magnitude.
