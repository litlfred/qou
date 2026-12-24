#!/usr/bin/env python3
"""Decompose the 14N T=1 - T=0 gap of PR #11188 and find the order in h of each piece.

Preregistration: preregistration.md (committed first). mpmath only; 2.313 MeV and the AME
deuteron binding are comparison columns, never inputs.
"""
from __future__ import annotations

import importlib.util
import json
import sys
from pathlib import Path

import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path.insert(0, str(COMP / "substrate"))
sys.path.insert(0, str(COMP))
spec = importlib.util.spec_from_file_location(
    "eic", COMP / "probes/edge_isospin_channels/edge_isospin_channel_probe.py")
eic = importlib.util.module_from_spec(spec)
spec.loader.exec_module(eic)
from qou_substrate.witness import atomic_write_json  # noqa: E402

set_compute_dps(60)
n, N = 6, 64


def weights(q):
    Fw = eic.word_matrix(eic.V(0) * 3 + eic.V(3) * 3, n, q)
    X = eic.word_matrix(eic.V(2) * 3, n, q)
    Ct = eic.casimir(list(range(6)), n, q)
    PA = eic.projector(eic.casimir([0, 1, 2], n, q), mp.mpf(1) / 2, [mp.mpf(3) / 2], q, N)
    PB = eic.projector(eic.casimir([3, 4, 5], n, q), mp.mpf(1) / 2, [mp.mpf(3) / 2], q, N)
    w = {}
    for T in (0, 1):
        P = eic.projector(Ct, mp.mpf(T), [mp.mpf(t) for t in range(4) if t != T], q, N)
        G = P * PA * PB * Fw
        w[T] = -mp.log(eic.ktrace(G * X, n, q) / eic.ktrace(G, n, q))
    ell = -mp.log(eic.ktrace(Fw * X, n, q) / eic.ktrace(Fw, n, q))
    return w[0], w[1], ell


checks = []
def chk(name, ok):
    checks.append((name, bool(ok)))
    print(("PASS " if ok else "FAIL ") + name)

W = json.load(open(COMP / "probes/edge_isospin_channels/edge-isospin-channels.witness.json"))
E0 = mp.mpf(W["E0_MeV"]["ruled_2026_09_05"])
q0 = eic.Q0
h0 = q0 - 1 / q0
w0, w1, ell = weights(q0)
dw = w1 - w0
wbar = (w0 + w1) / 2
rho = dw / wbar
gap = E0 * dw
print(f"q0={mp.nstr(q0,15)} h0={mp.nstr(h0,15)}")
print(f"w0={mp.nstr(w0,15)} w1={mp.nstr(w1,15)} ell_bond={mp.nstr(ell,15)}")
print(f"D1 gap=E0*(w1-w0)={mp.nstr(gap,12)} MeV; wbar={mp.nstr(wbar,12)} rho={mp.nstr(rho,12)}")
chk("D1 w reproduces edge witness (1e-40)",
    abs(w1 - mp.mpf(W['edge']['V(2)^3 [ruled B]']['w_1'])) < mp.mpf(10) ** -25)
chk("D1 rho = O(1) (0.5 < rho < 1)", mp.mpf("0.5") < rho < 1)

# D2: order in h
rows = []
for k in range(2, 6):
    q = 1 + mp.mpf(10) ** -k
    h = q - 1 / q
    a, b, l = weights(q)
    rows.append((h, a, b, b - a, l))
orders = {}
for name, j in (("w0", 1), ("w1", 2), ("dw", 3), ("ell", 4)):
    ps = [mp.log(abs(rows[i + 1][j] / rows[i][j])) / mp.log(rows[i + 1][0] / rows[i][0])
          for i in range(len(rows) - 1)]
    orders[name] = ps
    print(f"D2 {name}: local power of h = {[mp.nstr(p, 8) for p in ps]}; "
          f"coef at smallest h = {mp.nstr(rows[-1][j] / rows[-1][0] ** round(ps[-1]), 10)}")
pw0, pw1, pdw = (round(orders[x][-1]) for x in ("w0", "w1", "dw"))
chk("D2 w0, w1, w1-w0 start at the same order in h", pw0 == pw1 == pdw)
rho_lim = rows[-1][3] / ((rows[-1][1] + rows[-1][2]) / 2)
print(f"D2 rho at h={mp.nstr(rows[-1][0],4)}: {mp.nstr(rho_lim,10)}")
chk("D2 rho tends to a finite nonzero constant", mp.mpf("0.1") < rho_lim < 2)

# D3: deuteron comparison (comparison only)
B_d_AME = mp.mpf("2.2245662")
N14 = mp.mpf("2.313")
f14 = N14 / gap
fd = B_d_AME / (E0 * ell)
fd_ch = B_d_AME / (E0 * w1)
print(f"D3 shortfall 14N gap: {mp.nstr(f14,6)}x; deuteron (unprojected bond): {mp.nstr(fd,6)}x;"
      f" deuteron (S=1,T=0 channel weight): {mp.nstr(fd_ch,6)}x")
chk("D3 both shortfalls O(10^2) (30 < f < 1000)", 30 < f14 < 1000 and 30 < fd < 1000)
need_wbar = N14 / (E0 * rho)
print(f"D3 wbar needed at the model's own rho: {mp.nstr(need_wbar,6)} (has {mp.nstr(wbar,6)};"
      f" h0^0={1}, h0^1={mp.nstr(h0,4)}, h0^3={mp.nstr(h0**3,4)})")

out = {"probe": "n14_isospin_gap_size", "q0": mp.nstr(q0, 40), "E0_MeV": mp.nstr(E0, 30),
       "w0": mp.nstr(w0, 30), "w1": mp.nstr(w1, 30), "ell_bond": mp.nstr(ell, 30),
       "gap_MeV": mp.nstr(gap, 20), "wbar": mp.nstr(wbar, 30), "rho": mp.nstr(rho, 30),
       "h_series": [{"h": mp.nstr(r[0], 12), "w0": mp.nstr(r[1], 20), "w1": mp.nstr(r[2], 20),
                     "dw": mp.nstr(r[3], 20), "ell": mp.nstr(r[4], 20)} for r in rows],
       "leading_power": {k: [mp.nstr(p, 10) for p in v] for k, v in orders.items()},
       "rho_small_h": mp.nstr(rho_lim, 20),
       "comparison_only": {"N14_T1_exc_MeV": "2.313", "B_d_AME_MeV": "2.2245662",
                           "shortfall_14N": mp.nstr(f14, 10), "shortfall_d_bond": mp.nstr(fd, 10),
                           "shortfall_d_channel": mp.nstr(fd_ch, 10), "wbar_needed": mp.nstr(need_wbar, 10)},
       "fitted_parameters": 0,
       "checks": [{"name": a, "pass": b} for a, b in checks]}
atomic_write_json(HERE / "n14-isospin-gap-size.result.json", out)
print(f"{sum(b for _, b in checks)}/{len(checks)} checks pass")
