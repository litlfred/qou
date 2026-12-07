"""Probe for PREREGISTRATION.md (leads L1-L3, carrier = prefactor-stripped log). mpmath only."""
from mpmath import mp, mpf, cos, pi, log, clsin, nstr, sqrt, exp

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


def L(n):  # prefactor-stripped log
    return log(kashaev(n)) - mpf(3) / 2 * log(n)


vol = 2 * clsin(2, pi / 3)
mu_e = mpf("206.7682827")  # CODATA 2022, read here only
hq = sqrt(vol / mu_e)
q0 = 1 / (1 - hq)
ell = log(q0)
hb = lambda n: 2 * pi / n
fwd = lambda n: (L(n + 1) - L(n)) / (hb(n) - hb(n + 1))
cen = lambda n: (L(n + 1) - L(n - 1)) / (hb(n - 1) - hb(n + 1))
err = lambda f, n: hb(n) ** 2 * f(n) / vol - 1
print("== L1 ==")
for n in (30, 60, 63, 120, 240):
    print(n, "central", nstr(err(cen, n), 6), "forward", nstr(err(fwd, n), 6))
print("ratio central 60/120", nstr(err(cen, 60) / err(cen, 120), 6), " 120/240", nstr(err(cen, 120) / err(cen, 240), 6))
print("ratio forward 60/120", nstr(err(fwd, 60) / err(fwd, 120), 6))
print("== L2 ==")
print("q0", nstr(q0, 15), "ell=log q0", nstr(ell, 12), "hbar_q", nstr(hq, 12))
r = hq / ell
print("hbar_q/log q0", nstr(r, 12), " 1-ell/2", nstr(1 - ell / 2, 12), " residual", nstr(r - (1 - ell / 2), 6),
      " residual/ell^2", nstr((r - (1 - ell / 2)) / ell**2, 6))
print("(hbar_q/log q0)^2 - 1", nstr(r**2 - 1, 8))
qp = exp(hq)
print("q' = exp(hbar_q)", nstr(qp, 12), " q'/q0 - 1", nstr(qp / q0 - 1, 8))
print("== L3 ==")
ns, nq = 2 * pi / ell, 2 * pi / hq
print("N*=2pi/log q0", nstr(ns, 10), " 2pi/hbar_q", nstr(nq, 10))
for n in (60, 61, 63, 64):
    print(n, "central reading / (m_mu/m_e) - 1", nstr(cen(n) / mu_e - 1, 6))
print("integer spacing 1/N at 61:", nstr(mpf(1) / 61, 4))
