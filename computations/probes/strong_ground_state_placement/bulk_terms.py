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
x = np.array(As) ** (-1 / 3); tot = 0.0
for k, v in T.items():
    c = np.polyfit(x, v, 1); tot += c[1]; print(f"{k:11s} bulk {c[1]:.3f}  surface {-c[0]:.3f} MeV")
print(f"total bulk {tot:.3f} MeV per nucleon")
