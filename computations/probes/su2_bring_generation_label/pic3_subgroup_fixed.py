"""Preregistered: which subgroups H of S5 fix a nonzero class of Pic0(Bring)[3] (H1(Sigma4;F3), computed from the
{5,4} regular map in pic3_split_test.py)? Prediction from the corpus docstring: C5, A5, S5, S4, S3xS2 fix none;
A4, (S3xS2)^A5, C6 fix 8; C3 fixes 80."""
import io, contextlib, itertools, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
with contextlib.redirect_stdout(io.StringIO()):
    import pic3_split_test as T
from pic3_split_test import comp, gen, rho_M, nullspace, order, sign
def fixdim(H):
    rows=[]
    for g in H:
        R=rho_M(g)
        for i in range(8): rows.append([(R[i][j]-(1 if i==j else 0))%3 for j in range(8)])
    return len(nullspace(rows,8))
def sub(*gs): return gen(list(gs))
c=lambda *cyc: tuple(sum(([cyc_i for cyc_i in [0]] ,[]) ,[])) if False else None
def perm(cycles):
    p=list(range(5))
    for cy in cycles:
        for i in range(len(cy)): p[cy[i]]=cy[(i+1)%len(cy)]
    return tuple(p)
t=lambda *cy: perm(cy)
subs={
 "C2 (01)":sub(t((0,1))),
 "C2 (01)(23)":sub(t((0,1),(2,3))),
 "C3":sub(t((0,1,2))),
 "C4":sub(t((0,1,2,3))),
 "C5":sub(t((0,1,2,3,4))),
 "C6=<(012)(34)>":sub(t((0,1,2),(3,4))),
 "V4 normal in A4":sub(t((0,1),(2,3)),t((0,2),(1,3))),
 "V4 {(01),(23)}":sub(t((0,1)),t((2,3))),
 "S3 on {0,1,2}":sub(t((0,1,2)),t((0,1))),
 "S3tw=(S3xS2)^A5":sub(t((0,1,2)),t((0,1),(3,4))),
 "A4":sub(t((0,1,2)),t((0,1),(2,3))),
 "S4":sub(t((0,1,2,3)),t((0,1))),
 "S3xS2":sub(t((0,1,2)),t((0,1)),t((3,4))),
 "D5":sub(t((0,1,2,3,4)),t((1,4),(2,3))),
 "F20":sub(t((0,1,2,3,4)),t((1,2,4,3))),
 "A5":sub(t((0,1,2)),t((0,1,2,3,4))),
 "S5":sub(t((0,1,2,3,4)),t((0,1))),
}
print("subgroup, order, dim fixed space in M (nonzero classes = 3^dim - 1)")
for n,H in subs.items():
    d=fixdim(H); print(f"{n:22s} {len(H):4d}  dim={d}  nonzero={3**d-1}")
