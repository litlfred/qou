# Preregistration (written before the probes ran): forces catalogue, tests T1 and T2

Scope (a): a survey of what follows from objects already in the corpus. No row changes, nothing wired, no Derived
claim, no measured value in any computation. Exact rational arithmetic only (`fractions.Fraction`); no float.
Pass criterion for each test, fixed in advance: exact rational agreement, no fitting. Negatives are reported.

## T2. Colour singlet/octet exponent ratio from the rank-3 object W (catalogue section 0b, row "Strong coupling")

Question. The catalogue (section 6d) imports the one-gluon ratio -8:1 for q qbar singlet : octet, from standard SU(3)
Casimirs. Does it follow from W alone, with W of rank n = 3 acted on by GL(n) through the Hecke / Schur-Weyl side
(the content-sum exponent 2(c(lambda) - c(mu) - c(nu)) of section 6c), plus the removal of the central U(1)?

Method. U(n) highest weight a = (a_1 >= ... >= a_n). Quadratic Casimir C_U(a) = (1/2) sum_i a_i (a_i + n + 1 - 2i).
SU(n) Casimir C(a) = C_U(a) - |a|^2/(2n), |a| = sum a_i. Pair scalar exponent for the channel nu in mu x nu':
C(nu) - C(mu) - C(nu').

Predictions (stated before running).
- P1: n = 3, fundamental (1,0,0): C = 4/3. Adjoint (1,0,-1): C = 3. Singlet (0,0,0): C = 0.
- P2: q qbar singlet exponent -8/3, octet exponent +1/3, ratio -8.
- P3: for general n the ratio is -(n^2 - 1) (singlet -(n^2-1)/n, octet 1/n), depending on n only.
- P4: q q channels: sextet (2,0,0) +2/3, antitriplet (1,1,0) -4/3 (the section 6d values).
- P5 (limit I expect): the derivation uses n = dim W = 3 and the SU(n) quotient. It does not derive that W carries a
  GL(3) / SU(3) action at all: that is N34 (colour W is an axiom datum) and E1. So the expected status is Conditional on N34,
  not Derived, and the "imported" label in section 6d changes to "follows from n = 3 and the SU quotient".

## T1. EM exponent a in the pair scalar q^{a Q1 Q2}

Question. Does the tree prefactor of alpha_EM (q = p_+ x [2], PR 12534) fix a, and does it agree with the Cartan phase of the
rank-2 doublet at hypercharge-weighted charges?

Method. (i) Cartan part of sigma^2 on V (x) V for weights h = +-1 (T3 = h/2): exponent 2 h1 h2. (ii) Charge Q = T3 + Y/2 with the
corpus charges u = 2/3, d = -1/3, e = -1, nu = 0. (iii) Tree prefactor: q^1 for one fused photon vertex (k = 1).
Candidate readings of a: A1 = tree prefactor exponent per fused vertex = 1; A2 = Cartan exponent per unit T3 T3 = 8 (since 2 h1 h2 = 8 T3 T3);
A3 = Cartan exponent per unit h h = 2.

Predictions (stated before running).
- P6: the readings do not agree: A1 = 1, A2 = 8, A3 = 2. No single a is forced.
- P7: replacing T3 by Q in the Cartan rule (A2) gives e-e exponent 8, u-u 32/9, u-d -16/9 etc. These are not integers and
  nothing in the corpus ties them to the tree prefactor.
- P8: so a stays undetermined; the obstruction is the identification of Q with a Cartan weight, which is the Conditional class
  `HyperchargeInputs` with no instance. Expected status: negative (scope a), not a refutation of any ingredient.
