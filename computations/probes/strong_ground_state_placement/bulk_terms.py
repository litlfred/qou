#!/usr/bin/env python3
"""Diagnostic: bulk (volume) and surface coefficient of each strong term at N = Z, p_pref (L1_0) placement,
one density + octahedra + TF base. Fit of term/A on A^(-1/3) over A = 120..428; a diagnostic, not a rule."""
import importlib.util
from pathlib import Path
import numpy as np
HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("pr", HERE / "probe.py"); m = importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
As = [120, 160, 200, 240, 280, 320, 360, 400, 428]
T = {k: [] for k in ("pn_edges", "like_edges", "faces", "tets", "hinges", "octahedra")}
for a in As:
    z = a // 2; s = m.pref_placement(a, z); d = m.arrays(a); E = d["E"]; mixed = s[E[:, 0]] != s[E[:, 1]]
    T["pn_edges"].append(np.dot(d["sh"], d["b"] * mixed) / a); T["like_edges"].append(np.dot(d["sh"], d["bl"] * (~mixed)) / a)
    cf = s[d["F"]].sum(1); T["faces"].append(d["wf"] * np.dot(d["fc"], (cf == 1) | (cf == 2)) / a)
    t2 = s[d["T"]].sum(1) == 2; T["tets"].append(d["wt"] * np.dot(d["tc"], t2) / a)
    T["hinges"].append(d["wh"] * np.dot(d["hc"], t2[d["H"][:, 0]] & t2[d["H"][:, 1]]) / a)
    T["octahedra"].append(float(m.O.oct_term(z, a - z, "OV-any")) / a)
mp = m.mp
def _line(xs, ys):
    """intercept and slope of the least-squares line, in mpmath (exact closed form)."""
    n = len(xs); mx = mp.fsum(xs) / n; my = mp.fsum(ys) / n
    b = mp.fsum((x - mx) * (y - my) for x, y in zip(xs, ys)) / mp.fsum((x - mx) ** 2 for x in xs)
    return my - b * mx, b

x = [1 / mp.cbrt(a) for a in As]; tot = mp.mpf(0)
for k, v in T.items():
    c0, c1 = _line(x, [mp.mpf(repr(float(t))) for t in v]); tot += c0
    print(f"{k:11s} bulk {mp.nstr(c0, 4)}  surface {mp.nstr(-c1, 4)} MeV")
print(f"total bulk {mp.nstr(tot, 5)} MeV per nucleon")
