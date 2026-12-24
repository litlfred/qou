#!/usr/bin/env python3
"""The q-tetrahedron fold chain (rule Q) and the link its ribbon traces.

Preregistration: docs/audits/2026-12-03-qtet-fold-ribbon-preregistration.md (written first).

Rule Q: fold t glues the next q-tetrahedron on the face opposite the oldest vertex, by a rotation,
so orientations alternate eps_t = (-1)^t (`rotation_glue_mirror`). The shared faces form a zigzag
strip; hinge t leans to side t mod 2. Readout (chosen dictionary): hinge t -> sigma_{t mod 2}^{eps_t}.
Integer and Fraction arithmetic only. No physical reading.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from tait_graph_hecke_tower_probe import (  # noqa: E402
    alexander_at_minus_one, canonical, core, goeritz_det, spanning_trees, tait_graph)


def rule_q_word(k: int):
    return [(t % 2, 1 if t % 2 == 0 else -1) for t in range(k)]


def components(word, n):
    perm = list(range(n))
    for i, _e in word:
        perm[i], perm[i + 1] = perm[i + 1], perm[i]
    seen, c = set(), 0
    for s in range(n):
        if s in seen:
            continue
        c += 1
        x = s
        while x not in seen:
            seen.add(x)
            x = perm[x]
    return c


def lucas(n):
    a, b = 2, 1
    for _ in range(n):
        a, b = b, a + b
    return a


def wheel_unsigned(m):
    V = list(range(m + 1))
    E = [(a, (a + 1) % m, 1, "") for a in range(m)] + [(a, m, 1, "") for a in range(m)]
    return canonical(V, E)


def mirror(w):
    return [(i, -e) for i, e in w]


def flip(w):
    return [(1 - i, e) for i, e in w]


def rotate(w, r):
    return w[r:] + w[:r]


def main() -> int:
    fails, rows = [], []
    expect_det = {1: 1, 2: 1, 3: 2, 4: 5, 6: 16, 8: 45, 10: 121}
    expect_comp = {1: 1, 2: 1, 3: 2, 4: 1, 6: 3, 8: 1, 10: 1}
    for k in range(1, 13):
        w = rule_q_word(k)
        n = 2 if k == 1 else 3
        V, E = tait_graph(w, n)
        g = goeritz_det(V, E)
        a = alexander_at_minus_one(w, n)
        c = components(w, n)
        cV, cE = core(V, E)
        signs = sorted({s for *_x, s, _kind in E})
        rec = {"k": k, "n": n, "word": [f"s{i}{'' if e == 1 else '^-1'}" for i, e in w],
               "det": g, "alexander_abs_at_minus_one": a, "components": c,
               "goeritz_signs": signs, "core_vertices": len(cV), "core_edges": len(cE),
               "core_spanning_trees": spanning_trees(cV, cE)}
        if g != a:
            fails.append(f"P5 k={k}: goeritz {g} vs Delta(-1) {a}")
        if k in expect_det and g != expect_det[k]:
            fails.append(f"P1/P2 k={k}: det {g}, expected {expect_det[k]}")
        if k in expect_comp and c != expect_comp[k]:
            fails.append(f"P1/P2 k={k}: components {c}, expected {expect_comp[k]}")
        if k % 2 == 0:
            m = k // 2
            if g != lucas(2 * m) - 2:
                fails.append(f"P2 k={k}: det {g} vs L_2m - 2 = {lucas(2 * m) - 2}")
            if c != (3 if m % 3 == 0 else 1):
                fails.append(f"P2 k={k}: components {c}")
            amph = mirror(w) == rotate(flip(w), 1)
            rec["mirror_eq_rotate_flip"] = amph
            if not amph:
                fails.append(f"P3 k={k}: mirror != rotate(flip)")
            if m >= 2:
                if len(signs) != 1:
                    fails.append(f"P4 k={k}: mixed Goeritz signs {signs}")
                if canonical(cV, cE) != wheel_unsigned(m) and not (m == 2):
                    fails.append(f"P4 k={k}: core is not W_{m}")
                if m == 2 and (len(cV), len(cE)) != (3, 4):
                    fails.append("P4 k=4: core is not the triangle with a doubled edge")
                if rec["core_spanning_trees"] != g:
                    fails.append(f"P4 k={k}: trees {rec['core_spanning_trees']} != det {g}")
        rows.append(rec)
        print(f"k={k:2d} n={n} det={g:4d} |D(-1)|={a:4d} comps={c} signs={signs} "
              f"core(V,E)=({len(cV)},{len(cE)}) trees={rec['core_spanning_trees']}")
    print("FAILS:" if fails else "ALL PREDICTIONS P1-P5 HOLD")
    for f in fails:
        print("  ", f)
    out = Path(__file__).with_suffix(".out.json")
    out.write_text(json.dumps({"rows": rows, "fails": fails}, indent=1) + "\n")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
