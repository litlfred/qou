# Preregistration: does a zero-point spread of the site positions raise the A=3 Coulomb value?

Bean qou-mbfv context; audit docs/audits/2026-12-05-coulomb-site-sum-heavy-drift.md Next item 2, which
proposed that a zero-point spread of the three site positions would raise the 3H/3He Coulomb split
(site sum, d = 3/2 lambda_pi, a = lambda_pi/2: -22.2 % against AME 0.763755 MeV).

Claim to test. The pair potential V_a(r) = (alpha hbar c / r)[1 - e^{-r/a}(1 + r/2a)] is the potential of a
nonnegative charge overlap, so laplacian V_a = -4 pi rho <= 0: V_a is superharmonic on R^3. Hence for any
spherically symmetric distribution of the relative displacement x about the nominal separation vector d,
<V_a(|d + x|)> <= V_a(|d|) (mean value inequality). Prediction P1: no isotropic spread raises the value.
P2 (numerical): for a Gaussian spread sigma in {0.05..1.0} lambda_pi the averaged value is monotone decreasing
in sigma at d = 3/2 lambda_pi, both for a = lambda_pi/2 and for point charges. P3: the value needed to reach AME
(0.763755 MeV) is not reached by any isotropic sigma (so the A=3 gap needs a different mechanism: anisotropic or
non-centred distribution, or a shorter d).
Scope: scope (b) for isotropic spread, citing the invariant (superharmonicity); anisotropic spreads are not
excluded. Nothing wired. AME is a comparison only.
Arithmetic: mpmath. No fitted parameter; sigma is scanned, not chosen.
