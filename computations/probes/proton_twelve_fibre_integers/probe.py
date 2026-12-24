"""Fibre integers (PREREGISTRATION.md). Fibre data from the braid / monodromy; homology from SnapPy."""
import json, warnings; warnings.filterwarnings("ignore")
import snappy; from snappy import Link
def perm_of(word, n=3):
    p = list(range(n))
    for g in word:
        i = abs(g) - 1; p[i], p[i+1] = p[i+1], p[i]
    return p
def homology(M):
    H = M.homology(); ed = H.elementary_divisors()
    tor = 1
    for d in ed:
        if d != 0: tor *= d
    return sum(1 for d in ed if d == 0), tor
out = {}
# proton
M = Link(braid_closure=[1, -2]*3 + [3, 2, 1, 1, 2, 3]).exterior(); M.canonize()
b1, tor = homology(M)
p = perm_of([1, -2]*3); tr = sum(1 for i in range(3) if p[i] == i)   # V^3 acts on H1(F)=Z^3 by permuting punctures
out["proton_M_V3"] = dict(I1=M.num_cusps()-1, I2=b1-1, I3=tor, I4=2, I5=4, I6=tr, I7=abs(1-tr), I8=12)
# muon 4_1: fibre punctured torus, monodromy RL = [[2,1],[1,1]] on H1 = Z^2
N = snappy.Manifold("m004"); b1m, torm = homology(N)
out["muon_4_1"] = dict(I1=N.num_cusps()-1, I2=b1m-1, I3=torm, I4=1, I5=1, I6=3, I7=2, I8=N.num_tetrahedra())
keys = [f"I{k}" for k in range(1, 9)]
out["primary_hits"] = [k for k in keys if out["proton_M_V3"][k] == 6 and out["muon_4_1"][k] == 0]
out["secondary_hits"] = [k for k in keys if out["proton_M_V3"][k] == 12 and out["muon_4_1"][k] == 0]
print(json.dumps(out, indent=1)); json.dump(out, open("result.json", "w"), indent=1)
