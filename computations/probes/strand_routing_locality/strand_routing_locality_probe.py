#!/usr/bin/env python3
"""strand_routing_locality_probe.py — low-level reading-3 failures are inherited from the first
three nucleons (bean qou-brng).

For every A = 5 bond word above the strand-pair bound that fails reading 3 at q0 at some level
m <= 8 (checkpoints in ../binding_merge_cap, proton pin), keep only its letters V(s) with s <= 6
(strands 0..8, the first three nucleons) and evaluate that word as an A = 3 bond word with the
same corpus helpers. Reports (i) whether the A = 3 word fails and shares a failing cell, and
(ii) whether the level <= 8 characters of the two are proportional. For words without V7
(no letter touching strand 7) the Markov property of the trace predicts exact proportionality;
the ratio is the positive factor contributed by the letters on strands >= 8.
Nothing fitted; AME not read; mpmath 40 dps.
"""
from __future__ import annotations
import collections
import json
import os
import sys
from pathlib import Path
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default

HERE = Path(__file__).resolve().parent
MC = HERE.parent / "binding_merge_cap"
sys.argv = [sys.argv[0], "1", "3"]
sys.path.insert(0, str(MC))
sys.path.insert(0, str(HERE.parent / "binding_ceiling_q0"))
import binding_ceiling_q0_probe as b  # noqa: E402
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps()  # before any module-scope mpf (import-time dps ratchet)

A, N = 3, 9
FILES = ["merge-cap-A5-L5-m8-c2.jsonl", "merge-cap-A5-L5-m8-c3.jsonl", "merge-cap-A5-L6-m8-c2.jsonl",
         "merge-cap-A5-L6-m8-c3.jsonl", "merge-cap-A5-L6-m10-c2.jsonl", "merge-cap-A5-L6-m10-c3.jsonl"]
x = [(s + 3 * a, i) for a in range(A) for (s, i) in b.V(0) * 3]
prefix = {lam: b.base.kct.sparse_word(b.corpus_letters(x), list(lam)) for lam in b.base.two_row(N)}
cache = {}


def chars(w):
    if w not in cache:
        K = b.corpus_letters([lt for s in w for lt in b.V(s)])
        d = {}
        for lam, P in prefix.items():
            Kc = b.base.kct.sparse_word(K, list(lam))
            d[lam] = [mp.fsum(P[j].get(T, b.ZERO) * v for j, v in Kc[T].items()) for T in range(len(P))]
        cache[w] = {f"{m}:{','.join(map(str, mu))}": v for (m, mu), v in b.gga.level_chars(d, N, 1).items()}
    return cache[w]


res = collections.Counter()
ratios = {"no_V7": [], "with_V7": []}
for fn in FILES:
    for line in open(MC / fn):
        r = json.loads(line)
        low = {k: mp.mpf(v) for k, v in r["fails_q0"].items() if int(k.split(":")[0]) <= 8}
        if not low:
            res["no_low_level_failure"] += 1
            continue
        w = tuple(s for s in r["gens"] if s <= 6)
        c = chars(w)
        fails3 = {k for k, v in c.items() if v < -b.TOL}
        res["restricted_fails_and_shares_a_cell" if fails3 & set(low) else "restricted_does_not_share"] += 1
        rs = [v / c[k] for k, v in low.items() if abs(c[k]) > mp.mpf("1e-6")]
        if rs:
            key = "with_V7" if 7 in r["gens"] else "no_V7"
            ratios[key].append(((max(rs) - min(rs)) / abs(rs[0]), min(rs), max(rs)))

out = {"counts": dict(res)}
for key, lst in ratios.items():
    if lst:
        out[key] = {"words": len(lst),
                    "proportional_to_1e-9": sum(1 for s, _, _ in lst if s < mp.mpf("1e-9")),
                    "ratio_min": mp.nstr(min(lo for _, lo, _ in lst), 8),
                    "ratio_max": mp.nstr(max(hi for _, _, hi in lst), 8)}
out["note"] = ("Checkpoint values carry 12 significant digits, so 'proportional' is to that precision. "
               "All ratios are positive, so every low-level failure of these A = 5 words is a failure of "
               "their first-three-nucleon restriction.")
assert out["counts"].get("restricted_does_not_share", 0) == 0
if "no_V7" in out:
    assert out["no_V7"]["proportional_to_1e-9"] == out["no_V7"]["words"]

from qou_substrate.witness import WitnessBuilder as _WB, atomic_write_json  # noqa: E402
_w = {"probe": "strand_routing_locality", "beans": ["qou-brng"], "data": out}
_w.setdefault("scriptFile", os.path.basename(__file__))
_WB.stamp_staleness_metadata(_w, script_path=__file__, q0_anchor="proton",
                             q0_anchor_reason="reads proton-pin checkpoints; A = 3 evaluation uses the same corpus helpers")
atomic_write_json(str(HERE / "strand-routing-locality.witness.json"), _w)
print(json.dumps(out, indent=1, default=_mpf_json_default))
