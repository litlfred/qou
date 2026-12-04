#!/usr/bin/env python3
"""strand_routing_cycle_type_probe.py — cycle types of the A = 3 bond-word routings (bean qou-brng).

Companion to Lean `QOU.Nuclear.StrandRoutingMergeCount` (merges = #cycles + Σ(ℓ − 2)) and audit
`docs/audits/2026-12-04-strand-routing-many-body-merges.md`. Reads the q0 reading-3 pass set from
the front-A witness (`../binding_three_body_perms`, proton pin) and classifies every bond word's
strand permutation by cycle type. Integer permutation data only; nothing fitted, AME not read.
"""
from __future__ import annotations

import collections
import itertools
import json
import os
import re

import mpmath as mp

mp.mp.dps = 40

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, "..", "binding_three_body_perms", "binding-three-body-perms.witness.json")
N = 9


def transposition(s):
    p = list(range(N))
    p[s], p[s + 1] = p[s + 1], p[s]
    return p


def mul(a, b):
    return [a[b[i]] for i in range(N)]


def perm(word):
    """V(s) = σ_s σ_{s+1}^{-1}; at q = 1 each letter is two transpositions, so reversing the
    composition order inverts the permutation and keeps its cycle type."""
    p = list(range(N))
    for s in map(int, re.findall(r"V(\d)", word)):
        p = mul(mul(p, transposition(s)), transposition(s + 1))
    return p


def cycles(p):
    seen, out = set(), []
    for i in range(N):
        if i not in seen:
            c, j = [], i
            while j not in seen:
                seen.add(j)
                c.append(j)
                j = p[j]
            out.append(c)
    return out


def ctype(cs):
    return tuple(sorted((len(c) for c in cs if len(c) > 1), reverse=True))


data = json.load(open(SRC))["data"]
passing = data["passing_q0"]
groups = collections.defaultdict(list)
for w in passing:
    cs = cycles(perm(w["word"]))
    assert N - len(cs) == w["merges"], w["word"]
    groups[ctype(cs)].append(w)

res = {"n_pass_q0": len(passing), "by_cycle_type": {}}
for ct, ws in sorted(groups.items()):
    b3 = [mp.mpf(w["b3_q0_merge_units"]) for w in ws]
    res["by_cycle_type"][str(ct)] = {
        "n": len(ws), "merges": sorted({w["merges"] for w in ws}),
        "n_b3_q0_positive": sum(1 for x in b3 if x > 0),
        "b3_q0_min": mp.nstr(min(b3), 8), "b3_q0_max": mp.nstr(max(b3), 8),
        "classical_b3": sorted({w["classical_b3_merge_units"] for w in ws}),
        "n_intrinsic_three_body": sum(1 for w in ws if w["intrinsic_three_body"]),
    }

pass_words = {w["word"] for w in passing}
four = {}
for L in range(1, 6):
    c = collections.Counter()
    for t in itertools.product(range(7), repeat=L):
        if not ({1, 2} & set(t) and {4, 5} & set(t)):
            continue
        w = "".join(f"V{s}" for s in t)
        cs = cycles(perm(w))
        if N - len(cs) == 4:
            c[(str(ctype(cs)), w in pass_words)] += 1
    four[L] = {f"{k[0]} pass={k[1]}": v for k, v in sorted(c.items())}
res["four_merge_words_by_length"] = four
res["note"] = ("Length <= 4 is fully evaluated at q0 in the source witness; at length 5 only "
               "word-level non-products and nonzero classical b3 were evaluated, so pass=False at "
               "length 5 can mean not evaluated.")

pure_pair_4 = [w for ws in groups.values() for w in ws if w["merges"] == 4 and set(ctype(cycles(perm(w["word"])))) == {2}]
assert not pure_pair_4
assert all(any(l >= 3 for l in ctype(cycles(perm(w["word"])))) for w in passing if w["merges"] == 4)

from qou_substrate.witness import WitnessBuilder as _WB, atomic_write_json  # noqa: E402
_w = {"probe": "strand_routing_cycle_type", "beans": ["qou-brng"], "data": res}
_w.setdefault("scriptFile", os.path.basename(__file__))
_WB.stamp_staleness_metadata(_w, script_path=__file__, q0_anchor="proton",
                             q0_anchor_reason="pass set read from the front-A witness at the proton pin")
atomic_write_json(os.path.join(HERE, "strand-routing-cycle-type.witness.json"), _w)
print(json.dumps(res, indent=1))
