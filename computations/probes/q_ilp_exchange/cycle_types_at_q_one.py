# q = 1: which cycle types of an exchange on 3A strands have every two-row character and the colour-singlet (A,A,A) character >= 0
from collections import defaultdict
def parts(n,m=None):
    m=m or n
    if n==0: yield (); return
    for k in range(min(n,m),0,-1):
        for r in parts(n-k,k): yield (k,)+r
def tworow(mu):
    n=sum(mu); P=[1]
    for c in mu:
        Q=P+[0]*c
        for i,a in enumerate(P): Q[i+c]+=a
        P=Q
    return [P[k]-(P[k-1] if k else 0) for k in range(n//2+1)]
def singlet(mu,A):
    P={(0,0):1} # exponents of x1,x2 ; x3 implied
    for c in mu:
        Q=defaultdict(int)
        for (a,b),v in P.items(): Q[a+c,b]+=v; Q[a,b+c]+=v; Q[a,b]+=v
        P=Q
    # coefficient of x^{(A,A,A)+rho} in p_mu * Vandermonde(x1>x2>x3)
    s=0
    for (i,j,k),sg in {(2,1,0):1,(1,2,0):-1,(0,1,2):-1,(2,0,1):-1,(1,0,2):1,(0,2,1):1}.items():
        s+=sg*P.get((A+2-i,A+1-j),0)
    return s
for A in range(1,8):
    n=3*A; ok=[mu for mu in parts(n) if min(tworow(mu))>=0]; ok2=[mu for mu in ok if singlet(mu,A)>=0]
    cost=lambda mu:n-len(mu); t=lambda mu:tuple(c for c in mu if c>1)
    mx=max(map(cost,ok2))
    mn=sorted({cost(m) for m in ok2})[:3]
    print(A,'classes',sum(1 for _ in parts(n)),'isospin ok',len(ok),'both',len(ok2),'max cost',mx,[t(m) for m in ok2 if cost(m)==mx][:6],'| min',[(c,[t(m) for m in ok2 if cost(m)==c]) for c in mn], '| most swaps',max(mu.count(2) for mu in ok2 if max(mu)<=2), 'every swap count ok?',[mu.count(2) for mu in ok2 if max(mu)<=2])
