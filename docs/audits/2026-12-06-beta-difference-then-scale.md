# Beta- Q: difference first, then scale (scope-(a) negative)

Issue #12526. Probe `computations/probes/beta_difference_scaling/` (preregistration beside it, written before the run). Frame: Q = Qn + B(A,Z+1) - B(A,Z), production column `B_pred_MeV`, AME2020 as comparison only, 1009 transitions.

## Literature
Standard practice (Garvey-Kelson, Audi-Wapstra systematics) already works with mass differences because the error of a difference is far smaller than of the absolute masses; the useful quantity is the isospin (asymmetry) slope of the difference. Nothing there supplies a derived scale.

## Result 1: order of operations is not the issue
A common scale f gives f*B1 - f*B0 = f*(B1-B0). Difference-then-scale and scale-then-difference are the same number.

## Result 2: the errors DO largely cancel, and that is not enough (T1, T2)
Relative error of parent and daughter binding is highly correlated (0.84, 0.93, 0.98, 0.99 for A 1-19, 20-59, 60-149, 150-399). The difference of relative errors is 5 to 7 times smaller than the errors themselves at A >= 20. Yet the Q error is 7.1, 7.8, 17.7 and 101.9 times the binding error, because Q is B/Q = 5, 41, 182, 783 times smaller than B. Cancelling the common part leaves the part that matters, and that part is amplified by B/Q.

## Result 3: no single scale exists (T3, T5)
Effective scale k = dB_model / dB_AME per band: median 0.36, 0.18, -0.16, -1.46, with interquartile range 0.8, 3.2, 7.3, 4.5 times the median. The model's dB has the wrong sign for 14%, 27%, 60% and 66% of transitions. An oracle band scale (fitted to data, diagnostic ceiling only) helps only A 1-19 (64% to 39%) and makes A 20-59 and 60-149 worse (79% to 142%, 110% to 302%). The shuffled-k decoy is as good as the real k at A >= 60.

## Result 4: where the error comes from (T6)
Regress dB on the asymmetry difference x = 4(N-Z-1)/A, per band. AME: slope 9.8, 16.4, 16.8, 12.9 MeV with R^2 0.52, 0.79, 0.54, 0.23. Model: slope 1.3, 3.2, 1.5, -11.0 MeV with R^2 0.03, 0.09, 0.01, 0.05. The model's difference has almost no isospin-slope structure. The AME/model slope ratio is 7.5, 5.2, 11.5 and -1.2, so the "factor" is 5 to 11 and changes by band, with a sign reversal for A >= 150. That is a missing term (the asymmetry energy, consistent with the earlier ablation: about 14 MeV missing coefficient), not a scaling error.

## Verdict
Scope (a): computing the difference first and applying a scale does not help. No per-difference scale can be a Conditional row because the factor is not stable across bands (T3 fails by the preregistered 10% spread rule). The way to reduce the exaggeration is a derived isospin-slope term for the binding difference, which already sits on the asymmetry thread (qou-h1e0). Nothing wired, no Lean class added, nothing deleted.

## Post-failure backups (comparison only)
- **Band-scaled difference:** diagnostic oracle only; helps A 1-19 alone.
- **SU(4)-Casimir column** (`B_3d_cas_MeV`): median Q error 69.5% vs 129.5% production, but slope 1.0, 1.7, 2.1, -3.9 MeV (R^2 0.01-0.03) against AME 9.8-16.8: its gain is constant and Coulomb, not isospin slope.
- **Direct local word difference, A<=20** (43 transitions, strong part): flipping one site, only cells incident to it survive; the local sum equals the difference of two absolute strong sums to 2.8e-69 MeV. Same number, so amplification is unchanged. Its isospin slope is 1.34 MeV (R^2 0.05) vs AME 10.95 (R^2 0.60). The slope is linear in the pair-minus-like bond weight, so a derived slope needs a larger pair/like contrast, not a scale on the difference.
- Not done: a Lean class and Conditional row for an SU(4) slope term (no derived slope exists to state).
