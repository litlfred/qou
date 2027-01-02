#!/usr/bin/env python3
"""Preregistered probe, part 4: does least action pick the unlinked doublet word?

Preregistration: docs/audits/2026-12-15-braid-word-per-chiral-fermion.md, Part 4 (A1-A3),
committed before this file first ran. H_n(q) with T_s^2 = (q - q^-1) T_s + 1, Markov trace
tr(1) = 1, z = q^3/(q^2+1) (the corpus's value). Exact integer Laurent polynomials; z kept
symbolic as powers. No measured value; nothing fitted.
"""
from __future__ import annotations
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402

import json
import sys
from fractions import Fraction as Fr
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from braid_word_doublet_words_probe import doublet_records  # noqa: E402

# Laurent polynomials: dict exponent -> int
def ladd(a, b, s=1):
    r = dict(a)
    for e, c in b.items():
        r[e] = r.get(e, 0) + s * c
        if r[e] == 0:
            del r[e]
    return r


def lmul(a, b):
    r = {}
    for e1, c1 in a.items():
        for e2, c2 in b.items():
            r[e1 + e2] = r.get(e1 + e2, 0) + c1 * c2
    return {e: c for e, c in r.items() if c}


ONE = {0: 1}
H = {1: 1, -1: -1}  # q - q^-1


def hecke_mul_s(elem, g):
    """Right-multiply an element (dict perm -> Laurent) by T_{s_g}, s_g swaps positions g-1, g."""
    out = {}
    def acc(p, c):
        out[p] = ladd(out.get(p, {}), c)
        if not out[p]:
            del out[p]
    for w, c in elem.items():
        ws = list(w); ws[g - 1], ws[g] = ws[g], ws[g - 1]; ws = tuple(ws)
        if w[g - 1] < w[g]:
            acc(ws, c)
        else:
            acc(w, lmul(H, c)); acc(ws, c)
    return out


def T_word(word, n):
    e = {tuple(range(n)): ONE}
    for g in word:
        assert g > 0
        e = hecke_mul_s(e, g)
    return e


def tr_basis(w):
    """tr(T_w) as dict j -> Laurent, meaning sum_j L_j z^j."""
    n = len(w)
    if n == 1:
        return {0: ONE}
    p = w.index(n - 1)
    if p == n - 1:
        return tr_basis(w[:-1])
    wp = tuple(x for x in w if x != n - 1)  # in S_{n-1}
    k = p + 1
    elem = {wp: ONE}
    for g in range(n - 2, k - 1, -1):
        elem = hecke_mul_s(elem, g)
    inner = tr_elem(elem)
    return {j + 1: L for j, L in inner.items()}


def tr_elem(elem):
    r = {}
    for w, c in elem.items():
        for j, L in tr_basis(w).items():
            r[j] = ladd(r.get(j, {}), lmul(c, L))
            if not r[j]:
                del r[j]
    return r


def deg_and_num(tr):
    """Write sum_j L_j q^{3j} (q^2+1)^{-j} over common denominator (q^2+1)^J; return degree."""
    J = max(tr) if tr else 0
    num = {}
    for j, L in tr.items():
        t = lmul(L, {3 * j: 1})
        for _ in range(J - j):
            t = lmul(t, {2: 1, 0: 1})
        num = ladd(num, t)
    return (max(num) - 2 * J) if num else None, num, J


def value(tr, q):
    z = q ** 3 / (q ** 2 + 1)
    return sum(sum(Fr(c) * q ** e for e, c in L.items()) * z ** j for j, L in tr.items())


def main():
    res = {"preregistration": "docs/audits/2026-12-15-braid-word-per-chiral-fermion.md#part-4", "claims": {}}
    # A1
    fs = [tr_elem(T_word([1] * (2 * m), 2)) for m in range(4)]
    degs = [deg_and_num(f)[0] for f in fs]
    vals = {str(q): [str(value(f, q)) for f in fs] for q in (Fr(3, 2), Fr(2))}
    inc = all(value(fs[m + 1], q) > value(fs[m], q) for m in range(3) for q in (Fr(3, 2), Fr(2), Fr(11, 10)))
    res["QL_degrees"] = degs
    res["QL_values"] = vals
    res["claims"]["A1"] = inc and all(degs[m] < degs[m + 1] for m in range(3))
    # A2: all positive words in B4 up to length 6
    import itertools
    offsets = set()
    cache = {}
    for n in range(7):
        for w in itertools.product((1, 2, 3), repeat=n):
            d = deg_and_num(tr_elem(T_word(list(w), 4)))[0]
            cache[w] = d
            offsets.add(d - n)
    res["A2_offsets"] = sorted(offsets)
    res["claims"]["A2"] = len(offsets) == 1
    # A3
    L = doublet_records(4, 3, 1, 6)
    E = [r for r in L if r["electronColourPart"]]
    acts = [(cache[tuple(r["word"])], r) for r in E]
    amin = min(a for a, _ in acts)
    minimisers = [r for a, r in acts if a == amin]
    res["A3_minAction"] = amin
    res["A3_minimisers"] = [(r["word"], r["labels"], r["lkV"]) for r in minimisers]
    res["claims"]["A3"] = (len(minimisers) == 12 and all(len(r["word"]) == 3 and r["lkV"] == 0 for r in minimisers))
    res["allPassed"] = all(res["claims"].values())
    res.update({"q0Anchor": "independent", "q0AnchorReason": 'Laurent polynomials in a symbolic q with z kept symbolic; q is never evaluated, so q_0 is not read'})
    Path(__file__).with_name("braid-word-doublet-least-action.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(res, script_path=__file__, engine=None, q0_anchor=False), indent=1) + "\n")
    print(json.dumps({k: res[k] for k in ("claims", "allPassed", "QL_degrees", "A2_offsets", "A3_minAction")}))


if __name__ == "__main__":
    main()
