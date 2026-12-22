# Preregistration C: Morse bond potential with the QOU bond energy (written 2026-12-11 ~19:20Z, before the script)

Ask (Carl "how improve?", coordinator note): derive E(r) so the depth D sets the anharmonic correction and the depth n.
Disclosure: while reading the corpus I made rough mental estimates of the M1 omega for H2 and OH. No script had been run.

## What the corpus gives (checked)
- D(H-H) = E_cov,0 = 2 E_Ry/([3]_q0 + 3) = 4.50243 eV; D(O-H) = E_OH = 4.74119 eV (kutzelnigg-...-comparison, Conditional, zero-fit).
- Bohr radius a0 (bohr-radius-categorical, Conditional). E_h = 2 E_Ry.
- No E(r) curve, no equilibrium bond length, no force constant. So curvature is NOT derived; a range must be chosen.
## Routes (both reported; none chosen by miss)
- M1 Morse, depth D from QOU, range a = 1/a0 (Selected: two-centre 1s overlap/exchange decays as e^(-r/a0)).
- M2 Morse, depth D from QOU, range a = 2/a0 (Selected: 1s density decay e^(-2r/a0)).
Morse in atomic units: omega = a sqrt(2D/mu); x = omega/(4D); depth n of the twist ladder from x = 1/(n+2).
Masses: atomic masses in the script (QOU m_p/m_e changes nothing at these tolerances).
## Observables and pass tests
- C1 omega_e(H2)/E_h and omega_e(OH)/E_h (absolute harmonic scale): pass if miss < 5 %.
- C2 x = omega_e x_e/omega_e for H2 and OH: pass if miss < 10 %.
- C3 H2 D2(0)/(E1-E0) (Komasa levels): pass if miss < 10 %.
- C4 D2O/H2O nu3 fundamental ratio with the Morse correction applied to the stretch: harmonic B2 ratio x (1 - 2 x_D)/(1 - 2 x_H), x_D = x_H sqrt(mu_OH/mu_OD). Pass if |miss| < 0.5 % (harmonic-only miss was +1.29 %).
- C5 depth n for H2 and OH (information; n is not compared with anything).
Out of scope (blocked): Urey-Bradley second-neighbour springs need an equilibrium length r_e, which nothing derives.
