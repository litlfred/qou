#!/usr/bin/env python3
"""D6 (addendum 13): split the derived bulk pair (a_vol_inf, a_surf^W) by cell class.

For each class alone (other weights zero; caps and placement unchanged) it reads the bulk density on the (111) slab's
mid-plane and the facet energies sigma(100), sigma(110), sigma(111) on wulff.py's slabs (T = 8, L = 7, c = 3).
With the production Wulff shape held fixed, s_c = a_surf^W * sum_f e_f sigma_f,c / sigma_f (first order exact).
mpmath; no AME, no fit; nothing is rescaled. Usage: d6.py
"""
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
_src = (HERE / "wulff.py").read_text(encoding="utf-8")
_cut = "\nout = {}\n"
assert _src.count(_cut) == 1
ns = {"__file__": str(HERE / "wulff.py"), "__name__": "wulff_prelude"}
exec(compile(_src.split(_cut)[0], str(HERE / "wulff.py"), "exec"), ns)
mp, cells, W, slab, FACETS = ns["mp"], ns["cells"], ns["W"], ns["slab"], ns["FACETS"]
WJ = json.loads((HERE / "wulff.json").read_text())["production"]
A_SURF = mp.mpf(WJ["a_surf_W"])
E_F = {f: mp.mpf(v) for f, v in WJ["facet_energy_share"].items()}
SIG = {f: mp.mpf(v) for f, v in WJ["sigma_MeV_per_u2"].items()}
FULL = dict(W)
CLASSES = {"bond": ("b_pair", "b_like"), "face": ("w_face",), "tet": ("w_tet",), "hinge": ("w_hinge",), "oct": ("w_oct",)}
T, L, C = 8, 7, 3


def slab_rho(fac, w_oct):
    pts, frac, cell_area = slab(fac, T, L)
    comp, rho = cells(len(pts), pts, w_oct)
    col = [i for i, (fa, fb, _h) in enumerate(frac) if -C <= fa < C and -C <= fb < C]
    return rho, frac, col, cell_area


def run(keys):
    for k in W:
        W[k] = FULL[k] if k in keys else mp.mpf(0)
    w_oct = FULL["w_oct"] if "w_oct" in keys else mp.mpf(0)
    per = {}
    for fac in FACETS:
        per[fac] = slab_rho(fac, w_oct)
    rho, frac, col, _ = per["111"]
    mid = [rho[i] for i in col if frac[i][2] == T // 2]
    v = mp.fsum(mid) / len(mid)
    sig = {}
    for fac, (rho, frac, col, area) in per.items():
        sig[fac] = mp.fsum(v - rho[i] for i in col) / (2 * (2 * C) ** 2 * area)
    s = A_SURF * mp.fsum(E_F[f] * sig[f] / SIG[f] for f in FACETS)
    return {"v": v, "mid_spread": max(mid) - min(mid), "sigma": sig, "s": s, "r": s / v if v else None}


out = {"R_star": (mp.mpf("0.0479") * A_SURF) / (mp.mpf("0.0208") * mp.mpf("15.3787651787")), "classes": {}}
for c, keys in CLASSES.items():
    out["classes"][c] = run(keys)
    e = out["classes"][c]
    print(c, "v", mp.nstr(e["v"], 10), "s", mp.nstr(e["s"], 10), "r", mp.nstr(e["r"], 6) if e["r"] else None, flush=True)
tot = run(tuple(FULL))
out["total"] = tot
out["checks"] = {"sum_v_minus_total": mp.fsum(e["v"] for e in out["classes"].values()) - tot["v"],
                 "sum_sigma_minus_total": {f: mp.fsum(e["sigma"][f] for e in out["classes"].values()) - tot["sigma"][f] for f in FACETS},
                 "total_v_minus_a_vol_inf": tot["v"] - mp.mpf("15.3787651787"),
                 "total_s_minus_a_surf_W": tot["s"] - A_SURF}
print("total v", mp.nstr(tot["v"], 12), "s", mp.nstr(tot["s"], 12), "R*", mp.nstr(out["R_star"], 6), flush=True)
(HERE / "d6.json").write_text(json.dumps(out, indent=1, default=lambda x: mp.nstr(x, 15)) + "\n")
