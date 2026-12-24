"""Wigner-coset check of the octahedra's virtual tetrahedra and the T_eff <= A bound (qou-h1e0)."""
import sys
import os
HERE=os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0,HERE)
sys.path[:0]=[os.path.normpath(os.path.join(HERE,"..",".."))]
import mpmath as mp, tetrahedral_3d_simplicial_binding as TB
from octahedral_cells_probe import octahedra
pts=TB.build_fcc_shell_ordering(240)
par=lambda p:(p[0]%2,p[1]%2,p[2]%2)
for A in [16,56,120,208,238]:
    comp=TB.precompute_complex_for_a(A,pts,{})
    deg=[0]*A
    for u,v,_ in comp["edge_caps"]: deg[u]+=1;deg[v]+=1
    cap=[min(1,3/max(1,d)) for d in deg]
    T=sum(float(c[4]) for c in comp["tet_caps"])
    octs=octahedra(pts[:A]); O=0.0; quart=0; tot=0
    for o in octs:
        vs=[i for pr in o.values() for i in pr]
        co=1.0
        for i in vs: co*=cap[i]
        O+=co**(1/6)
        for ax,(i,j) in o.items():
            others=[p for a2,p in o.items() if a2!=ax]
            for x in others[0]:
                for y in others[1]:
                    tot+=1; quart+= len({par(pts[k]) for k in (i,j,x,y)})==4
    print(A,"T_eff",round(T,2),"T_eff/A",round(T/A,3),"O-c adds",round(4*O,2),"total/A",round((T+4*O)/A,3),"| virtual tets with 4 distinct cosets:",quart,"of",tot)
