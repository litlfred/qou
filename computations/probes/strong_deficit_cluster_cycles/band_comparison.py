#!/usr/bin/env python3
"""Attack 1 band comparison (PREREGISTRATION.md, A1-P1..P3). Diagnostic only, nothing wired.

R_pred = (B_prod + Cc + (edge_unc/2)(F - 1)) / (B_prod + Cc), F = 1 + (n_t c3 + n_tet c4)/n_e.
Coefficients come from cluster_coefficients.out.json (exact cup-cap traces); AME enters only
R_obs. Preregistered arm: binomial c3bar, c4bar and n_tet in {0, n_t/4}. Secondary arms (not
preregistered, reported as extra): the production complex's own tetrahedron count, and
composition-resolved c3/c4 on each actual triangle and tetrahedron.

Usage: band_comparison.py [coefficient json] [output json]; defaults are the preregistered files.
route_average_coefficients.out.json gives the route-averaged rerun (not preregistered).
"""
from __future__ import annotations

import json
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
import os
import sys
from statistics import median

HERE = os.path.dirname(os.path.abspath(__file__))
R = os.path.join(HERE, "..", "..", "..")
COMP = os.path.join(R, "computations")
sys.path[:0] = [COMP, os.path.join(COMP, "substrate"), os.path.join(R, "tools", "qou-substrate", "python"),
                os.path.join(R, "tools", "pyhecke", "python")]
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps(30)
from qou_substrate.constants import q_at, M_E_MEV  # noqa: E402
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa: E402
import mass_table_comprehensive as M  # noqa: E402

F = lambda x: mp.mpf(str(x))  # noqa: E731
rows = json.load(open(os.path.join(COMP, "probes", "binding_error_budget", "rows_cache.json")))["rows"]
COEF = sys.argv[1] if len(sys.argv) > 1 else "cluster_coefficients.out.json"
OUT = sys.argv[2] if len(sys.argv) > 2 else "band_comparison.out.json"
coef = json.load(open(os.path.join(HERE, COEF)))["summary"]
q = q_at(30)
mpp = M.borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"]
ev = TetrahedralSimplicialEvaluator(q, F(M_E_MEV), mpp, max_a=430)
BANDS = [(16, 40), (41, 90), (91, 150), (151, 250)]


def key(ps):
    return "p" * ps[0] + "n" * ps[1]


cache = {}
res = {}
for arm_name, cf in coef.items():
    if not arm_name.endswith("uniform"):
        continue
    if "j" in str(cf["c4bar"]):  # a K4 cluster ratio is negative: no real c4, arm has no readout
        print(arm_name, "  skipped: c4bar is not real (a K4 trace ratio is negative)")
        continue
    c3b, c4b = F(cf["c3bar"]), F(cf["c4bar"])
    c3, c4 = {k: F(v) for k, v in cf["c3"].items()}, {k: F(v) for k, v in cf["c4"].items()}
    acc = {b: {"obs": [], "pre0": [], "pre4": [], "tetcount": [], "resolved": []} for b in BANDS}
    for r in rows:
        Z, N = r["Z"], r["N"]; A = Z + N
        band = next((b for b in BANDS if b[0] <= A <= b[1]), None)
        if band is None:
            continue
        if A not in cache:
            cache[A] = ev.complex_for_a(A)
        comp = cache[A]
        pp, npf = comp["p_pref"], comp["n_pref"]
        is_p = [False] * A
        for i in (pp[:Z] if Z <= len(pp) else pp + npf[: Z - len(pp)]):
            is_p[i] = True
        bprod, Cc, eh = F(r["Bwit"]), F(r["Cc"]), F(r["edge_unc"]) / 2
        ne, nt, ntet = F(r["n_e"]), F(r["n_t"]), F(len(comp["tet_caps"]))
        strong = bprod + Cc

        def rp(fm1):
            return (strong + eh * fm1) / strong

        acc[band]["obs"].append((F(r["Bame"]) + Cc) / strong)
        acc[band]["pre0"].append(rp(nt * c3b / ne))
        acc[band]["pre4"].append(rp((nt * c3b + nt / 4 * c4b) / ne))
        acc[band]["tetcount"].append(rp((nt * c3b + ntet * c4b) / ne))
        s3 = mp.fsum(c3[key((sum(is_p[x] for x in t[:3]), 3 - sum(is_p[x] for x in t[:3])))] for t in comp["tri_caps"])
        s4 = mp.fsum(c4[key((sum(is_p[x] for x in t[:4]), 4 - sum(is_p[x] for x in t[:4])))] for t in comp["tet_caps"])
        acc[band]["resolved"].append(rp((s3 + s4) / ne))
    out = {}
    for b in BANDS:
        out[f"{b[0]}-{b[1]}"] = {k: mp.nstr(median(v) - 1, 15) for k, v in acc[b].items()} | {"n": len(acc[b]["obs"])}
    res[arm_name] = out
    print(arm_name, "  (median R - 1 by band)")
    print(f"  {'band':8s} {'n':>5s} {'observed':>9s} {'pre n_tet=0':>12s} {'pre n_t/4':>10s} {'tet count':>10s} {'resolved':>9s}")
    for bk, v in out.items():
        f = lambda k: mp.nstr(mp.mpf(v[k]), 4)  # noqa: E731
        print(f"  {bk:8s} {v['n']:5d} {f('obs'):>9s} {f('pre0'):>12s} {f('pre4'):>10s} {f('tetcount'):>10s} {f('resolved'):>9s}")
json.dump(res, open(os.path.join(HERE, OUT), "w"), indent=1, default=_mpf_strict_json_default)
