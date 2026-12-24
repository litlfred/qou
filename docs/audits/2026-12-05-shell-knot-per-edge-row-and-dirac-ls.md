# Knot per edge row from cell geometry, and the Dirac-oscillator l.s algebra (qou-jn4w)

Preregistration: computations/probes/shell_knot_per_edge_row/PREREGISTRATION.md (commit 6efeabc2e, pushed before any run).
Probes: shell_knot_per_edge_row_probe.py, dirac_oscillator_lichnerowicz_check.py. Nothing wired; no measured value enters.

## Part A. Choice rule R1/R2 (2 trials, both fail, scope a)

Ordering: radial production default (layers=False).

The rule saturates. Contact gains of the last 6 sites over n = 1..64 (384 sites): gain 0:3, 1:1, 2:3, 3:39, 4:65, 5:206, 6:67. Capped at 3, 377 of 384 sites give exponent 3, so the word is s1^3 s2^-3 s1^3 s2^-3 s1^3 s2^-3 (18 crossings) at every closure and at almost every other n. Distinct volumes over 64 nuclei: 3 for R1, 2 for R2; volume 26.178375195 at all eight closures. Closure hits 0 of 8, control 0 of 8, so V-R1 and V-R2 both fail. None of the 14 PR 12129 knots, 4_1 or the Borromean rings appears.

Scope (a): this rule, with the cap at 3, does not distinguish edge rows. I did not change the cap after seeing the result (that would be selection against the target). A rule with the cap removed is a different rule and needs its own preregistration; gains reach 6, so words would run to 36 crossings, outside the range PR 12129 enumerated.

## Part B. Dirac oscillator, exact

sympy verifies exactly (zero residual on 4-spinor test functions) that D = alpha.(a p - i b m beta r) + beta m obeys D^2 = a^2 p^2 + b^2 m^2 r^2 + m^2 - a b m beta (3 + 2 sigma.L). With hbar Omega = a b hbar the spin-orbit term is -2 hbar Omega (l.s) for any a, b, so l.s/(hbar Omega) = -2, independent of q.

Against the Nilsson window (2 kappa = 0.10 to 0.16 hbar omega) the Dirac value must be reduced by a factor 0.05 to 0.08. The corpus point (q0 - 1)/2 = 0.055 lies inside that window, but it is a premise of RadialSpinOrbitReductionHypothesis (section 3b-cond class), not derived here.

Scope (b) for "the Dirac algebra yields a q-dependent l.s strength" (invariant: the identity above). Scope (a) for deriving the 0.055 from it. Open: what supplies a factor of order (q0 - 1)/2; not found.
