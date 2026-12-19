import sys, random, itertools
sys.path.insert(0,'../..')
import mpmath as mp, sympy as sp
import kazhdan_lusztig as K
Q="1.10997858275138"
def build(n, dps):
    mp.mp.dps=dps
    q=mp.mpf(Q); h=q-1/q
    perms=K.permutations_S_n(n); idx={p:i for i,p in enumerate(perms)}; N=len(perms)
    R=[]
    for i in range(n-1):
        M=mp.zeros(N,N)
        for p in perms:
            r=list(p); r[i],r[i+1]=r[i+1],r[i]; xs=tuple(r)
            if p[i]<p[i+1]: M[idx[p],idx[xs]]=1
            else: M[idx[p],idx[p]]=h; M[idx[p],idx[xs]]=1
        R.append(M)
    P=mp.zeros(N,N)
    qs=sp.Symbol('q')
    for w in perms:
        el=K.canonical_basis_C_w(w)
        for word,c in el.terms.items():
            x=K_perm_of_word(word,n)
            P[idx[w],idx[x]]+=mp.mpf(sp.N(c.subs(K.q,sp.Float(Q,60)),dps+5))
    return R,P,h
def K_perm_of_word(word,n):
    for p in K.permutations_S_n(n):
        if K.reduced_word(p)==tuple(word): return p
def prod(mats,word):
    A=mp.eye(mats[0].rows)
    for g in word: A=A*mats[g]
    return A
def digits(A,T):
    m=max(abs(T[i,j]) for i in range(T.rows) for j in range(T.cols))
    e=0
    for i in range(T.rows):
        for j in range(T.cols):
            if abs(T[i,j])>m*mp.mpf(10)**-30: e=max(e,abs(A[i,j]-T[i,j])/abs(T[i,j]))
    return float(-mp.log10(e)) if e>0 else 99.0
def run(n,L,mixed,trials=int(sys.argv[2]) if len(sys.argv)>2 else 20,seed=1):
    random.seed(seed)
    out={'T':[], 'C':[]}
    Rt,Pt,ht=build(n,80)
    Pinv=Pt**-1
    CT=[Pt*r*Pinv for r in Rt]
    Rl,Pl,hl=build(n,15)
    mp.mp.dps=15
    CL=[Pl*r*(Pl**-1) for r in Rl]
    mp.mp.dps=80
    ginvT=[r-ht*mp.eye(r.rows) for r in Rt]; ginvCT=[Pt*r*Pinv for r in ginvT]
    mp.mp.dps=15
    ginvL=[r-hl*mp.eye(r.rows) for r in Rl]; ginvCL=[Pl*r*(Pl**-1) for r in ginvL]
    for _ in range(trials):
        word=[(random.randrange(n-1), mixed and random.random()<.5) for _ in range(L)]
        for name,gT,giT,gL,giL in (('T',Rt,ginvT,Rl,ginvL),('C',CT,ginvCT,CL,ginvCL)):
            mp.mp.dps=80
            Tt=mp.eye(gT[0].rows)
            for g,inv in word: Tt=Tt*(giT[g] if inv else gT[g])
            mp.mp.dps=15
            Ll=mp.eye(gL[0].rows)
            for g,inv in word: Ll=Ll*(giL[g] if inv else gL[g])
            mp.mp.dps=80
            out[name].append(digits(Ll,Tt))
    return {k:(min(v),sum(v)/len(v)) for k,v in out.items()}
if __name__=="__main__":
    for n in (int(sys.argv[1]),):
        mp.mp.dps=80
        R,P,h=build(n,80); Pinv=P**-1
        neg=sum(1 for r in R for i in range(r.rows) for j in range(r.cols) if (P*r*Pinv)[i,j]< -mp.mpf(10)**-40)
        print(f"n={n} negative entries in C-basis generator matrices: {neg}")
        for mixed in (False,True):
            print(f"n={n} L=40 mixed={mixed} (min,mean digits kept):",run(n,40,mixed))
