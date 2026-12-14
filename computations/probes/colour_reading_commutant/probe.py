import itertools, flint
from fractions import Fraction as F
def R(N,q):
    qi=1/q; idx=list(itertools.product(range(N),repeat=2)); M={}
    for (a,b) in idx:
        col=(a,b)
        if a==b: M[((a,a),col)]=q
        elif a<b: M[((b,a),col)]=1; M[((a,b),col)]=q-qi
        else: M[((b,a),col)]=1
    return M
def onstrands(N,q,pos):
    r=R(N,q); idx=list(itertools.product(range(N),repeat=3)); n=len(idx); I={t:i for i,t in enumerate(idx)}
    A=[[0]*n for _ in range(n)]
    for t in idx:
        pair=(t[pos],t[pos+1])
        for (out,col),v in r.items():
            if col==pair:
                u=list(t); u[pos],u[pos+1]=out; A[I[tuple(u)]][I[t]]+=v
    return flint.fmpq_mat(A)
def kron(A,B):
    m=A.nrows(); n=B.nrows()
    return flint.fmpq_mat(m*n,m*n,[A[i//n,j//n]*B[i%n,j%n] for i in range(m*n) for j in range(m*n)])
def algdim(gens):
    n=gens[0].nrows(); I=flint.fmpq_mat(n,n,[1 if i==j else 0 for i in range(n) for j in range(n)])
    basis=[I]; vecs=[list(I.entries())]
    def rank(v): return flint.fmpq_mat(len(v),len(v[0]),[x for r in v for x in r]).rank()
    frontier=[I]
    while frontier:
        new=[]
        for X in frontier:
            for g in gens:
                Y=X*g; cand=vecs+[list(Y.entries())]
                if rank(cand)>len(vecs): vecs=cand; basis.append(Y); new.append(Y)
        frontier=new
    return len(vecs)
for q in [F(1),F(2),F(3,2)]:
    q=flint.fmpq(q.numerator,q.denominator)
    V=[onstrands(2,q,p) for p in (0,1)]; W=[onstrands(3,q,p) for p in (0,1)]
    dV=algdim(V); dW=algdim(W)
    # boxtimes: strand = V⊗W; index (v1v2v3)x(w1w2w3) ordering ok since kron of per-factor strand ops
    D=algdim([kron(V[0],W[0]),kron(V[1],W[1])])
    print("q",q,"dim H3 image on V^3",dV,"on W^3",dW,"boxtimes crossing algebra",D,"product",dV*dW)
