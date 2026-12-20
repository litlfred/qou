# H2O normal-mode structure: findings (2026-12-12, issue 13793)

Preregistration: `2026-12-12-h2o-modes-preregistration.md`. All of H1 to H4 held. Data recalled, not verified (see below).

| Test | Harmonic product rule | Observed fundamentals | Difference |
|---|---|---|---|
| A1: (nu1 nu2)_H2O/(nu1 nu2)_D2O | 1.89537 (same at 107.19 and 104.5 deg) | 1.85263 | +2.31 % |
| B2: nu3_H2O/nu3_D2O | 1.36324 (107.19 deg), 1.36479 (104.5 deg) | 1.34715 | +1.19 %, +1.31 % |

- The residuals (1 to 2 %) are the size of anharmonicity, since fundamentals are not harmonic frequencies. Testing at harmonic frequencies needs the anharmonic constants (Shimanouchi 1972 or HITRAN/Kyro-type fits).
- The A1 ratio is exactly independent of the angle in this form (change 2.7e-49 percent), so it does not test the corpus angle at all. The B2 ratio moves by 0.11 percent between 107.19 and 104.5 degrees, far below the anharmonic residual. So these tests confirm the kinematic structure (3 modes, isotope scaling) and say nothing about whether 107.19 or 104.5 is right.
- Absolute nu1, nu2, nu3 need k_r, k_theta, k_rr. The corpus supplies none, so none is derived.
- Damping and linewidths: no corpus derivation (see the coordinator answer for literature and data).
