# Replace the model's isospin cusp by an SU(4)/isospin Casimir T(T+1): beta before/after (2026-12-12)

Scope (a), diagnostic. Nothing wired, nothing enters a proof, no Conditional row (a row needs a compiled Lean class; none is proposed here).
Written and committed before the probe runs. Follows docs/audits/2026-12-05-asymmetry-term-on-the-contact-budget-base.md
(bean qou-o16c: model has c2 ~ -0.13, cusp ~ -11.4 per |Tz| on straddling chains; AME has c2 ~ cusp ~ -1.5/-1.8; "Casimir would have to REPLACE the cusp").

## Literature first
Wigner 1937 (supermultiplet): symmetry energy is a Casimir of SU(4); isospin part ~ T(T+1), with equal weight on the
quadratic and the linear-in-|T| part (a_W = a_sym at leading order); Franzini-Radicati 1963; Satula et al. 1997 (Wigner energy);
Danielewicz-Lee 2009 (volume plus surface symmetry energy). Context only, no literature number is an input.
Corpus: PR 13716 / bean qou-w1dk (pair-sum = combination of 1, S(S+1), T(T+1) and the SU(4) Casimir with n-independent coefficients),
PRs 12085/12087 (two-coupling class; the scale g is NOT derived).

## Object
The 1009 beta-minus transitions of PR 12144 (probe computations/probes/beta_accuracy_table, NEW column = B_pred_MeV of
mass-table-comprehensive.witness.json, contact budget). Q error = dQn + dDB, mean |error|/Q_exp is the headline (baseline 129.5 %).
Exact Fraction arithmetic, no float64, no mpmath, no fitting to AME in any primary rule.

