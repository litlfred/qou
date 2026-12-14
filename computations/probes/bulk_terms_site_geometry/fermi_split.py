#!/usr/bin/env python3
"""Arms F1, F2 (addenda 10, 11): surface softening of the kinetic symmetry half from split proton/neutron Fermi momenta.

Kinetic symmetry energy = (5/9) E_TF(delta=0) delta^2 (the Weizsaecker term is delta-independent for a shared profile),
so its A-dependence is F(A) = int rho^(5/3) d^3r / A on the site-sum cluster's own density. Fit
A / int rho^(5/3) = (1 + kappa_k u) / F_inf, u = A^(-1/3), over the eight heavy shells. mpmath, no AME.
Profile as in kinetic_surface.py (angle-averaged Yukawa-spread FCC ball at d = (3/2) lam_pi).
Addendum 11: the same fit on int rho^2 (contact isovector potential) gives kappa_v.
Usage: fermi_split.py
"""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "coulomb_fcc_site_radii"))
import mpmath as mp  # noqa: E402
import sitesum as S  # noqa: E402

mp.mp.dps = 20
C = S.constants()
L = S.L
d = mp.mpf(3) / 2 * C["lam"]
SHELLS = (68, 104, 140, 180, 216, 240, 276, 312)  # production HEAVY_FCC_SHELLS


def int_rho53(A, a, rmax=mp.mpf(16), n=640):
    pts = L.fcc_ball(A)
    cx = [mp.fsum(p[i] for p in pts) / A for i in range(3)]
    s = [d / mp.sqrt(2) * mp.sqrt(mp.fsum((p[i] - cx[i]) ** 2 for i in range(3))) for p in pts]
    dr = rmax / n
    N = I53 = I2 = mp.mpf(0)
    for k in range(n):
        r = dr * (k + mp.mpf(1) / 2)
        acc = mp.mpf(0)
        for si in s:
            if si < mp.mpf("1e-12"):
                acc += mp.exp(-r / a) / (4 * mp.pi * a ** 2 * r)
            else:
                acc += (mp.exp(-abs(r - si) / a) - mp.exp(-(r + si) / a)) / (8 * mp.pi * a * r * si)
        N += r * r * acc
        I53 += r * r * acc ** (mp.mpf(5) / 3)
        I2 += r * r * acc * acc
    return 4 * mp.pi * N * dr, 4 * mp.pi * I53 * dr, 4 * mp.pi * I2 * dr


def fit(rows, col=2):
    xs = [mp.mpf(A) ** (-mp.mpf(1) / 3) for A, *_ in rows]
    ys = [mp.mpf(r[0]) / r[col] for r in rows]
    n = len(xs)
    sx, sy, sxx, sxy = mp.fsum(xs), mp.fsum(ys), mp.fsum(x * x for x in xs), mp.fsum(x * y for x, y in zip(xs, ys))
    b = (n * sxy - sx * sy) / (n * sxx - sx * sx)
    c0 = (sy - b * sx) / n
    res = [y - c0 - b * x for x, y in zip(xs, ys)]
    return {"F_inf": 1 / c0, "kappa_k": b / c0, "rel_rms": mp.sqrt(mp.fsum(e * e for e in res) / (n - 2)) / c0}


spreads = S.spreads(C)
out = {}
for key in ("Y_half", "Y4"):
    rows = [(A, *int_rho53(A, spreads[key])) for A in SHELLS]
    fv = fit(rows, 3)
    out[key] = {"a_fm": spreads[key], "rows_A_N_int_rho53_int_rho2": rows, **fit(rows),
                "kappa_v": fv["kappa_k"], "G_inf": fv["F_inf"], "rel_rms_v": fv["rel_rms"]}  # addendum 11
    print(key, mp.nstr(out[key]["kappa_k"], 6), mp.nstr(out[key]["kappa_v"], 6), mp.nstr(out[key]["rel_rms"], 3), [mp.nstr(r[1], 6) for r in rows], mp.nstr(out[key]["rel_rms_v"], 3), flush=True)
(HERE / "fermi-split.json").write_text(json.dumps(out, indent=1, default=lambda x: mp.nstr(x, 10)) + "\n")
