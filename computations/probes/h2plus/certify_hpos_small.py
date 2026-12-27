#!/usr/bin/env python3
"""H_pos for R < 3/5 (issue 16411): W_par <= mu/2 and W_perp / R^2 <= mu/2 there.

Exact rationals. Notation as in certify_hpos_large.py; R_op = (H - E)^-1 Q on the relevant sector.

(1) Hardy route, W_par. d_R psi = -R_op Q (d_R V) psi, so W_par = <phi, R_op^3 phi> <= X / g^2 with
    X = <phi, R_op phi> = sup_chi [2 <chi, phi> - <chi, (H - E) chi>] (chi in Q Sigma_g).
    |d_R (1/r_K)| <= 1/(2 r_K^2) and Hardy (|chi/r_K| <= 2 |grad chi|) give
    |<chi, phi>| <= |grad chi| (a_a + a_b), (a_a + a_b)^2 = 4 <r_a^-2> <= 32 T.
    (H - E) >= g on Q Sigma_g and (H - E) >= (1-s)|grad chi|^2/2 - c0, c0 = E_hi - E_lo/s
    (inf (sT + V) >= E_lo/s, scaling and Lieb-Simon); their convex combination with weight
    c0/(g + c0) gives (H - E) >= kappa |grad chi|^2, kappa = (1-s) g / (2 (g + c0)). So X <= 32T/kappa.
(2) W_perp. Rotating the nuclei: L_x psi = i R_Pi w psi with w = (y d_z - z d_y) V, and
    |w| <= sum_K (R/2) rho / r_K^3 <= sum_K (R/2) / r_K^2 (rho, the distance to the axis, is <= r_K).
    The same chain gives W_perp = <w psi, R_Pi^3 w psi> <= R^2 32 T / (kappa_Pi g_Pi^2), so
    W_perp / R^2 <= 32 T / (kappa_Pi g_Pi^2), with g_Pi = -1/2 - E_hi (C5.3b: H >= -1/2 on m = 1).
(3) Dilation route, W_par, and the <L^2> route, W_perp (certify_hpos_large.py (1)-(5)); the smaller
    of the two bounds is used for each.
(4) Inputs per cell [R0, R1]: Sigma_g gap level beta from gap_small.py (validated radial shooting;
    below R = 1/50 the united-atom bound -1/(2(1 - 8R))). E_hi(R1): 1s trial of exponent z about the
    midpoint, E <= z^2/2 - 2 (1/A - e^{-2zA} (z + 1/A)), A = R/2. E_lo(R0): energy_small.e_lower
    (validated shooting), or -2 below R = 1/50; C2 points from R = 2/5. E is increasing in R.
(5) T <= -E_lo: the dilation identity's expectation in psi with Hellmann-Feynman gives the virial
    relation T = -E - R E'(R), and E' >= 0 (Lieb-Simon monotonicity; E is analytic in R).
"""
from __future__ import annotations

import json
import os
import sys
from concurrent.futures import ProcessPoolExecutor
from fractions import Fraction as F
from pathlib import Path

import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import q0_stamped

set_compute_dps()

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import certify_c2_envelope as ENV  # noqa: E402
import certify_c3_levels as C3  # noqa: E402
import certify_c3_lower as C3L  # noqa: E402
import energy_small as ES  # noqa: E402
import gap_small as GS  # noqa: E402
from certify_c5_expect import sqrt_up  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

MU = C3.MU
LIMIT = MU / 2
WIT = HERE / "h2plus-hpos-small.witness.json"
SS = [F(k, 20) for k in range(1, 20)]


def _dec(x: F, digits: int = 20) -> str:
    return mp.nstr(mp.mpf(x.numerator) / x.denominator, digits)


def e_hi_trial(R):
    A = F(R) / 2
    best = None
    for z in (F(150 + 2 * k, 100) for k in range(30)):
        ehi = C3L.exp_bounds(-2 * z * A)[1]
        e = z * z / 2 - 2 * (1 / A - ehi * (z + 1 / A))
        best = e if best is None or e < best else best
    return best


def t_max(E_lo, E_hi):
    # virial: T = -E - R E'(R) <= -E <= -E_lo (E' >= 0); scaling bound as a fallback
    return min([-E_lo] + [(E_hi - E_lo / s) / (1 - s) for s in SS])


def kappa(g, E_lo, E_hi):
    best = F(0)
    for s in SS:
        c0 = E_hi - E_lo / s
        k = (1 - s) / 2 if c0 <= 0 else (1 - s) * g / (2 * (g + c0))
        best = max(best, k)
    return best


def bounds(R0, R1, beta, E_lo, E_hi):
    g = beta - E_hi
    g_pi = F(-1, 2) - E_hi
    assert g > 0 and g_pi > 0
    T = t_max(E_lo, E_hi)
    w_hardy = 32 * T / (kappa(g, E_lo, E_hi) * g * g)
    # dilation route
    aE, tE = -E_hi, T - E_lo
    c = R1 + R1 * R1 / 4 * tE
    sx = (1 + sqrt_up(1 + aE * (F(1, 2) + c))) / aE
    var = 32 * T - E_hi * E_hi
    w_dil = (sqrt_up(sx * sx / 2) + sqrt_up(var / g ** 3)) ** 2 / (R0 * R0) if R0 > 0 else None
    w_par = w_hardy if w_dil is None else min(w_hardy, w_dil)
    w_perp = 32 * T / (kappa(g_pi, E_lo, E_hi) * g_pi * g_pi)
    if R0 > 0:  # <L^2> route, certify_hpos_large.py (5)
        w_perp = min(w_perp, (1 + 2 * (2 * sx + c)) / (2 * g_pi) / (R0 * R0))
    return T, g, w_par, w_perp


