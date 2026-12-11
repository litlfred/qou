"""Preregistered: the generation-split block (BringGenerationSplitAndCKMTexture) uses S4, S3 and S3xS2 (not their
A5-parts A4, S3tw). Prediction: no class is FIXED by S4 or S3xS2, but the 8 A4-classes (resp. 8 S3tw-classes) are
fixed up to sign, g.x in {x,-x}, by S4 (resp. S3xS2). Cover for L and -L = 2L is the same cover, so up to sign is the
physically relevant stabiliser. Exact, mod 3."""
import io, contextlib, itertools, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
with contextlib.redirect_stdout(io.StringIO()):
    import pic3_split_test as T
    import pic3_subgroup_fixed as F
from pic3_split_test import rho_M
subs=F.subs
def mv(R,x): return tuple(sum(R[i][j]*x[j] for j in range(8))%3 for i in range(8))
X=[x for x in itertools.product(range(3),repeat=8) if any(x)]
neg=lambda x: tuple((-t)%3 for t in x)
print("subgroup  order  classes fixed up to sign (g.x = +-x for all g)  | classes fixed exactly")
for name in ["A4","S4","S3tw=(S3xS2)^A5","S3xS2","C6=<(012)(34)>","S3 on {0,1,2}","C3","C5","F20"]:
    H=subs[name]; Rs=[rho_M(g) for g in H]
    ups=0; fx=0
    for x in X:
        imgs=[mv(R,x) for R in Rs]
        if all(y in (x,neg(x)) for y in imgs): ups+=1
        if all(y==x for y in imgs): fx+=1
    print(f"{name:20s} {len(H):4d}  {ups:5d}  | {fx}")
