#!/usr/bin/env python3
"""Arm K (addendum 5): ETF kinetic surface energy of the site-sum cluster's own density. mpmath, no AME.

rho(r) = angle-average about the centroid of sum_i f(|x - x_i|), f(u) = e^(-u/a)/(4 pi a^2 u) (Yukawa spread, rms^2 = 6a^2),
sites = first A sites of the site-sum FCC ball at d = (3/2) lam_pi. E_kin - (3/5) eps_F A = 4 pi int r^2 [tau - (3/5) eps_F rho] dr,
tau = tau_TF + xi (hbar^2/8m) rho'^2 / rho, xi = 1/9 (the Laplacian term integrates to zero). a_s,kin = that / A^(2/3).
rho0: "central" = mean over r < R/2 (the preregistered choice), "site" = the lattice density sqrt2/d^3
(post-run addition: the central mean is inflated by the site peaks; see RESULTS section 8).
Usage: kinetic_surface.py
"""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "coulomb_fcc_site_radii"))
import mpmath as mp  # noqa: E402
import sitesum as S  # noqa: E402

mp.mp.dps = 30
C = S.constants()
L = S.L
d = mp.mpf(3) / 2 * C["lam"]
m = (mp.mpf("938.272088") + mp.mpf("939.565420")) / 2  # comparison-free reduced unit; only enters hbar^2/2m
h2m = C["hbar_c"] ** 2 / (2 * m)
XI = mp.mpf(1) / 9


def profile(A, a, rmax, n):
    pts = L.fcc_ball(A)
    cx = [mp.fsum(p[i] for p in pts) / A for i in range(3)]
    s = [d / mp.sqrt(2) * mp.sqrt(mp.fsum((p[i] - cx[i]) ** 2 for i in range(3))) for p in pts]
    rs = [rmax * (k + mp.mpf(1) / 2) / n for k in range(n)]
    rho = []
    for r in rs:
        acc = mp.mpf(0)
        for si in s:
            if si < mp.mpf("1e-12"):
                acc += mp.exp(-r / a) / (4 * mp.pi * a ** 2 * r)
            else:
                acc += (mp.exp(-abs(r - si) / a) - mp.exp(-(r + si) / a)) / (8 * mp.pi * a * r * si)
        rho.append(acc)
    return rs, rho


def run(A, a, rho0_mode, rmax=mp.mpf(14), n=700):
    rs, rho = profile(A, a, rmax, n)
    dr = rmax / n
    N = 4 * mp.pi * mp.fsum(r * r * p for r, p in zip(rs, rho)) * dr
    R_half = mp.cbrt(3 * A / (4 * mp.pi * (mp.sqrt(2) / d ** 3)))
    core = [p for r, p in zip(rs, rho) if r < R_half / 2]
    rho0 = mp.fsum(core) / len(core) if rho0_mode == "central" else mp.sqrt(2) / d ** 3
    epsF = h2m * (3 * mp.pi ** 2 * rho0 / 2) ** (mp.mpf(2) / 3)
    ctf = mp.mpf(3) / 5 * h2m * (3 * mp.pi ** 2 / 2) ** (mp.mpf(2) / 3)
    tf = mp.mpf(0)
    wz = mp.mpf(0)
    for k, (r, p) in enumerate(zip(rs, rho)):
        tf += r * r * (ctf * p ** (mp.mpf(5) / 3) - mp.mpf(3) / 5 * epsF * p)
        if 0 < k < n - 1 and p > 0:
            dp = (rho[k + 1] - rho[k - 1]) / (2 * dr)
            wz += r * r * XI * h2m / 4 * dp * dp / p
    tf *= 4 * mp.pi * dr
    wz *= 4 * mp.pi * dr
    # 10-90 % thickness on the outer edge
    r90 = next(r for r, p in zip(rs, rho) if r > R_half / 2 and p < mp.mpf("0.9") * rho0)
    r10 = next(r for r, p in zip(rs, rho) if r > R_half / 2 and p < mp.mpf("0.1") * rho0)
    A23 = mp.mpf(A) ** (mp.mpf(2) / 3)
    return {"rho0_mode": rho0_mode, "A": A, "a_fm": a, "N_check": N, "rho0_fm^-3": rho0, "rho_site_fm^-3": mp.sqrt(2) / d ** 3,
            "eps_F_MeV": epsF, "t10_90_fm": r10 - r90, "a_s_kin_TF": tf / A23, "a_s_kin_W": wz / A23,
            "a_s_kin_ETF": (tf + wz) / A23}


spreads = S.spreads(C)
out = {f"{k}/{mo}": run(208, spreads[k], mo) for k in ("Y_half", "Y4") for mo in ("central", "site")}
(HERE / "kinetic-surface.json").write_text(json.dumps(out, indent=1, default=lambda x: mp.nstr(x, 8)) + "\n")
print(json.dumps(out, indent=1, default=lambda x: mp.nstr(x, 6)))
