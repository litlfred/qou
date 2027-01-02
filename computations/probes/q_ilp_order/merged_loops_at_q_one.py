# q = 1: the most loops that can be merged on 3A strands when every two-row (isospin) character and the (A,A,A) colour character stay >= 0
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
C={}
for A in range(1,11):
    b=(0,())
    for mu in parts(3*A):
        c=3*A-len(mu)
        if c>b[0] and min(tworow(mu))>=0 and singlet(mu,A)>=0: b=(c,mu)
    C[A]=b[0]
print(C)
print('best split', {A:max(C[a]+C[A-a] for a in range(1,A//2+1)) for A in range(2,11)})
