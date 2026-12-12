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
