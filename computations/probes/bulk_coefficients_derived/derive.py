#!/usr/bin/env python3
"""Derived bulk coefficients of arm_4's TFCG cell count (PREREGISTRATION.md). mpmath, no AME, no fit to data.

Runs the production producer's source up to its cell-weight definitions (nothing is written), then:
  a_vol_inf = per-site cell energy (each cell split equally among its vertices) at the central sites of large
              clusters (A = 1000, 2000), ordered isospin (p_pref = protons);
  E(A)      = the same cell count summed directly on the eight heavy shells (and production's spline at Z = A/2);
  S(A)      = a_vol_inf A - E(A);  V1: S = a_surf A^(2/3);  V2: S = a_surf A^(2/3) + a_curv A^(1/3).
Both production weights (w_oct = b rho^4) and O1 (w_oct = n_eff(1) w_tet) are reported.
Usage: derive.py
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
COMP = HERE.parents[1]
NUC = COMP / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
sys.path[:0] = [str(NUC), str(COMP), str(COMP / "substrate")]
from _precision import set_compute_dps  # noqa: E402

set_compute_dps(85)

src = PROD.read_text(encoding="utf-8")
anchor = "    fcc_pts = build_fcc_shell_ordering(340)\n"
assert src.count(anchor) == 1
src = src.replace(anchor, "    _H.update(locals())\n    raise _Stop()\n" + anchor, 1)
src = src.replace('if __name__ == "__main__":\n    raise SystemExit(main())', "")


class _Stop(Exception):
    pass


g = {"__name__": "bulk_coeff_probe", "__file__": str(PROD), "_H": {}, "_Stop": _Stop}
exec(compile(src, str(PROD), "exec"), g)
try:
    g["main"]()
except _Stop:
    pass
H = g["_H"]
mp = g["mp"]
W = {k: H[k] for k in ("b_pair", "b_like", "w_face", "w_tet", "w_hinge", "w_oct")}
OT = json.loads((COMP / "probes" / "octahedral_tv_weight" / "octahedral-tv.witness.json").read_text())
NEFF1 = mp.mpf([u for u in OT["uniform"] if u["j"] == 1][0]["n_eff_full"])
shares = {k: H["z_markov"] * (H["q_half_inv"] ** k) for k in range(5)}
build = g["build_tfcg_oct_complex"]
order = g["build_fcc_shell_ordering"]
SHELLS = g["HEAVY_FCC_SHELLS"]
one = mp.mpf(1)


def cells(A, pts_all, w_oct):
    """Per-site energy density and total, ordered isospin."""
    comp = build(A, pts_all, {})
    pts = comp["pts"]
    p = [one if (x % 2, y % 2, z % 2) in ((0, 0, 0), (1, 1, 0)) else mp.mpf(0) for (x, y, z) in pts]
    rho = [mp.mpf(0)] * A
    bd = W["b_pair"] - W["b_like"]
    for (u, v) in comp["edges"]:
        sh = one if (comp["deg"][u] <= 3 and comp["deg"][v] <= 3) else shares[comp["edge_nt"][(u, v)] + comp["edge_no"][(u, v)]]
        e = sh * (W["b_like"] + (p[u] * (1 - p[v]) + (1 - p[u]) * p[v]) * bd)
        rho[u] += e / 2
        rho[v] += e / 2
    for i, j, k, cf in comp["tri_caps"]:
        e = W["w_face"] * cf * (1 - (p[i] * p[j] * p[k] + (1 - p[i]) * (1 - p[j]) * (1 - p[k])))
        for x in (i, j, k):
            rho[x] += e / 3
    for i, j, k, m, ct in comp["tet_caps"]:
        n_p = p[i] + p[j] + p[k] + p[m]
        e = W["w_tet"] * ct * (one if n_p == 2 else 0)
        for x in (i, j, k, m):
            rho[x] += e / 4
    for u, v, wa, wb, wc, wd, ch in comp["hinge_caps"]:
        qu, qv = 1 - p[u], 1 - p[v]
        e = W["w_hinge"] * ch * ((qu * qv) * (p[wa] * p[wb]) * (p[wc] * p[wd])
                                 + (p[u] * qv + qu * p[v]) * (p[wa] * (1 - p[wb]) + (1 - p[wa]) * p[wb])
                                 * (p[wc] * (1 - p[wd]) + (1 - p[wc]) * p[wd])
                                 + (p[u] * p[v]) * ((1 - p[wa]) * (1 - p[wb])) * ((1 - p[wc]) * (1 - p[wd])))
        for x in (u, v, wa, wb, wc, wd):
            rho[x] += e / 6
    # octahedra: rebuild per-octahedron caps to distribute (oct_caps_sum is the total)
    idx = {pt: i for i, pt in enumerate(pts)}
    oct_tot = mp.mpf(0)
    cents = {(x + a, y + b, z + c) for (x, y, z) in pts for (a, b, c) in ((1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1))}
    deg = comp["deg"]
    for cx, cy, cz in cents:
        six = [(cx + 1, cy, cz), (cx - 1, cy, cz), (cx, cy + 1, cz), (cx, cy - 1, cz), (cx, cy, cz + 1), (cx, cy, cz - 1)]
        if all(s in idx for s in six):
            ids = [idx[s] for s in six]
            den = 1
            for i in ids:
                den *= max(3, deg[i])
            cap = (mp.mpf(3) ** 6 / den) ** (one / 6)
            oct_tot += cap
            for i in ids:
                rho[i] += w_oct * cap / 6
    assert abs(oct_tot - comp["oct_caps_sum"]) < mp.mpf("1e-20") * (1 + oct_tot)
    return comp, rho


def central(comp, rho, frac=mp.mpf(1) / 3):
    pts = comp["pts"]
    c = [sum(pt[i] for pt in pts) / len(pts) for i in range(3)]
    r2 = [sum((pt[i] - c[i]) ** 2 for i in range(3)) for pt in pts]
    R2 = max(r2)
    sel = [rho[i] for i in range(len(pts)) if r2[i] <= (frac ** 2) * R2]
    return mp.fsum(sel) / len(sel), max(sel) - min(sel), len(sel)


out = {"weights_MeV": W, "n_eff_O1": NEFF1}
big = order(2000)
for label, w_oct in (("production", W["w_oct"]), ("O1", NEFF1 * W["w_tet"])):
    res = {}
    for A in (1000, 2000):
        comp, rho = cells(A, big, w_oct)
        mean, spread, n = central(comp, rho)
        res[f"a_vol_inf_A{A}"] = {"mean": mean, "spread": spread, "n_central": n}
    a_inf = res["a_vol_inf_A2000"]["mean"]
    pts340 = order(340)
    rows = []
    for A in SHELLS:
        comp, rho = cells(A, pts340, w_oct)
        E = mp.fsum(rho)
        rows.append({"A": A, "E_direct": E, "n_p_pref": sum(1 for (x, y, z) in comp["pts"] if (x % 2, y % 2, z % 2) in ((0, 0, 0), (1, 1, 0))),
                     "S": a_inf * A - E})
    # V1: S = a_s A^(2/3); V2: S = a_s A^(2/3) + a_c A^(1/3)
    x23 = [mp.mpf(r["A"]) ** (mp.mpf(2) / 3) for r in rows]
    x13 = [mp.mpf(r["A"]) ** (mp.mpf(1) / 3) for r in rows]
    S = [r["S"] for r in rows]
    a_s1 = mp.fsum(a * b for a, b in zip(x23, S)) / mp.fsum(a * a for a in x23)
    rel = [s / (a_s1 * x) - 1 for s, x in zip(S, x23)]
    M = mp.matrix([[a, b] for a, b in zip(x23, x13)])
    y = mp.matrix(S)
    c = mp.lu_solve(M.T * M, M.T * y)
    r = y - M * c
    s2 = sum(v ** 2 for v in r) / (len(S) - 2)
    cov = s2 * (M.T * M) ** -1
    res.update({"a_vol_inf": a_inf, "shells": rows,
                "V1": {"a_surf": a_s1, "rel_scatter_max": max(abs(v) for v in rel)},
                "V2": {"a_surf": c[0], "a_curv": c[1], "se_a_surf": mp.sqrt(cov[0, 0]), "se_a_curv": mp.sqrt(cov[1, 1]),
                       "rms_MeV": mp.sqrt(s2)}})
    out[label] = res
    print(label, mp.nstr(a_inf, 10), {k: mp.nstr(v["mean"], 10) + "/" + mp.nstr(v["spread"], 3) for k, v in res.items() if k.startswith("a_vol_inf_A")},
          "V1", mp.nstr(a_s1, 6), mp.nstr(res["V1"]["rel_scatter_max"], 3), "V2", mp.nstr(c[0], 6), mp.nstr(c[1], 6), "+-", mp.nstr(res["V2"]["se_a_curv"], 3), flush=True)
(HERE / "derive.json").write_text(json.dumps(out, indent=1, default=lambda x: mp.nstr(x, 12)) + "\n")
