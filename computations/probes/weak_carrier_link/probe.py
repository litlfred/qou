import sympy as sp
from itertools import product
t=sp.symbols('t')
def burau(n,word):
    # reduced-free unreduced Burau, generator i>0 positive, <0 inverse
    M=sp.eye(n)
    for g in word:
        i=abs(g)-1
        B=sp.eye(n)
        B[i,i]=1-t; B[i,i+1]=t; B[i+1,i]=1; B[i+1,i+1]=0
        if g<0: B=B.inv()
        M=M*B
    return M
def alex(n,word):
    M=burau(n,word)
    R=(sp.eye(n)-M)[:n-1,:n-1]
    num=sp.factor(sp.simplify(R.det()))
    return sp.factor(sp.simplify(num*(1-t)/(1-t**n)))
def perm_components(n,word):
    p=list(range(n))
    for g in word:
        i=abs(g)-1; p[i],p[i+1]=p[i+1],p[i]
    seen=set();c=0
    for s in range(n):
        if s not in seen:
            c+=1;x=s
            while x not in seen: seen.add(x);x=p[x]
    return c
def jones(n,word):
    # Kauffman bracket via Temperley-Lieb is heavy; use Alexander+components+writhe as invariants here
    return None
cases={'T(2,4)=s0^4 in B2':(2,[1]*4),'T(3,5)=(s0s1)^5 in B3':(3,[1,2]*5),
       'T(2,5)':(2,[1]*5),'T(3,4)':(3,[1,2]*4),'s0^4 in B3 (+unknot)':(3,[1]*4)}
for k,(n,w) in cases.items():
    print(k,'components',perm_components(n,w),'crossings',len(w),'Alexander',alex(n,w))
