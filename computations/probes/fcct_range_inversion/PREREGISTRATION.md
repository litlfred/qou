# Preregistration: is the strand-pair fold's +0.83 % match to q0² explained? (bean `qou-fcct`)

**Date:** 2026-12-13. Committed before the probe exists. Not blind to PR #11829 (k = 2 gives c(3) = 1.2423, +0.83 % vs q0² = 1.2321).

## Literature first
Sources as in `../surface_width_from_strands/PREREGISTRATION.md` (Krappe–Nix–Sierk 1979, Möller et al. 1995, Helm 1956). None ties a Yukawa range to a q-dependent number; FRDM's a_den = 0.70 fm is itself a fit.

## Question
(I) Is the range a* (units of λ̄_π) that makes the folded c_eff(3) equal q0² exactly a closed form in the corpus constants? Or (II) is the +0.83 % at a = 1/2 chance?

## Construction (no fitting)
Reuse `selfenergy_ball_yukawa` and the setup of `surface_width_from_strands`. Solve c_eff(3; a) = q0² for a* by bisection (c_eff is monotone in a). Compare a* with this menu, fixed now and never extended after the run:
m1 = 1/2; m2 = 1/(1+q0); m3 = 1/(2 q0); m4 = 1/(1+q0²); m5 = q0/(1+q0²).
A hit is |a*/m − 1| < 0.3 %.

## Null
a* uniform on [0.40, 0.55]; expected number of menu hits = Σ over menu of P(|a*/m−1|<0.3%) (computed in the probe, by exact interval length). Reading (I) needs ≥ 1 hit AND hit probability under null < 10 %.

## Predictions
* R0: a* exists in (0.3, 1) and is within 2 % of 1/2.
* R1: no menu hit beats chance (expect (II)).
* R2: sensitivity: the shift of a* from the k = 2 value at A = 3 is the whole story, i.e. c_eff(A; a*) for the 8 mirror pairs has median error ≤ the k = 2 median (3.09 %) — checked for information only.

A positive (I) result would be Conditional only; no measured value enters a Lean statement. Failure is a scope-(a) negative on the menu only.
