# H2O normal-mode structure: preregistration (2026-12-12, issue 13793)

Written before `computations/probes/h2o_teller_redlich_probe.py` was run. Scope (a), comparison only.

## Question
With no force constants, what does a derived equilibrium geometry (bond angle, masses) fix about H2O vibrations?

## Method (classical, Wilson GF)
For a bent XY2 molecule with Y light, the A1 block (symmetric stretch nu1, bend nu2) has det(G) depending on masses and the angle alpha only, since the bond length r drops out of det G_H / det G_D. The Teller-Redlich product rule then gives (nu1 nu2)_H2O / (nu1 nu2)_D2O = sqrt(det G_D / det G_H)^(-1)... computed exactly in the probe; the B2 mode obeys nu3_H2O/nu3_D2O = sqrt(G33_D/G33_H)^(-1) likewise. Force constants cancel because they are isotope independent (Born-Oppenheimer).

## Predictions
- H1. The A1 product ratio at the leading corpus angle 107.19 deg and at the measured 104.5 deg differs from the observed fundamentals' ratio by under 3 percent, the residual being anharmonicity (fundamentals are not harmonic frequencies).
- H2. The B2 ratio does the same, under 3 percent.
- H3. The ratio is insensitive to the angle: moving 107.19 to 104.5 changes the A1 ratio by under 0.5 percent, so the angle error is not what limits the test.
- H4. Absolute frequencies are not derived: three modes need k_r, k_theta, k_rr (three unknowns), none supplied by the corpus.
Spring picture: stretches would take k from the bond-energy unit and the bend from lone-pair Reeb rotation (90 deg lone channel); not derived here (gap).

## Data (comparison only; recalled, NOT verified in this session, check against NIST/Shimanouchi)
H2O fundamentals nu1 3657.05, nu2 1594.75, nu3 3755.93 cm^-1; D2O nu1 2671.46, nu2 1178.38, nu3 2788.05 cm^-1. Masses H 1.00782503, D 2.01410178, O 15.9949146 u.
