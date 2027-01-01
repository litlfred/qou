#!/usr/bin/env python3
"""Score kashaev-<knot>.result.json against PREREGISTRATION_kashaev.md (P1-P3).

Fit v_N = 2 pi log|<K>_N| / N = V + a (log N)/N + b/N + c/N^2 by least squares
(mpmath, 40 digits) on N >= NMIN, all N and each parity separately."""
import json
import sys
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[2] / 'tools/qou-substrate/python'))
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps(40)
NMIN = int(sys.argv[1]) if len(sys.argv) > 1 else 10
# optional upper end; the preregistration fixes N_max by a 20-minute budget per knot
NMAX = int(sys.argv[2]) if len(sys.argv) > 2 else 10**9


def mid(s):
    body = s.strip("[]").split("+/-")[0].strip()
    return mp.mpf(body) if body else mp.mpf(0)   # "[+/- r]" is a ball around 0


def fit(pts, basis):
    A = mp.matrix([[f(N) for f in basis] for N, _ in pts])
    y = mp.matrix([v for _, v in pts])
    return mp.lu_solve(A.T * A, A.T * y)


B4 = [lambda N: 1, lambda N: mp.log(N) / N, lambda N: mp.mpf(1) / N, lambda N: mp.mpf(1) / N**2]
B3 = [lambda N: 1, lambda N: mp.log(N) / N, lambda N: mp.mpf(1) / N]
B3a = [lambda N: 1, lambda N: mp.mpf(1) / N, lambda N: mp.mpf(1) / N**2]   # a fixed at 3/2 (subtracted)

for f in sorted(HERE.glob("kashaev-*.result.json")):
    if "gates" in f.name:
        continue
    d = json.loads(f.read_text())
    vol = mp.mpf(d["vol"])
    rows = d["rows"]
    pts = [(r["N"], mid(r["v_N"])) for r in rows if NMIN <= r["N"] <= NMAX]
    k3 = all(r["K3_scalar"] for r in rows)
    absv = [(r["N"], mid(r["log_abs"])) for r in rows]
    mono = all(absv[i + 1][1] > absv[i][1] for i in range(len(absv) - 1) if absv[i][0] >= 6)
    print(f"{d['knot']:8s} Vol={mp.nstr(vol, 10)}  N={rows[0]['N']}..{rows[-1]['N']}  K3={k3}  P3 monotone(N>=6)={mono}")
    if len(pts) < 6:
        print("   too few points for the fit")
        continue
    for label, sel in (("all", pts), ("even", [p for p in pts if p[0] % 2 == 0]), ("odd", [p for p in pts if p[0] % 2 == 1])):
        if len(sel) < 5:
            continue
        c4 = fit(sel, B4)
        c3 = fit(sel, B3)
        fixed = [(N, v - mp.mpf(3) / 2 * 2 * mp.pi * mp.log(N) / N) for N, v in sel]
        c3a = fit(fixed, B3a)
        print(f"   {label:4s} 4-term: V={mp.nstr(c4[0], 8)} ({mp.nstr(100 * (c4[0] - vol) / vol, 3)}%), "
              f"a/(2pi)={mp.nstr(c4[1] / (2 * mp.pi), 4)} | 3-term: V={mp.nstr(c3[0], 8)} "
              f"({mp.nstr(100 * (c3[0] - vol) / vol, 3)}%), a/(2pi)={mp.nstr(c3[1] / (2 * mp.pi), 4)} | "
              f"a=3/2 fixed: V={mp.nstr(c3a[0], 8)} ({mp.nstr(100 * (c3a[0] - vol) / vol, 3)}%)")
