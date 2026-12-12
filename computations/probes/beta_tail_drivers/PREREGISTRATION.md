# Beta mean-error tail drivers (preregistered 2026-12-12)

Question: which transitions drive the gap between mean (381.5 %) and median (122.1 %) of |dQ|/Q_exp over the 1009 transitions on the B_pred_MeV column (current main).
Diagnostic only. Nothing fitted, nothing removed from any score, nothing wired. Cuts use only the measured Q_exp (a denominator), fixed before running.

Predictions (before running):
- P1: the top 5 % of transitions by relative error carry over 40 % of the sum of relative errors.
- P2: those transitions are dominated by small Q_exp (below 0.5 MeV), i.e. the tail is a denominator effect, not a larger binding-difference error: rms dDB in the tail is within 30 % of the rest.
- P3: the mean over the A 20-149 bands is lifted by the same small-Q transitions.
Reported: tail share, tail Q_exp distribution, rms dDB tail vs rest, the 15 worst transitions, mean/median by Q_exp bin (<0.1, 0.1-0.5, 0.5-2, 2-5, >5 MeV), mean with the Q_exp<0.5 bin excluded as a reported sensitivity, never a score.

## Result (run 2026-12-12)
P1 confirmed: top 50 (5 %) carry 54.7 % of the sum. P2 confirmed: 41 of 50 have Q_exp below 0.5 MeV (median 0.265 vs 4.55 MeV for the rest); rms dDB tail 5.49 vs 7.34 MeV rest, so the tail is a small-denominator effect, not larger binding error. P3 partly: mean A 20-59 1.20 -> 0.87, A 60-149 2.17 -> 1.38 with Q_exp<0.5 MeV excluded; the 15 transitions with Q_exp<0.1 MeV have mean 101. Heavy emitters (A 184-250) and ~100 Pd/Ru/Ag lead the worst-15. Sensitivity mean over Q_exp>=0.5 MeV (934 transitions): 177.7 %. Not a score, nothing removed or wired.

# Part 2 (preregistered 2026-12-12, before running): does the isospin slope alone explain the Q<0.1 MeV heavy emitters?
Tail set T = transitions with Q_exp < 0.1 MeV (15) plus A 100-107 with Q_exp < 0.5 MeV. Diagnostic regression only (comparison, never wired): dDB = c * d[(N-Z)^2/A] on the complement of T (leave-tail-out), then predict T.
- P4: the leave-tail-out asymmetry slope explains more than 50 % of the variance of dDB on T (R^2_out > 0.5).
- P5: the residual of T is not larger than the residual of the complement (rms ratio < 1.3), i.e. T are not special beyond the slope.
Falsified if R^2_out <= 0.5 or rms ratio >= 1.3. No coefficient is used in any prediction.

## Part 2 result (run 2026-12-12)
P4 FALSIFIED (scope a): leave-tail-out slope c = 7.71 MeV gives R^2_out = -0.47 on the 16 tail transitions; it over-predicts the mean dDB (-5.54 vs actual -3.25 MeV). P5 confirmed: residual rms 4.05 (tail) vs 3.60 (rest), ratio 1.13, so the tail is not special beyond the slope; the slope as a single linear term simply does not carry these nuclei (they sit at the heavy/near-closure ends where the cusp is weakest). Diagnostic only; the coefficient is not used anywhere.

## Part 3 (run 2026-12-12, after seeing parts 1-2; not preregistered as a prediction, reported as a read-through)
beta_tail_casimir_probe.py reads the per-transition dDB of PR 13722 (baseline and R3 Casimir) and reports the 16 tail rows: mean relative error 102.2 -> 99.9 (8 of 16 improve), Q<0.5 MeV subset 31.1 -> 30.1, all 1009 mean 4.05 -> 3.87 and median 1.29 -> 1.20 with the probe's own constant dQn = 0.349879 - 0.78233 (the 4.05 baseline mean differs from PR 13722's reported 3.81, so that dQn constant is not identical to theirs; treat the sizes as approximate). The Casimir term does not move the tail: the small-Q rows are limited by the denominator and by binding error that is not an isospin-slope effect.

# Part 4 (preregistered 2026-12-12, before running): pairing shape on the small-Q tail
Coordination: the pairing thread tests only the AME Delta3 odd-even filter and no beta rows; the shell thread was asked and has not yet replied, so shell is NOT tested here. Pairing form tested: B gains s*P*y/sqrt(A) for even-even, loses it for odd-odd, 0 for odd-A (s = +1 and no other value), P = 1.2785 MeV (corpus pair bonus) and y = y_(2) = [3]_q/[2]_q^2 at the proton-pinned q0. No parameter is fitted; the sign convention is the one in the model's own parity labels. The shift in dDB for Z -> Z+1 is s*P*y*(d(Z+1,N-1) - d(Z,N))/sqrt(A).
- P6: adding it lowers the rms of dDB on the 16 tail rows by at least 10 %.
- P7: it does not worsen the all-1009 median relative error by more than 2 %.
Falsified if rms lowers by less than 10 % or the median worsens by more than 2 %. Diagnostic only, never wired.

