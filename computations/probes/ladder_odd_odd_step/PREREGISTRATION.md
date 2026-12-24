# Preregistration: does the Pauli ladder's odd-odd step d/2 match the odd-odd staggering of real nuclei?

Written before any statistic below is computed. Scope (a), mpmath only, nothing wired, nothing enters a proof; AME2020 is the comparison side only.
Follows PR 12659 (light-band probe): the light-band rise of arm LE is almost all ²H and ³H, where the ladder's odd-odd step d/2 = 4 eps_F/(3A) is +23.3 MeV and +11.7 MeV. That finding came from an unregistered decomposition, so this test checks the step out of that sample (A >= 4) before anything is changed.

## Literature first
Odd-even staggering of binding is measured by finite-difference formulas; the four-point and diagonal formulas remove the smooth part to second order (Bohr and Mottelson vol. I, 2-92; Jensen, Hansen, Jonson 1984; Satula, Dobaczewski, Nazarewicz 1998; Duguet et al. 2002). Odd-odd nuclides sit below the mean of their even-even diagonal neighbours by about the two pairing gaps minus the residual np interaction (Jensen et al. 1984; Friedman and Bertsch 2007). The empirical scale is about 12/sqrt(A) MeV per pairing gap (Bohr and Mottelson), a scaling quoted here as literature, not used as an input. The corpus ladder gives a step d/2 with d = 8 eps_F/(3A), i.e. ~1/A.

## Population and arms
All rows of `binding_error_budget/rows_cache.json` (2542 AME2020 nuclides, PR 12236 population). Arms E (uncapped edge share N3) and LE (E minus `ladder_shift`), exactly as `ladder_plus_edge_share`.

## Statistic (fixed now)
For each odd-odd nuclide (Z, N odd) whose four diagonal neighbours (Z +/- 1, N +/- 1) are all in the population:
  Delta(Z, N) = B(Z, N) - (1/4) [B(Z-1, N-1) + B(Z+1, N+1) + B(Z-1, N+1) + B(Z+1, N-1)].
Miss M(arm, set) = mean over the set of |Delta_arm - Delta_AME|. Sets: S1 = A <= 40, S2 = all, S3 = N = Z odd-odd (A >= 6 that qualify).
Scaling check: over S2, the least-squares slope s of log|Delta_AME - Delta_E| against log A (the staggering that E leaves for the ladder to supply), and the same slope for |Delta_LE - Delta_E| (= the ladder's own step, slope -1 by construction, reported as a check).

## Predictions (stated now)
- P1 M(LE, S1) < M(E, S1): the ladder step supplies real odd-odd staggering where d is large.
- P2 M(LE, S2) < M(E, S2).
- P3 the slope s lies in [-0.75, -0.25] (the staggering E leaves scales like A^(-1/2), not A^(-1)), so the ladder's 1/A step cannot match it at both ends.
- P4 for S3, the step d/2 over-penalises: mean (Delta_LE - Delta_AME) < 0.

## Verdict rule (fixed now)
- **Step supported** iff P1 and P2 hold.
- **Step right sign, wrong scaling** iff P1 holds, P3 holds and P2 fails, or P1 fails and P2 holds with P3 holding.
- **Step not supported** iff P1 and P2 both fail.
No other statistic is scored. Trial count: 4 predictions, 2 arms, 3 sets.
