# Preregistration R16: winding-quantised (Bohr / D->infinity) H2 curve, no Schrodinger equation
Written before any R16 computation (Dec 11, after Carl's card pick "Braid-native curvature").

Goal: replace the Wang curve (standard QM) in R15 with a curve built only from QOU ingredients:
- Coulomb energy in QOU's a0 and E_h units (atomic units; all R16 outputs are dimensionless ratios).
- Each electron's angular momentum about the molecular axis is an integer winding n_i hbar. Reading: n_i = linking
  number of the electron's Hopf word = 1 (generation 1). This is the braid-native input; nothing else is quantised.
- Energy function (Chen et al. 2005, physics/0508177, eq. for E):
  E = sum_i n_i^2/(2 rho_i^2) - sum_i (1/r_iA + 1/r_iB) + 1/r_12 + 1/R, nuclei at z = +-R/2.
- Configurations (Chen's extrema): rho1 = rho2 = rho; (A) z1 = z2 = z, phi = pi; (B) z1 = -z2 = z, phi = pi;
  (C) z1 = -z2 = z, phi = 0. At each R take the lowest stationary energy over all three (ground-state rule, fixed now).
- Dissociation limit: the lowest curve's own E(R -> infinity) (expected -1 E_h, two Bohr atoms).
No interpolation between axis and nuclear quantisation (Chen's interpolated model has a switching rule: not used).

Derived curve quantities: r_e, D_e (curve's own), k = E''(r_e), Delta = k r_e^2/(2 D_e), Dunham c3, c4 from E''', E''''.
Primary reading (Selected, fixed now): curve's own D_e (fully winding-native). Secondary reading (reported, not
adopted): QOU depth D = 4.50243 eV (Conditional) with the curve's k and r_e, as in R14/R15.
Shape: Morse family from the braid (R15): omega_e x_e/B_e = Delta. Also report the direct Dunham read-off
(15 c3^2/2 - 3 c4)(r_e/l)^2 as information.
Mass input for x: mu = m_p/2, m_p/m_e = 1836.15267343 (same input as R12/R15).

Observables, pass < 10 % (same band as R15):
 (i) r_e/a0 (obs 1.4011), (ii) D_e/E_h (obs 0.1745), (iii) omega_e x_e/B_e H2 (obs 1.994), (iv) x H2 (obs 0.02757),
 (v) x D2 (obs 0.01984), information: omega_e in cm^-1 (obs 4401), Dunham read-off, depth n = 1/x - 2.
Disclosure: I know the textbook Bohr H2 result (r_e about 1.10 a0, binding about 0.10 E_h, Bohr 1913 / Svidzinsky
2005) and therefore expect (i) and (ii) to fail. I have not computed k, Delta or x for this curve before this file.
The route is not chosen by its miss: it is the only Schrodinger-free curve on QOU's units I know that uses an
integer (winding) quantisation.
