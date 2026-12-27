#!/usr/bin/env python3
"""H_pos for R >= 61/10 (issue 16411): W_par <= mu/2 and W_perp / R^2 <= mu/2 there.

Exact rationals. psi is the H2+ electronic ground state (energy E < 0), V = -1/r_a - 1/r_b, nuclei at
+-(R/2) e_z, the origin at the midpoint, D = r.grad, R_op = (H - E)^-1 Q on the Sigma_g sector.

(1) Exact identity (Coulomb homogeneity V(l r; l R) = V(r; R)/l gives r.grad V + R d_R V = -V, and
    [D, -Lap/2] = Lap): R d_R V = -H - T - [D, H]. First-order perturbation theory then gives
        d_R psi = (1/R) [ R_op Q T psi - Q D psi ].
    D = -([H, r^2] + 3)/2 and the IMS identity <F psi, (H - E) F psi> = (1/2) <|grad F|^2> (F = r^2) give
    <Q D psi, R_op Q D psi> = <r^2>/2. With ||R_op|| <= 1/g and Q T psi = -Q V psi,
        W_par = <d_R psi, R_op d_R psi> <= ( sqrt(<r^2>/2) + sqrt(Var V / g^3) )^2 / R^2.
(2) T. Scaling r -> s r: inf (sT + V(.; R)) = E(R/s)/s >= E(R)/s for 0 < s < 1 (E increasing in R:
    Lieb-Simon, as cited in C3). So E >= (1 - s) T + E_lo/s and T <= (E_hi - E_lo/s)/(1 - s).
(3) Var V <= <V^2> - E_hi^2 <= 32 T - E_hi^2 (Hardy <r_K^-2> <= 8T; -<V> = T - E >= |E|).
(4) <r^2> =: x. IMS with F_n = min(r, n) and H - E >= V - E: |E| x <= 1/2 + <r^2 (-V)>, and
    r^2/r_a <= r + R/2 + R^2/(4 r_a), so <r^2(-V)> <= 2 sqrt(x) + R + (R^2/4)(T + |E|) =: 2 sqrt(x) + c.
    Hence sqrt(x) <= (1 + sqrt(1 + |E| (1/2 + c))) / |E|.
(5) W_perp = <L_x psi, (H_1 - E)^-1 L_x psi> on Pi_g <= <L^2>/(2 g_Pi) (sigma state: <L_x^2> = <L^2>/2).
    L^2/r^2 <= -Lap as forms, so <L^2> <= 2 <r psi, T r psi> = 1 + 2 <r^2 (E - V)> <= 1 + 2 (2 sqrt(x) + c).
(6) Gaps. Sigma_g: certified_cell.gap_cell proves no excited Sigma_g level below beta on each cell
    [R0, R1] up to R = 29; g = beta - E_hi. Beyond 29, and for Pi_g everywhere: IMS in the electron
    coordinate z (switch over |z| <= l = R/4, so r_b >= R/4 where j_a lives) against hydrogen at each
    nucleus: second gerade level, and lowest m = 1 level, >= -1/8 - 4/R - pi^2/(2 R^2). Also on m = 1
    H >= -1/2 (C5.3b). E bounds: C2 points, E increasing in R; beyond R_last, E_lo = E_lo(R_last),
    E_hi = -1/2. Every bound in (4)-(6) is monotone in R on the tail, so its value at R_last covers it.
"""
from __future__ import annotations

import json
import sys
from fractions import Fraction as F
from pathlib import Path

import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import q0_stamped

set_compute_dps()

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parents[1]))
import certified_cell as CC  # noqa: E402
import certify_c2_envelope as ENV  # noqa: E402
import certify_c3_levels as C3  # noqa: E402
from certify_c5_expect import sqrt_up  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

MU = C3.MU
LIMIT = MU / 2
PI2_UP = F(22, 7) ** 2
WIT = HERE / "h2plus-hpos-large.witness.json"
BETAS = [F(-1, 5), F(-1, 4), F(-3, 10), F(-7, 20), F(-2, 5), F(-9, 20), F(-1, 2)]


def _dec(x: F, digits: int = 20) -> str:
    return mp.nstr(mp.mpf(x.numerator) / x.denominator, digits)


def e_bounds():
    out = {}
    for R, (hlo, hhi) in ENV.load():
        out[R] = (hlo / (R * R), hhi / (R * R))
    return out


def t_max(E_lo, E_hi):
    return min((E_hi - E_lo / s) / (1 - s) for s in (F(k, 20) for k in range(2, 20)))


def ims_level(R):
    """Lower bound on the second gerade and the lowest m = 1 level (electron IMS, l = R/4)."""
    return F(-1, 8) - 4 / R - PI2_UP / (2 * R * R)


