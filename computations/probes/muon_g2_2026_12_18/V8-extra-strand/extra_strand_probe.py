# V8 probe (exact rationals, dual numbers for first order). Lepton in B3 ⊂ B4, photon on strand 4.
from fractions import Fraction as Fr
import itertools
N=16
def mat_mul(A,B):
    return [[sum(A[i][k]*B[k][j] for k in range(N) if A[i][k]) for j in range(N)] for i in range(N)]
def add(A,B): return [[A[i][j]+B[i][j] for j in range(N)] for i in range(N)]
def scal(c,A): return [[c*A[i][j] for j in range(N)] for i in range(N)]
I=[[Fr(int(i==j)) for j in range(N)] for i in range(N)]
Z=[[Fr(0)]*N for _ in range(N)]
def run(q):
    q=Fr(q); qi=1/q; d=q+qi
    # basis index bits b1..b4 (0=up,1=down), index = b1*8+b2*4+b3*2+b4
    def e(i):  # TL generator on strands i,i+1 (1-based)
        M=[[Fr(0)]*N for _ in range(N)]
        for idx in range(N):
            bits=[(idx>>(3-k))&1 for k in range(4)]
            a,b=bits[i-1],bits[i]
            if (a,b)==(0,1):   # |ud>
                M[idx][idx]+=q
                j=bits.copy(); j[i-1],j[i]=1,0; M[sum(v<<(3-k) for k,v in enumerate(j))][idx]+=1
            elif (a,b)==(1,0):
                M[idx][idx]+=qi
                j=bits.copy(); j[i-1],j[i]=0,1; M[sum(v<<(3-k) for k,v in enumerate(j))][idx]+=1
        return M
    E={i:e(i) for i in (1,2,3)}
    # Markov weight: W = K^{⊗4}, pick K so that tr(e1) = tr(1)/d
    def W(k):
        return [k**(sum(1 if ((idx>>(3-t))&1)==0 else -1 for t in range(4))) for idx in range(N)]
    for kk in (q,qi):
        w=W(kk); tr=lambda M: sum(w[i]*M[i][i] for i in range(N))
        if tr(E[1])*d==tr(I): break
    else: raise SystemExit('no Markov weight')
    def letter(i,s):  # (zeroth, first) with sigma = q^{±1} I - eps e
        return (scal(q if s>0 else qi, I), scal(Fr(-1),E[i]))
    def word(w):
        A0,A1=I,Z
        for i,s in w:
            L0,L1=letter(i,s)
            A0,A1=mat_mul(A0,L0), add(mat_mul(A0,L1),mat_mul(A1,L0))
        return A0,A1
    def genuine(w):
        M=I
        for i,s in w:
            L0,L1=letter(i,s); M=mat_mul(M,add(L0,L1))
        return M
    L={'e':[(1,1),(2,1),(1,1)],'mu':[(1,1)]*4+[(2,-1)],'tau':[(1,1)]*6+[(2,-1)]}
    X={'X1=s2 s3^-1':[(2,1),(3,-1)],'X2=A4':[(3,1),(2,1),(1,1),(1,1),(2,1),(3,1)],'X3=s3^2':[(3,1),(3,1)]}
    res=[]
    for xn,xw in X.items():
        for ln,lw in L.items():
            rho=tr(genuine(lw+xw))/tr(genuine(lw))
            n0,n1=word(lw+xw); d0,d1=word(lw)
            N0,N1,D0,D1=tr(n0),tr(n1),tr(d0),tr(d1)
            c=(N1*D0-N0*D1)/(D0*D0)/(N0/D0)
            res.append((xn,ln,rho,c))
    return res
for qv in ('1','11/10','2'):
    print('q =',qv)
    for xn,ln,rho,c in run(qv): print(f'   {xn:14s} {ln:4s} tree rho = {rho}   one-cup coeff/tree = {c}  ({float(c):+.6f})')
