# E0 + chain mass and q-momentum links to kappa: findings (issue #13793, PR #13794)

Scope (a) negatives. Nothing wired, no ACCURACY row, no Lean class. Preregistration committed first (088dcc5c0). Probe: computations/probes/diatomic_e0_chain_qmomentum_probe.py; output 2026-12-12-e0-chain-qmomentum-output.json.

(a1) E0 = m_e c_q^2 = 42.2478 MeV. E_h/E0 = 6.440905046e-7 and alpha^2/c_q^2 = 6.440905038e-7 (agree to 1.4e-9, the rounding of the alpha value used). So E0 relates to the molecular unit only through alpha: E_h = E0 (alpha (q0-1))^2. This is an identity with measured alpha, not a link. E0 supplies no kappa-tilde and no length. Prediction A1 held.
(a2) Mass-free H2 curvature from Kolos-Wolniewicz three points: 0.372 E_h/a0^2 (3-point difference at R=1.40, tolerance 3%). NIST-derived mu omega_e^2: 0.3694 (-0.70%). Chain inertia u mu with u = sqrt(q0) = 1.0536 gives u kappa = 0.3892, +4.6% from Kolos: outside the 3% tolerance. Prediction A2 held, with the caveat that the three-point estimate has about 1% uncertainty, so the chain-mass inertia is disfavoured at roughly 3 to 4 sigma-equivalent, not excluded; isotope scaling cannot test it (u cancels).
(b1) q-momentum m(n)/m(1) = [n]_q in place of n: errors N2 -23.7 (was -24.8), CO -8.0, O2 -1.7, NO -9.0; pass count 5/10 for both. No pass/fail changes. Prediction B1 held (my preregistered count "6 of 9" was a miscount; true count is 5 of 10 for both).
(b2) D(n,n)/D(1,1) (about n^3): N2 +591%, CO +734%, O2 +294%, NO +471%; 2/10 pass. Prediction B2 held.

Net: none of E0, chain mass sqrt(g), q-momentum [n]_q, or the q-binding D(n,n) supplies a length or the unit kappa(H2). E0 and chain mass link only as unit conversion (alpha) or as a uniform factor u that the H2 curvature disfavours. Unit kappa(H2) and rho remain the missing inputs.
