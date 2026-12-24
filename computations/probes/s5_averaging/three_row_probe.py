"""Part I: three-row shapes. SU(3)_2 (q a primitive 10th root: q = e^{i pi/(k+3)}, k = 2) path counting on V^{x5}.
Compare dim of the image of H_5 with the Brauer-line simples at e=5 (1,3,3,1 on the principal block; 5, 5 defect zero).
Exact integers. Fusion graph by Kac-Walton at level 2 (weights (l1,l2), l1+l2<=2); (3,0),(2,1),(1,2) vanish (level k+1 wall).
"""
import itertools
adj = {(0,0):[(1,0)], (1,0):[(2,0),(0,1)], (0,1):[(1,1),(0,0)], (2,0):[(1,1)], (1,1):[(0,2),(1,0)], (0,2):[(0,1)]}
v = {w:(1 if w==(0,0) else 0) for w in adj}
for n in range(1,6):
    new = {w:0 for w in adj}
    for w,c in v.items():
        for u in adj[w]: new[u]+=c
    v = new
    print(n, {w:c for w,c in v.items() if c}, " sum m^2 =", sum(c*c for c in v.values()))
m = v; tot = sum(c*c for c in m.values())
dims = {"(5)":1,"(4,1)":4,"(3,2)":5,"(3,1,1)":6,"(2,2,1)":5}
print("generic SU(3) image dim on 5 strands:", sum(d*d for d in dims.values()))
print("level-2 image dim:", tot)
S = {"S1":1,"S2":3,"S3":3,"S4":1,"P32":5,"P221":5}
hits = [sub for r in range(1,7) for sub in itertools.combinations(S, r) if sum(S[k]**2 for k in sub)==tot]
print("subsets of the e=5 simples (dims 1,3,3,1,5,5) with sum of squares", tot, ":", hits)
print("multiplicities (dims of simples in the quotient):", sorted(c for c in m.values() if c))
