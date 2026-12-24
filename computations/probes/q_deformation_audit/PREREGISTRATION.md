# Preregistration: which binding coefficients are classical where theory says q (thread audit, 2026-12-05)

Written and committed before any scored run. Scope (a) diagnostic. Nothing is wired. No parameter is fitted:
each trial replaces ONE classical coefficient by ONE named q-version at the proton-pinned q0, other inputs as
production (PR 12115 contact-budget base, corpus Coulomb) or, where stated, the committed corpus constants.
AME2020 enters only as the comparison.

## Trials (fixed now; no others scored)
* **TC (charge pair count).** Corpus Coulomb E_C = f * Z(Z-1) * alpha*hbar c / r. Replace Z(Z-1) by
  TC0 classical (production); TC1 [Z]_q [Z-1]_q; TC2 2*[Z choose 2]_q = [Z]_q [Z-1]_q * 2/[2]_q. Radius, f, alpha unchanged.
  Scored on mirror Coulomb displacement dE_C(Z+1,Z) vs AME B(lo)-B(hi), all odd-A mirror pairs 5<=A<=120
  (strong part cancels on a charge-symmetric core). Metric: mean |pred/AME - 1| and median ratio per band
  A 5-16, 17-40, 41-80, 81-120.
* **TA (asymmetry Casimir).** Pauli-ladder asymmetry term of PR 11262 (a_kin = eps_F/3, not retuned) is a
  classical level filling. Compare its fixed-Z second difference d2/dN2, N-Z>=4, bands 17-56, 57-150, 151-300,
  against AME's, with the ladder replaced by a_kin_eff*4*C_T/A, C_T = TA0 T^2 (classical Wigner), TA1 T(T+1),
  TA2 [T]_q[T+1]_q (q-Casimir of su(2)_q), TA3 [T]_q^2, T=|N-Z|/2. The ladder's own curvature is the TA0-like
  baseline; a_kin as in PR 11262.
* **TS (lone-edge share).** Contact budget bond share s = 1/2 (production). TS1 s = z_D(q0) = q^3/(q^2+1);
  TS2 s = 1/[2]_q = 1/(q+1/q). Both reduce to 1/2 at q = 1. Scored on 2H, 3H, 3He, 4He signed error and on the
  mean/median |dB|/B over AME A = 2..60 (shell excluded, corpus Coulomb), as the budget probe does.
* **TP (pairing).** Production has no pair term. The corpus Conditional reading P = -U1 ln mu_plus
  (pauli_ladder_conditional.py) is already a q-number; report P, its q -> 1 limit (U1 diverges) and the
  AME odd-even 3-point Delta(3) per band against P/2-type staggering (pair count floor(N/2)+floor(Z/2)).
  No wiring, no scale tuning.

## Predictions (made before running)
* P-C: TC1 and TC2 over-predict the mirror displacement and the error GROWS with Z, because [n]_q grows like
  e^{n ln q}: a q-number is the dimension of a spin-(n-1)/2 representation, not a count of n charges. Expect
  TC1 worse than TC0 in every band at A >= 17; TC2 equals TC1 up to the factor 2/[2]_q = 0.9946.
* P-A: TA2 raises the ladder curvature over TA1 and the factor grows with T (about x1.4 at T=10, x3.8 at T=20);
  it may overshoot AME at heavy A. TA1 differs from TA0 by the linear T term (no curvature change).
* P-S: z_D(q0) = 0.6127 raises every bond by 22.5% and over-binds by roughly the same factor on the strong part;
  1/[2]_q = 0.4973 changes it by -0.5%. So TS2 ~ production, TS1 not.
* P-P: the pairing weight q^2/(q^2+1)^2 = 0.2471 differs from 1/4 by 1.2%, far below the factor ~30 size gap
  recorded by qou-r6r0; the q-deformation is not what is missing.

## What would count
A q-version "helps" only if it moves the stated metric toward AME in the bands it is meant for WITHOUT a new
free parameter. A q-version that fails is a scope-(a) negative about that reading of the coefficient only.
