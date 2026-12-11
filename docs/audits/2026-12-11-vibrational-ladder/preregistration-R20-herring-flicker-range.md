# Preregistration R20: Morse range a = 1/a0 from the Herring-Flicker exchange law, QOU depth (no Wang curve)
Carl tap 20:50Z "Herring-Flicker range a = 1/a0". Written before any R20 number is computed.

Reading (Selected, standard QM input): the H2 exchange splitting E_u - E_g ~ 1.6366 R^(5/2) e^(-2R) (atomic units;
Herring-Flicker 1964, confirmed by pachucki2010, library PR 13633) decays as e^(-2R/a0). The Morse repulsive term
D e^(-2a(R - r_e)) decays as e^(-2aR). Matching exponents: a = 1/a0 (the power prefactor R^(5/2) is not matched).
Depth: QOU D(H-H) = 4.50243 eV (Conditional). Braid fixes the Morse family (R15). No curvature or length from Wang.
Morse levels (exact): E(v) = omega (v+1/2) - omega x (v+1/2)^2, omega = a sqrt(2D/mu), omega x = a^2/(2 mu) (hbar = 1).
Note: omega x = 1/(2 mu) E_h does not depend on D at all; omega depends on D.
Targets from the Komasa 2011 levels (ladder.py, v = 0..6; comparison only):
 (i) omega x = -Delta2(0)/2 = -(E2 - 2E1 + E0)/2, H2 and D2;
 (ii) nu1 = E1 - E0 = omega - 2 omega x, H2 and D2;
 (iii) VQD flatness (R19 rule): spread of delta(v), v = 0..6, < 0.10, H2 and D2.
Pass < 10 % for (i), (ii). Information: x = omega x/omega, depth n = 1/x - 2; omega_e x_e/B_e is NOT available
(needs r_e, which this reading does not give).
Disclosure: in Addendum C I already used a = 1/a0 for OH (omega +20 %). While choosing targets I worked out in my head
that 1/(2 mu) for H2 is about 119.5 cm^-1, close to the textbook omega_e x_e of about 121; so (i) is contaminated.
(ii) and (iii) have not been computed.
