#!/usr/bin/env python3
"""Leading order and sign of the interface exchange for every junction word that is the
identity at q = 1 (gap A). Preregistration: preregistration.md (T1-T3), committed first.

Reuses ../edge_isospin_channels (Jimbo R, convention-D quantum trace, U_q Casimir projectors)
as ../bond_letter_classical_exchange does. mpmath only; no measured value enters.
"""
from __future__ import annotations

import importlib.util
import itertools
import os
import sys
from pathlib import Path

import mpmath as mp
from qou_substrate.witness import atomic_write_json

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location(
    "edge", HERE.parent / "edge_isospin_channels" / "edge_isospin_channel_probe.py")
edge = importlib.util.module_from_spec(spec)
spec.loader.exec_module(edge)
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(max(80, mp.mp.dps))
V, wm, ktrace = edge.V, edge.word_matrix, edge.ktrace
N_STR = 6
LMAX = int(os.environ.get("LMAX", "10"))


def perm_q1(word):
    p = list(range(N_STR))
    for v in word:  # V(s) = sigma_s sigma_{s+1}^{-1}; at q = 1 both are transpositions
        for s in (v, v + 1):
            p[s], p[s + 1] = p[s + 1], p[s]
    return tuple(p)


def q_of_h(h):
    return (h + mp.sqrt(h * h + 4)) / 2


def setup(q):
    n, N = N_STR, 64
    Fw = wm(V(0) * 3 + V(3) * 3, n, q)
    Ct = edge.casimir(list(range(6)), n, q)
    PA = edge.projector(edge.casimir([0, 1, 2], n, q), mp.mpf(1) / 2, [mp.mpf(3) / 2], q, N)
    PB = edge.projector(edge.casimir([3, 4, 5], n, q), mp.mpf(1) / 2, [mp.mpf(3) / 2], q, N)
    G = {}
    for T in (0, 1):
        Pi = edge.projector(Ct, mp.mpf(T), [mp.mpf(t) for t in range(4) if t != T], q, N)
        G[T] = Pi * PA * PB * Fw
    norm = {T: ktrace(G[T], n, q) for T in (0, 1)}
    return G, norm


def one_minus_r(word, q, G, norm):
    letters = sum((V(v) for v in word), [])
    X = wm(letters, N_STR, q)
    return {T: 1 - ktrace(G[T] * X, N_STR, q) / norm[T] for T in (0, 1)}


H1, H2 = mp.mpf(10) ** -6, mp.mpf(10) ** -8
q1, q2 = q_of_h(H1), q_of_h(H2)
S1, S2 = setup(q1), setup(q2)
swap = (mp.mpf(1) / 3, mp.mpf(5) / 9)

words = [w for L in range(1, LMAX + 1) for w in itertools.product((1, 2), repeat=L)
         if perm_q1(w) == tuple(range(N_STR))]
print(f"{len(words)} identity words up to {LMAX} vertices", flush=True)

rows, t1, t2, t3 = [], True, True, True
for w in words:
    d1, d2 = one_minus_r(w, q1, *S1), one_minus_r(w, q2, *S2)
    ks, coef = {}, {}
    for T in (0, 1):
        if abs(d1[T]) < mp.mpf(10) ** -70:
            ks[T] = None
            coef[T] = mp.mpf(0)
            continue
        k = mp.log(abs(d1[T] / d2[T])) / mp.log(H1 / H2)
        ks[T] = k
    kk = [k for k in ks.values() if k is not None]
    if not kk:
        k_lead = None
        a0 = a1 = mp.mpf(0)
    else:
        k_lead = int(mp.nint(min(kk)))
        a0, a1 = d2[0] / H2 ** k_lead, d2[1] / H2 ** k_lead
    integral = all(k is None or abs(k - mp.nint(k)) < mp.mpf("1e-3") for k in ks.values())
    t1 &= integral and (k_lead is None or k_lead >= 3)
    sign = 0 if abs(a1 - a0) < mp.mpf("1e-6") * (abs(a0) + abs(a1) + 1) else int(mp.sign(a1 - a0))
    t2 &= sign >= 0
    c = a0 / swap[0]
    prop = abs(a1 - c * swap[1]) < mp.mpf("1e-4") * (abs(a1) + mp.mpf("1e-30")) and c >= -mp.mpf("1e-12")
    t3 &= prop
    rec = {"word": "".join(map(str, w)), "len": len(w), "k": k_lead,
           "k_T0": None if ks[0] is None else mp.nstr(ks[0], 8), "k_T1": None if ks[1] is None else mp.nstr(ks[1], 8),
           "a0": mp.nstr(a0, 12), "a1": mp.nstr(a1, 12), "sign_a1_minus_a0": sign,
           "c_over_swap": mp.nstr(c, 12), "proportional_to_swap": bool(prop)}
    rows.append(rec)
    print(rec, flush=True)

checks = [["T1 every identity word has integral leading order k >= 3", bool(t1)],
          ["T2 every identity word has a1 >= a0 (wrong or zero sign) at leading order", bool(t2)],
          ["T3 every leading vector is a non-negative multiple of (1/3, 5/9)", bool(t3)]]
for name, ok in checks:
    print(("PASS " if ok else "FAIL ") + name, flush=True)
atomic_write_json(HERE / "identity-word-exchange-sign.result.json",
                  {"lmax": LMAX, "h": [mp.nstr(H1, 3), mp.nstr(H2, 3)], "words": rows, "checks": checks}, indent=1)
print(f"{sum(c[1] for c in checks)}/{len(checks)} checks pass")
