# Replacing the model's isospin cusp by a T(T+1) Casimir: beta before and after

Scope (a) diagnostic. Nothing wired, no Conditional row (none proposed, so no Lean class needed). Preregistration
(committed before the first run): `computations/probes/su4_casimir_cusp_replacement/PREREGISTRATION.md`.
Probe and witness in the same directory; exact Fractions, no float64, no fitting in rules R0 to R3. Bean qou-o16c; follows
`2026-12-05-asymmetry-term-on-the-contact-budget-base.md`.

## Literature first
Wigner 1937 supermultiplet (symmetry energy as an SU(4) Casimir, equal weight on T^2 and |T|), Franzini-Radicati 1963,
Satula et al. 1997, Danielewicz-Lee 2009. Corpus: PR 13716 / qou-w1dk (pair-sum as 1, S(S+1), T(T+1), SU(4) Casimir), PRs 12085 and 12087 (scale g not derived).

## Method
Per mass number A, exact least squares of the model strong part S = B_pred + E_C - B_shell on [1, |Tz|, Tz^2] gives the model's own
isospin part I = m1|Tz| + m2 Tz^2 (403 chains with >= 4 members). Replace I by k T(T+1), T = |Tz|, with k taken only from the model:
R1 k = m1, R2 k = m2, R3 k = projection of I on T(T+1) (primary), R0 k = 0. ORACLE projects the AME strong part instead (a fit; comparison only).
Same 1009 transitions as PR 12144. Measured this session on current main (mass table includes the Richardson shell term, 9aa0b9948).

## Result (mean and median of |error| / Q_exp, Qn as in PR 12144)
| column | mean | median | mean dDB (MeV) | mean dDB^2 (MeV^2) |
|---|---|---|---|---|
| baseline (current main) | 3.815 | 1.221 | -5.825 | 52.76 |
| R0 remove isospin part | 9.861 | 2.819 | -13.334 | 198.08 |
| R1 k = cusp m1 | 137.372 | 24.525 | +120.979 | 22051 |
| R2 k = curvature m2 | 7.609 | 2.310 | -10.981 | 139.69 |
| **R3 projection (primary)** | **3.618** | **1.134** | -5.189 | 41.84 |
| ORACLE (AME, a fit) | 4.948 | 0.756 | -3.397 | 36.08 |

By A band (mean), baseline then R3: 1-19: 1.049 to 0.945; 20-59: 1.199 to 1.229; 60-149: 2.170 to 2.347; 150-399: 8.443 to 7.482 (heavy band gains, middle bands lose slightly; read from the witness).
Model chains straddling Tz = 0 (A >= 16, 220 chains): median cusp m1 = -5.33, median curvature m2 = -0.096, median R3 k = -0.335 per T(T+1).

## Predictions against outcome
1. "Baseline reproduces 129.5 %": FAILED as written. 129.5 % is the median of the PR 12144 witness (mean 404.96 %). The current main table, after the
   shell Richardson change, gives mean 381.5 % and median 122.1 %. All comparisons above use the current-main baseline.
2. R1 worsens, R2 and R3 move the mean by under 25 %: held for R1 (35x worse). R2 is also worse (2x), R3 moves the mean by -5.2 % and the median by -7.1 %.
3. Not evidence by construction: held.
4. Beta error stays above 90 % for every non-oracle rule: held (R3 median 113 %, mean 362 %).
5. Oracle lowers it materially more than R3: MIXED. The oracle gets a lower median (75.6 %) but a worse mean (494.8 %) because it over-corrects the heavy band (13.7 against 7.5).

## What it says
* Removing the isospin part (R0) or keeping either of its two pieces (R1, R2) makes beta much worse. The Casimir shape with the model's own best-projected scale
  (R3) is the only variant that improves on baseline, by 5 to 7 percent. That supports "the cusp should be replaced by T(T+1)" as a shape claim, but the gain is small.
* The dominant beta error is not this shape: it is still 113 % median. The asymmetry shape was not the bottleneck at the beta level, consistent with
  the 2026-12-06 heavy A-shape audit (the A-shape loss is in cells and Coulomb).
* The scale k is not derived. R3's k is a property of the model's own cusp-dominated chains, so it is not an independent derivation of a Casimir coefficient;
  the oracle k (AME) is a different number and does not improve the mean. Neither is adoptable.
* Zero-fit status: R0 to R3 use no measurement; the chain fit is on the model itself. Caveat: R3 depends on the choice of an unweighted projection over the chain's Z range.

