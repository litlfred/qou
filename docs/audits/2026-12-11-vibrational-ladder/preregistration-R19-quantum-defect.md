# Preregistration R19: vibrational quantum defect (VQD) test of the R15 braid Morse ladder
Carl tap 20:48Z "Quantum-defect test of R15". Method: Jelassi, Horchani, Zaouak 2025 (jelassi2025, library PR 13633):
invert the model's closed-form level formula at each measured level and check that the shift delta(v) is flat.
Written before any R19 number is computed.

Model (R15, unchanged): Morse ladder, omega from the Wang curvature (R12: omega_H2 = 4205.86 cm^-1, scaled by
mu^-1/2 for D2), depth D = QOU 4.50243 eV (Conditional), x = omega/(4D).
Closed form (Morse, exact): binding energy of level v measured to dissociation
  D0(v) = omega x (v_D - v)^2, v_D = 1/(2x) - 1/2.
Inversion: v + delta(v) = v_D - sqrt(D0_obs(v)/(omega x)), so delta(v) = v_D - v - sqrt(D0_obs(v)/(omega x)).
Data (comparison only): Komasa et al. 2011 D0(v, J=0), v = 0..6, H2 and D2, as typed in ladder.py (same values used
since Addendum A; not re-read from the PDF for this test).
Tests (pass rules fixed now):
 (V1) flatness: spread max-min of delta(v) over v = 0..6 < 0.10 (a tenth of a quantum), H2 and D2 each.
 (V2) offset (information, not a test): mean delta.
 Information: slope d delta/dv by least squares, and the same test for the sign-only Morse with Wang D_e.
Disclosure: I know R15's omega (Wang) misses by about 4.4 % and x by -4.8 %, so I expect delta to drift with v;
I have not computed delta(v). Not choosing among depths: QOU depth is the R15 input and stays primary.
