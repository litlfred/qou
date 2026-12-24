#!/usr/bin/env python3
"""Evaluate 1 - r_T at the proton q0 for words given on the command line (audit 2026-12-04 identity-word section 2)."""
import importlib.util, json, sys
from pathlib import Path
import mpmath as mp
from qou_substrate.precision import set_compute_dps
P=Path(__file__).resolve().parent.parent
spec=importlib.util.spec_from_file_location("edge",P/"edge_isospin_channels"/"edge_isospin_channel_probe.py")
edge=importlib.util.module_from_spec(spec); spec.loader.exec_module(edge)
set_compute_dps(max(40, mp.mp.dps))
V,wm,ktrace=edge.V,edge.word_matrix,edge.ktrace
def setup(q):
    n,N=6,64
    Fw=wm(V(0)*3+V(3)*3,n,q); Ct=edge.casimir(list(range(6)),n,q)
    PA=edge.projector(edge.casimir([0,1,2],n,q),mp.mpf(1)/2,[mp.mpf(3)/2],q,N)
    PB=edge.projector(edge.casimir([3,4,5],n,q),mp.mpf(1)/2,[mp.mpf(3)/2],q,N)
    G={};
    for T in (0,1):
        Pi=edge.projector(Ct,mp.mpf(T),[mp.mpf(t) for t in range(4) if t!=T],q,N); G[T]=Pi*PA*PB*Fw
    return G,{T:ktrace(G[T],n,q) for T in (0,1)}
q0=mp.mpf(edge.q_at())  # proton pin from q_parameter (source of truth), at 40 dps
G,nm=setup(q0)
for w in sys.argv[1:]:
    X=wm(sum((V(int(c)) for c in w),[]),6,q0)
    r={T:ktrace(G[T]*X,6,q0)/nm[T] for T in (0,1)}
    print(w, 'r0=',mp.nstr(r[0],10),'r1=',mp.nstr(r[1],10),'1-r0=',mp.nstr(1-r[0],6),'1-r1=',mp.nstr(1-r[1],6))
