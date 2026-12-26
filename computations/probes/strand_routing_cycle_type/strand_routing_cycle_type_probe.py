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


with mp.workdps(max(40, mp.mp.dps)):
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

    def cycles_n(n, gens):
        p = list(range(n))
        for g in gens:
            for s in (g, g + 1):
                t = list(range(n))
                t[s], t[s + 1] = t[s + 1], t[s]
                p = [p[t[i]] for i in range(n)]
        seen, out = set(), []
        for i in range(n):
            if i not in seen:
                c, j = [], i
                while j not in seen:
                    seen.add(j)
                    c.append(j)
                    j = p[j]
                out.append(c)
        return out


    MC = os.path.join(HERE, "..", "binding_merge_cap")
    CENSUS = [("A2_L<=6", "merge-cap-census-A2-L6.jsonl", 6), ("A3_L<=4", "merge-cap-census-A3-L4.jsonl", 9),
              ("A3_L5_m4_c1", "merge-cap-A3-L5-m4-c1.jsonl", 9), ("A4_L5_m4_c1", "merge-cap-A4-L5-m4-c1.jsonl", 12),
              ("A4_L5_m6_c2", "merge-cap-A4-L5-m6-c2.jsonl", 12), ("A4_L5_m8_c2", "merge-cap-A4-L5-m8-c2.jsonl", 12),
              ("A4_L6_m8_c2", "merge-cap-A4-L6-m8-c2.jsonl", 12),
              ("A4_L7_m8_c1", "merge-cap-A4-L7-m8-c1.jsonl", 12), ("A4_L7_m8_c2", "merge-cap-A4-L7-m8-c2.jsonl", 12),
              ("A5_L5_m8_c2", "merge-cap-A5-L5-m8-c2.jsonl", 15), ("A5_L5_m8_c3", "merge-cap-A5-L5-m8-c3.jsonl", 15),
              ("A5_L6_m8_c2", "merge-cap-A5-L6-m8-c2.jsonl", 15), ("A5_L6_m8_c3", "merge-cap-A5-L6-m8-c3.jsonl", 15),
              ("A5_L6_m10_c2", "merge-cap-A5-L6-m10-c2.jsonl", 15), ("A5_L6_m10_c3", "merge-cap-A5-L6-m10-c3.jsonl", 15)]
    census = {}
    for name, fn, n in CENSUS:
        c = collections.Counter()
        for line in open(os.path.join(MC, fn)):
            r = json.loads(line)
            cs = cycles_n(n, r["gens"])
            assert n - len(cs) == r["merges"], (fn, r["word"])
            c[(r["merges"], str(ctype(cs)), r["pass_q0"])] += 1
        census[name] = {f"merges={k[0]} type={k[1]} pass={k[2]}": v for k, v in sorted(c.items())}
    a4 = json.load(open(os.path.join(HERE, "..", "binding_ceiling_q0", "binding-ceiling-q0-A4-L4.witness.json")))["data"]["passing"]
    c = collections.Counter()
    for w in a4:
        cs = cycles_n(12, list(map(int, re.findall(r"V(\d+)", w["word"]))))
        assert 12 - len(cs) == w["merges"]
        c[(w["merges"], str(ctype(cs)))] += 1
    census["A4_L<=4_passing"] = {f"merges={k[0]} type={k[1]}": v for k, v in sorted(c.items())}
    res["merge_cap_census_by_cycle_type"] = census

    pure_pair_4 = [w for ws in groups.values() for w in ws if w["merges"] == 4 and set(ctype(cycles(perm(w["word"])))) == {2}]
    assert not pure_pair_4
    assert all(any(l >= 3 for l in ctype(cycles(perm(w["word"])))) for w in passing if w["merges"] == 4)

    from qou_substrate.witness import WitnessBuilder as _WB, atomic_write_json  # noqa: E402
    _w = {"probe": "strand_routing_cycle_type", "beans": ["qou-brng"], "data": res}
    _w.setdefault("scriptFile", os.path.basename(__file__))
    _WB.stamp_staleness_metadata(_w, script_path=__file__, q0_anchor="proton",
                                 q0_anchor_reason="pass set read from the front-A witness at the proton pin")
    atomic_write_json(os.path.join(HERE, "strand-routing-cycle-type.witness.json"), _w)
    print(json.dumps(res, indent=1, default=str))
