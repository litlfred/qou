#!/usr/bin/env python3
"""C5.2 of the certified H2+ chain (issue 14736): proved intervals for <T>, <V>, <V^2> of the EXACT
electronic ground state at rational R, and from them two pieces of the corrections:
  the Laplacian part of the adiabatic correction  (1/8mu) <-nabla^2> = (1/4mu) <T>,
  the mass-velocity term  -alpha^2 <p^4>/8 = -(alpha^2/2) <(E - V)^2>.

Exact rational arithmetic. Inputs from C5.1 (certify_c5_residual.py): a rational trial psi~, its
Rayleigh quotient eta, a variance bound var, a gap beta below every excited Sigma_g level, and the
excited weight w <= W = var/(beta - eta)^2. Write psi~ = c psi + d (d orthogonal to psi, |d|^2 = w).

Operator facts used (all standard, cited): T = -nabla^2/2, V = -1/r1 - 1/r2.
  (a) Hardy: 1/r^2 <= 8 T, so V^2 <= 2(1/r1^2 + 1/r2^2) <= 32 T.
  (b) Hydrogen: T/4 - 1/r >= -2, so V >= -T/2 - 4 and H >= T/2 - 4, i.e. T <= 2(H + 4).
  (c) Temple: eps = eta - lambda0 = <d,(H - lambda0) d> <= var/(beta - eta) (Lean: gap_product_le_variance).
Consequences, with lambda0 < 0: <T>_psi <= 2(lambda0 + 4) <= 8 =: t0; |V psi|^2 <= 32 t0 =: v0^2;
<d,T d> <= 2(eps + 4W) =: tau; |<A psi, d>| bounds below. Then for A = T, V, V^2:
  <A>_psi~ = (1 - w) <A>_psi + 2c Re<A psi, d> + <d, A d>,
  T:   <T psi, d> = -<V psi, d>          |.| <= v0 sqrt(W)
  V:   |<V psi, d>| <= v0 sqrt(W);  <d,V d> in [-(tau/2 + 4W), 0]
  V^2: |<V psi, V d>| <= v0 sqrt(32 tau);  <d, V^2 d> in [0, 32 tau]
and |(1-w)<A>_psi - <A>_psi| <= W |<A>_psi| <= W * (t0, v0, v0^2).
"""
from __future__ import annotations

import json
import sys
import time
from fractions import Fraction as F
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parents[1]))
import certify_c5_residual as C5  # noqa: E402
from certified_ritz import xi_moment, eta_moment  # noqa: E402
import certified_exponent as AD  # noqa: E402  (exponent(R) only)
from codata_2022_source import MASS_RATIO_P_E  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

MU = F(str(mp.nstr(MASS_RATIO_P_E, 30))) / 2
INP = json.loads((HERE / "h2plus-inputs.json").read_text())
ALPHA = F(INP["alpha_codata_2022"]["value"])


