#!/usr/bin/env python3
"""Arms F1, F2 (addenda 10, 11): surface softening of the kinetic symmetry half from split proton/neutron Fermi momenta.

Kinetic symmetry energy = (5/9) E_TF(delta=0) delta^2 (the Weizsaecker term is delta-independent for a shared profile),
so its A-dependence is F(A) = int rho^(5/3) d^3r / A on the site-sum cluster's own density. Fit
A / int rho^(5/3) = (1 + kappa_k u) / F_inf, u = A^(-1/3), over the eight heavy shells (closed-form two-parameter
line through eight certified points). Integrals are certified arb balls (certified_profile.py); no grid. No AME.
Profile as in kinetic_surface.py (angle-averaged Yukawa-spread FCC ball at d = (3/2) lam_pi).
Addendum 11: the same fit on int rho^2 (contact isovector potential) gives kappa_v.
Usage: fermi_split.py
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "coulomb_fcc_site_radii"))
import mpmath as mp  # noqa: E402
import sitesum as S  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from flint import acb, arb  # noqa: E402
from certified_profile import Profile, to_arb  # noqa: E402

set_compute_dps()
C = S.constants()
L = S.L
d = to_arb(mp.mpf(3) / 2 * C["lam"])
SHELLS = (68, 104, 140, 180, 216, 240, 276, 312)  # production HEAVY_FCC_SHELLS
FIVE3 = arb(5) / 3


def _r2rho(r, rho, drho, analytic):
    return r * r * rho


def _r2rho2(r, rho, drho, analytic):
    return r * r * rho * rho


def _r2rho53(r, rho, drho, analytic):
    if analytic and not rho.real > 0:
        return acb("nan")  # principal branch of rho^(5/3) only where Re rho > 0
    return r * r * rho ** FIVE3


def int_rho53(A, a):
    """(int rho, int rho^(5/3), int rho^2) over R^3, certified arb balls (certified_profile.py)."""
    P = Profile(L.fcc_ball(A), a, d)
    R, fp = P.radii[-1], 4 * arb.pi()
    return tuple(fp * (P.integrate(f, arb(0), R) + P.tail_power(p))
                 for f, p in ((_r2rho, 1), (_r2rho53, FIVE3), (_r2rho2, 2)))


def fit(rows, col=2):
    xs = [arb(A) ** (-arb(1) / 3) for A, *_ in rows]
    ys = [arb(r[0]) / r[col] for r in rows]
    n = len(xs)
    sx, sy = sum(xs, arb(0)), sum(ys, arb(0))
    sxx, sxy = sum((x * x for x in xs), arb(0)), sum((x * y for x, y in zip(xs, ys)), arb(0))
    b = (n * sxy - sx * sy) / (n * sxx - sx * sx)
    c0 = (sy - b * sx) / n
    res = [y - c0 - b * x for x, y in zip(xs, ys)]
    return {"F_inf": 1 / c0, "kappa_k": b / c0, "rel_rms": (sum((e * e for e in res), arb(0)) / (n - 2)).sqrt() / c0}


spreads = {k: to_arb(v) for k, v in S.spreads(C).items() if k != "Y0"}
out = {}
for key in ("Y_half", "Y4"):
    rows = [(A, *int_rho53(A, spreads[key])) for A in SHELLS]  # certified balls
    fv = fit(rows, 3)
    out[key] = {"a_fm": spreads[key], "rows_A_N_int_rho53_int_rho2": rows, **fit(rows),
                "kappa_v": fv["kappa_k"], "G_inf": fv["F_inf"], "rel_rms_v": fv["rel_rms"]}  # addendum 11
    out[key]["certified_radius"] = {k: out[key][k].rad().str(3, radius=False) for k in ("kappa_k", "kappa_v", "F_inf", "G_inf")}
    print(key, out[key]["kappa_k"].str(8), out[key]["kappa_v"].str(8), out[key]["rel_rms"].str(3), [r[1].str(6) for r in rows], out[key]["rel_rms_v"].str(3), flush=True)
(HERE / "fermi-split.json").write_text(json.dumps(out, indent=1, default=lambda x: x.mid().str(20, radius=False)) + "\n")
