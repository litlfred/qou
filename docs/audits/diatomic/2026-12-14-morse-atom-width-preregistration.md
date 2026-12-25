# Preregistration: per-atom Morse width combined geometrically, held-out molecules (scope a)

Bean qou-zf3f. Follows 2026-12-14-morse-range-period-findings.md (PR 14376), where this rule was seen AFTER scoring as a lead. Owner card tap 2026-12-14 20:25Z, verbatim option: "Write the plan, need new data". Written and committed BEFORE the w_e x_e values below are read from the PDFs. Nothing wired; Conditional at most.

## Rule (frozen, one rule, no free constant)
Each atom X carries a width g_X = q^{-(p_X - 1)/2}, p_X its period. The bond width is the geometric mean, a = sqrt(g_A g_B)/a0, a0 = lambda_C/alpha. Equivalently g = q^{-(pbar - 1)/2} with pbar the arithmetic mean period. Prediction: w_e x_e = hbar^2 a^2/(2 mu h c). Inputs: reduced mass and periods; r_e not used.

Why q^{-1/2}: one QOU number per period step, chosen from the observed in-sample ratio 0.954 to 0.958 per period (Cl2, Br2, I2); q^{-1/2} = 0.9492 was the nearest simple q-power I tried mentally. That choice is trend-informed: the in-sample molecules are not evidence.

## Scope (frozen)
Atoms H and period 3 to 5. First-row p-block atoms (C, N, O, F) are OUT of scope: they sit 23 to 33% above a0 in the previous test, which no monotone per-atom rule can reach. Alkali atoms are a scope check: predicted to fail (as the r_e rule did).

## Held-out targets
w_e x_e has not yet been read for these; the committed NIST Huber-Herzberg PDFs in computations/data/nist-webbook-*/ hold it (the earlier transcription took only omega_e, r_e, B_e):
- in scope: HBr (pbar 2.5), HI (3), ICl (4);
- scope check: Li2 (2), Na2 (3).
Pass |error| <= 15%; also report 30%. In-sample (12 old molecules) is reported for reference only.

## Contamination
I vaguely recall textbook w_e x_e for HBr (about 45 cm-1), HI (about 40), ICl (about 1.5), Li2 (about 2.6), Na2 (about 0.7). I have not computed predictions against them.

## Predictions
P1: HBr, HI and ICl each pass at 15%.
P2: Li2 and Na2 fail by more than 40%, predicted width too large (w_e x_e too high).
P3: in-sample, Cl2, Br2, I2, HCl and the H family pass at 15%; the five first-row molecules fail (out of scope).
