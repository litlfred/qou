# Preregistration R27: operator balance (quantum pressure = graph Laplacian, Coulomb = its Green function), two centres: H2+
Coordinator 21:11Z relay of the vertex-dispersion thread's hydrogen result; that thread confirmed 21:12Z the OPERATOR form
(b): -tau Delta psi + V psi = E psi, tau = hbar^2/(2 m_e), Coulomb = Green function of the same Laplacian on a 3-D lattice,
h -> 0 (named hypothesis PressureGreenCoulomb, Lean QOU/Observations/RydbergPressureGreen.lean, Carl tapped).
Written before any R27 number is computed.

Status of the route: in the limit h -> 0 this IS the Born-Oppenheimer Schrodinger equation on QOU's a0 and E_h (a0, E_h
carry alpha_q, which differs from CODATA alpha by 7e-10, negligible here). So R27 is a consistency check of the named
hypothesis on a molecule, not new physics. Label: Conditional on PressureGreenCoulomb (Carl tapped the hypothesis).
Computation (fixed now): H2+ 1s sigma_g electronic energy by separation in prolate spheroidal coordinates (angular part by
Legendre expansion, radial part by finite differences, matched separation constant), on an R grid; nuclear motion by
finite differences with mu = m_p/2, m_p/m_e = 1836.15267343 (same input as R12-R26), J = 0.
Implementation check (theory vs theory, not a test): BO minimum R_e near 2.00 a0, E(R_e) near -0.6026 E_h
(Olivares-Pilon & Turbiner 2017, olivarespilon2017).
Test (measured, sourced): H2+ fundamental vibrational interval Delta G_1/2 = 2191.126614(17) cm^-1
(Doran, Hölsch, Beyer, Merkt et al., arXiv:2401.09194, 2024; N = 0 or 1 as stated there). Pass if |miss| < 0.1 %
(the BO approximation alone leaves about 1 cm^-1 of adiabatic and nonadiabatic correction).
Information: Morse read-off of the H2+ curve, Delta = k R_e^2/(2 D_e), omega_e x_e/B_e via Morse, x; and the R22 Morse
frame applied to H2+ for comparison. No measured H2+ anharmonicity is sourced, so none is tested.
Disclosure: I know the textbook H2+ BO values (R_e = 2.00 a0, D_e = 0.1026 E_h, fundamental about 2191 cm^-1); this test
is expected to pass because standard QM is known to work for H2+. H2 (two electrons) needs correlation and is not in R27.
