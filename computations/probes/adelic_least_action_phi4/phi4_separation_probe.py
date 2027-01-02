#!/usr/bin/env python3
"""A feasible set where q^2+1 separates (issue #21641, bean qou-0fgy).

Preregistration: PREREGISTRATION.md here (committed before this file first ran). Exact integers.
Run from repo root: python3 -I computations/probes/adelic_least_action_phi4/phi4_separation_probe.py
"""
from __future__ import annotations

import itertools
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "adelic_least_action"))
from adelic_least_action_probe import (  # noqa: E402
    cancelling_status, trace_parts, valuation_and_initial)

PLACES = ["inf"] + [f"Phi{n}" for n in range(1, 13)]


def components(word, n):
    perm = list(range(n))
    for g in word:
        perm[g - 1], perm[g] = perm[g], perm[g - 1]
    seen, c = set(), 0
    for i in range(n):
        if i not in seen:
            c += 1
            j = i
            while j not in seen:
                seen.add(j)
                j = perm[j]
    return c


def main():
    res = {"preregistration": "computations/probes/adelic_least_action_phi4/PREREGISTRATION.md", "sets": {}}
    cache = {}
    for n, Lmax in ((3, 7), (4, 5)):
        allw = [list(w) for L in range(1, Lmax + 1) for w in itertools.product(range(1, n), repeat=L)]
        for c in range(1, n + 1):
            F = {"".join(map(str, w)): w for w in allw if components(w, n) == c}
            if not F:
                continue
            m = min(len(w) for w in F.values())
            sel = sorted(k for k, w in F.items() if len(w) == m)
            cells = {}
            for P in PLACES:
                rows = {}
                for k, w in F.items():
                    if k not in cache:
                        cache[k] = trace_parts(w)
                    v, init = valuation_and_initial(*cache[k], P)
                    rows[k] = (-v, init)
                status = cancelling_status([i for _, i in rows.values()])
                acts = sorted({a for a, _ in rows.values()})
                amin = acts[0]
                ok = all(rows[s][0] == amin for s in sel)
                if len(acts) == 1:
                    verdict = "uninformative"
                elif status.startswith("non-cancelling"):
                    verdict = "holds" if ok else "fails"
                else:
                    verdict = ("agrees" if ok else "disagrees") + f" ({status})"
                cells[P] = {"status": status, "verdict": verdict, "actions": acts,
                            "selected_actions": sorted({rows[s][0] for s in sel}),
                            "argmin_count": sum(1 for a, _ in rows.values() if a == amin)}
            key = f"S(n={n},c={c})"
            res["sets"][key] = {"size": len(F), "selected": sel[:8], "selected_count": len(sel),
                                "min_crossings": m, "cells": cells}
            print(key, len(F), "sel", sel[:4], "len", m)
            for P, x in cells.items():
                if x["verdict"] != "uninformative":
                    print(f"   {P:6s} {x['verdict']:44s} acts={x['actions']} sel={x['selected_actions']} argmin#={x['argmin_count']}")
    tests = [(k, s["cells"]["Phi4"]["verdict"]) for k, s in res["sets"].items()
             if s["cells"]["Phi4"]["verdict"] in ("holds", "fails")]
    res["claims"] = {"phi4_tests": tests, "T2": (all(v == "holds" for _, v in tests) if tests else "no test available")}
    sys.path.insert(0, str(HERE.parents[2] / "tools" / "qou-substrate" / "python"))
    from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # noqa: E402
    res = _WB.stamp_staleness_metadata(q0_stamped(res, "proton"), script_path=__file__, engine=None, q0_anchor="proton")
    res["q0AnchorReason"] = "q symbolic; no q0 evaluation"
    (HERE / "phi4-separation.witness.json").write_text(json.dumps(res, indent=1, ensure_ascii=False, default=str) + "\n")
    print(json.dumps(res["claims"]))


if __name__ == "__main__":
    main()
