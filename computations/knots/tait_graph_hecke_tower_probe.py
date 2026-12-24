#!/usr/bin/env python3
"""Tait (checkerboard) graphs of knot operators along the Hecke tower.

Preregistration: docs/audits/2026-12-03-knot-operators-tait-graph-tower.md (section "Preregistration").

A knot operator is a braid word beta in B_n acting in H_n(q). Its closure is drawn in an annulus
around the braid axis. Slot j lies between strand j and j+1 (slot 0 = centre, slot n = outside;
letter sigma_i, 0-indexed as in the corpus, sits in slot i+1). Odd slots are shaded.

* A shaded slot with m crossings is cut into m regions (cyclic); each of its crossings is an edge
  between consecutive regions, so the slot contributes an m-cycle winding once around the axis.
* A crossing in an unshaded slot j is an edge between the regions of slots j-1 and j+1 at that
  position (a rung).
* Goeritz sign of an edge = (letter exponent) * (+1 shaded slot, -1 unshaded slot).

Checks, integer arithmetic only:
  P1 each stabilisation beta -> beta*sigma_{n-1}^{+-1} (B_n -> B_{n+1}) adds exactly one edge: a
     loop if n is odd (old outside slot shaded), a pendant edge if n is even;
  P2 the core (delete loops and leaf edges until none remain) is unchanged along the tower;
  P3 |det reduced Goeritz| = |Delta(-1)|, Delta from the reduced Burau representation;
  P4 core of sigma0^w is the w-cycle, core of (sigma0 sigma1)^q is the wheel W_q;
  P5 core of the electron word sigma0 sigma1 sigma0 is the digon.

The determinant-from-Goeritz identity is Gordon-Litherland (cited); P3 tests the construction and
sign convention against an independent route. No physical reading is made here.
"""
from __future__ import annotations

import itertools
import json
import sys
from collections import Counter
from fractions import Fraction
from pathlib import Path

# ---------------------------------------------------------------- Tait graph of a closed braid


def tait_graph(word: list[tuple[int, int]], n: int):
    """Signed Tait graph of the closure of `word` in B_n.

    word: list of (i, e) meaning sigma_i^e, i in 0..n-2, e in {+1, -1}.
    Returns (vertices, edges) with edges as (u, v, sign, kind) and kind in {"cycle", "rung"}.
    """
    slot_times: dict[int, list[int]] = {j: [] for j in range(n + 1)}
    for t, (i, _e) in enumerate(word):
        slot_times[i + 1].append(t)

    def region(slot: int, t: int):
        m = len(slot_times[slot])
        if m == 0:
            return (slot, 0)
        before = sum(1 for s in slot_times[slot] if s < t)
        return (slot, before % m)

    verts = set()
    for j in range(1, n + 1, 2):
        m = len(slot_times[j])
        for a in range(max(m, 1)):
            verts.add((j, a))
    edges = []
    for t, (i, e) in enumerate(word):
        j = i + 1
        if j % 2 == 1:  # shaded slot: cycle edge between region before and after
            u = region(j, t)
            v = region(j, t + 1)
            edges.append((u, v, e, "cycle"))
        else:  # unshaded slot: rung between neighbouring shaded slots
            u = region(j - 1, t)
            v = region(j + 1, t)
            edges.append((u, v, -e, "rung"))
    return sorted(verts), edges


def core(verts, edges):
    """Delete loops, then repeatedly delete leaf edges (degree-1 vertex) with their leaf."""
    V = set(verts)
    E = [ed for ed in edges if ed[0] != ed[1]]
    changed = True
    while changed:
        changed = False
        deg = Counter()
        for u, v, *_ in E:
            deg[u] += 1
            deg[v] += 1
        for ed in E:
            u, v = ed[0], ed[1]
            leaf = u if deg[u] == 1 else (v if deg[v] == 1 else None)
            if leaf is not None and len(V) > 1:
                E.remove(ed)
                V.discard(leaf)
                changed = True
                break
    # drop isolated vertices only if something else remains
    deg = Counter()
    for u, v, *_ in E:
        deg[u] += 1
        deg[v] += 1
    if E:
        V = {x for x in V if deg[x] > 0}
    return V, E


def canonical(V, E):
    """Isomorphism class of a small multigraph (unsigned and signed), by brute force."""
    V = sorted(V)
    best = None
    for perm in itertools.permutations(range(len(V))):
        lab = {v: perm[k] for k, v in enumerate(V)}
        key = tuple(sorted((min(lab[u], lab[v]), max(lab[u], lab[v]), s) for u, v, s, _ in E))
        if best is None or key < best:
            best = key
    return (len(V), best)


