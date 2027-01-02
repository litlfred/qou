#!/usr/bin/env python3
"""D4 comparison (addendum 10): site-sum (WXLT) minus ball (W) Coulomb alpha step, split into Z step and A step.

Reads the D4 blocks of score-W.json and score-WXLT.json (written by score.py) and prints band medians. mpmath on the
stored values; no grid, no fit. Usage: d4_compare.py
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
sys.path[:0] = [str(HERE.parent / "coulomb_fcc_site_radii"), str(HERE.parents[1])]
import mpmath as mp  # noqa: E402
import sitesum  # noqa: E402,F401  (puts the substrate on the path)
from _precision import set_compute_dps  # noqa: E402

set_compute_dps()
W = json.loads((HERE / "score-W.json").read_text())["D4"]
X = json.loads((HERE / "score-WXLT.json").read_text())["D4"]
BANDS = {"100-150": (100, 150), "151-208": (151, 208), ">208": (209, 999)}


def med(v):
    v = sorted(v)
    m = len(v) // 2
    return v[m] if len(v) % 2 else (v[m - 1] + v[m]) / 2


def g(d, k, f):
    return mp.mpf(d["per_decay"][k][f])


out = {}
for b, (lo, hi) in BANDS.items():
    ks = [k for k in X["per_decay"] if k in W["per_decay"] and lo <= sum(map(int, k.split(","))) <= hi]
    out[b] = {
        "n": len(ks),
        "dEC_ball": med([g(W, k, "dEC") for k in ks]),
        "dEC_site_minus_ball": med([g(X, k, "dEC") - g(W, k, "dEC") for k in ks]),
        "Zstep_site_minus_ball": med([g(X, k, "Zstep") - g(W, k, "Zstep") for k in ks]),
        "Astep_site_minus_ball": med([g(X, k, "Astep") - g(W, k, "Astep") for k in ks]),
        "f_site_over_f_ball": med([g(X, k, "f_parent") / g(W, k, "f_parent") for k in ks]),
        "r_alpha_WXLT_he4_at_ame": mp.mpf(X["r_alpha_he4_at_ame"][b]),
    }
(HERE / "d4.json").write_text(json.dumps(out, indent=1, default=lambda v: mp.nstr(v, 15)) + "\n")
print(json.dumps(out, indent=1, default=lambda v: mp.nstr(v, 5)))
