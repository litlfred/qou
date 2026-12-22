# Preregistration: R1 identification, R2 and R3 backups (2026-12-19)
Scope (a). Exact Fraction at the proton-pin q0. Conditional only; nothing wired. Written before the run.
Context: PR 15694 (Lean `slN_param_deck`: sl_N Markov parameter z with z*[N] = q^N) and PR 15731 (nucleon colour-k trace is
Habiro's Borromean formula) landed after the first probe; they narrow R1.
- B1 (R1 identification): the first probe's z_N equals the sl_N parameter q^N/[N] of PR 15694 for N = 2, 3, 4 ([n] = (q^n-q^-n)/(q-q^-1)).
  Hence R1's Lean class already exists for the mirror statement (`sl3_param_deck`); only the vanishing/positivity statement is new.
- B2 (R2, D kept, cap is the colour): the cap ratio 3/4 equals the singlet share of z_3 three-row mass for A=1..4. Predicted to fail
  (first probe already measured 1, 0.020, 0.0031, 0.00091).
- B3 (R3, second pairing tr_w = w*tr_{z2} + (1-w)*tr_{z3}): normalised for all w; positive for 0<=w<=1; singlet weight (1-w)*s_A > 0 for w<1;
  and w is a free parameter that nothing in the corpus fixes (a derivation would have to supply it; choosing it to match any
  measured value is a fit). Failure of normalisation or positivity refutes B3.
