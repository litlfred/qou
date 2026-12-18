#!/usr/bin/env python3
"""Check z_N = q^N/[N] against production z_D at N=2 and the opposite-kink identity for N=2..5.
Evaluated both over exact fractions.Fraction (exact 0 residual) and at 85-dps proton-pinned q_0."""
from fractions import Fraction
import mpmath as mp
from qou_substrate.precision import set_compute_dps
from q_parameter import q_at

set_compute_dps(85)
q = q_at(85); qi = 1 / q; h = q - qi
def qn(n): return (q ** n - qi ** n) / h
zD = q ** 3 / (q ** 2 + 1)

# Exact rational verification over Q(q) at rational sample q_rat = Fraction(111, 100):
qr = Fraction(111, 100); qri = 1 / qr; hr = qr - qri
qnr = lambda n: (qr ** n - qri ** n) / hr
assert qr ** 2 / qnr(2) == qr ** 3 / (qr ** 2 + 1)
for N in range(2, 6):
    assert qr ** N / qnr(N) - hr == qri ** N / qnr(N)

res = {'z_D': mp.nstr(zD, 30)}
for N in range(2, 6):
    z = q ** N / qn(N)
    res[f'N={N}'] = {'z_N': mp.nstr(z, 20), 'opp_kink_residual': mp.nstr(z - h - qi ** N / qn(N), 5)}
res['N=2 minus z_D'] = mp.nstr(q ** 2 / qn(2) - zD, 5)
for k, v in res.items(): print(k, v)