def _load_c2():
    return {R: (hlo / (R * R), hhi / (R * R)) for R, (hlo, hhi) in ENV.load()}


def _eval_united_atom():
    # R in (0, 1/50]: united-atom gap, E in [-2, E_hi(1/50)]
    R_b = F(1, 50)
    E_hi = e_hi_trial(R_b)
    beta = GS.united_atom_level(R_b)
    T, g, wp, wq = bounds(F(0), R_b, beta, F(-2), E_hi)
    row = {"R": ["0", str(R_b)], "beta": _dec(beta), "g": _dec(g), "T": _dec(T),
           "W_par": _dec(wp), "W_perp_R2": _dec(wq)}
    return row, wp, wq


def _eval_cell(args):
    cell, c2 = args
    R0, R1 = F(cell["R"][0]), F(cell["R"][1])
    beta = F(cell["beta"])
    E_hi = c2[R1][1] if R1 in c2 else e_hi_trial(R1)
    if R0 in c2:
        E_lo = c2[R0][0]
    else:
        E_lo = ES.e_lower(R0, e_hi_trial(R0), F(1, 1000))
        assert E_lo is not None, ("no E_lo", R0)
        E_lo = max(E_lo, F(-2))  # E(R) >= E(0) = -2 (He+), monotonicity
    T, g, wp, wq = bounds(R0, R1, beta, E_lo, E_hi)
    row = {"R": [str(R0), str(R1)], "beta": _dec(beta), "g": _dec(g), "T": _dec(T),
           "W_par": _dec(wp), "W_perp_R2": _dec(wq)}
    return row, wp, wq


def run():
    gw = json.loads((HERE / "h2plus-gap-small.witness.json").read_text())
    c2 = _load_c2()
    row0, worst_par, worst_perp = _eval_united_atom()
    rows = [row0]
    tasks = [(cell, c2) for cell in gw["cells"]]
    n_workers = min(os.cpu_count() or 1, len(tasks))
    if n_workers > 1:
        with ProcessPoolExecutor(max_workers=n_workers) as ex:
            results = list(ex.map(_eval_cell, tasks))
    else:
        results = [_eval_cell(t) for t in tasks]
    for row, wp, wq in results:
        rows.append(row)
        worst_par, worst_perp = max(worst_par, wp), max(worst_perp, wq)
    return rows, worst_par, worst_perp


def _write_witness(rows, wp, wq):
    ok = wp <= LIMIT and wq <= LIMIT
    out = {"computation": "h2plus-hpos-small", "issue": 16411, "arithmetic": "exact rationals",
           "range": "0 < R <= 3/5", "limit_mu_over_2": _dec(LIMIT), "W_par_max": _dec(wp),
           "W_perp_R2_max": _dec(wq), "cells": rows,
           "theorem": "for every 0 < R <= 3/5: W_par <= mu/2 and W_perp/R^2 <= mu/2 (so c >= 0, c_perp >= 0)",
           "assertions": [{"name": "W_par_below_mu_over_2", "passed": wp <= LIMIT},
                          {"name": "W_perp_R2_below_mu_over_2", "passed": wq <= LIMIT}]}
    out["allPassed"] = ok
    WIT.write_text(json.dumps(q0_stamped(out, "independent",
        reason="reads no value of q0: exact rational H2+ H_pos bound on 0 < R <= 3/5 in atomic units"), indent=1, default=_mpf_strict_json_default) + "\n")
    print(json.dumps({k: out[k] for k in ("W_par_max", "W_perp_R2_max", "allPassed")}, default=_mpf_strict_json_default))
    return ok


if __name__ == "__main__":
    if len(sys.argv) == 5 and sys.argv[1] == "--chunk":
        start, end = int(sys.argv[2]), int(sys.argv[3])
        cache_path = Path(sys.argv[4])
        gw = json.loads((HERE / "h2plus-gap-small.witness.json").read_text())
        c2 = _load_c2()
        cache = json.loads(cache_path.read_text()) if cache_path.exists() else {}
        if "united" not in cache:
            row0, wp0, wq0 = _eval_united_atom()
            cache["united"] = {"row": row0, "wp": f"{wp0.numerator}/{wp0.denominator}",
                               "wq": f"{wq0.numerator}/{wq0.denominator}"}
        for idx in range(start, min(end, len(gw["cells"]))):
            row, wp, wq = _eval_cell((gw["cells"][idx], c2))
            cache[str(idx)] = {"row": row, "wp": f"{wp.numerator}/{wp.denominator}",
                               "wq": f"{wq.numerator}/{wq.denominator}"}
            cache_path.write_text(json.dumps(cache, indent=1, default=_mpf_strict_json_default) + "\n")
        print(f"chunk {start}..{min(end, len(gw['cells']))} done")
        sys.exit(0)
    elif len(sys.argv) == 3 and sys.argv[1] == "--assemble":
        gw = json.loads((HERE / "h2plus-gap-small.witness.json").read_text())
        cache = json.loads(Path(sys.argv[2]).read_text())
        u = cache["united"]
        rows = [u["row"]]
        worst_par, worst_perp = F(u["wp"]), F(u["wq"])
        for idx in range(len(gw["cells"])):
            rec = cache[str(idx)]
            rows.append(rec["row"])
            worst_par = max(worst_par, F(rec["wp"]))
            worst_perp = max(worst_perp, F(rec["wq"]))
        ok = _write_witness(rows, worst_par, worst_perp)
        sys.exit(0 if ok else 1)
    else:
        rows, wp, wq = run()
        ok = _write_witness(rows, wp, wq)
        sys.exit(0 if ok else 1)
