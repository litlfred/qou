#!/usr/bin/env python3
"""Check z_N = q^N/[N] against production z_D at N=2 and the opposite-kink identity for N=2..5.
Run from computations/ with PYTHONPATH=.:alpha:substrate:../tools/qou-substrate/python."""
import mpmath as mp
from q_parameter import Q_50_DIGIT_STR
mp.mp.dps = 40
q = mp.mpf(str(Q_50_DIGIT_STR)); qi = 1 / q; h = q - qi
def qn(n): return (q ** n - qi ** n) / h
zD = q ** 3 / (q ** 2 + 1)
res = {'z_D': mp.nstr(zD, 30)}
for N in range(2, 6):
    z = q ** N / qn(N)
    res[f'N={N}'] = {'z_N': mp.nstr(z, 20), 'opp_kink_residual': mp.nstr(z - h - qi ** N / qn(N), 5)}
res['N=2 minus z_D'] = mp.nstr(q ** 2 / qn(2) - zD, 5)
for k, v in res.items(): print(k, v)
