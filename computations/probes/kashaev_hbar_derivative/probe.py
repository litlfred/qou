"""Probe for PREREGISTRATION.md: hbar-derivative reading of log<4_1>_N vs the mass pins. mpmath only."""
from mpmath import mp, mpf, cos, pi, log, clsin, nstr, sqrt

from qou_substrate.precision import COMPUTE_DPS

mp.workdps(COMPUTE_DPS).__enter__()  # project precision; holds for the whole run


def kashaev(n):
    s = mpf(0)
    t = mpf(1)
    for k in range(n):
        if k > 0:
            t *= 2 - 2 * cos(2 * pi * k / n)
        s += t
    return s


vol = 2 * clsin(2, pi / 3)
mu_e = mpf("206.7682827")  # CODATA 2022, read here only
hq = sqrt(vol / mu_e)  # hbar_q = 1 - 1/q0, from m_mu/m_e = Vol/hbar_q^2
q0 = 1 / (1 - hq)
print("Vol", nstr(vol, 12), "q0", nstr(q0, 15), "hbar_q", nstr(hq, 12), "N*=2pi/hbar_q", nstr(2 * pi / hq, 8))
print("N, hbar_N^2 * Dstrip / Vol - 1, hbar_N^2 * Draw / Vol - 1, 3 hbar/(2 Vol), Dstrip / (m_mu/m_e) - 1")
for n in (30, 60, 63, 64, 100, 200, 400):
    k0, k1 = kashaev(n), kashaev(n + 1)
    dlog = log(k1) - log(k0)
    draw = dlog * n * (n + 1) / (2 * pi)          # -Delta log K / Delta hbar
    dstrip = (dlog - mpf(3) / 2 * (log(n + 1) - log(n))) * n * (n + 1) / (2 * pi)
    hn = 2 * pi / n
    print(n, nstr(hn**2 * dstrip / vol - 1, 6), nstr(hn**2 * draw / vol - 1, 6), nstr(3 * hn / (2 * vol), 6),
          nstr(dstrip / mu_e - 1, 6))
lq = log(q0)
print("(hbar_q/log q0)^2", nstr((hq / lq) ** 2, 10), " Vol/(log q0)^2 / (m_mu/m_e) - 1", nstr(vol / lq**2 / mu_e - 1, 8))
print("12 m_e term as fraction of m_mu/m_e units: 12 /", nstr(mu_e, 10), "=", nstr(12 / mu_e, 8))
