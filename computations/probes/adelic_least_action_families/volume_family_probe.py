#!/usr/bin/env python3
"""Volume family at the cyclotomic places (issue #21641, bean qou-0fgy).

Preregistration: PREREGISTRATION.md here (committed before this file first ran).
Traces: exact integers. Volumes: SnapPy high precision (~63 digits), compared at 1e-40; volumes
are never converted to float (carried as strings in the witness).
Run from repo root: python3 computations/probes/adelic_least_action_families/volume_family_probe.py
"""
from __future__ import annotations

import itertools
import json
import sys
import warnings
from pathlib import Path

warnings.filterwarnings("ignore")
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "adelic_least_action"))
from adelic_least_action_probe import (  # noqa: E402
    cancelling_status, trace_parts, valuation_and_initial)
import snappy  # noqa: E402

PLACES = [f"Phi{n}" for n in range(1, 13)]
TOL = None


def volume(word):
    key = canon(word)
    if key in _VCACHE:
        return _VCACHE[key]
    M = snappy.Link(braid_closure=word).exterior()
    out = None
    for _ in range(6):
        H = M.high_precision()
        if H.solution_type() == "all tetrahedra positively oriented":
            out = H.volume()
            break
        M.randomize()
    _VCACHE[key] = out
    return out


_VCACHE = {}


def canon(word):
    """Cyclic rotation class (conjugate braids have the same closure)."""
    return min(tuple(word[i:] + word[:i]) for i in range(len(word)))


def main():
    global TOL
    TOL = snappy.Manifold("m004").high_precision().volume().parent()(10) ** -40
    res = {"preregistration": "computations/probes/adelic_least_action_families/PREREGISTRATION.md",
           "by_length": {}}
    for L in range(4, 12):
        words = {"".join(map(str, w)): list(w) for w in itertools.product((1, 2), repeat=L)}
        vols = {k: volume(w) for k, w in words.items()}
        hyp = {k: v for k, v in vols.items() if v is not None}
        entry = {"words": len(words), "hyperbolic": len(hyp)}
        if not hyp:
            entry["scored"] = False
            res["by_length"][str(L)] = entry
            print(L, "no hyperbolic closure")
            continue
        vmax = max(hyp.values())
        sel = sorted(k for k, v in hyp.items() if abs(v - vmax) < TOL)
        entry.update(scored=True, max_volume=str(vmax)[:30], selected=sel[:12], selected_count=len(sel),
                     volumes={k: str(v)[:20] for k, v in sorted(hyp.items(), key=lambda kv: -kv[1])[:12]})
        parts = {k: trace_parts(w) for k, w in words.items()}
        cells = {}
        for P in PLACES:
            rows = {}
            for k, (lo, Pp, J) in parts.items():
                v, init = valuation_and_initial(lo, Pp, J, P)
                rows[k] = (-v, init)
            status = cancelling_status([i for _, i in rows.values()])
            acts = {a for a, _ in rows.values()}
            amin = min(acts)
            argmin = {k for k, (a, _) in rows.items() if a == amin}
            ok = all(s in argmin for s in sel)
            if len(acts) == 1:
                verdict = "uninformative"
            elif status.startswith("non-cancelling"):
                verdict = "holds" if ok else "fails"
            else:
                verdict = "agrees" if ok else "disagrees"
            cells[P] = {"status": status, "verdict": verdict, "min": amin, "argmin_count": len(argmin),
                        "selected_actions": sorted({rows[s][0] for s in sel}),
                        "action_values": sorted(acts)}
            print(f"L={L} {P:6s} {status:36s} {verdict:14s} acts={sorted(acts)} sel={sorted({rows[s][0] for s in sel})} argmin#={len(argmin)}")
        entry["cells"] = cells
        res["by_length"][str(L)] = entry
        print(f"L={L} hyperbolic {len(hyp)}/{len(words)} maxvol {str(vmax)[:14]} selected {sel[:6]} (#{len(sel)})")
    verdicts = [c["verdict"] for e in res["by_length"].values() if e.get("scored") for c in e["cells"].values()]
    res["claims"] = {"V1_tested_cells_hold": all(v != "fails" for v in verdicts),
                     "counts": {v: verdicts.count(v) for v in sorted(set(verdicts))}}
    sys.path.insert(0, str(HERE.parents[2] / "tools" / "qou-substrate" / "python"))
    from qou_substrate.witness import q0_stamped  # noqa: E402
    res = q0_stamped(res, "proton")
    res["q0AnchorReason"] = "q symbolic; volumes are invariants of the braid closures; no q0 evaluation"
    res["environment"] = {"snappy": snappy.__version__}
    (HERE / "volume-family.witness.json").write_text(json.dumps(res, indent=1, ensure_ascii=False) + "\n")
    print(json.dumps(res["claims"]))


if __name__ == "__main__":
    main()