## Construction (fixed now)
Per mass number A, over every Z with a model row: S = B_pred + E_C_corpus - B_shell (strong part). Tz=(N-Z)/2, T=|Tz|, P = T(T+1) = Tz^2 + |Tz|.
Exact least squares of S on [1, |Tz|, Tz^2] gives the model's own isospin part I = m1|Tz| + m2 Tz^2 (chain needs >= 4 members).
Replacement I' = k P, so B_new = B_pred - I + I'. Scale k is chosen ONLY from the model's own chain, never from data:
* R1  k = m1 (the model's cusp kept; the quadratic is raised to equal it)
* R2  k = m2 (the model's curvature kept; the cusp is removed)
* R3  k = <I,P>/<P,P> over the chain Z values (the Casimir closest to the model's own isospin dependence; PRIMARY)
* R0  k = 0 (remove the isospin part; control)
* ORACLE (comparison only, not a result): k from the same projection applied to AME strong B_AME + E_C_corpus. This uses measurement
  and is therefore a fit; it only bounds what any scale could do.
Chains with fewer than 4 members, or transitions whose Z or Z+1 chain is missing, keep B_pred unchanged (counted and reported).

## Predictions (before running)
1. Baseline reproduces mean |error|/Q = 129.5 % on the same 1009 transitions.
2. R1 worsens it (the quadratic becomes cusp-sized, 6x AME). R2 and R3 change the mean by less than 25 % relative to 129.5 %.
3. R3 lowers the straddling-chain cusp/curvature ratio to exactly c2 = cusp by construction, so that check is not evidence.
4. The beta error stays above 90 % under every non-oracle rule: the dominant dDB error is not the isospin shape alone.
5. The oracle lowers the mean error materially more than R3, which would say the scale, not the shape, is the open datum.
A negative or partial result is reported as scope (a). If R3 is not better than baseline the cusp replacement is not supported by this test.

## Amendment 1 (option C, committed before it runs)
Same rules R0-R3 and ORACLE applied to the binding table itself: every row with AME binding and A >= 16 whose chain was fitted.
Reported: mean and median |B_new - B_AME|/B_AME, rms of B_new - B_AME (MeV), by A band, and the odd-A subset.
Prediction: R3 changes the median relative binding error by less than 10 % relative (the isospin part is a small part of B), and the
beta gain therefore comes from the difference Z to Z+1, not from the binding level.

## Amendment 2 (alpha-decay Q, committed before it runs)
Rules R0-R3 and ORACLE unchanged. Object: alpha transitions (A,Z) -> (A-4,Z-2) + 4He with both daughters and parent in the
model table with AME binding, A >= 20, and Q_alpha(AME) = B(A-4,Z-2) + B(4He) - B(A,Z) > 1 MeV. Model Q uses the model B for all three
nuclides in the same column (4He is not changed by any rule: its chain has < 4 members). Reported: mean and median |Q_model - Q_AME|/Q_AME,
mean square error in MeV^2, by band. Prediction: Tz is unchanged by an alpha step (N-Z fixed) and T(T+1) changes only through the
fitted chain constants, so R3 moves the median Q_alpha error by under 10 % relative; any larger move is reported as a surprise.
ACCURACY.md: the 129.5 % there is the PR 12144 witness median; a refresh of that row is the owner's/ACCURACY thread's call, not done here.

Amendment 2 deviation (found at run time, recorded): the production mass table has no A = 4 row, so 4He enters both the model and the AME Q with its AME binding; the Q error is then the error of B(A-4,Z-2) - B(A,Z) only.

## Amendment 3 (shell term and the middle beta bands, committed before it runs)
Finding before running: the production table has NO pairing column (B_pred = strong - E_C + shell only), so "R3 plus production pairing" does not exist;
a zero-fit pairing term would have to be derived, not read off, and none is. What can be tested zero-fit:
(a) shell off: for each rule, B_pred minus B_shell_MeV, on binding, beta Q (1009) and alpha Q (1477): does the shell term carry the middle-band loss?
(b) R3 against baseline by parent parity class (even-even, odd-odd, odd A) and by band for beta: where does the R3 loss in A 20-149 sit?
Predictions: (a) shell off worsens binding and beta in every rule and R3 still beats baseline-without-shell on binding; shell off changes alpha Q little.
(b) the middle-band loss sits in even-A parents (the model has no pairing, and the R3 chain fit absorbs the even/odd alternation into |Tz| and Tz^2),
and odd-A parents gain under R3.

## Amendment 4 (q-deformed isospin Casimir shape, and the sign pattern in |N-Z|/A; committed before it runs)
Inputs from the beta and alpha driver probes (PRs 13770, 13772, read as data): the beta Q error is a broad underestimate growing with |N-Z|/A
(median signed error -3.2, -7.2, -13.3 MeV for x = |N-Z|/A in 0.1-0.2, 0.2-0.3, >= 0.3); the R3 alpha-Q worsening is concentrated at A 157-198.
Derivation first (exact): for the two-row isospin shape lam = (A/2+T, A/2-T) the content sum is c = A^2/4 - A + T(T+1), so the full-twist eigenvalue
q^(2c) of UqSU4CasimirOfFullTwist is q^(2 T(T+1)) times an A-only factor. Its logarithm is LINEAR in T(T+1): the full-twist Casimir has exactly the R3 shape,
and q enters only as the overall coefficient 2 ln q. A q-dependent CURVATURE in T therefore cannot come from the full twist; the candidate that has one is the
U_q(su2) Casimir [T]_q [T+1]_q (q-numbers with real index, q = q0 proton pin, mpmath 60 dps; reduces to T(T+1) at q = 1, convex for q > 1).
Rule R5: I' = k5 [T]_q [T+1]_q with k5 the projection of the model's own I onto that shape per chain (same construction as R3; no data).
Reported, for baseline, R3, R5: signed median e = Q_model - Q_AME (MeV) in the four x bands (<0.1, 0.1-0.2, 0.2-0.3, >= 0.3), binding median relative error, beta median/mean,
alpha-Q median, and alpha-Q median in A 157-198. Arithmetic: Fractions for the data; the q-number shape is evaluated in mpmath and rounded to a Fraction at 50 digits.
Predictions: (1) R5 raises the high-x bands toward zero more than R3 (high-x signed median closer to 0 than R3's by at least 30 percent);
(2) R5 binding median not worse than R3's by more than 10 percent relative; (3) R5 does not repair the alpha-Q A 157-198 worsening (its median stays above the baseline's).

## Amendment 5 (corpus-derived surface part of the asymmetry energy; committed before it runs; coordinator relay 04:46Z)
Literature context only (no number enters): Myers-Swiatecki and Danielewicz write a_A(A) = a_V/(1 + (a_S/a_V) A^(-1/3)), the surface-symmetry screening of the volume
symmetry coefficient; the fitted ratio is about 2.3, quoted as context, never as input. Corpus facts (Lean PauliKineticSymmetryShape.lean, owner card 2026-12-11):
production writes a_kin^FCC/(1 + kappa A^(-1/3)) [D^2 + D(D+4)]/A, D = |N-Z|, a_kin^FCC = 11.6732 MeV (derived, eps_F/3), kappa = 9/(4 q0) (a Reading), D^2 half derived,
D(D+4) half a Reading. Since D^2 + D(D+4) = 8 T(T+1), it is a T(T+1) Casimir with a corpus scale. Rules (replace the model's own isospin part I, same construction as R3, no data):
R7: I' = k7_A T(T+1), k7_A = -8 a_kin / (A (1 + kappa A^(-1/3))).   R8: derived half only, I' = k8_A Tz^2, k8_A = -4 a_kin / (A (1 + kappa A^(-1/3))).
R9: R7 with the surface factor removed (kappa = 0), to isolate the screening. a_kin and kappa are the corpus values (q0 = proton pin); arithmetic in mpmath 60 dps, rounded to Fractions at 50 digits.
Reported for baseline, R3, R7, R8, R9: signed median Q error by x band (esp. x >= 0.3), binding median and MSE, beta median/mean, alpha-Q median and at A 157-198; and R7's k_A against R3's projected k.
Predictions: (1) R7's k_A has the sign of R3's projected k and is within a factor 3 of its median; (2) R7 does not beat R3 on binding median (R3 is a per-chain projection, R7 uses no chain information);
(3) the surface factor matters: R9 is worse than R7 on binding median; (4) R8 (D^2 only) is worse than R7 on x >= 0.3 signed median.
Nothing is wired; scope (a).

## Amendment 6 (2x2: screening x D(D+4) half; committed before it runs; coordinator relay 04:49Z)
Replacement versus additive: R7..R9 REPLACE the model's own isospin part I (b - I + k P). R7A is the additive control (b + k7 P, I kept), added with this amendment.
2x2 cells, all corpus-scaled, zero fit: (screen on, full) = R7; (screen on, D^2 only) = R8; (screen off, full) = R9; (screen off, D^2 only) = R10: I' = -4 a_kin/A * Tz^2.
Reported for each cell and baseline: signed median Q by x band, beta median/mean, binding median, alpha Q median and A 157-198.
Predictions: (1) screening is the larger lever on beta median (|R7-R9| > |R7-R8|); (2) R10 is worse than R8 on x>=0.3 signed median; (3) R7A (additive) is worse than R7 on beta median, since the model keeps its own isospin term and double counts.

## Amendment 7 (export only, no new hypothesis; beta-thread request 04:58Z)
The witness gains `per_nuclide_R7`: for every nuclide in the 1009 beta transitions (parents and daughters), the signed change dB_R7 = B_R7 - B_pred (MeV) at a_kin = 11.6732 (read from the corpus witness) and kappa = 9/(4 q0). Comparison column only; nothing else changes.
