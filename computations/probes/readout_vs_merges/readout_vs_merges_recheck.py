#!/usr/bin/env python3
"""readout_vs_merges_recheck.py — 40-digit recheck of the annealing hits on readout vs merges (bean qou-brng).

Each annealing hit word w (as the annealer prints it) is evaluated on x + w with the corpus helpers (reading 3 at
every level, trace tr = sum_lambda y(lambda) chi_lambda), and at A <= 3 against the independent Schur-Weyl trace. Reports -ln r / ln 2 and the exact merge count. Ratio reported, never used to select physics (ruling B).
Nothing fitted; AME not read.
"""
from __future__ import annotations
import json, os, sys
from pathlib import Path
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "binding_ceiling_q0"))
HITS = [  # (A, word in annealer order, note)
    (3, [1, 6, 5, 6, 1, 3, 3, 4, 1, 5, 6, 5], "2 merges, excess search"),
    (3, [2, 3, 4, 2, 6, 3, 6, 3, 3, 4, 4, 0, 3, 3, 0, 2, 6, 0, 2, 5, 1, 5, 4, 2, 1, 3, 3, 4, 4, 4, 6, 0, 4, 3, 2, 6, 6,
         6, 6, 6, 6, 5, 6, 5, 3, 4, 6, 1, 4, 6, 6, 5, 0, 3, 0, 1, 6, 5, 4, 5], "2 merges, excess search"),
    (4, [9, 8, 1, 4, 2, 5, 7, 9, 5, 0], "best A = 4 readout, seeded from a core-extension passer"),
]
out = []
for A, w, note in HITS:
    sys.argv = [sys.argv[0], "1", str(A)]
    sys.modules.pop("binding_ceiling_q0_probe", None)
    import binding_ceiling_q0_probe as b
    import mpmath as mp
    N = 3 * A
    x = [(s + 3 * a, i) for a in range(A) for (s, i) in b.V(0) * 3]
    K = [lt for s in w for lt in b.V(s)]
    t, ok = b.corpus_trace_and_pass(x + K)
    tx, _ = b.corpus_trace_and_pass(x)
    r = t / tx
    dev = abs(b.sw_trace(x + K) / b.sw_trace(x) - r) if A <= 3 else None
    rec = {"A": A, "word": "".join(f"V{s}" for s in w), "note": note, "pass_q0": ok,
           "merges": N - b.n_cycles(b.perm(x + K)), "bits": mp.nstr(-mp.log(r) / mp.log(2), 12),
           "schur_weyl_dev": mp.nstr(dev, 3) if dev is not None else "not run (A = 4 cost)",
           "two_A_minus_1": 2 * A - 1}
    out.append(rec)
    print(json.dumps(rec, default=_mpf_json_default), flush=True)
assert all(r["pass_q0"] for r in out)
from qou_substrate.witness import WitnessBuilder as _WB, atomic_write_json  # noqa: E402
wt = {"probe": "readout_vs_merges", "beans": ["qou-brng"], "scriptFile": os.path.basename(__file__), "data": out}
_WB.stamp_staleness_metadata(wt, script_path=__file__, q0_anchor="proton",
                             q0_anchor_reason="corpus helpers at the proton pin")
atomic_write_json(str(HERE / "readout-vs-merges.witness.json"), wt)
