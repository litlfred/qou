import numpy as np, math
q=1.10997858275
c={(1,2):1,(0,3):1,(1,3):q,(0,2):q,(0,1):1/q,(2,3):1/q}
def ceff(edges,n,a,b):
    L=np.zeros((n,n))
    for (i,j),w in edges.items():
        if i==j: continue
        L[i,i]+=w;L[j,j]+=w;L[i,j]-=w;L[j,i]-=w
    e=np.zeros(n);e[a]=1;e[b]=-1
    return 1/(e@np.linalg.pinv(L)@e)
def pleat(m):
    out={}
    for (i,j),w in c.items():
        a,b=sorted((m[i],m[j]))
        if a!=b: out[(a,b)]=out.get((a,b),0)+w
    return out
for name,m,t,tp in (("R11a spine v0~v3",{0:0,1:1,2:2,3:0},(1,2),(1,2)),("R11b hinge v1~v2",{0:0,1:1,2:1,3:3},(0,3),(0,3))):
    S=ceff(pleat(m),4,*tp)/ceff(c,4,*t)
    lo,hi=0.0,20.0
    f=lambda x:2*math.exp(2*x)-math.exp(x)
    if S<=1: print(name,f"S={S:.5f} <=1 FAIL"); continue
    for _ in range(200):
        mid=(lo+hi)/2
        if f(mid)<S: lo=mid
        else: hi=mid
    print(name,f"S={S:.5f} x={lo:.4f} pred {lo*lo:.4f} vs H2 1.994 miss {100*(1.994/(lo*lo)-1):+.1f} %")
