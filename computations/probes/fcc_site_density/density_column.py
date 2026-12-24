"""FCC site-density comparison column (scope (a)). See PREREGISTRATION.md."""
from mpmath import mp, mpf, sqrt
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(40)
LAM = mpf("1.41382")          # fm, lambda-bar_pi
RHO_REF = mpf("0.17")         # fm^-3, comparison target only


def rho(d_lam):
    d = d_lam * LAM
    return sqrt(2) / d**3


rows = [("d = 3/2 (ruled)", mpf(3) / 2), ("d* = 1.4746 (fold, PR 12063)", mpf("1.4746")),
        ("window low 1.37", mpf("1.37")), ("window high 1.45", mpf("1.45"))]
print("label | d/lam | d fm | rho fm^-3 | vs 0.17 (COMPARISON ONLY)")
for name, d in rows:
    r = rho(d)
    print(f"{name} | {mp.nstr(d,6)} | {mp.nstr(d*LAM,6)} | {mp.nstr(r,5)} | "
          f"{mp.nstr((r-RHO_REF)/RHO_REF*100,4)}%")
print("Cook spacing from 0.17:", mp.nstr((sqrt(2) / RHO_REF) ** (mpf(1) / 3) / LAM, 6), "lam_pi")
