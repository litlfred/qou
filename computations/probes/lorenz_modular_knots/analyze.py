#!/usr/bin/env python3
"""Evaluate P1-P5 of PREREGISTRATION.md on the probe's result files.

Volumes are SnapPy floats (external input). They are read as decimal strings into
mpmath and only used for ranking and ratios, never in an identity.
"""
from __future__ import annotations

import json
from collections import Counter, defaultdict
from pathlib import Path

import sys
import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[2] / 'tools/qou-substrate/python'))
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps(30)


def load():
    rows = []
    for f in sorted(HERE.glob("lorenz-modular-knots*.result.json")):
        rows += json.loads(f.read_text())["rows"]
    seen, out = set(), []
    for r in rows:
        if r["word"] not in seen:
            seen.add(r["word"])
            out.append(r)
    return out


def ranks(xs):
    order = sorted(range(len(xs)), key=lambda i: xs[i])
    r = [mp.mpf(0)] * len(xs)
    i = 0
    while i < len(order):
        j = i
        while j + 1 < len(order) and xs[order[j + 1]] == xs[order[i]]:
            j += 1
        avg = mp.mpf(i + j) / 2 + 1
        for k in range(i, j + 1):
            r[order[k]] = avg
        i = j + 1
    return r


def spearman(a, b):
    ra, rb = ranks(a), ranks(b)
    n = len(a)
    ma, mb = sum(ra) / n, sum(rb) / n
    cov = sum((x - ma) * (y - mb) for x, y in zip(ra, rb))
    va = sum((x - ma) ** 2 for x in ra)
    vb = sum((y - mb) ** 2 for y in rb)
    return cov / mp.sqrt(va * vb)


def main():
    rows = load()
    print(f"rows: {len(rows)}, n range {min(r['n'] for r in rows)}..{max(r['n'] for r in rows)}")
    # P1
    checked = [r for r in rows if r["P1_statesum_agree"] is not None]
    bad = [r["word"] for r in checked if not r["P1_statesum_agree"]]
    tor = [r for r in rows if r["jones_equals_torus"]]
    print(f"P1: state sum checked {len(checked)}/{len(rows)}, mismatches {bad}")
    # types
    def kind(r):
        if r["jones_trivial"]:
            return "unknot"
        if r["jones_equals_torus"]:
            return r["jones_equals_torus"]
        if r["hyperbolic"]:
            return "hyperbolic:" + ",".join(x for x in r["snappy_identify"] if x.startswith("K")) + f" vol={r['volume_snappy']}"
        return "other(non-geometric, non-torus Jones)"
    by_n = defaultdict(Counter)
    for r in rows:
        by_n[r["n"]][kind(r)] += 1
    for n in sorted(by_n):
        print(f"  n={n}: " + "; ".join(f"{k} x{v}" for k, v in sorted(by_n[n].items())))
    # consistency: a torus-Jones row must not be SnapPy-hyperbolic
    clash = [r["word"] for r in tor if r["hyperbolic"]]
    print(f"  torus-Jones rows that SnapPy calls hyperbolic: {clash}")
    # P2
    p2 = all(r["jones_trivial"] or r["jones_equals_torus"] for r in rows if r["n"] <= 3)
    print(f"P2 (n<=3 unknot or torus): {p2}")
    # P3
    hyp = [r for r in rows if r["hyperbolic"]]
    print(f"P3: hyperbolic rows {len(hyp)}; distinct volumes "
          f"{sorted(set(mp.nstr(mp.mpf(r['volume_snappy']), 9) for r in hyp))}")
    # P4
    best = defaultdict(lambda: mp.mpf(0))
    bestl = mp.mpf(0)
    for r in hyp:
        v = mp.mpf(r["volume_snappy"])
        best[r["n"]] = max(best[r["n"]], v / r["n"])
        bestl = max(bestl, v / mp.mpf(r["geodesic_length"]))
    print("P4: max Vol/n by n: " + ", ".join(f"{n}:{mp.nstr(best[n], 8)}" for n in sorted(best)))
    print(f"    max Vol/ell: {mp.nstr(bestl, 8)}")
    # P5: one point per knot type (distinct volume), log det vs vol
    pts = {}
    for r in hyp:
        pts[mp.nstr(mp.mpf(r["volume_snappy"]), 9)] = mp.log(r["determinant"])
    if len(pts) >= 3:
        vs = [mp.mpf(v) for v in pts]
        print(f"P5: Spearman(log det, Vol) over {len(pts)} knot types = {mp.nstr(spearman(list(pts.values()), vs), 6)}")
    else:
        print(f"P5: untestable ({len(pts)} distinct hyperbolic knot types)")
    for v, ld in sorted(pts.items()):
        print(f"    vol {v}  det {int(mp.nint(mp.e ** ld))}")


if __name__ == "__main__":
    main()


def cable_check():
    """Rows that are neither torus-Jones nor SnapPy-hyperbolic: compare their Jones with
    the 4-braid (s2 s1 s3 s2)^3 s1^k (a 2-cable of the trefoil), k odd. Identification
    by Jones polynomial only."""
    import runpy  # noqa: PLC0415

    g = runpy.run_path(str(HERE / "lorenz_modular_knots_probe.py"), run_name="lib")
    others = {}
    for r in load():
        if not r["jones_trivial"] and not r["jones_equals_torus"] and not r["hyperbolic"]:
            key = tuple(sorted((int(e), c) for e, c in r["jones_tl"].items()))
            others.setdefault(key, []).append(r["word"])
    for key, words in others.items():
        V = dict(key)
        hit = None
        for k in range(1, 16, 2):
            w = [2, 1, 3, 2] * 3 + [1] * k
            J = g["jones_from_bracket"](g["tl_markov_bracket"](w, 4), len(w))
            if J == V or g["mirror"](J) == V:
                hit = k
        print(f"other Jones class ({len(words)} words, e.g. {words[0]}): "
              f"equals Jones of (s2 s1 s3 s2)^3 s1^k for k = {hit}")


if __name__ == "__main__":
    cable_check()
