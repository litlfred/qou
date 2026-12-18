"""Total-momentum regularity on the on-shell ring A_n (preregistered 2026-12-13).

A_n is spanned in degree d by monomials in lambda_{i,a}, lambdatilde_{i,b} that have
bidegree (k_i, k_i) in each particle i with sum k_i = d. The four total momenta are
P_{ab} = sum_i lambda_{i,a} lambdatilde_{i,b}. If they form a regular sequence, the
Hilbert function of A_n/(P) equals the coefficients of H_{A_n}(t) (1 - t)^4.

Exact integer arithmetic; ranks are taken modulo the prime 32003. A rank mod p is at
most the rank over Q, so a MATCH here is evidence, not a proof, of the rational
statement. No witness is written; results are recorded in
docs/audits/2026-12-13-sm-operator-count-one-generation.md.
"""
import itertools, sys
import numpy as np
P=32003
def comps(d,n):
    if n==1: yield (d,); return
    for k in range(d+1):
        for r in comps(d-k,n-1): yield (k,)+r
def basis(n,d):
    B=[]
    for ks in comps(d,n):
        per=[]
        for k in ks:
            per.append([(a,k-a,b,k-b) for a in range(k+1) for b in range(k+1)])
        for combo in itertools.product(*per):
            B.append(tuple(x for c in combo for x in c))
    return B
def Pmu(n):
    # light-cone P_{alpha alphadot} = sum_i lam_{i,alpha} lamt_{i,alphadot}
    out=[]
    for al in range(2):
        for ad in range(2):
            terms=[]
            for i in range(n):
                e=[0]*(4*n); e[4*i+al]+=1; e[4*i+2+ad]+=1
                terms.append(tuple(e))
            out.append(terms)
    return out
def rank_mod(M):
    M=M.copy()%P; r=0; rows,cols=M.shape
    for c in range(cols):
        piv=None
        for i in range(r,rows):
            if M[i,c]: piv=i;break
        if piv is None: continue
        M[[r,piv]]=M[[piv,r]]
        inv=pow(int(M[r,c]),P-2,P); M[r]=(M[r]*inv)%P
        nz=np.nonzero(M[:,c])[0]
        for i in nz:
            if i!=r: M[i]=(M[i]-M[i,c]*M[r])%P
        r+=1
        if r==rows: break
    return r
def quot_dim(n,d):
    Bd=basis(n,d); idx={m:j for j,m in enumerate(Bd)}
    if d==0: return len(Bd),len(Bd)
    rows=[]
    for m in basis(n,d-1):
        for terms in Pmu(n):
            v={}
            for t in terms:
                mm=tuple(a+b for a,b in zip(m,t)); j=idx[mm]; v[j]=v.get(j,0)+1
            rows.append(v)
    M=np.zeros((len(rows),len(Bd)),dtype=np.int64)
    for i,v in enumerate(rows):
        for j,c in v.items(): M[i,j]=c
    return len(Bd), len(Bd)-rank_mod(M)
def pred(n,D):
    a=[len(basis(n,d)) for d in range(D+1)]
    # multiply by (1-t)^4
    c=[1,-4,6,-4,1]
    return [sum(c[k]*a[d-k] for k in range(5) if d-k>=0) for d in range(D+1)]
for n,D in [(1,4),(2,4),(3,6),(4,4),(5,3)]:
    pr=pred(n,D); act=[quot_dim(n,d)[1] for d in range(D+1)]
    print("n",n,"actual",act,"predicted",pr, "MATCH" if act==pr else "DIFF"); sys.stdout.flush()
