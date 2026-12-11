#!/usr/bin/env python3
"""FCC placement rules P0 (production radial), P1 (layer F1), G1 (site greedy), G2 (tetrahedron greedy).
Integer geometry only. Preregistered in PREREGISTRATION.md."""
import sys
from itertools import combinations
from pathlib import Path
COMP = Path(__file__).resolve().parents[2]
sys.path[:0] = [str(COMP), str(COMP / "substrate")]
from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering

R = 7
SITES = [(x, y, z) for x in range(-R, R + 2) for y in range(-R, R + 2) for z in range(-R, R + 2) if (x + y + z) % 2 == 0]
def d2(p, q): return (p[0]-q[0])**2 + (p[1]-q[1])**2 + (p[2]-q[2])**2
def hole(p): return (2*p[0]-1)**2 + (2*p[1]-1)**2 + (2*p[2]-1)**2
NB = [(a, b, c) for a in (-1, 0, 1) for b in (-1, 0, 1) for c in (-1, 0, 1) if a*a + b*b + c*c == 2]
def nbrs(p): return [(p[0]+a, p[1]+b, p[2]+c) for a, b, c in NB]
def contacts(p, placed): return sum(1 for n in nbrs(p) if n in placed)

def order_P0(n): return build_fcc_shell_ordering(n + 8)[:n]
def order_P1(n): return build_fcc_shell_ordering(n + 8, layers=True)[:n]
def order_G1(n):
    out, placed = [], set()
    while len(out) < n:
        cand = {m for p in placed for m in nbrs(p)} - placed if placed else set(SITES)
        best = min(cand, key=lambda p: (-contacts(p, placed), hole(p), p))
        out.append(best); placed.add(best)
    return out
def unit_tets():
    S = set(SITES); res = set()
    for p in SITES:
        ns = [n for n in nbrs(p) if n in S]
        for a, b, c in combinations(ns, 3):
            if d2(a, b) == 2 and d2(a, c) == 2 and d2(b, c) == 2: res.add(tuple(sorted((p, a, b, c))))
    return sorted(res)
TETS = unit_tets()
def order_G2(n):
    if n < 4: return order_G1(n)
    out, placed = [], set()
    while len(out) + 4 <= n:
        best = None
        for t in TETS:
            if any(s in placed for s in t): continue
            c = sum(contacts(s, placed) for s in t)
            if placed and c == 0: continue
            key = (-c, sum(hole(s) for s in t), t)
            if best is None or key < best[0]: best = (key, t)
        t = best[1]; out += sorted(t, key=lambda s: (hole(s), s)); placed |= set(t)
    while len(out) < n:
        cand = {m for p in placed for m in nbrs(p)} - placed
        best = min(cand, key=lambda p: (-contacts(p, placed), hole(p), p)); out.append(best); placed.add(best)
    return out

def tets_in(pts):
    s = set(pts); res = []
    for t in TETS:
        if all(x in s for x in t): res.append(t)
    return res
def max_disjoint(pts):
    ts = tets_in(pts); best = 0
    def rec(i, used, k):
        nonlocal best
        best = max(best, k)
        if k + (len(ts) - i) <= best: return
        for j in range(i, len(ts)):
            if not (set(ts[j]) & used): rec(j + 1, used | set(ts[j]), k + 1)
    rec(0, set(), 0); return best
def edges(pts):
    s = set(pts); return sum(contacts(p, s) for p in s) // 2