def bounds(R, E_lo, E_hi, g_sig, g_pi):
    """W_par and W_perp/R^2 upper bounds at separation >= R (R used where the bound decreases in R)."""
    T = t_max(E_lo, E_hi)
    aE = -E_hi                                       # |E| >= |E_hi|
    tE = T - E_lo                                    # T + |E| <= T - E_lo
    c = R + R * R / 4 * tE
    sx = (1 + sqrt_up(1 + aE * (F(1, 2) + c))) / aE
    var = 32 * T - E_hi * E_hi
    w_par = (sqrt_up(sx * sx / 2) + sqrt_up(var / g_sig ** 3)) ** 2 / (R * R)
    L2 = 1 + 2 * (2 * sx + c)
    w_perp = L2 / (2 * g_pi) / (R * R)
    return T, w_par, w_perp


def run():
    E = e_bounds()
    grid = sorted(E)
    R_last = grid[-1]
    edges = [F(61, 10), F(13, 2)] + [F(k, 2) for k in range(14, 2 * int(R_last) + 1)]
    cells, worst_par, worst_perp = [], F(0), F(0)
    for R0, R1 in zip(edges, edges[1:]):
        assert R0 in E and R1 in E
        E_lo, E_hi = E[R0][0], E[R1][1]              # E increasing in R
        beta = None
        for b in BETAS:
            if CC.gap_cell(R0, R1, b):
                beta = b
                break
        assert beta is not None, ("no gap", R0, R1)
        g_sig = beta - E_hi
        g_pi = max(F(-1, 2), ims_level(R0)) - E_hi
        assert g_sig > 0 and g_pi > 0
        # the bounds below hold at every R in the cell: each is evaluated with R -> R0 in 1/R^2 and
        # with R -> R1 inside c (both worst cases)
        T, wp, wq = bounds_cell(R0, R1, E_lo, E_hi, g_sig, g_pi)
        cells.append({"R": [str(R0), str(R1)], "beta": str(beta), "T_max": _dec(T),
                      "W_par_max": _dec(wp), "W_perp_R2_max": _dec(wq)})
        worst_par, worst_perp = max(worst_par, wp), max(worst_perp, wq)
    # tail R >= R_last
    E_lo, E_hi = E[R_last][0], F(-1, 2)
    lvl = ims_level(R_last)
    g = lvl - E_hi
    assert g > 0
    T, wp, wq = bounds(R_last, E_lo, E_hi, g, max(g, F(-1, 2) - E_hi))
    tail = {"from": str(R_last), "gap": _dec(g), "T_max": _dec(T), "W_par_max": _dec(wp),
            "W_perp_R2_max": _dec(wq)}
    worst_par, worst_perp = max(worst_par, wp), max(worst_perp, wq)
    return cells, tail, worst_par, worst_perp


def bounds_cell(R0, R1, E_lo, E_hi, g_sig, g_pi):
    T = t_max(E_lo, E_hi)
    aE = -E_hi
    tE = T - E_lo
    c = R1 + R1 * R1 / 4 * tE
    sx = (1 + sqrt_up(1 + aE * (F(1, 2) + c))) / aE
    var = 32 * T - E_hi * E_hi
    w_par = (sqrt_up(sx * sx / 2) + sqrt_up(var / g_sig ** 3)) ** 2 / (R0 * R0)
    L2 = 1 + 2 * (2 * sx + c)
    w_perp = L2 / (2 * g_pi) / (R0 * R0)
    return T, w_par, w_perp


if __name__ == "__main__":
    cells, tail, wp, wq = run()
    ok = wp <= LIMIT and wq <= LIMIT
    out = {"computation": "h2plus-hpos-large", "issue": 16411, "arithmetic": "exact rationals",
           "range": "R >= 61/10", "limit_mu_over_2": _dec(LIMIT),
           "W_par_max": _dec(wp), "W_perp_R2_max": _dec(wq), "cells": cells, "tail": tail,
           "theorem": "for every R >= 61/10: W_par <= mu/2 and W_perp/R^2 <= mu/2 (so c >= 0, c_perp >= 0)",
           "assertions": [{"name": "W_par_below_mu_over_2", "passed": wp <= LIMIT},
                          {"name": "W_perp_R2_below_mu_over_2", "passed": wq <= LIMIT}]}
    out["allPassed"] = ok
    WIT.write_text(json.dumps(q0_stamped(out, "independent",
        reason="reads no value of q0: exact rational H2+ H_pos bound on R >= 61/10 in atomic units"), indent=2, default=_mpf_strict_json_default) + "\n")
    print(json.dumps({k: out[k] for k in ("W_par_max", "W_perp_R2_max", "tail", "allPassed")}, indent=2, default=_mpf_strict_json_default))
    sys.exit(0 if ok else 1)
