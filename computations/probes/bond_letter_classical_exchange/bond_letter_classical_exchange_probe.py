#!/usr/bin/env python3
"""Isospin sign of a bond letter at q = 1 (classical exchange) vs at q0.

Preregistration: preregistration.md in this directory (committed first).
Reuses the operators of ../edge_isospin_channels/edge_isospin_channel_probe.py
(Jimbo representation, convention-D quantum trace, U_q Casimir projectors).
mpmath only; no measured value enters any computed quantity.
"""
from __future__ import annotations

import importlib.util
import json
import sys
from pathlib import Path

import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json
import sys as _sq, pathlib as _pq; _sq.path.insert(0, str(next(p for p in _pq.Path(__file__).resolve().parents if p.name == "computations") / "qbeta")); import qbeta_e0  # noqa: E401,E402,E702 (bean qou-q5pf)

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location(
    "edge", HERE.parent / "edge_isospin_channels" / "edge_isospin_channel_probe.py")
edge = importlib.util.module_from_spec(spec)
spec.loader.exec_module(edge)
set_compute_dps(max(90, mp.mp.dps))
Q0 = mp.mpf(edge.q_at())
V, wm, ktrace, eye = edge.V, edge.word_matrix, edge.ktrace, edge.eye


def channels(q):
    n, N = 6, 64
    Fw = wm(V(0) * 3 + V(3) * 3, n, q)
    I6 = eye(n)
    s2 = wm([(2, False)], n, q)
    s2i = wm([(2, True)], n, q)
    letters = {
        "V(2)^3 [ruled B]": wm(V(2) * 3, n, q),
        "V(2)": wm(V(2), n, q),
        "V(2)^2": wm(V(2) * 2, n, q),
        "e = q - s2 [D]": q * I6 - s2,
        "T = (s2+s2^-1)/2 [C]": (s2 + s2i) / 2,
        "s2": s2,
        "B10 [A]": wm(V(1) + V(2) * 2 + V(1) + V(2) * 2, n, q),
        "B10 reverse [A]": wm(V(2) * 2 + V(1) + V(2) * 2 + V(1), n, q),
    }
    Ct = edge.casimir(list(range(6)), n, q)
    PA = edge.projector(edge.casimir([0, 1, 2], n, q), mp.mpf(1) / 2, [mp.mpf(3) / 2], q, N)
    PB = edge.projector(edge.casimir([3, 4, 5], n, q), mp.mpf(1) / 2, [mp.mpf(3) / 2], q, N)
    G = {}
    for T in (0, 1):
        Pi = edge.projector(Ct, mp.mpf(T), [mp.mpf(t) for t in range(4) if t != T], q, N)
        G[T] = Pi * PA * PB * Fw
    out = {}
    for name, X in letters.items():
        out[name] = {T: ktrace(G[T] * X, n, q) / ktrace(G[T], n, q) for T in (0, 1)}
    return out


def main() -> int:
    q1 = 1 + mp.mpf(10) ** -25
    h0 = Q0 - 1 / Q0
    hs = mp.mpf("1e-6")  # small-h point for the h^2 coefficient
    qs = (hs + mp.sqrt(hs ** 2 + 4)) / 2
    c1, c0, cs = channels(q1), channels(Q0), channels(qs)
    E0 = qbeta_e0.tower_summed()  # tower E0 (MeV), comparison only; derived, was "4.22748" (qou-q5pf)
    rows, checks = [], []
    tol = mp.mpf(10) ** -20
    for name in c0:
        r1 = c1[name]
        r0q, r1q = c0[name][0], c0[name][1]
        logok = r0q > 0 and r1q > 0
        w0, w1 = (-mp.log(r0q), -mp.log(r1q)) if logok else (None, None)
        rec = {"letter": name,
               "r0_q1": mp.nstr(r1[0], 25), "r1_q1": mp.nstr(r1[1], 25),
               "r0_q0": mp.nstr(r0q, 20), "r1_q0": mp.nstr(r1q, 20),
               "w0_q0": mp.nstr(w0, 20) if logok else "r<=0", "w1_q0": mp.nstr(w1, 20) if logok else "r<=0",
               "sign_q0": int(mp.sign(r1q - r0q)),
               "sign_q1": int(mp.sign(r1[1] - r1[0])) if abs(r1[0] - r1[1]) > tol else 0,
               "a0_h2": mp.nstr((1 - cs[name][0]) / hs ** 2, 15),
               "a1_h2": mp.nstr((1 - cs[name][1]) / hs ** 2, 15),
               "deuteron_E0_w0_MeV_comparison": mp.nstr(E0 * w0, 8) if logok else None}
        rows.append(rec)
    R = {r["letter"]: r for r in rows}
    def near(x, y):
        return abs(mp.mpf(x) - y) < mp.mpf(10) ** -20
    checks.append(("C1 s2: r0=1/3, r1=5/9",
                   near(R["s2"]["r0_q1"], mp.mpf(1) / 3) and near(R["s2"]["r1_q1"], mp.mpf(5) / 9)))
    checks.append(("C2 e: r0=2/3, r1=4/9",
                   near(R["e = q - s2 [D]"]["r0_q1"], mp.mpf(2) / 3) and near(R["e = q - s2 [D]"]["r1_q1"], mp.mpf(4) / 9)))
    v3 = R["V(2)^3 [ruled B]"]
    checks.append(("C3 V^3: r0=r1=1 at q=1", near(v3["r0_q1"], 1) and near(v3["r1_q1"], 1)))
    checks.append(("C3 V^3: a1 > a0 (wrong sign at order h^2)", mp.mpf(v3["a1_h2"]) > mp.mpf(v3["a0_h2"])))
    h8 = mp.mpf("1e-8")
    q8 = (h8 + mp.sqrt(h8 ** 2 + 4)) / 2
    v8 = channels(q8)["V(2)^3 [ruled B]"]
    lead = [(1 - v8[T]) / h8 ** 3 for T in (0, 1)]
    print("V(2)^3 leading coefficient (1 - r_T)/h^3 at h = 1e-8:", [mp.nstr(x, 12) for x in lead])
    checks.append(("C3b 1 - r_T(V^3) = h^3 r_T^{q=1}(s2) + O(h^4): coefficients 1/3, 5/9",
                   abs(lead[0] - mp.mpf(1) / 3) < mp.mpf(10) ** -6 and abs(lead[1] - mp.mpf(5) / 9) < mp.mpf(10) ** -6))
    c4 = [n for n in ("s2", "e = q - s2 [D]", "T = (s2+s2^-1)/2 [C]", "B10 [A]", "B10 reverse [A]")
          if R[n]["sign_q0"] != R[n]["sign_q1"]]
    checks.append(("C4 sign at q0 = sign at q=1 (non-degenerate letters)", not c4))
    for r in rows:
        print(r)
    for name, ok in checks:
        print(("PASS " if ok else "FAIL ") + name)
    print("h(q0) =", mp.nstr(h0, 20), " C4 exceptions:", c4)
    atomic_write_json(HERE / "bond-letter-classical-exchange.result.json",
                      {"q0": mp.nstr(Q0, 40), "rows": rows,
                       "checks": [[n, bool(ok)] for n, ok in checks]}, indent=1)
    return 0


if __name__ == "__main__":
    sys.exit(main())
