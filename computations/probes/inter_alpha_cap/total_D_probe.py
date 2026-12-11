#!/usr/bin/env python3
"""Full D(n alpha) under capped edges (PREREGISTRATION-total-D.md). Scope (a); nothing wired. Reuses he4_probe.total."""
import json, sys, importlib.util
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
from pathlib import Path
import mpmath as mp
HERE = Path(__file__).resolve().parent; COMP = HERE.parents[1]
spec = importlib.util.spec_from_file_location("he4", str(COMP / "probes" / "he4_deficit" / "he4_probe.py"))
src = (COMP / "probes" / "he4_deficit" / "he4_probe.py").read_text()
src = src.split("def solve")[0]   # definitions only; no main body
ns = {"__file__": str(COMP / "probes" / "he4_deficit" / "he4_probe.py")}
exec(compile(src, "he4_defs", "exec"), ns)
total, ame_d = ns["total"], ns["ame_d"]
half = mp.mpf(1) / 2
nuc = {4: (2, 2), 8: (4, 4), 12: (6, 6), 16: (8, 8), 20: (10, 10)}
rules = {"S0 production": dict(s=half, cap_edges=False), "E-cap share1": dict(s=1, cap_edges=True), "E-cap uncapped-cells": dict(s=1, cap_edges=True, cap_cells=False)}
res = {}
for name, kw in rules.items():
    B = {a: total(*zn, **kw)[0] for a, zn in nuc.items()}
    err = {a: B[a] - ame_d[nuc[a]] for a in nuc}
    row = {}
    for a in (8, 12, 16, 20):
        Dm = B[a] - (a // 4) * B[4]; Da = ame_d[nuc[a]] - (a // 4) * ame_d[nuc[4]]
        row[a] = dict(B=mp.nstr(B[a], 7), errpct=mp.nstr(err[a] / ame_d[nuc[a]] * 100, 5), D_model=mp.nstr(Dm, 7), D_AME=mp.nstr(Da, 7), excess=mp.nstr(Dm - Da, 6))
    row[4] = dict(B=mp.nstr(B[4], 7), errpct=mp.nstr(err[4] / ame_d[nuc[4]] * 100, 5))
    res[name] = row; print(name, json.dumps(row, default=_mpfj))
_awj(HERE / "total-D.witness.json", q0_stamped(res, "proton"), indent=1)
