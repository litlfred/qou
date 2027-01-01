#!/usr/bin/env python3
"""Least action at the finite places of Q(q) (issue #21641, bean qou-0fgy).

Preregistration: PREREGISTRATION.md in this folder, committed before this file first ran.
Exact integer and Fraction arithmetic only; no floats. Markov trace tr(1) = 1, z = q^3/(q^2+1).
Reading-3 pass flags are READ from the committed h2-ruled-electron witness (not recomputed here).
Run from repo root: python3 -I computations/probes/adelic_least_action/adelic_least_action_probe.py
"""
from __future__ import annotations

import itertools
import json
import sys
from fractions import Fraction as Fr
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
sys.path.insert(0, str(HERE.parents[2] / "tools" / "qou-substrate" / "python"))
sys.path.insert(0, str(HERE.parent / "least_action_agreement"))
from braid_word_doublet_least_action_probe import deg_and_num, tr_elem  # noqa: E402
from least_action_agreement_probe import T_signed  # noqa: E402

NS = list(range(1, 13))
PLACES = ["inf", "0"] + [f"Phi{n}" for n in NS]

# --- integer polynomials, coefficient lists low -> high ---------------------------------------


def trim(p):
    p = list(p)
    while p and p[-1] == 0:
        p.pop()
    return p


def pmul(a, b):
    if not a or not b:
        return []
    r = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            r[i + j] += x * y
    return trim(r)


def pdivmod(a, b):
    """Division by a monic b; exact over Z for integer a."""
    a = [Fr(x) for x in a]
    b = trim(b)
    assert b[-1] == 1
    q = [Fr(0)] * max(len(a) - len(b) + 1, 1)
    a = list(a)
    while len(trim(a)) >= len(b):
        a = trim(a)
        k = len(a) - len(b)
        c = a[-1]
        q[k] = c
        for i, y in enumerate(b):
            a[i + k] -= c * y
    return trim(q), trim(a)


def cyclotomic(n, cache={}):
    if n not in cache:
        p = [-1] + [0] * (n - 1) + [1]
        for d in range(1, n):
            if n % d == 0:
                p, r = pdivmod(p, cyclotomic(d))
                assert not r
                p = [int(x) for x in p]
        cache[n] = trim(p)
    return cache[n]


def pmod(a, m):
    return pdivmod(a, m)[1]


def ppow(a, k):
    r = [1]
    for _ in range(k):
        r = pmul(r, a)
    return r


Q2P1 = [1, 0, 1]

# --- trace as q^m * P(q) / (q^2+1)^J with P(0) != 0 --------------------------------------------


def trace_parts(word):
    gens = [abs(g) for g in word]
    if not gens:
        t = tr_elem(T_signed([], 1))
    else:
        lo = min(gens)
        sh = [(abs(g) - lo + 1) * (1 if g > 0 else -1) for g in word]
        n = max(abs(g) for g in sh) + 1
        t = tr_elem(T_signed(sh, n))
    d, num, J = deg_and_num(t)
    lo = min(num)
    hi = max(num)
    P = trim([num.get(e, 0) for e in range(lo, hi + 1)])
    return lo, P, J


def valuation_and_initial(lo, P, J, place):
    """Return (v_P, initial coefficient), the latter a Fraction or ('irrational', vec)."""
    if place == "inf":
        return -(lo + len(P) - 1 - 2 * J), Fr(P[-1])
    if place == "0":
        return lo, Fr(P[0])
    n = int(place[3:])
    Phi = cyclotomic(n)
    k, R = 0, P
    while True:
        qq, r = pdivmod(R, Phi)
        if r:
            break
        R = [int(x) for x in qq]
        k += 1
    if n == 4:
        v, D = k - J, [1]
    else:
        v, D = k, ppow(Q2P1, J)
    # q^lo mod Phi_n (q^n = 1 there, so q^-1 = q^(n-1))
    qpow = [0] * (lo % n) + [1]
    A = pmod(pmul(qpow, R), Phi)
    B = pmod(D, Phi)
    width = len(Phi) - 1
    A = [Fr(x) for x in A] + [Fr(0)] * (width - len(A))
    B = [Fr(x) for x in B] + [Fr(0)] * (width - len(B))
    j = next(i for i, b in enumerate(B) if b != 0)
    c = A[j] / B[j]
    if all(a == c * b for a, b in zip(A, B)):
        return v, c
    return v, ("irrational", [str(x) for x in A], [str(x) for x in B])


def place_table(words):
    """words: {key: word}. Returns {place: {key: (a_P, init)}}."""
    parts = {k: trace_parts(w) for k, w in words.items()}
    out = {}
    for P in PLACES:
        out[P] = {}
        for k, (lo, Pp, J) in parts.items():
            v, init = valuation_and_initial(lo, Pp, J, P)
            out[P][k] = (-v, init)
    return out


def cancelling_status(inits):
    if any(isinstance(c, tuple) for c in inits):
        return "cone undetermined"
    if all(c > 0 for c in inits):
        return "non-cancelling"
    if all(c < 0 for c in inits):
        return "non-cancelling (up to the unit -1)"
    return "cancelling"