def sqrt_up(x):
    """Rational s >= sqrt(x) (x >= 0), by Newton from above on rationals."""
    x = F(x)
    if x <= 0:
        return F(0)
    s = F(1)
    while s * s < x:
        s *= 2
    for _ in range(60):
        s = (s + x / s) / 2
        s = F(-((-s.numerator * 2 ** 128) // s.denominator), 2 ** 128)
    assert s * s >= x
    return s


def q(x, d=14):
    return mp.nstr(mp.mpf(x.numerator) / x.denominator, d)


def certify(R, beta, I_=13, J_=6):
    R, beta = F(R), F(beta)
    a = AD.exponent(R)
    pts = {json.loads(l)["R"]: json.loads(l) for l in (HERE / "c2-points.jsonl").read_text().splitlines() if l.strip()}
    row = pts[f"{R.numerator}/{R.denominator}"]
    E_lo, E_hi = F(row["U_lo"]) - 1 / R, F(row["U_hi"]) - 1 / R        # C2 point interval for lambda0
    psi = C5.trial(R, a, I_, J_, E_lo - F(1, 10 ** 6))
    eta, e, var, nrm = C5.residual(R, a, psi)
    beta_eff, _ = C5.gap_certificate(R, beta)
    assert beta_eff is not None
    t = beta_eff - eta
    Wb = var.hi / (t * t)
    eps = var.hi / t
    tau = 2 * (eps + 4 * Wb)
    t0 = F(8)
    v0 = sqrt_up(32 * t0)
    sW = sqrt_up(Wb)
    P2 = C5.pmul(psi, psi)

    def ii(P):
        return sum(c * xi_moment(p, a) * eta_moment(r) for (p, r), c in P.items() if c)
    Vt = ii(C5.pmul(P2, {(1, 0): -4 / R})) / nrm                # <V> of psi~ (V w = -4 xi / R)
    Tt = eta - Vt
    V2 = C5.inv_w(C5.pmul(P2, {(2, 0): 16 / R ** 2}), a)        # V^2 w = 16 xi^2 / (R^2 w)
    V2t = C5.LI.I(V2.lo / nrm, V2.hi / nrm)
    # error radii
    errT = 2 * v0 * sW + tau + Wb * t0
    errV = 2 * v0 * sW + tau / 2 + 4 * Wb + Wb * v0
    errV2 = 2 * v0 * sqrt_up(32 * tau) + 32 * tau + Wb * v0 * v0
    T_I = (Tt - errT, Tt + errT)
    V_I = (Vt - errV, Vt + errV)
    V2_I = (V2t.lo - errV2, V2t.hi + errV2)
    lam = (max(E_lo, eta - eps), min(E_hi, eta))              # Temple and Rayleigh-Ritz, or C2
    # (E - V)^2 = E^2 - 2 E <V> + <V^2>, E < 0, <V> < 0
    lo_E2, hi_E2 = lam[1] ** 2, lam[0] ** 2
    m2EV = [-2 * x * y for x in lam for y in V_I]               # -2 E V over the box (both negative => -2EV < 0)
    EmV2 = (lo_E2 + min(m2EV) + V2_I[0], hi_E2 + max(m2EV) + V2_I[1])
    lap_ad = (T_I[0] / (4 * MU), T_I[1] / (4 * MU))
    mv = (-ALPHA ** 2 * EmV2[1] / 2, -ALPHA ** 2 * EmV2[0] / 2)
    return {"R": str(R), "lambda0": [q(lam[0]), q(lam[1])], "excited_weight_upper": q(Wb, 4),
            "T": [q(T_I[0]), q(T_I[1])], "V": [q(V_I[0]), q(V_I[1])], "V2": [q(V2_I[0]), q(V2_I[1])],
            "adiabatic_laplacian_Eh": [q(lap_ad[0], 12), q(lap_ad[1], 12), q(lap_ad[1] - lap_ad[0], 3)],
            "mass_velocity_Eh": [q(mv[0], 12), q(mv[1], 12), q(mv[1] - mv[0], 3)],
            "virial_check": q(-lam[1] - Tt, 6)}


if __name__ == "__main__":
    import os
    from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-3f7a)
    t0 = time.time()
    if len(sys.argv) > 1:
        print(json.dumps(certify(sys.argv[1], sys.argv[2]), indent=1, default=_mpf_strict_json_default), time.time() - t0)
    else:
        workers = min(len(C5.POINTS), os.cpu_count() or 1)
        if workers <= 1:
            rows = [certify(R, b) for R, b in C5.POINTS]
        else:
            from multiprocessing import Pool
            with Pool(workers) as pool:
                rows = pool.starmap(certify, C5.POINTS)
        out = {"computation": "h2plus-certified-c5-expect", "issue": 14736, "arithmetic": "exact rationals",
               "alpha": "CODATA 2022 (measured input, labelled; prefactor only)", "mu": "M/2 (CAL-2)",
               "cited": ["Hardy inequality 1/r^2 <= 4|grad|^2", "hydrogen ground energy", "Temple inequality"],
               "points": rows, "durationMs": int(1000 * (time.time() - t0))}
        (HERE / "h2plus-certified-c5-expect.witness.json").write_text(
            json.dumps(
                q0_stamped(
                    out,
                    "independent",
                    reason="reads no value of q0: exact rational H2+ C5.2 expectation-value intervals in atomic units",
                ),
                indent=2,default=_mpf_strict_json_default
            )
            + "\n"
        )
        print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
