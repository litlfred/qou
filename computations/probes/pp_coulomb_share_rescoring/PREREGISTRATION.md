# Preregistration: rescoring mirror splittings against the pp-Coulomb share (GFMC, Pieper–Wiringa nucl-th/0103005 Table 5)

Written before the run. Comparison data only; no proof or production column reads it. Scope (a).

Target replacement: T_pp = ame_split * s, s = v_C1(pp) / Total from GFMC Table 5 (A=3: 649/757; A=7, T=1/2: 1447/1588). Model value M = ame_split * (1 + err_D2_a_half) from coulomb_lattice_strand_sum witness. New error = M / T_pp - 1.
Predictions fixed now:
- A1: A=3 error moves from -22.2% to within +-5%.
- A2: A=7 error moves by less than 5 points.
Failure of A1 means the 3H/3He outlier is not mainly the non-Coulomb share.

## Result (appended after the run)
A1 FAILED: 3H/3He error -22.2% -> -9.2% (share 0.857). Improvement of 13 points but outside +-5%. A2 FAILED: 7Li/7Be -2.4% -> +7.1% (moves 9.5 points, and changes sign). So the Coulomb-only versus total-splitting mismatch explains most of the A=3 outlier but not all, and it worsens A=7. Caveat: the model's Yukawa smearing a = lambda_pi/2 is not the AV18 form factor, so the comparison is approximate. Scope (a).
