#!/usr/bin/env python3
"""Arm J (see PREREGISTRATION Addendum 2): bridge letters (gen%3==2) carry conductance eps."""
import sys
sys.path.insert(0, 'computations/probes/sm36_tait_pair_conductance')
from probe import *

def run(A, eps):
    L = letters(A)
    verts, edges = tait_graph([(g, 1) for g, w in L], 3*A)
    E = [(u, v, (eps if g % 3 == 2 else arb(1)), kd) for (u, v, s, kd), (g, w) in zip(edges, L)]
    Gs = []
    for k in range(A-1):
        T = terminals(verts, k)
        Gs.append(Geff(verts, E, *T) if T else None)
    mid = Gs[(A-2)//2]
    avg = sum(Gs, arb(0))/len(Gs) if all(g is not None for g in Gs) else None
    return mid, avg

if __name__ == '__main__':
    eh = arb(str(h))
    for A in [int(a) for a in sys.argv[1:]]:
        for name, eps in (('h', eh), ('h/10', eh/10)):
            mid, avg = run(A, eps)
            f = lambda x: None if x is None else x.str(10, radius=False)
            print(A, name, 'mid', f(mid), 'avg', f(avg), 'kappa_mid', None if mid is None else f(mid/eps), 'kappa_avg', None if avg is None else f(avg/eps), flush=True)