## Part 4 result (run 2026-12-12)
P6 FALSIFIED (scope a): the unfitted pairing shape (s = +1, P = 1.2785 MeV, y_(2) = 0.752702) changes the tail dDB rms by +0.09 % (4.658 -> 4.663 MeV). P7 confirmed: all-1009 median 1.22076 -> 1.21344 (-0.6 %). The pairing step is about 1 MeV at most and the tail errors are 3 to 8 MeV, so pairing cannot carry them; it helps the bulk marginally. Also: this run reproduces the committed baseline median 1.22076 exactly with dQn = model Q_n - 0.78233, so the 4.05 mean in part 3 came from the other thread's per-transition baseline column differing from this one, not from this constant. Shell not tested (shell thread has not replied).

# Part 5 (preregistered 2026-12-12, before running): the committed shell term on the tail rows
Coordination: the shell thread (PR 13734) tests a screened or finite-size proton Coulomb potential, not the committed shell term; I use the committed term B_shell_MeV as is and test only its ablation. The committed shell term enters B_pred additively. Shift in dDB when it is removed: -(S(Z+1) - S(Z)) with S = B_shell_MeV (0 where None).
- P8: on the 16 tail rows the median absolute shell step |S(Z+1) - S(Z)| is below 1 MeV, i.e. below a third of their dDB scale (3 to 8 MeV).
- P9: removing the shell changes the all-1009 median relative error by less than 3 %.
Falsified otherwise. Diagnostic only.

## Part 5 result (run 2026-12-12)
P8 confirmed: median |shell step| on the 16 tail rows is 0.447 MeV (max 2.03). P9 FALSIFIED the other way: removing the committed shell worsens the all-1009 median by 4.2 % (1.2208 -> 1.2719), so the shell term is doing real work in the bulk (it was predicted to be below 3 %). On the tail the shell lowers the dDB rms 4.911 -> 4.658 (5 %). The shell helps but its step (0.4 MeV median) is an order of magnitude below the 3 to 8 MeV tail errors, so shell alone cannot close those rows. Diagnostic only.

