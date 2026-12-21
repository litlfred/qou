#!/usr/bin/env python3
"""C1-C3 of PREREGISTRATION.md: the route average as the centre expectation of the TL_3 cell algebra.
mpmath objects throughout (no float64); AME is the comparison boundary only; nothing wired."""
from __future__ import annotations

import json
import sys
from pathlib import Path

import mpmath as mp
import numpy as np

HERE = Path(__file__).resolve().parent
SRC = HERE.parent / "strong_deficit_cluster_cycles"
sys.path.insert(0, str(SRC))
import route_average as RA  # noqa: E402
from spin_network_trace import SpinNetwork  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402

E0LN2_MEV = mp.mpf("2.9532388")  # E0·ln[2]_q as recorded in the 2026-12-13 audit (display conversion only)
AME = {"K4": mp.mpf("28.296"), "prism": mp.mpf("31.994")}


def mat(t):
    return np.array(t, dtype=object).reshape(8, 8)


def ten(m):
    return np.array(m, dtype=object).reshape(2, 2, 2, 2, 2, 2)


def centre(c_t):
    I2 = np.eye(2, dtype=object) * mp.mpf(1)
    E4 = RA.letter_tensors("E")
    one = mat(RA.local([]))
    e1 = mat(np.einsum("abde,cf->abcdef", E4, I2))
    e2 = mat(np.einsum("ad,bcef->abcdef", I2, E4))
    d = RA.NET.two
    a, b = d / (1 - d ** 2), 1 / (d ** 2 - 1)
    p = one + a * (e1 + e2) + b * (e1 @ e2 + e2 @ e1)
    chk = max(abs(x) for x in list((p @ e1).flat) + list((p @ e2).flat) + list((p @ p - p).flat))
    c = mat(c_t)
    tr = lambda m: sum(m[i, i] for i in range(8))
    ez = (tr(c @ p) / 4) * p + (tr(c @ (one - p)) / 4) * (one - p)
    return ten(ez), chk


def maxdiff(x, y):
    return max(abs(u - v) for u, v in zip(np.asarray(x).flat, np.asarray(y).flat))


res = {}
# C1 at q = 1
q0net = RA.NET
RA.NET = SpinNetwork(mp.mpf(1))
c1 = {}
for ch in "pn":
    ez, chk = centre(RA.local([(k, g) for k, g in RA.G.CELL[ch](0)]))
    for lift in ("positive", "negative"):
        c1[f"{ch} {lift}"] = mp.nstr(maxdiff(RA.cell_avg(ch, lift), ez), 5)
    c1[f"{ch} JW check"] = mp.nstr(chk, 5)
res["C1_q1_max_entry_diff"] = c1
RA.NET = q0net

# C2, C3 at q0
cells = {}
c3 = {}
for ch in "pn":
    ez, chk = centre(RA.local([(k, g) for k, g in RA.G.CELL[ch](0)]))
    cells[ch] = ez
    c3[f"{ch} JW check"] = mp.nstr(chk, 5)
    for lift in ("positive", "negative"):
        c3[f"{ch} {lift}"] = mp.nstr(maxdiff(RA.cell_avg(ch, lift), ez), 8)
res["C3_q0_max_entry_diff"] = c3

orig = RA.cell_avg
RA.cell_avg = lambda ch, lift: cells[ch] if lift == "centre" else orig(ch, lift)
c2 = {}
for g, ref in (("K4", "ppnn"), ("prism", "pppnnn")):
    out = RA.L_avg(g, ref, "centre")
    for arm in ("uniform", "primary"):
        L = out[arm]["L_over_ln2"]
        if L is not None:
            B = mp.mpf(L) * E0LN2_MEV
            out[arm]["B_MeV"] = mp.nstr(B, 8)
            out[arm]["vs_AME_pct"] = mp.nstr(100 * (B - AME[g]) / AME[g], 5)
    c2[f"{g} {ref}"] = out
    print(g, out["uniform"], out["primary"], flush=True)
res["C2_centre_arm"] = c2
res["recorded_lifts_L_uniform"] = {"K4": {"positive": "8.5912", "negative": "8.3744"},
                                   "prism": {"positive": "10.1957", "negative": "10.1710"}}
(HERE / "probe.out.json").write_text(json.dumps(res, indent=1, default=_mpf_strict_json_default) + "\n")
print(json.dumps(res, indent=1, default=_mpf_strict_json_default))
