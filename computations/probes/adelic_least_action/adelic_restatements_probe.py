#!/usr/bin/env python3
"""Two restatements of adelic least action (issue #21641, bean qou-0fgy).

Preregistration: PREREGISTRATION-restatements.md (committed before this file first ran).
R1: mirrored words at q = 0. R2: least action at infinity and q^2+1 only. Exact integers.
Run from repo root: python3 -I computations/probes/adelic_least_action/adelic_restatements_probe.py
"""
from __future__ import annotations

import itertools
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from adelic_least_action_probe import (  # noqa: E402
    Q2P1, cancelling_status, ppow, trace_parts, valuation_and_initial)


def mirror(w):
    return [-g for g in w]


def sets():
    out = {}
    letters = {"s0": [1], "s1": [2], "Lp": [1, 2], "Lm": [2, 1]}
    g = {}
    for L in (1, 2, 3):
        for c in itertools.product(letters, repeat=L):
            g[".".join(c)] = sum((letters[x] for x in c), [])
    out["S1 gluon"] = (g, sorted(k for k, w in g.items() if len(w) == 1))
    W = json.loads((HERE.parent / "h2_ruled_electron" / "h2-ruled-electron.witness.json").read_text())
    L5 = {"s4": [4], "s5": [5], "s6": [6], "V4": [4, -5], "V5": [5, -6]}
    for cfg, blk in W["results"].items():
        b = {}
        for r in blk["rows"]:
            parts = r["K"].split(".")
            w = sum((L5[p] for p in parts), [])
            if all(p.startswith("s") for p in parts) and r["reading3_every_level"] and any(abs(x) == 5 for x in w):
                b[r["K"]] = w
        m = min(len(w) for w in b.values())
        out[f"S2 bond {cfg}"] = (b, sorted(k for k, w in b.items() if len(w) == m))
    a4 = {"s1": [1], "s2": [2], "s3": [3], "s1s2": [1, 2], "s2s1": [2, 1], "s2s3": [2, 3], "s3s2": [3, 2]}
    h = {}
    for L in (1, 2, 3):
        for c in itertools.product(a4, repeat=L):
            h[".".join(c)] = sum((a4[x] for x in c), [])
    out["S3 H4 (fresh)"] = (h, sorted(k for k, w in h.items() if len(w) == 1))
    return out


def cell(words, sel, place, mir=False):
    rows = {}
    for k, w in words.items():
        lo, P, J = trace_parts(mirror(w) if mir else w)
        v, init = valuation_and_initial(lo, P, J, place)
        rows[k] = (-v, init)
    status = cancelling_status([i for _, i in rows.values()])
    amin = min(a for a, _ in rows.values())
    argmin = sorted(k for k, (a, _) in rows.items() if a == amin)
    holds = all(rows[s][0] == amin for s in sel)
    return {"status": status, "holds_numerically": holds, "min": amin, "argmin_count": len(argmin),
            "argmin": argmin[:10], "selected": {s: rows[s][0] for s in sel}}


def laurent(lo, P):
    return {lo + i: c for i, c in enumerate(P) if c}


def lmul(a, b):
    r = {}
    for i, x in a.items():
        for j, y in b.items():
            r[i + j] = r.get(i + j, 0) + x * y
    return {k: v for k, v in r.items() if v}


def bar_equal(w):
    """Is tr(T_wbar)(q) == tr(T_w)(1/q) ?"""
    lo, P, J = trace_parts(w)
    lo2, P2, J2 = trace_parts(mirror(w))
    N = laurent(lo, P)
    Nbar = {-e + 2 * J: c for e, c in N.items()}          # q^{2J} N(1/q)
    lhs = lmul(laurent(lo2, P2), laurent(0, ppow(Q2P1, J)))
    rhs = lmul(Nbar, laurent(0, ppow(Q2P1, J2)))
    return lhs == rhs


def main():
    res = {"preregistration": "computations/probes/adelic_least_action/PREREGISTRATION-restatements.md",
           "R1": {}, "R2": {}, "bar_equal": {}}
    for name, (words, sel) in sets().items():
        res["R1"][name] = cell(words, [s for s in sel], "0", mir=True)
        c = res["R1"][name]
        c["verdict"] = ("holds" if c["holds_numerically"] else "fails") if c["status"].startswith("non-cancelling") else c["status"]
        inf = cell(words, sel, "inf")
        p4 = cell(words, sel, "Phi4")
        inf["verdict"] = ("holds" if inf["holds_numerically"] else "fails") if inf["status"].startswith("non-cancelling") else inf["status"]
        p4["verdict"] = "holds" if p4["holds_numerically"] else "fails"
        res["R2"][name] = {"inf": inf, "Phi4": p4, "is_test": name.startswith("S3")}
        be = [bar_equal(w) for w in words.values()]
        res["bar_equal"][name] = {"words": len(be), "equal": sum(be)}
        print(f"{name:32s} R1 {c['verdict']:24s} min={c['min']} sel={c['selected']} argmin#={c['argmin_count']} {c['argmin'][:5]}")
        print(f"{'':32s} R2 inf {inf['verdict']} (sel {list(inf['selected'].values())}, min {inf['min']}, #{inf['argmin_count']});"
              f" Phi4 {p4['verdict']} (sel {list(p4['selected'].values())}, min {p4['min']}, #{p4['argmin_count']} {p4['argmin'][:6]})")
        print(f"{'':32s} bar-equal {sum(be)}/{len(be)}")
    res["claims"] = {
        "R1": all(c["verdict"] != "fails" for c in res["R1"].values()),
        "R1_any_noncancelling": any(c["verdict"] in ("holds", "fails") for c in res["R1"].values()),
        "R2_on_S3": all(res["R2"]["S3 H4 (fresh)"][p]["verdict"] != "fails" for p in ("inf", "Phi4")),
    }
    from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # noqa: E402
    res = _WB.stamp_staleness_metadata(q0_stamped(res, "proton"), script_path=__file__, engine=None, q0_anchor="proton")
    res["q0AnchorReason"] = "q symbolic; S2 reads reading3 flags from h2-ruled-electron.witness.json (proton pin)"
    (HERE / "adelic-restatements.witness.json").write_text(json.dumps(res, indent=1, ensure_ascii=False, default=str) + "\n")
    print(json.dumps(res["claims"]))


if __name__ == "__main__":
    main()
