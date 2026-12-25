#!/usr/bin/env python3
"""Relabelling-average arm (exact, A <= 5) of the preregistered Tait probe. arb arithmetic."""
import sys, itertools
sys.path.insert(0, 'computations/probes/sm36_tait_pair_conductance')
from probe import *   # letters, Geff, terminals, tait_graph, arb, q
import mpmath as mp

def swap_word(k):
    # ribbon k (strands 3k..3k+2) crosses over ribbon k+1: 9 positive crossings
    return [(3*k+2-t+u, 1) for t in range(3) for u in range(3)]

def perm_word(p):
    # bubble sort -> reduced word of adjacent ribbon swaps for permutation p (list)
    p = list(p); w = []; n = len(p)
    for i in range(n):
        for j in range(n-1-i):
            if p[j] > p[j+1]:
                p[j], p[j+1] = p[j+1], p[j]; w.append(j)
    return w  # number of swaps = inversions

def conj_graph(A, v, mode):
    L = letters(A)
    pre = [x for k in v for x in swap_word(k)]
    suf = [(g, -e) for (g, e) in reversed(pre)]
    word = [(g, 1, e) for (g, e) in pre] + [(g, w, 1) for g, w in L] + [(g, 1, e) for (g, e) in suf]
    verts, edges = tait_graph([(g, e) for g, w, e in word], 3*A)
    out = [(u, vv, (s*w if mode == 'S' else arb(1)), kd) for (u, vv, s, kd), (g, w, e) in zip(edges, word)]
    return verts, out

def run(A, mode, weight):
    mid = (A-2)//2
    tot = {'mid': arb(0), 'avg': arb(0)}; Z = arb(0); ok = True
    for p in itertools.permutations(range(A)):
        v = perm_word(p); l = len(v)
        mu = (arb(str(q))**(2*l)) if weight == 'primary' else arb(1)
        verts, edges = conj_graph(A, v, mode)
        Gs = []
        for k in range(A-1):
            T = terminals(verts, k)
            Gs.append(None if T is None else Geff(verts, edges, *T))
        if any(g is None for g in Gs): ok = False; continue
        tot['mid'] += mu*Gs[mid]; tot['avg'] += mu*sum(Gs, arb(0))/len(Gs); Z += mu
    return ok, (tot['mid']/Z).str(10, radius=False), (tot['avg']/Z).str(10, radius=False)

if __name__ == '__main__':
    for A in [int(a) for a in sys.argv[1:]] or [2, 3, 4]:
        for mode in ('S', 'U'):
            for wt in ('primary', 'uniform'):
                print(A, mode, wt, run(A, mode, wt), flush=True)