def det_frac(M):
    M = [[Fraction(x) for x in row] for row in M]
    k = len(M)
    d = Fraction(1)
    for c in range(k):
        p = next((r for r in range(c, k) if M[r][c] != 0), None)
        if p is None:
            return Fraction(0)
        if p != c:
            M[c], M[p] = M[p], M[c]
            d = -d
        d *= M[c][c]
        for r in range(c + 1, k):
            f = M[r][c] / M[c][c]
            if f:
                for cc in range(c, k):
                    M[r][cc] -= f * M[c][cc]
    return d


def goeritz_det(verts, edges):
    idx = {v: k for k, v in enumerate(verts)}
    k = len(verts)
    L = [[0] * k for _ in range(k)]
    for u, v, s, _ in edges:
        if u == v:
            continue
        a, b = idx[u], idx[v]
        L[a][b] -= s
        L[b][a] -= s
        L[a][a] += s
        L[b][b] += s
    if k == 1:
        return 1
    red = [row[1:] for row in L[1:]]
    d = det_frac(red)
    assert d.denominator == 1
    return abs(int(d))


def spanning_trees(V, E):
    verts = sorted(V)
    return goeritz_det(verts, [(u, v, 1, kd) for u, v, _s, kd in E])


# ---------------------------------------------------------------- Burau route to Delta(-1)
# Laurent polynomials in t as dict exponent -> int.


def padd(a, b):
    c = dict(a)
    for k, v in b.items():
        c[k] = c.get(k, 0) + v
    return {k: v for k, v in c.items() if v}


def pmul(a, b):
    c = {}
    for k1, v1 in a.items():
        for k2, v2 in b.items():
            c[k1 + k2] = c.get(k1 + k2, 0) + v1 * v2
    return {k: v for k, v in c.items() if v}


def pneg(a):
    return {k: -v for k, v in a.items()}


ONE = {0: 1}


def burau(i: int, e: int, n: int):
    """Reduced Burau matrix of sigma_i^e (0-indexed letter) in GL_{n-1}(Z[t^{+-1}])."""
    d = n - 1
    M = [[(ONE if r == c else {}) for c in range(d)] for r in range(d)]
    r = i  # 0-indexed row of letter i
    if e == 1:
        M[r][r] = {1: -1}
        if r - 1 >= 0:
            M[r][r - 1] = {1: 1}
        if r + 1 < d:
            M[r][r + 1] = ONE
    else:
        M[r][r] = {-1: -1}
        if r - 1 >= 0:
            M[r][r - 1] = ONE
        if r + 1 < d:
            M[r][r + 1] = {-1: 1}
    return M


def mmul(A, B):
    d = len(A)
    return [[_dot(A, B, r, c, d) for c in range(d)] for r in range(d)]


def _dot(A, B, r, c, d):
    s = {}
    for k in range(d):
        if A[r][k] and B[k][c]:
            s = padd(s, pmul(A[r][k], B[k][c]))
    return s


def pdet(M):
    d = len(M)
    total = {}
    for perm in itertools.permutations(range(d)):
        sgn = 1
        for a in range(d):
            for b in range(a + 1, d):
                if perm[a] > perm[b]:
                    sgn = -sgn
        term = ONE
        for r in range(d):
            term = pmul(term, M[r][perm[r]])
            if not term:
                break
        if term:
            total = padd(total, term if sgn == 1 else pneg(term))
    return total


def alexander_at_minus_one(word, n):
    if n == 1:
        return 1
    d = n - 1
    P = [[(ONE if r == c else {}) for c in range(d)] for r in range(d)]
    for i, e in word:
        P = mmul(P, burau(i, e, n))
    IminusP = [[padd(ONE if r == c else {}, pneg(P[r][c])) for c in range(d)] for r in range(d)]
    num = pdet(IminusP)
    if not num:
        return 0
    lo = min(num)
    poly = [0] * (max(num) - lo + 1)
    for k, v in num.items():
        poly[k - lo] = v
    # exact division by 1 + t + ... + t^{n-1} (monic, integer)
    den = [1] * n
    quot = [0] * (len(poly) - len(den) + 1)
    rem = poly[:]
    for k in range(len(quot) - 1, -1, -1):
        c = rem[k + len(den) - 1]
        quot[k] = c
        for j in range(len(den)):
            rem[k + j] -= c * den[j]
    assert all(x == 0 for x in rem), "Burau numerator not divisible by [n]_t"
    return abs(sum(c * (-1) ** k for k, c in enumerate(quot)))


