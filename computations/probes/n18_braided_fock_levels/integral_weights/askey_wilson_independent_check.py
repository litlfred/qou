# Independent check: AW relations as matrices on weight spaces of M(l1)⊗M(l2)⊗M(l3),
# basis e_{a}⊗e_{b}⊗e_{c}; F e_k = e_{k+1}, E e_k = [k][l-k+1] e_{k-1}, K e_k = q^{l-2k} e_k  (separately written)
from fractions import Fraction as Fr
import random, itertools
def run(q, ls, d):
    def qn(m): return (q**m-q**(-m))/(q-1/q)
    basis=[(a,b,d-a-b) for a in range(d+1) for b in range(d+1-a)]
    idx={v:i for i,v in enumerate(basis)}; N=len(basis)
    def Kv(f,k): return q**(ls[f]-2*k)
    def op(fn):
        M=[[Fr(0)]*N for _ in range(N)]
        for v in basis:
            for w,c in fn(v).items():
                if w in idx: M[idx[w]][idx[v]]+=c
        return M
    def mm(X,Y): return [[sum(X[i][k]*Y[k][j] for k in range(N) if X[i][k]) for j in range(N)] for i in range(N)]
    def lin(*ts):
        out=[[Fr(0)]*N for _ in range(N)]
        for c,X in ts:
            for i in range(N):
                for j in range(N): out[i][j]+=c*X[i][j]
        return out
    c0=1/(q-1/q)**2
    # Casimir of Delta on factor set S (ordered), using Omega = E F + (q^-1 K + q K^-1)/(q-q^-1)^2  (equivalent form)
    def cas(S):
        # weight space is preserved, so build E and F on the full triple only for these factors, mapping depth d -> d±1 needs bigger space;
        # instead use the closed form: Omega_S = sum over the coproduct expansion written directly:
        def act(v):
            out={}
            def addw(w,c): out[w]=out.get(w,0)+c
            # FE term: Delta(F)Delta(E) with DeltaE=sum_p E_p prod_{r>p in S} K_r, DeltaF=sum_p F_p prod_{r<p in S} K_r^-1
            for p in S:
                if v[p]==0: continue
                cE=qn(v[p])*qn(ls[p]-v[p]+1)
                for r in S:
                    if r>p: cE*=Kv(r,v[r])
                w=list(v); w[p]-=1; w=tuple(w)
                for p2 in S:
                    cF=Fr(1)
                    for r in S:
                        if r<p2: cF/=Kv(r,w[r])
                    w2=list(w); w2[p2]+=1; addw(tuple(w2),cE*cF)
            Kt=Fr(1)
            for r in S: Kt*=Kv(r,v[r])
            addw(v,c0*(q*Kt+1/(q*Kt)))
            return out
        return op(act)
    A=cas([0,1]); B=cas([1,2]); O1,O2,O3=cas([0]),cas([1]),cas([2]); OT=cas([0,1,2])
    beta=q**2+q**-2; rho=((q+1/q)/(q-1/q))**2; s2=(q-1/q)**2; s1=q+1/q
    AA=mm(A,A); BB=mm(B,B)
    C13=mm(O1,O3); C2T=mm(O2,OT)
    R1=lin((1,mm(AA,B)),(-beta,mm(mm(A,B),A)),(1,mm(B,AA)),(rho,B),(s2,mm(lin((1,C13),(1,C2T)),A)),(-s1,mm(O1,OT)),(-s1,mm(O2,O3)))
    R2=lin((1,mm(BB,A)),(-beta,mm(mm(B,A),B)),(1,mm(A,BB)),(rho,A),(s2,mm(lin((1,C13),(1,C2T)),B)),(-s1,mm(O3,OT)),(-s1,mm(O1,O2)))
    z=lambda R: all(x==0 for row in R for x in row)
    return z(R1),z(R2)
random.seed(1)
for trial in range(6):
    q=Fr(random.randint(2,9),random.randint(1,5))
    if q==1: continue
    ls=[random.randint(-7,9) for _ in range(3)]
    for d in (0,1,2,3,4):
        r=run(q,ls,d)
        print('q',q,'lambdas',ls,'depth',d,'AW1',r[0],'AW2',r[1],flush=True)
