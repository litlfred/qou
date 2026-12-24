"""EXPLORATORY (not preregistered): polynomial-in-1/k extrapolated limit of the control K_k (+D_m)."""
from fractions import Fraction as Fr
import mpmath as mp
from probe import D  # exact inputs
with mp.workdps(60):
    vol = 2 * mp.im(mp.polylog(2, mp.expjpi(mp.mpf(1) / 3)))
    Ax = 2 * vol / mp.sqrt(3)
    Dm = [mp.mpf(d.numerator) / d.denominator for d in D]
    K = {k: Dm[k] / mp.fsum(Dm[m] * mp.gamma(k - m) * Ax ** (-(k - m)) for m in range(k)) for k in range(1, 10)}
    for o in range(1, 5):
        ks = list(range(9 - o, 10))
        M = mp.matrix([[mp.mpf(1) / mp.mpf(k) ** j for j in range(o + 1)] for k in ks])
        Kinf = mp.lu_solve(M, mp.matrix([K[k] for k in ks]))[0]
        print(f"order {o}: K_inf = {mp.nstr(Kinf, 12)}   2pi K_inf = {mp.nstr(2*mp.pi*Kinf, 12)}")
