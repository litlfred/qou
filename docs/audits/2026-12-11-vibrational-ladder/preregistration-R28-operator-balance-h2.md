# Preregistration R28: operator balance, two electrons: H2 Born-Oppenheimer curve and ladder
Coordinator 21:16Z (standing pick of the recommended card option "Yes: two-electron H2 curve"). Written before any R28
number is computed. Hypothesis as R27: PressureGreenCoulomb (quantum pressure = Laplacian, Coulomb = its Green function,
h -> 0), i.e. the BO Schrodinger equation on QOU's a0 and E_h. Label: Conditional on that hypothesis; a consistency check.
Method (fixed now): explicitly correlated Gaussians (ECG) for the X 1Sigma_g+ state, projector (1 + P12)(1 + inversion);
basis built by the stochastic variational method at R = 1.0, 1.4, 2.2 a0 (centres in units of R), the union then used at
every R with centres scaled by R (smooth in R); E(R) on R = 0.8 ... 3.6 a0, cubic spline; nuclear motion J = 0 by finite
differences; masses: mu_H2 = m_p/2, mu_D2 = m_d/2, mu_HD = m_p m_d/(m_p + m_d), m_p/m_e = 1836.15267343,
m_d/m_p = 2.013553212745/1.007276466621 (same inputs as R12-R27). Dissociation limit E(infinity) = -1 E_h exactly.
Implementation check (theory vs theory, not a test): E(1.4 a0) within 2e-5 E_h of the BO value -1.1744757 (kolos1968 /
pachucki2010); minimum near 1.401 a0.
Tests against the Komasa 2011 levels (ladder.py, used since Addendum A):
  (T1) omega_e analogue: nu1 = E1 - E0 (H2 4161.166), pass < 0.5 %.
  (T2) omega_e x_e analogue: -D2(0)/2 (H2 117.665), pass < 5 %.
  (T3) isotope ratios nu1(D2)/nu1(H2) and nu1(HD)/nu1(H2), pass < 0.5 %; nu1(HD) obs from Komasa HD if typed in ladder.py,
       else D2 only.
  (T4) D0(H2) = -1 - E_0 (36118.07 cm^-1), pass < 0.5 %.
Information: R_e, D_e, Morse read-off Delta = k R_e^2/(2 D_e) and omega_e x_e/B_e, shape S = D2(1)/D2(0) (obs 0.979).
Disclosure: textbook BO H2 is known to reproduce these to about 1e-4 relative, so all tests are expected to pass if the
code is right; the risk is numerical (basis error, smoothness), which the implementation check guards.

## Certification step (written 2026-12-19 before r28_ecg_certify.py first runs)
Goal: replace the float64 ECG node energies with values that carry a stated error bound, then rerun the same exact
ladder. Method fixed now: for each of the 49 nodes (48 Chebyshev nodes + R = 7/5), rebuild the 250 x 250 overlap S and
Hamiltonian H in mpmath at 60 digits, reading each basis parameter as the exact rational of its binary value (no float64
arithmetic anywhere). The node value is the lowest eigenvalue lambda of the FULL pencil (H, S), with no overlap cut-off
(the float64 code drops overlap eigenvalues below 1e-11, which is a smaller basis; the full pencil is the honest object
and lies at or below it). lambda is located by shift-invert iteration from the float64 value, its Rayleigh quotient
theta is an upper bound, and a lower bound comes from Sylvester inertia: an LDL^T factorisation of H - (theta - delta) S
with no negative pivot shows lambda >= theta - delta (delta = 1e-30). Reported per node: theta, delta, the smallest
|pivot| (must exceed the rounding level by many orders), and theta minus the float64 value.
Release rule: the hold on Addendum T is lifted only if every node is bracketed this way and the rerun ladder still
passes T1-T4 under the same bands. If any node fails to bracket, or a test flips, the addendum stays held and the
failure is reported as found.
