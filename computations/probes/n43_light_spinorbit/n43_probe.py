from qou_substrate.constants import M_P_MEV_STR, Q_MP  # noqa: E402
from mpmath import mp, mpf, cbrt
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(40)
HC = mpf('197.3269804'); MPI = mpf('139.57039'); MP = mpf(M_P_MEV_STR)
q0 = Q_MP
lam = HC / MPI
hb2m = HC**2 / MP
for A in (5, 6, 7):
    hw = mpf(5)/4 * cbrt(mpf(3)/2) * hb2m / lam**2 / cbrt(A)
    for name, C in (("C_prod=q0-1", q0-1), ("C_half=(q0-1)/2", (q0-1)/2)):
        d = mpf(3)/2 * C * hw
        print(A, name, "hw=%s" % mp.nstr(hw, 6), "split=%s" % mp.nstr(d, 6), "r(5He)=%s" % mp.nstr(d/mpf('1.20'), 5) if A == 5 else "")
