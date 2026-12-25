# R11: fold-rebound conductance ratio; exact (sympy linear algebra, closed-form inverse), see exact_inputs.py
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sympy as sp
from exact_inputs import Q0, MEAS, fl
q=Q0
c={(1,2):1,(0,3):1,(1,3):q,(0,2):q,(0,1):1/q,(2,3):1/q}
def ceff(edges,n,a,b):
    # effective conductance between a and b: ground b, solve the reduced Laplacian exactly
    L=sp.zeros(n,n)
    for (i,j),w in edges.items():
        if i==j: continue
        L[i,i]+=w;L[j,j]+=w;L[i,j]-=w;L[j,i]-=w
    keep=[k for k in range(n) if k!=b and any(L[k,m]!=0 for m in range(n))]
    Lr=L.extract(keep,keep); e=sp.zeros(len(keep),1); e[keep.index(a),0]=1
    v=Lr.LUsolve(e)
    return 1/v[keep.index(a),0]
def pleat(m):
    out={}
    for (i,j),w in c.items():
        a,b=sorted((m[i],m[j]))
        if a!=b: out[(a,b)]=out.get((a,b),0)+w
    return out
obs=MEAS["wxB_H2"]
for name,m,t,tp in (("R11a spine v0~v3",{0:0,1:1,2:2,3:0},(1,2),(1,2)),("R11b hinge v1~v2",{0:0,1:1,2:1,3:3},(0,3),(0,3))):
    S=sp.nsimplify(ceff(pleat(m),4,*tp)/ceff(c,4,*t))
    if fl(S)<=1: print(name,f"S={fl(S):.5f} <=1 FAIL"); continue
    # 2 e^(2x) - e^x = S  <=>  e^x = (1 + sqrt(1 + 8 S))/4  (the positive root)
    x=sp.log((1+sp.sqrt(1+8*S))/4)
    print(name,f"S={fl(S):.5f} x={fl(x):.4f} pred {fl(x*x):.4f} vs H2 1.994 miss {fl(100*(obs/(x*x)-1)):+.1f} %")
