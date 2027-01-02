"""Rank of the 4-vector field kappa = Lambda^L - Lambda^R of Fothleitner (2003), section 5, on the Bruhat cells of Sp(n).

Translated to the identity, kappa(g) = Ad_g Lambda - Lambda, Lambda = sum over p<q of the volume element of V_pq.
The rank is the dimension of the image of kappa^sharp: wedge^3 sp_n^* -> sp_n.

Exact arithmetic only: g is a rational point of the cell of w, built from a reduced word of w as
sigma_0 R^{a_1} sigma_1 ... R^{a_m} sigma_m, with sigma_i diagonal rational unit quaternions and
R^a a real rotation with a Pythagorean cosine and sine. The entries of kappa(g) are rational; the rank is
computed modulo the prime P. Reduction mod P cannot raise the rank, so a rank mod P equal to dim Sp(n)
proves that the rank over Q is dim Sp(n) at that point. Smaller values are the rank mod P (a lower bound,
and equal to the rank over Q unless P divides a minor).

Usage: python3 computations/fl_kappa_rank_bruhat_cells.py n word [word ...]   (word e = identity)
Checks: n = 2 word 0 gives 7 (erratum E5.5); n = 3 words 0, 01 give 15, 18 (proof of Proposition 5.6).
"""
import numpy as np, itertools, sys
from fractions import Fraction as F
P=2147483629
def qm(a,b):
    a0,a1,a2,a3=a; b0,b1,b2,b3=b
    return (a0*b0-a1*b1-a2*b2-a3*b3, a0*b1+a1*b0+a2*b3-a3*b2, a0*b2-a1*b3+a2*b0+a3*b1, a0*b3+a1*b2-a2*b1+a3*b0)
def qc(a): return (a[0],-a[1],-a[2],-a[3])
def qa(a,b): return tuple(x+y for x,y in zip(a,b))
Z=(F(0),)*4; ONE=(F(1),F(0),F(0),F(0))
def mm(A,B):
    n=len(A); return [[ (lambda l: l)(sum_q([qm(A[i][k],B[k][j]) for k in range(n)])) for j in range(n)] for i in range(n)]
def sum_q(l):
    s=Z
    for x in l: s=qa(s,x)
    return s
def ct(A): n=len(A); return [[qc(A[j][i]) for j in range(n)] for i in range(n)]
def eye(n): return [[ONE if i==j else Z for j in range(n)] for i in range(n)]
UN=[(F(1),F(0),F(0),F(0)),(F(0),F(1),F(0),F(0)),(F(0),F(0),F(1),F(0)),(F(0),F(0),F(0),F(1))]
def basis(n):
    B=[];pairs=[]
    for p in range(n):
        for u in UN[1:]:
            X=[[Z]*n for _ in range(n)]; X[p][p]=u; B.append(X)
    for p in range(n):
        for q in range(p+1,n):
            pairs.append(len(B))
            for u in UN:
                X=[[Z]*n for _ in range(n)]; X[p][q]=u; X[q][p]=tuple(-x for x in qc(u)); B.append(X)
    return B,pairs
def coords(n,X):
    c=[]
    for p in range(n): c+= [X[p][p][1],X[p][p][2],X[p][p][3]]
    for p in range(n):
        for q in range(p+1,n): c+=list(X[p][q])
    return c
def rot(n,a,c,s):
    g=eye(n); g[a][a]=(c,F(0),F(0),F(0)); g[a][a+1]=(-s,F(0),F(0),F(0)); g[a+1][a]=(s,F(0),F(0),F(0)); g[a+1][a+1]=(c,F(0),F(0),F(0)); return g
QS=[(F(1,2),F(1,2),F(1,2),F(1,2)),(F(3,5),F(4,5),F(0),F(0)),(F(1,3),F(2,3),F(0),F(2,3)),(F(0),F(3,5),F(0),F(-4,5)),(F(2,7),F(3,7),F(6,7),F(0)),(F(1,2),F(-1,2),F(1,2),F(-1,2))]
ROT=[(F(3,5),F(4,5)),(F(5,13),F(12,13)),(F(8,17),F(15,17)),(F(7,25),F(24,25)),(F(20,29),F(21,29))]
def sig(n,k): return [[QS[(k+i*3)%len(QS)] if i==j else Z for j in range(n)] for i in range(n)]
def modp(x): return (x.numerator%P)*pow(x.denominator%P,P-2,P)%P
def rank_modp(M):
    M=M.copy()%P; r=0; rows,cols=M.shape
    for c in range(cols):
        piv=None
        for i in range(r,rows):
            if M[i,c]: piv=i;break
        if piv is None: continue
        M[[r,piv]]=M[[piv,r]]; inv=pow(int(M[r,c]),P-2,P); M[r]=(M[r]*inv)%P
        for i in range(rows):
            if i!=r and M[i,c]: M[i]=(M[i]-M[i,c]*M[r])%P
        r+=1
        if r==rows: break
    return r
def kappa_rank(n,word,seed=0):
    g=sig(n,seed)
    for t,a in enumerate(word): g=mm(mm(g,rot(n,a,*ROT[(t+seed)%len(ROT)])),sig(n,t+1+seed))
    gi=ct(g); B,pairs=basis(n); d=len(B)
    Ad=np.array([[modp(x) for x in coords(n,mm(mm(g,b),gi))] for b in B],dtype=np.int64).T  # columns = images
    T=np.zeros((d,)*4,dtype=np.int64)
    perms=[(p, 1 if sum(1 for i in range(4) for j in range(i+1,4) if p[i]>p[j])%2==0 else -1) for p in itertools.permutations(range(4))]
    for s in pairs:
        vs=[Ad[:,s+k] for k in range(4)]; es=[np.eye(d,dtype=np.int64)[s+k] for k in range(4)]
        for W,sgn0 in ((vs,1),(es,-1)):
            for p,sg in perms:
                o=np.einsum('a,b->ab',W[p[0]],W[p[1]])%P; o=np.einsum('ab,c->abc',o,W[p[2]])%P; o=np.einsum('abc,e->abce',o,W[p[3]])%P
                T=(T+sgn0*sg*o)%P
    return rank_modp(T.reshape(d,-1))
if __name__=="__main__":
    n=int(sys.argv[1])
    for w in sys.argv[2:]:
        word=[int(c) for c in w] if w!='e' else []
        print(n,w,'len',len(word),'cell dim',3*n+4*len(word),'rank',kappa_rank(n,word),flush=True)
