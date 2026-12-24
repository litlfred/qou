#!/usr/bin/env python3
"""Diagnostic (scope a, NOT wired, a scan is a fit): is the spacing SHAPE d(A) or only its SCALE what moves composite Q_beta-?
For each shape, d_s(A) = s * shape(A) over a coarse scale grid; report the best median |dQ|/Q and its scale.
Shapes: radius (A*d const), fixed omega matched to radius at A=40, and radius * (A/40)^p for p = -0.5, -0.25, +0.25, +0.5.
"""
import json, sys
from pathlib import Path
from mpmath import mp, mpf
from qou_substrate.witness import _mpf_strict_json_default
sys.path.insert(0, str(Path(__file__).parent))
import spacing_radius_law_probe as P
P.DIAG = True
score, var = P.main()
shapes = {"radius": var["radius"], "fixed40": var["fixed40"]}
for p in ("-0.5", "-0.25", "0.25", "0.5"):
    shapes[f"radius*(A/40)^{p}"] = (lambda a, p=mpf(p): var["radius"](a) * (mpf(a) / 40) ** p)
out = {}
for name, f in shapes.items():
    best = None
    for s in ("0.05", "0.1", "0.15", "0.2", "0.3", "0.4", "0.5", "0.7", "1.0"):
        sc = mpf(s)
        r = score(lambda a, f=f, sc=sc: sc * f(a))
        v = (r["_q"], s, r["qbeta_median_pct"], r["bind_median_pct"])
        if best is None or v[0] < best[0]:
            best = v
    out[name] = {"best_scale": best[1], "qbeta_median_pct": best[2], "binding_median_pct": best[3]}
    print(name, out[name], flush=True)
json.dump(out, open(Path(__file__).parent / "shape_vs_scale.json", "w"), indent=1, default=_mpf_strict_json_default)