# Part 6 (preregistered 2026-12-12, before running): can a Coulomb shape change reach the tail binding error?
PR 13734 (dn2m stage 6'''') decomposes the proton l^2 strength D_F (0.031-0.039 proton against 0.025-0.028 neutron, A >= 120) into a Coulomb-shape part and a radius part; it reports levels and D_F, no binding energy. The corpus has no map from that D_F shift to a MeV binding shift, and inventing one would be a fit, so this part does NOT apply PR 13734's shape. It asks the bounding question instead: how large a fractional change of the corpus Coulomb step dE_C = E_C(Z+1) - E_C(Z) would be needed to remove the tail binding error, using only the committed E_C_corpus_MeV.
- P10: for every one of the 16 tail rows the required fractional change of dE_C to zero dDB exceeds 20 % (the proton D_F shape excess of PR 13734 is a few percent of D_F, 0.010 to 0.015 on 0.03 to 0.04, i.e. 30 % of a dimensionless strength, not of E_C; so a 20 % bar is generous to Coulomb).
- P11: sign: dDB is negative on the majority of tail rows (the model under-binds the daughter), so the required change would have to raise dE_C-weighted binding, i.e. reduce Coulomb repulsion in the daughter.
Falsified if any tail row needs less than 20 %, or dDB is positive on the majority. Diagnostic only.

## Part 6 result (run 2026-12-12)
P11 confirmed: 12 of 16 tail rows have dDB < 0 (daughter under-bound). P10 FALSIFIED as worded: two rows need under 20 % (Ni-63 -0.12 and Tm-171 -0.009, where dDB is already near zero and positive). For the 12 negative rows the required REDUCTION of the corpus Coulomb step dE_C (6.9 to 15.2 MeV) runs from 16 % to 55 % (median of all 16: 35 %): Pb-210 55 %, At-212 51 %, Pu-241 47 %, Cm-247/250 41-42 %, Ag-106 54 %. The four positive rows (Ni-63, Tm-171, Ra-228, Ac-227) need an INCREASE of 0.9 to 21 %. Reading: no single Coulomb scale change fixes both signs, and the 16 to 55 % reductions are an order of magnitude beyond what a few-percent shape correction of D_F can give. PR 13734's shape is not applied (no corpus map from its D_F shift to MeV; that would be a fit). Diagnostic only.

# Part 7 (preregistered 2026-12-12, before running): volume/surface split and the A-dependence of the residual
Literature first: in the liquid-drop form (Weizsacker 1935; Bethe and Bacher 1936) the volume term a_V A and surface term a_S A^(2/3) depend on A only, so for a beta transition at fixed A they cancel exactly in B(A,Z+1) - B(A,Z). Any volume/surface mis-split therefore cannot enter dDB unless its coefficients depend on Z or N-Z (a surface-symmetry term does, and that is the asymmetry term already tested). This is an invariant (scope b): an A-only error cancels in the Q difference. The numerical test below checks whether the residual nonetheless carries an A-dependence that a Z-dependent split would have to supply.
- P12: Spearman correlation of dDB with A over all 1009 rows has |rho| < 0.3, and over the 12 under-bound tail rows |rho| < 0.5 would NOT hold (the heavy rows are at large A by construction); reported only.
- P13: the sign of mean dDB by A band is negative in all four bands (A 1-19, 20-59, 60-149, 150-399), i.e. under-binding of the daughter is not a heavy-only effect.
Falsified otherwise. Diagnostic only.

## Part 7 result (run 2026-12-12)
P12 confirmed (Spearman(A, dDB) = 0.011 over 1009). P13 confirmed: mean dDB is negative in all four bands (-9.68, -6.29, -5.57, -5.49 MeV; 92 %, 83 %, 93 %, 86 % of rows negative). So the daughter under-binding is a near A-independent offset of about -5.5 to -9.7 MeV per Z step, present at every A, not a heavy-only or volume/surface effect (an A-only error cancels in the difference, scope b). Within the 12 under-bound tail rows Spearman(A, dDB) = -0.75, i.e. heavier is worse, but that sample is selected for heavy A. Diagnostic only.

# Part 8 (preregistered 2026-12-12, before running): origin of the constant per-Z-step offset
Literature first: the constant offset is the isospin-conversion energy that every mass formula carries explicitly. In the liquid-drop form the Coulomb energy step is E_C(Z+1) - E_C(Z) ~ 2 a_C Z / A^(1/3) and the isospin-symmetric nuclear binding changes through the asymmetry term (Weizsacker 1935; Bethe and Bacher 1936); the neutron-proton mass difference sits in Q_n. The model's exact frame is dDB = d(strong) - d(E_C) + d(shell) - d(B_AME), with strong = B_pred + E_C - B_shell, all read from the committed witness; the model is not changed, this is a decomposition.
Candidates (comparison columns only): (C1) the unlike-bond (p-n) share of the strong budget is charge-symmetric at fixed A, so d(strong) carries no Z-step isospin gain; (C2) the corpus Coulomb step d(E_C) is the wrong reference for the nuclear (charge-independent) part, which AME shows as d(B_AME) + d(E_C).
- P14: |mean d(strong)| < 1 MeV (the committed strong budget is charge-symmetric: C1).
- P15: the mean offset is carried by d(E_C) and d(B_AME) together: |mean[-d(E_C) - d(B_AME)]| is within 30 % of |mean dDB|, i.e. the corpus strong budget supplies none of the isospin gain that AME's charge-corrected binding step shows.
- P16: the AME charge-corrected nuclear step d(B_AME) + d(E_C) (an observed quantity, comparison only) is positive on average, i.e. nature gains binding by converting n to p inside the Coulomb-corrected nucleus, which C1's flat strong budget cannot show.
Falsified if any of the three fails. Diagnostic; the binding model is untouched and nothing is wired.

## Part 8 result (run 2026-12-12) and added comparison (declared after seeing it)
P14 FALSIFIED: the committed strong budget is NOT charge-symmetric: mean d(strong) = +7.727 MeV per Z step. P15 FALSIFIED as worded (ratio 2.37): the exact frame is mean dDB = d(strong) - d(E_C) + d(shell) - d(B_AME) = 7.727 - 9.053 + 0.242 - 4.741 = -5.825 MeV. P16 confirmed: AME charge-corrected step d(B_AME) + d(E_C) = +13.79 MeV, so against the corpus Coulomb reference the strong budget must gain 13.79 MeV per Z step and gains 7.73: a 6.07 MeV shortfall, which the shell (+0.24) does not cover. Added comparison column, declared after the result, so it is exploratory: the same arithmetic with the literature liquid-drop Coulomb step (a_C = 0.711 MeV, Z(Z-1)/A^(1/3), an empirical constant, comparison only, never wired) to see how much of the shortfall is the Coulomb reference (C2).
Result of the added comparison: literature liquid-drop Coulomb step is 12.97 MeV against the corpus 9.05, so with that reference the strong budget would need to gain 17.71 MeV per Z step, not 13.79: the shortfall grows (to 9.98 MeV), it does not shrink. C2 (a wrong Coulomb reference) therefore does not explain the offset; the corpus Coulomb step is, if anything, too small, and the offset sits in the strong budget's isospin gain.