# ---------------------------------------------------------------- the cases

CASES = {
    "Hopf sigma0^2": ([(0, 1)] * 2, 2, 2),
    "trefoil T(2,3) sigma0^3": ([(0, 1)] * 3, 2, 3),
    "T(2,5) sigma0^5": ([(0, 1)] * 5, 2, 5),
    "T(3,4) (sigma0 sigma1)^4": ([(0, 1), (1, 1)] * 4, 3, 3),
    "T(3,5) (sigma0 sigma1)^5": ([(0, 1), (1, 1)] * 5, 3, 1),
    "figure-eight (sigma0 sigma1^-1)^2": ([(0, 1), (1, -1)] * 2, 3, 5),
    "electron sigma0 sigma1 sigma0": ([(0, 1), (1, 1), (0, 1)], 3, 2),
}


def cycle_class(w):
    V = list(range(w))
    E = [(a, (a + 1) % w, 1, "") for a in range(w)]
    return canonical(V, E)


def wheel_class(q):
    V = list(range(q + 1))
    E = [(a, (a + 1) % q, 1, "") for a in range(q)] + [(a, q, -1, "") for a in range(q)]
    return canonical(V, E)


def main() -> int:
    results = {}
    fails = []
    for name, (word, n, expected_det) in CASES.items():
        levels = []
        w, nn = list(word), n
        core0 = None
        for lvl in range(4):
            V, E = tait_graph(w, nn)
            cV, cE = core(V, E)
            cls = canonical(cV, cE)
            g = goeritz_det(V, E)
            a = alexander_at_minus_one(w, nn)
            rec = {
                "n": nn,
                "word": [f"s{i}{'' if e == 1 else '^-1'}" for i, e in w],
                "vertices": len(V),
                "edges": len(E),
                "loops": sum(1 for u, v, *_ in E if u == v),
                "core_vertices": len(cV),
                "core_edges": len(cE),
                "core_spanning_trees": spanning_trees(cV, cE),
                "goeritz_det": g,
                "alexander_abs_at_minus_one": a,
            }
            if g != a:
                fails.append(f"P3 {name} level {lvl}: goeritz {g} vs Delta(-1) {a}")
            if lvl == 0:
                core0 = cls
                if g != expected_det:
                    fails.append(f"P3 {name}: det {g}, expected {expected_det}")
            else:
                prev = levels[-1]
                added = rec["edges"] - prev["edges"]
                new_loops = rec["loops"] - prev["loops"]
                kind = "loop" if new_loops == 1 else "pendant"
                rec["added_edge"] = kind
                want = "loop" if (nn - 1) % 2 == 1 else "pendant"
                if added != 1 or kind != want:
                    fails.append(f"P1 {name} level {lvl}: added {added} {kind}, wanted 1 {want}")
                if cls != core0:
                    fails.append(f"P2 {name} level {lvl}: core changed")
            levels.append(rec)
            # unfold one level: append sigma_{nn-1}^{+1} in B_{nn+1}
            w = w + [(nn - 1, 1)]
            nn += 1
        results[name] = levels

    # P4, P5
    for wdeg in (2, 3, 5):
        V, E = core(*tait_graph([(0, 1)] * wdeg, 2))
        if canonical(V, E) != cycle_class(wdeg):
            fails.append(f"P4 sigma0^{wdeg} core is not C_{wdeg}")
    for q in (4, 5):
        V, E = core(*tait_graph([(0, 1), (1, 1)] * q, 3))
        if canonical(V, E) != wheel_class(q):
            fails.append(f"P4 (s0 s1)^{q} core is not signed wheel W_{q}")
    V, E = core(*tait_graph([(0, 1), (1, 1), (0, 1)], 3))
    if canonical(V, E) != cycle_class(2):
        fails.append("P5 electron core is not the digon")

    for name, levels in results.items():
        print(name)
        for r in levels:
            print(
                f"  n={r['n']} V={r['vertices']} E={r['edges']} loops={r['loops']} "
                f"added={r.get('added_edge', '-'):8s} core(V,E)=({r['core_vertices']},{r['core_edges']}) "
                f"trees(core)={r['core_spanning_trees']} |Goeritz|={r['goeritz_det']} "
                f"|Delta(-1)|={r['alexander_abs_at_minus_one']}"
            )
    print("FAILS:" if fails else "ALL PREDICTIONS P1-P5 HOLD")
    for f in fails:
        print("  ", f)
    out = Path(__file__).with_suffix(".out.json")
    out.write_text(json.dumps({"cases": results, "fails": fails}, indent=1) + "\n")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
