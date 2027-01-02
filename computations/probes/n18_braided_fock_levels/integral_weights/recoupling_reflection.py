import sys,random,itertools
sys.path.insert(0,__import__('os').path.join(__import__('os').path.dirname(__file__),'..'))
import modp
from modp import F,E_on,F_on,hwspace,rref_null
F.p=1000000007
def bases(n,qq,tt):
    L=[];R=[]
    for j in range(n+1):
        x=hwspace([{(a,j-a):F(1)} for a in range(j+1)],qq,tt)[0]
        Fx=[x]
        for k in range(n-j): Fx.append(F_on(Fx[-1],qq,tt))
        sa=[];sb=[]
        for k in range(n-j+1):
            l=n-j-k
            sa.append({w+(l,):c for w,c in Fx[k].items()}); sb.append({(l,)+w:c for w,c in Fx[k].items()})
        a=hwspace(sa,qq,tt); b=hwspace(sb,qq,tt); assert len(a)==1 and len(b)==1
        L.append(a[0]); R.append(b[0])
    return L,R
def solve(L,v):
    # find c with sum c_i L_i = v
    keys=sorted({k for x in L+[v] for k in x})
    ns=rref_null(L+[{k:-c for k,c in v.items()}],keys)
    assert len(ns)==1; c=ns[0]; lam=c[-1]; return [x/lam for x in c[:-1]]
def C(n,qq,tt):
    L,R=bases(n,qq,tt); return [solve(L,r) for r in R]  # C[j'][i]
q=F(2)
for n in (3,5):
    tt=F(random.randrange(2,F.p)); tr=q**(n-1)/tt
    A=C(n,q,tt); B=C(n,q,tr)
    def cr(M,i,j,k,l): return M[i][j]*M[k][l]/(M[i][l]*M[k][j])
    idx=range(n+1); rev=lambda i:n-i
    for name,pr,pc in [('id',lambda i:i,lambda j:j),('rev rows',rev,lambda j:j),('rev cols',lambda i:i,rev),('rev both',rev,rev)]:
        ok=True
        for i,k in itertools.combinations(idx,2):
            for j,l in itertools.combinations(idx,2):
                try:
                    if cr(A,i,j,k,l)!=cr(B,pr(i),pc(j),pr(k),pc(l)): ok=False
                except ZeroDivisionError: pass
        # transpose too
        okT=True
        for i,k in itertools.combinations(idx,2):
            for j,l in itertools.combinations(idx,2):
                try:
                    if cr(A,i,j,k,l)!=cr(B,pc(j),pr(i),pc(l),pr(k)): okT=False
                except ZeroDivisionError: pass
        print(n,name,'cross-ratios match:',ok,' transposed:',okT,flush=True)
    zeros=[(i,j) for i in idx for j in idx if A[i][j]==0]
    print(n,'zero entries',zeros)
def inv(M):
    m=len(M); A=[row[:]+[F(int(i==j)) for j in range(m)] for i,row in enumerate(M)]
    for c in range(m):
        p=next(r for r in range(c,m) if A[r][c].v); A[c],A[p]=A[p],A[c]
        iv=1/A[c][c]; A[c]=[x*iv for x in A[c]]
        for r in range(m):
            if r!=c and A[r][c].v:
                f=A[r][c]; A[r]=[a-f*b for a,b in zip(A[r],A[c])]
    return [row[m:] for row in A]
print('--- inverse tests')
for n in (3,5):
    tt=F(random.randrange(2,F.p)); A=C(n,q,tt); Ai=inv(A); idx=range(n+1)
    def same(X,Y,f):
        for i,k in itertools.combinations(idx,2):
            for j,l in itertools.combinations(idx,2):
                if X[i][j]*X[k][l]*Y[f(i,l)[0]][f(i,l)[1]]*Y[f(k,j)[0]][f(k,j)[1]]!=X[i][l]*X[k][j]*Y[f(i,j)[0]][f(i,j)[1]]*Y[f(k,l)[0]][f(k,l)[1]]: return False
        return True
    print(n,'C^-1 ~ C:',same(A,Ai,lambda i,j:(i,j)),' C^-1 ~ C^T:',same(A,Ai,lambda i,j:(j,i)))
