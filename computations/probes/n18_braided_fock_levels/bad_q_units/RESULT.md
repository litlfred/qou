# Result: bad q of the lambda = -1 cube block (2027-01-01)

Preregistration: PREREGISTRATION.md (written before the run). q0 was not used.

Q1/Q2/Q3 (odd depths, sign changes of det B_n on (1,3], 60-digit mpmath, grid 2000; the floating-point
scanner zprobe.py and its output odd.out are kept in the project files, not in the repository, because
non-exact compute is not admitted here; the exact results below do not depend on them):
- n=5: 1.556030
- n=7: 1.445226, 1.663520
- n=9: 1.372852, 1.572314, 1.705869
- n=11: 1.126474, 1.321836, 1.502631, 1.636722, 1.726044
- n=13: 1.112720, 1.161084, 1.283861, 1.448504, 1.576994, 1.673639, 1.736949
  (the 198 "roots" above 2.6 at n=13 are precision loss at 60 digits, not roots)
Smallest root r_n falls toward 1 and the largest stays near 1.74. By the preregistered decision rule,
no interval bound away from 1 settles whether a given q avoids Z. Sign changes miss even-multiplicity roots.
Even depths: the grid screen was not informative (underflow). (An earlier line here said exact data to depth 8
show no real root > 1. That was wrong: see the exact addendum below, n = 8 has one.)

New observation (exact, sympy over Q(q), fixed_q_block_det.py data at lambda = n):
the numerator of det B_n (odd n) and of det(B_n^T B_n) (even n) has leading and trailing coefficient +-1
and content 1, for every n = 3..11. By the rational root theorem the only rational roots are +-1.
Consequence, depths 3..11: no rational q other than +-1 lies in Z. (Reflection to lambda = -1 multiplies
by factors nonzero away from roots of unity, so the same holds there.)
Conjecture: leading and trailing coefficients are +-1 at every depth, so no rational q != +-1 is in Z.
Proof attempt via q -> 0: the m-th term of each 4phi3 entry has order b^{m(m-1)/2}; the m=0 and m=1
terms tie at order 0 and their leading coefficients cancel (1 and -1), so a naive tropical argument fails;
the next order is needed.

Separate comparison (not part of any proof): the 16-digit decimal of q0 is rational, so for depths up to 11
it is not in Z by the above; q0_block_exact.py already showed full rank to depth 23 at that decimal.

## Exact addendum (2027-01-01, exact_real_roots.py, preregistered in PREREGISTRATION.md addendum)

Roots of the numerator N_n in (1, oo), isolated in rational intervals of width <= 1e-6 (decimals label the
intervals). Odd n: all real roots > 1 lie on ONE irreducible factor of N_n (degree in brackets). Even n: every
root of det(B^T B) in (1, oo) is double, i.e. a real q at which every maximal minor vanishes; at n = 8 this
was checked directly (even_minor_check.py: the gcd of all five 4x4 minors has the degree-48 factor with root 1.220191).

| n | real bad q > 1 |
|---|---|
| 4, 6 | none |
| 5 | 1.556030 [6] |
| 7 | 1.445226, 1.663520 [32] |
| 8 | 1.220191 |
| 9 | 1.372852, 1.572313, 1.705869 [46] |
| 10 | 1.189351, 1.273090 |
| 11 | 1.126473, 1.321836, 1.502631, 1.636721, 1.726044 [112] |
| 12 | 1.166577, 1.243480, 1.298079 |
| 13 | 1.112720, 1.161084, 1.283861, 1.448504, 1.576994, 1.673639, 1.736949 [178] |
| 14 | 1.084839, 1.149026, 1.220077, 1.272680, 1.311525 |
| 15 | 1.101844, 1.146681, 1.179437, 1.254435, 1.405414, 1.526935, 1.623775, 1.696535, 1.743419 [294] |

Q5: the exact odd-depth roots agree with the float screen to 1e-5 at n = 5..13.
Q4: the smallest bad q decreases on each parity (odd 1.556, 1.445, 1.373, 1.126, 1.113, 1.102; even 1.220,
1.189, 1.167, 1.085), the count grows, and the largest stays below 1.75. By the preregistered decision rule:
to depth 15 the smallest real bad q keeps moving toward 1. If that continues, no interval (1, 1 + c) is free
of bad q and no size condition on q could exclude Z. This is not proved: inf (Z ∩ (1, oo)) = 1 is open.
Leading and trailing coefficients are +-1 at every depth 4..15, as the theorem predicts.
