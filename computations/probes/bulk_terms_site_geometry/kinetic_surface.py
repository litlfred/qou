#!/usr/bin/env python3
"""Arm K (addendum 5): ETF kinetic surface energy of the site-sum cluster's own density. Certified arb, no AME.

rho(r) = angle-average about the centroid of sum_i f(|x - x_i|), f(u) = e^(-u/a)/(4 pi a^2 u) (Yukawa spread, rms^2 = 6a^2),
sites = first A sites of the site-sum FCC ball at d = (3/2) lam_pi. E_kin - (3/5) eps_F A = 4 pi int r^2 [tau - (3/5) eps_F rho] dr,
tau = tau_TF + xi (hbar^2/8m) rho'^2 / rho, xi = 1/9 (the Laplacian term integrates to zero). a_s,kin = that / A^(2/3).
Integrals are certified arb balls over all r (certified_profile.py; closed-form tails); no grid.
rho0: "central" = line average over r < R/2 (the preregistered mean, without its grid), "site" = the lattice density sqrt2/d^3
(post-run addition: the central mean is inflated by the site peaks; see RESULTS section 8).
Usage: kinetic_surface.py
"""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE.parent / "coulomb_fcc_site_radii"), str(HERE.parents[1])]
import _path_bridge  # noqa: F401, E402
import mpmath as mp  # noqa: E402
import sitesum as S  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from codata_constants import M_N_MEV_VALIDATION, M_P_MEV_VALIDATION  # noqa: E402
from flint import acb, arb  # noqa: E402
from certified_profile import Profile, to_arb  # noqa: E402

set_compute_dps(80)
C = S.constants()
L = S.L
d = to_arb(mp.mpf(3) / 2 * C["lam"])
m = to_arb((+M_P_MEV_VALIDATION + +M_N_MEV_VALIDATION) / 2)  # comparison-free reduced unit; only enters hbar^2/2m
h2m = to_arb(C["hbar_c"]) ** 2 / (2 * m)
XI = arb(1) / 9
FIVE3 = arb(5) / 3


def _rho(r, rho, drho, analytic):
    return rho


def _r2rho(r, rho, drho, analytic):
    return r * r * rho


def _r2rho53(r, rho, drho, analytic):
    if analytic and not rho.real > 0:
        return acb("nan")  # principal branch only where Re rho > 0
    return r * r * rho ** FIVE3


def _r2w(r, rho, drho, analytic):
    return r * r * drho * drho / rho  # meromorphic: a zero of rho gives a non-finite ball and the integrator subdivides


def run(A, a, rho0_mode, rmax=arb(14)):
    P = Profile(L.fcc_ball(A), a, d)
    R, fp = P.radii[-1], 4 * arb.pi()
    I1 = P.integrate(_r2rho, arb(0), R) + P.tail_power(1)
    I53 = P.integrate(_r2rho53, arb(0), R) + P.tail_power(FIVE3)
    IW = P.integrate(_r2w, arb(0), R) + P.tail_weizsaecker()
    N = fp * I1
    rho_site = arb(2).sqrt() / d ** 3
    R_half = (3 * arb(A) / (4 * arb.pi() * rho_site)) ** (arb(1) / 3)
    # "central": the line average of rho over r < R/2 (the preregistered mean over r < R/2, without a grid)
    rho0 = P.integrate(_rho, arb(0), R_half / 2) / (R_half / 2) if rho0_mode == "central" else rho_site
    epsF = h2m * (3 * arb.pi() ** 2 * rho0 / 2) ** (arb(2) / 3)
    ctf = arb(3) / 5 * h2m * (3 * arb.pi() ** 2 / 2) ** (arb(2) / 3)
    tf = fp * (ctf * I53 - arb(3) / 5 * epsF * I1)
    wz = fp * XI * h2m / 4 * IW
    # 10-90 % thickness on the outer edge: first crossings past R/2, each enclosed by interval arithmetic
    r90 = P.first_below(arb("0.9") * rho0, R_half / 2, rmax)
    r10 = P.first_below(arb("0.1") * rho0, R_half / 2, rmax)
    A23 = arb(A) ** (arb(2) / 3)
    return {"rho0_mode": rho0_mode, "A": A, "a_fm": a, "N_check": N, "rho0_fm^-3": rho0, "rho_site_fm^-3": rho_site,
            "eps_F_MeV": epsF, "t10_90_fm_enclosure": [r10[0] - r90[1], r10[1] - r90[0]], "a_s_kin_TF": tf / A23,
            "a_s_kin_W": wz / A23, "a_s_kin_ETF": (tf + wz) / A23}


spreads = {k: to_arb(v) for k, v in S.spreads(C).items() if k != "Y0"}
out = {f"{k}/{mo}": run(208, spreads[k], mo) for k in ("Y_half", "Y4") for mo in ("central", "site")}
(HERE / "kinetic-surface.json").write_text(json.dumps(out, indent=1, default=lambda x: x.str(12, radius=True)) + "\n")
print(json.dumps(out, indent=1, default=lambda x: x.str(6, radius=False)))
