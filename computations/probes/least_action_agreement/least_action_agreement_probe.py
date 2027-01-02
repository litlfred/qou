#!/usr/bin/env python3
"""Least action vs the word-selection rules (issue #16232, bean qou-0fgy).

Preregistration: PREREGISTRATION.md in this folder, committed and pushed before this file first ran.
Exact integer Laurent polynomials in q; Markov trace tr(1) = 1, z = q^3/(q^2+1) kept symbolic.
Reading-3 pass flags are READ from the committed h2-ruled-electron witness (not recomputed here).
No measured value; nothing fitted.
Run from repo root: python3 -I computations/probes/least_action_agreement/least_action_agreement_probe.py
"""
from __future__ import annotations

import itertools
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
_SUBSTRATE_PY = HERE.parents[2] / "tools" / "qou-substrate" / "python"
if _SUBSTRATE_PY.is_dir() and str(_SUBSTRATE_PY) not in sys.path:
    sys.path.insert(0, str(_SUBSTRATE_PY))
sys.path.insert(0, str(HERE.parent))
from braid_word_doublet_least_action_probe import (  # noqa: E402
    H, ONE, deg_and_num, hecke_mul_s, ladd, lmul, tr_elem,
)


def T_signed(word, n):
    """word: list of nonzero ints, +g = T_g, -g = T_g^{-1} = T_g - h."""
    e = {tuple(range(n)): ONE}
    for g in word:
        a = hecke_mul_s(e, abs(g))
        if g < 0:
            for w, c in e.items():
                a[w] = ladd(a.get(w, {}), lmul(H, c), -1)
                if not a[w]:
                    del a[w]
        e = a
    return e


def deg(word):
    gens = [abs(g) for g in word]
    if not gens:
        return 0
    lo = min(gens)
    sh = [(abs(g) - lo + 1) * (1 if g > 0 else -1) for g in word]
    n = max(abs(g) for g in sh) + 1
    return deg_and_num(tr_elem(T_signed(sh, n)))[0]


def trace_key(word, n):
    t = tr_elem(T_signed(word, n))
    return json.dumps(sorted((j, sorted(L.items())) for j, L in t.items()))


def main():
    res = {"preregistration": "computations/probes/least_action_agreement/PREREGISTRATION.md",
           "claims": {}}
    # shift invariance check: words of length <= 4 in two generators, H3 (1,2) vs inside H4 (2,3)
    ok = True
    for L in range(5):
        for w in itertools.product((1, 2, -1, -2), repeat=L):
            w = list(w)
            if trace_key(w, 3) != trace_key([g + (1 if g > 0 else -1) for g in w], 4):
                ok = False
    res["shift_invariance_checked"] = ok
    # G1
    letters = {"s0": [1], "s1": [2], "Lp": [1, 2], "Lm": [2, 1]}
    g_rows = []
    for L in (1, 2, 3):
        for combo in itertools.product(letters, repeat=L):
            w = sum((letters[c] for c in combo), [])
            g_rows.append({"K": ".".join(combo), "crossings": len(w), "deg": deg(w)})
    res["gluon_count"] = len(g_rows)
    res["claims"]["G1"] = len(g_rows) == 84 and all(r["deg"] == r["crossings"] for r in g_rows)
    # bond
    W = json.loads((HERE.parent / "h2_ruled_electron" / "h2-ruled-electron.witness.json").read_text())
    L5 = {"s4": [4], "s5": [5], "s6": [6], "V4": [4, -5], "V5": [5, -6]}
    cache = {}
    B1 = True
    B2 = {}
    offsets = {}
    for cfg, blk in W["results"].items():
        feas = []
        for r in blk["rows"]:
            parts = r["K"].split(".")
            w = sum((L5[p] for p in parts), [])
            if r["K"] not in cache:
                cache[r["K"]] = deg(w)
            d = cache[r["K"]]
            positive = all(p.startswith("s") for p in parts)
            cut = any(abs(g) == 5 for g in w)
            key = ("positive" if positive else "with_V")
            offsets.setdefault(key, set()).add(d - r["crossings"])
            if r["reading3_every_level"] and cut:
                feas.append((d, r["crossings"], r["K"], positive))
        if any(p and d != c for d, c, _, p in feas):
            B1 = False
        dmin = min(d for d, *_ in feas)
        cmin = min(c for _, c, _, p in feas if p)
        argd = sorted(k for d, _, k, _ in feas if d == dmin)
        argc = sorted(k for _, c, k, p in feas if p and c == cmin)
        B2[cfg] = {"feasible_cut_crossing": len(feas), "min_deg": dmin, "argmin_deg": argd,
                   "fewest_crossings_positive": cmin, "argmin_crossings": argc,
                   "agree": argd == argc,
                   "rows": sorted([{"K": k, "deg": d, "crossings": c, "positive": p} for d, c, k, p in feas],
                                  key=lambda x: (x["deg"], x["crossings"], x["K"]))}
    res["bond"] = B2
    res["claims"]["B1"] = B1
    res["claims"]["B2"] = all(v["agree"] for v in B2.values())
    res["B3_offsets"] = {k: sorted(v) for k, v in offsets.items()}
    res["calibration_cut_counts"] = {k: v["feasible_cut_crossing"] for k, v in B2.items()}
    res["preregistered_all_claims_held"] = all(res["claims"].values()) and ok
    res["scriptFile"] = "computations/probes/least_action_agreement/least_action_agreement_probe.py"
    from qou_substrate.witness import WitnessBuilder, atomic_write_json, q0_stamped  # noqa: E402
    res = q0_stamped(res, "proton")
    res["q0AnchorReason"] = ("the bond claims read the reading3_every_level flags from h2-ruled-electron.witness.json, "
                             "which was computed at the proton pin; the Laurent-polynomial degrees themselves keep q symbolic")
    WitnessBuilder.stamp_staleness_metadata(
        res, script_path=__file__, engine="python", q0_anchor=False
    )
    atomic_write_json(
        HERE / "least-action-agreement.witness.json",
        res,
        indent=1,
        ensure_ascii=False,
    )
    print(json.dumps({k: res[k] for k in ("shift_invariance_checked", "claims", "B3_offsets", "calibration_cut_counts")},
                     ensure_ascii=False))
    for k, v in B2.items():
        print(k, "min deg", v["min_deg"], v["argmin_deg"], "| fewest crossings", v["fewest_crossings_positive"], v["argmin_crossings"])


if __name__ == "__main__":
    main()