## Options (judgement: A)
A. Record as scope (a) negative-to-weak and leave the cusp as is (default). Costs nothing; commits to nothing.
B. Derive k from the two-coupling class (PRs 12085, 12087) and then state a Lean class `kappa T(T+1)` before any Conditional row. Costs a derivation thread; risk: scale g is still an open U-1 premise.
C. Test R3 on the binding table (not only beta). Cheap, same probe; would show whether the improvement is in binding or only in beta differences.

## Option C result: the same replacement on the binding table (preregistered as Amendment 1)
3487 AME nuclei, A >= 16, chains fitted. Relative binding error |B - B_AME|/B_AME:

| column | mean | median | median, odd A | mean sq error (MeV^2) |
|---|---|---|---|---|
| baseline | 0.04893 | 0.04331 | 0.04308 | 2285.3 |
| R0 | 0.06106 | 0.05451 | 0.05481 | 8829.4 |
| R1 | 0.92079 | 0.71761 | 0.71840 | 3666097.9 |
| R2 | 0.05081 | 0.04510 | 0.04493 | 5292.2 |
| **R3** | **0.03593** | **0.03004** | **0.02965** | **1496.0** |
| ORACLE (AME, fit) | 0.05573 | 0.04955 | 0.04927 | 5231.2 |

