# Preregistration: Pauli (Wigner SU(4)) column cap on the connected channel (bean qou-3q7t)

Written 2026-12-05T10:23:58Z, before any A >= 5 number under this rule is computed.

Context: PR #11772 rule (word c^(A+1), connected = full-support T_w, C_A = tr_D(P_conn W_A)/z_D^(A-1),
scale E+(A) = m_e [3A/2][3A/2+1]/3) is close at A <= 4 and overbinds 4.6x / 20x at A = 5, 6.

## Rule (one change, stated before computing)
Expand tr_D over Young blocks, tr_D = sum_lambda y_lambda chi^lambda (convention D: y_lambda = 0 for >= 3 rows).
Read the Hecke block lambda as the SPATIAL symmetry (eigenvalue q of sigma_i = same row = symmetric).
Nucleons carry 4 internal states (spin x isospin, Wigner SU(4)); total antisymmetry puts the internal state
in lambda' (conjugate), which needs <= 4 rows, i.e. lambda_1 <= 4. Keep only blocks with lambda_1 <= 4.
Word, connected projection, scale, and z_D unchanged. No new number.

## Consequences fixed in advance
- A <= 4: every partition has lambda_1 <= 4, so A = 2, 3, 4 are unchanged (2H -0.036%, 3H -12.4%, 3He -3.8%, 4He -0.36%).
- A = 5: blocks (4,1), (3,2). A = 6: (4,2), (3,3). A = 7: (4,3). A = 8: (4,4).
- A >= 9: no two-row block has lambda_1 <= 4, so B = 0. The rule therefore CANNOT be a law for all A under
  convention D's two-row support; this is stated now, not discovered later.

## Pass criterion (A = 5..8, whichever are computed)
Pass if every computed nucleus is within +-20 % of AME total binding:
5He 27.41, 5Li 26.33, 6He 29.27, 6Li 31.99, 7Li 39.24, 7Be 37.60, 8Be 56.50 MeV.
Otherwise scope-(a) negative. Either way it is reported.
Expected (my guess, not a prediction used for pass/fail): removing (5),(5,1),(6) removes the runaway, but
I do not know whether the remainder lands near 27-32 MeV.

## Checks
- Seminormal (Hoefsmit) matrices satisfy the Hecke and braid relations.
- sum over all blocks of y_lambda chi^lambda(P_conn W_A) reproduces the #11772 connected trace at A = 2..6.

## Addendum 2 (2026-12-05T10:44:53Z), before computing
Question: is the sign pattern (one-row block positive, every Pauli-allowed block lambda_1 <= 4 negative) a property
of the word c^(A+1) only, or of every positive braid word? Test at A = 5 on: c^k (k = 4..7), Delta^2 sigma_1,
the chain sigma_1^3 sigma_2^3 sigma_3^3 sigma_4^3, and 30 random positive words with full support (lengths 8..20,
seed 11815). Same connected projection and convention D. Report per word the sign of sum_{lambda_1<=4} y chi.
Hypothesis H: the allowed sum is negative for every positive word. If H holds on all, record it as a numerical
observation and try a proof; if any word gives a positive allowed sum, that word is a lead (not a fit; record it).