def judge(table, selected):
    cells = {}
    for P, rows in table.items():
        status = cancelling_status([init for _, init in rows.values()])
        amin = min(a for a, _ in rows.values())
        argmin = sorted(k for k, (a, _) in rows.items() if a == amin)
        holds = all(rows[s][0] == amin for s in selected)
        verdict = ("holds" if holds else "fails") if status.startswith("non-cancelling") else status
        cells[P] = {"status": status, "verdict": verdict, "min_action": amin,
                    "argmin": argmin[:12], "argmin_count": len(argmin),
                    "selected_action": {s: rows[s][0] for s in selected}}
    return cells


def main():
    res = {"preregistration": "computations/probes/adelic_least_action/PREREGISTRATION.md",
           "places": PLACES, "claims": {}}
    # gluon
    letters = {"s0": [1], "s1": [2], "Lp": [1, 2], "Lm": [2, 1]}
    gw = {}
    for L in (1, 2, 3):
        for combo in itertools.product(letters, repeat=L):
            gw[".".join(combo)] = sum((letters[c] for c in combo), [])
    cmin = min(len(w) for w in gw.values())
    gsel = sorted(k for k, w in gw.items() if len(w) == cmin)
    gcells = judge(place_table(gw), gsel)
    res["gluon"] = {"count": len(gw), "selected": gsel, "cells": gcells}
    # bond, positive part
    W = json.loads((HERE.parent / "h2_ruled_electron" / "h2-ruled-electron.witness.json").read_text())
    L5 = {"s4": [4], "s5": [5], "s6": [6], "V4": [4, -5], "V5": [5, -6]}
    res["bond"] = {}
    for cfg, blk in W["results"].items():
        bw = {}
        for r in blk["rows"]:
            parts = r["K"].split(".")
            w = sum((L5[p] for p in parts), [])
            if all(p.startswith("s") for p in parts) and r["reading3_every_level"] and any(abs(g) == 5 for g in w):
                bw[r["K"]] = w
        cm = min(len(w) for w in bw.values())
        bsel = sorted(k for k, w in bw.items() if len(w) == cm)
        res["bond"][cfg] = {"feasible_positive": len(bw), "selected": bsel,
                            "cells": judge(place_table(bw), bsel)}
    # descriptive: positive words length 0..6 in H3
    dw = {}
    for L in range(7):
        for w in itertools.product((1, 2), repeat=L):
            dw["".join(map(str, w)) or "e"] = list(w)
    dt = place_table(dw)
    mono = {}
    for P, rows in dt.items():
        by_len = {}
        for k, (a, _) in rows.items():
            L = 0 if k == "e" else len(k)
            by_len.setdefault(L, []).append(a)
        rng = {L: (min(v), max(v)) for L, v in sorted(by_len.items())}
        up = all(max(by_len[L]) <= min(by_len[L + 1]) for L in range(6))
        down = all(min(by_len[L]) >= max(by_len[L + 1]) for L in range(6))
        mono[P] = {"weakly_monotone_in_crossings": "increasing" if up else ("decreasing" if down else "no"),
                   "action_range_by_length": {str(L): list(v) for L, v in rng.items()}}
    res["descriptive_positive_H3_len_le_6"] = mono
    # claims
    res["claims"]["C0"] = (gcells["inf"]["verdict"] == "holds" and
                           all(b["cells"]["inf"]["verdict"] == "holds" for b in res["bond"].values()))
    def ok(cells):
        return all(c["verdict"] != "fails" for c in cells.values())
    res["claims"]["A1"] = ok(gcells)
    res["claims"]["A2"] = all(ok(b["cells"]) for b in res["bond"].values())
    res["preregistered_all_claims_held"] = all(res["claims"].values())
    res["scriptFile"] = "computations/probes/adelic_least_action/adelic_least_action_probe.py"
    from qou_substrate.witness import WitnessBuilder, atomic_write_json, q0_stamped  # noqa: E402
    res = q0_stamped(res, "proton")
    res["q0AnchorReason"] = ("q stays symbolic; the bond feasible sets read reading3_every_level flags from "
                             "h2-ruled-electron.witness.json, computed at the proton pin")
    WitnessBuilder.stamp_staleness_metadata(
        res, script_path=__file__, engine="python", q0_anchor=False
    )
    atomic_write_json(
        HERE / "adelic-least-action.witness.json",
        res,
        indent=1,
        ensure_ascii=False,
    )
    print(json.dumps(res["claims"]))
    for name, cells in [("gluon", gcells)] + [(f"bond {k}", v["cells"]) for k, v in res["bond"].items()]:
        print(name)
        for P, c in cells.items():
            print(f"  {P:6s} {c['status']:36s} {c['verdict']:18s} min={c['min_action']} sel={c['selected_action']} argmin#={c['argmin_count']}")
    for P, m in mono.items():
        print("desc", P, m["weakly_monotone_in_crossings"], m["action_range_by_length"])


if __name__ == "__main__":
    main()