Median by band, baseline then R3: A 16-59: 9.86 % to 8.39 %; 60-149: 6.18 % to 4.03 %; 150-399: 2.77 % to 1.52 %.
Prediction (R3 moves the median binding error by under 10 %): FAILED. R3 lowers it by 31 % (4.33 % to 3.00 %) and the mean square error by 35 %.
So the Casimir replacement acts on the binding level (the model's cusp over-penalises asymmetric nuclei), and only a small part of that
reaches the beta differences (5 to 7 %). Zero-fit status unchanged: k comes from the model's own chains. The oracle is worse than R3, so a
data-fitted k is not better than the model's own projection; this is the strongest argument that the shape, not a fitted scale, carries the gain.

## Option B status: not derivable from the corpus today
The two-coupling class (PRs 12085, 12087) fixes only ratios (mu/kappa = -0.786); its scale g is the open U-1 energy-unit premise with no corpus object
(bean qou-frso). A Lean class `E_iso = k T(T+1)` with k a hypothesis would assume the quantity R3 reads off the model, so it adds no derivation and
would be a conditional-class carrier for a value nobody derived. Not written. What would unblock B: a derivation of g (U-1), or of the chain-projection
coefficient from the cell counting of 2026-12-06-mixed-cell-counting-heavy-asymmetry. Recommendation (judgement): keep this as the record, open B only
when g has a corpus object.

## Alpha-decay Q (preregistered Amendment 2)
1477 AME alpha transitions, A >= 20, Q_alpha(AME) > 1 MeV. The production table has no A = 4 row, so 4He enters both sides with its AME binding;
the error is that of B(A-4,Z-2) - B(A,Z) only. Relative error |Q_model - Q_AME|/Q_AME:

| column | mean | median | mean sq (MeV^2) | median A 20-149 | median A 150-399 |
|---|---|---|---|---|---|
| baseline | 1.578 | 1.020 | 59.43 | 2.292 | 0.905 |
| R0 | 2.154 | 1.456 | 124.12 | 2.203 | 1.358 |
| R1 | 27.484 | 13.905 | 42740.6 | 3.639 | 17.602 |
| R2 | 2.343 | 1.560 | 161.65 | 2.164 | 1.501 |
| **R3** | **1.868** | **1.252** | **91.87** | 2.045 | 1.168 |
| ORACLE | 3.544 | 2.394 | 1042.6 | 2.148 | 2.488 |

Prediction (R3 moves the median under 10 %): FAILED. R3 makes alpha Q worse overall (median 102 % to 125 %, mean square 59 to 92 MeV^2), better only in the
A 20-149 band (229 % to 205 %). The baseline alpha Q is already about 100 % wrong, so alpha Q is dominated by shell, pairing and cluster structure, not the isospin shape.

## Summary across observables (R3 against current-main baseline, zero fit)
| observable | median error before | after |
|---|---|---|
| binding (3487) | 4.33 % | 3.00 % (better) |
| beta Q (1009) | 122.1 % | 113.4 % (better) |
| alpha Q (1477) | 102.0 % | 125.2 % (worse) |
So R3 is not a uniform improvement; the Casimir shape helps the quantities that depend on the asymmetry level (binding, beta) and hurts alpha Q, which does not.
ACCURACY.md still quotes the PR 12144 witness median 129.5 % (lines 782, 800, 1001); the current-main figure is 122.1 %. Refreshing that row belongs to the ACCURACY thread; not edited here.

## Amendment 3: pairing, shell term, and the middle beta bands
**Pairing.** The production table has no pairing column (B_pred = strong - E_C + shell), so "R3 plus the production pairing" cannot be run; a zero-fit
pairing term would have to be derived, and none is. Not attempted, not fitted.

**Shell off** (median error; shell on is the production column):
| column | binding | beta Q | beta mean | alpha Q |
|---|---|---|---|---|
| baseline, shell on | 4.331 % | 122.08 % | 381.5 % | 102.04 % |
| baseline, shell off | 4.158 % | 127.19 % | 392.5 % | 101.25 % |
| R3, shell on | 3.004 % | 113.43 % | 361.8 % | 125.15 % |
| R3, shell off | 2.918 % | 117.33 % | 367.7 % | 129.11 % |
Predictions: shell off worsens beta (held, by about 5 points) and barely moves alpha Q (held); shell off worsens binding (FAILED: the folded-Yukawa shell term
slightly raises the median binding error, 4.16 % off to 4.33 % on; it helps beta only). R3 beats baseline with the shell on or off on binding and beta (held).

**R3 against baseline by parent parity and band, beta median |error|/Q** (baseline then R3):
| class | A < 60 | A 60-149 | A >= 150 |
|---|---|---|---|
| even-even parent | 0.810 to 0.711 | 1.142 to 0.920 | 3.419 to 2.985 |
| odd-odd parent | 0.760 to 0.774 | 1.086 to 1.089 | 2.493 to 2.208 |
| odd-A parent | 0.723 to 0.711 | 1.107 to 1.046 | 3.074 to 2.620 |
Prediction (loss sits in even-A parents, odd-A gain): FAILED. Medians improve in every class except odd-odd parents, which are flat (0.760 to 0.774, 1.086 to 1.089).
The middle-band loss in the MEAN (20-59: 1.199 to 1.229, 60-149: 2.170 to 2.347) is therefore a tail effect (a few transitions get worse), not a shift of the typical transition;
the medians improve. Isolating which transitions drive it is the next measurement; nothing is fitted to remove them.

## Amendment 4: full-twist form, q-deformed curvature, and the |N-Z|/A sign pattern
**Derivation (exact).** For the two-row isospin shape (A/2+T, A/2-T) the content sum is c = A^2/4 - A + T(T+1). The full-twist eigenvalue q^(2c) of
`UqSU4CasimirOfFullTwist` is therefore q^(2T(T+1)) times a factor depending on A only: its logarithm is linear in T(T+1), i.e. **the full-twist Casimir has exactly the R3 shape**,
and q enters only as the overall coefficient 2 ln q. A q-dependent curvature in T cannot come from the full twist. The candidate with one is the U_q(su2) Casimir [T]_q [T+1]_q (R5; q = q0 proton pin, 60 dps, scale k5 projected from the model's own chain, no data).

**Signed median Q error (MeV, model minus AME) by x = |N-Z|/A** (baseline reproduces the beta-driver probe: +0.26 / -3.2 / -7.2 / -13.3):
| column | x < 0.1 (15) | 0.1-0.2 (328) | 0.2-0.3 (619) | >= 0.3 (47) | binding median | beta median / mean | alpha Q median, A 157-198 |
|---|---|---|---|---|---|---|---|
| baseline | +0.259 | -3.235 | -7.207 | -13.344 | 4.331 % | 122.1 % / 381.5 % | 143.8 % |
| R3 (T(T+1), the full-twist shape) | -3.058 | -3.906 | -5.919 | -10.497 | 3.004 % | 113.4 % / 361.8 % | 203.5 % |
| R5 (q-Casimir [T][T+1]) | -3.488 | -7.730 | -11.749 | -10.056 | 4.850 % | 210.2 % / 841.7 % | 219.6 % |

Predictions: (1) R5 brings the x >= 0.3 band closer to zero than R3 by 30 %: FAILED (-10.06 against -10.50, 4 %). (2) R5 binding within 10 % of R3: FAILED (4.85 % against 3.00 %).
(3) R5 does not repair alpha Q at A 157-198: held (and R3 does not either; both are worse than baseline there).

Reading: R3 flattens the sign pattern's growth (spread between the x 0.1-0.2 and >= 0.3 bands falls from 10.1 MeV to 6.6 MeV) but over-penalises the near-symmetric bands (x < 0.1 moves from +0.26 to -3.06),
so a slope-shape change alone cannot remove an underestimate that grows with x; a convex q-curvature makes the middle bands much worse. Neither shape reproduces a sign-flipping repair; the remaining
x-dependent shortfall is not the isospin Casimir shape. Scope (a); nothing wired; no Lean class added (the full-twist class already exists and yields the R3 shape).

## Amendment 5: the corpus surface-symmetry form (R7-R9), scope (a), nothing wired
Literature context (not input): Myers-Swiatecki / Danielewicz screen the volume symmetry coefficient, a_A = a_V/(1 + (a_S/a_V) A^(-1/3)). Corpus: production writes
a_kin^FCC/(1 + kappa A^(-1/3)) [D^2 + D(D+4)]/A with D^2 + D(D+4) = 8 T(T+1), so it already is a T(T+1) Casimir with a corpus scale (a_kin derived, kappa = 9/(4 q0) and the D(D+4) half Readings).
Replacing the model's own isospin part by it (R7), zero fit, same construction as R3 (probe rerun, preregistration Amendment 5, all four predictions held):

| rule | signed median Q error by x: <0.1 / 0.1-0.2 / 0.2-0.3 / >=0.3 (MeV) | binding median | beta median / mean | alpha-Q median (A 157-198) |
|---|---|---|---|---|
| baseline | +0.26 / -3.24 / -7.21 / -13.34 | 4.33% | 122.1% / 381.5% | 102.0% (143.8%) |
| R3 | -3.06 / -3.91 / -5.92 / -10.50 | 3.00% | 113.4% / 361.8% | 125.2% (203.5%) |
| **R7 (D^2 + D(D+4), screened)** | **-0.22 / +0.19 / -0.22 / +0.67** | 5.08% | **43.3% / 194.0%** | 154.2% (231.1%) |
| R8 (D^2 only, screened) | -3.68 / -5.45 / -8.03 / -10.39 | 3.07% | 143.9% / 485.1% | 148.0% (222.0%) |
| R9 (R7 without screening) | +2.20 / +4.96 / +6.01 / +15.99 | 7.75% | 129.6% / 552.0% | 161.7% (240.6%) |

Reading. (i) The corpus form removes the beta bias in |N-Z|/A entirely (signed medians within 0.7 MeV in every band, including x >= 0.3 where baseline is -13.3), and cuts the beta median from 122% to 43%.
(ii) Both halves and the screening are needed: derived D^2 half alone (R8) and the unscreened form (R9) are each worse than R7 on beta; R9 overshoots by +16 MeV at x >= 0.3, so the screening 1/(1+kappa A^(-1/3)) is doing real work, as in the literature form.
(iii) R7's k_A has the sign of R3's projected k in 98.0% of chains with median ratio 1.64 (R7 -0.330, R3 -0.193 MeV per T(T+1)): the Reading is the right size and sign.
(iv) Cost: parent binding median 4.33% -> 5.08% (R3 gets 3.00%), and alpha Q worsens further. So the form fixes the beta/isospin direction and not the absolute binding level; the two are different objects (binding includes the volume/Coulomb budget it was never tuned against).
(v) Status unchanged: kappa and the D(D+4) half are Readings, so this is a comparison, not a derivation of the surface term. Whether the Readings hold is owner/Lean-class business (beta thread owns the symmetry-model card).

## Amendment 6: replacement versus additive, and the 2x2 (screening x D(D+4) half), scope (a)
Replacement (R7: b - I + k P, the model's own isospin part I removed) versus additive (R7A: b + k P, I kept). Same corpus k; the difference is whether I is removed.

| cell | screening | D(D+4) half | signed median Q by x band (MeV) | beta median / mean | binding median | alpha Q median (A 157-198) |
|---|---|---|---|---|---|---|
| baseline | | | +0.26 / -3.24 / -7.21 / -13.34 | 122.1% / 381.5% | 4.33% | 102.0% (143.8%) |
| R7 | on | on | -0.22 / +0.19 / -0.22 / +0.67 | 43.3% / 194.0% | 5.08% | 154.2% (231.1%) |
| R8 | on | off | -3.68 / -5.45 / -8.03 / -10.39 | 143.9% / 485.1% | 3.07% | 148.0% (222.0%) |
| R9 | off | on | +2.20 / +4.96 / +6.01 / +15.99 | 129.6% / 552.0% | 7.75% | 161.7% (240.6%) |
| R10 | off | off | -2.59 / -3.41 / -5.09 / -4.06 | 101.0% / 335.7% | 3.18% | 148.5% (223.7%) |
| R7A additive | on | on | +4.73 / +7.01 / +7.87 / +7.58 | 175.4% / 792.1% | 11.84% | 106.6% (158.6%) |

Predictions: (1) screening the larger lever: FAILED (beta-median shifts: screening 0.86, D(D+4) half 1.01, near equal); (2) R10 worse than R8 at x >= 0.3: FAILED (R10 -4.06 vs R8 -10.39); (3) additive worse than replacement: HELD.
Reading. Neither factor alone carries the gain; it is the amplitude. Net amplitude per T(T+1) at A~100 runs R8 (screened, D^2) smallest, then R10, R7, R9 largest, and the beta bias flips sign between R10 and R7/R9: the signed error is monotone in total amplitude, and R7 sits at the zero crossing. So the gain is the product of screening and the D(D+4) amplitude landing on the right size, not either one. R7 is a zero-fit hit of the cancellation, not evidence for either Reading separately.
Reconciliation with PR 13772 (shape test, beta thread): its fitted A16 amplitude is 2.5x below corpus because it ADDS to the model, which keeps its own isospin term I (R7A shows the additive form overshoots by +7.6 MeV, i.e. double counting). Replacement removes I (R7), so the same corpus amplitude is the right size. Its quadratic-in-D correlation (D^2/A 0.61, A16 0.59) is consistent: on the residual after the model's own I, D^2-like structure is what remains; the replacement/additive choice, not the amplitude, explains the 2.5x gap.

## Disclosure and scope (review of Amendments 5-6 by the pairing thread)
- **a_kin source.** The probe now reads a_kin^FCC from the corpus witness `tf-cg-half-twist-k2-ladder-unification.witness.json` (`a_kin_k1_fcc_mN_MeV`, 50 digits) instead of a typed 11.6732; every table above is unchanged to the printed digits.
- **Selection risk, stated plainly.** kappa = 9/(4 q0) is a Reading. The screened form was proposed after Amendment 4 showed the unscreened R3/R5 shapes do not repair the beta bias; it is ONE candidate, not swept, but it was chosen after seeing that failure. The 2x2 shows the result is an amplitude coincidence (R7 lands at the zero crossing), so it is not evidence for kappa or for the D(D+4) half separately.
- **What it does and does not fix.** The 43% is a MEDIAN (mean still 194%). Alpha Q worsens (median 102% -> 154%) and parent binding worsens (4.33% -> 5.08%). The result fixes the |N-Z|/A direction of the beta error only, not absolute binding or alpha Q.

## a_kin: 11.6732 versus 13.1426 (sensitivity, same probe, only the constant changed)
Two corpus constants share the name. 11.6732 MeV is a_kin^K1 (FCC, at m_N; Lean PauliKineticSymmetryShape.lean and HalfTwistDihedralFramingAndPionSphereLadder: "8.0224 vs 11.6732 vs 13.1324 MeV at m_N"); it is what the 2026-12-11 owner card calls the production isovector prefactor and what R7-R10 use. 13.1426 MeV = (1/6)(3 pi^2/4)^(2/3) m_pi^2/m_p is the conditional a_grid = lambdabar_pi Weyl arm (FccPauliKineticSymReal; ACCURACY.md "13.14"), a different arm. Same probe with a_kin = 13.1426:

| rule | signed median Q by x band (MeV) | beta median / mean | binding median | alpha Q median |
|---|---|---|---|---|
| R7 @ 11.6732 | -0.22 / +0.19 / -0.22 / +0.67 | 43.3% / 194.0% | 5.08% | 154.2% |
| R7 @ 13.1426 | +0.35 / +1.44 / +1.76 / +3.20 | 49.5% / 286.4% | 6.02% | 156.5% |
| R8 @ 13.1426 | -3.46 / -4.87 / -7.11 / -9.22 | 129.6% / 433.2% | 2.92% | 147.3% |
| R10 @ 13.1426 | -2.23 / -2.52 / -3.83 / -2.55 | 82.3% / 276.6% | 3.39% | 150.2% |

The 12.6% constant change moves R7 by 6 beta-median points and ~2.5 MeV at x >= 0.3: the qualitative result (screened full form removes the beta bias, binding worsens) holds, and 11.6732 sits closer to the zero crossing. Which constant is the production-arm value for ACCURACY row A16 is the beta thread's call; R7's numbers should be quoted with the constant named.
