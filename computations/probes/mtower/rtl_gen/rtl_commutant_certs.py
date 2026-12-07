import sympy as sp, sys, itertools
from sympy.polys.matrices import DomainMatrix
q=sp.symbols('q')
n=int(sys.argv[1]); N=2**n
kp=lambda *ms: (lambda f: f(f, list(ms)))(lambda f,l: l[0] if len(l)==1 else sp.kronecker_product(l[0], f(f,l[1:])))
I2=sp.eye(2); Kp=sp.diag(q**2,1); Kip=sp.diag(1,q**2); Eg=sp.Matrix([[0,1],[0,0]]); Fg=sp.Matrix([[0,0],[1,0]])
GK=kp(*([Kp]*n))
GE=sp.zeros(N); GF=sp.zeros(N)
for i in range(n):
    GE+= q**i * kp(*([I2]*i+[Eg]+[Kp]*(n-1-i)))
    GF+= q**(n-1-i) * kp(*([Kip]*i+[Fg]+[I2]*(n-1-i)))
X=sp.Matrix([[0,-q],[1,0]]); Cq=sp.Matrix([[0,q],[-1,0]])
cup=sp.Matrix([X[a,b] for a in range(2) for b in range(2)]); cap=sp.Matrix([[Cq[a,b] for a in range(2) for b in range(2)]])
U=cup*cap
Us=[kp(*([I2]*i+[U]+[I2]*(n-2-i))) for i in range(n-1)]
if n==2: T=[sp.eye(N),Us[0]]; Tn=['1','U1']
else: T=[sp.eye(N),Us[0],Us[1],Us[0]*Us[1],Us[1]*Us[0]]; Tn=['1','U1','U2','U1U2','U2U1']
for G in (GK,GE,GF):
    for t in T: assert sp.expand(t*G-G*t)==sp.zeros(N)
m=sp.Matrix(N,N,lambda i,j: sp.Symbol(f'm{i}_{j}'))
mv=[m[i,j] for i in range(N) for j in range(N)]
eqs=[]; names=[]
for nm,G in (('K',GK),('E',GE),('F',GF)):
    C=sp.expand(m*G-G*m)
    for i in range(N):
        for j in range(N):
            if C[i,j]!=0: eqs.append(C[i,j]); names.append(f'e{nm}_{i}_{j}')
A=sp.Matrix([[sp.expand(e).coeff(v) for v in mv] for e in eqs])  # eqs x vars
print('eqs',len(eqs),'vars',len(mv), file=sys.stderr)
# free positions
Tf=sp.Matrix([[t[i,j] for t in T] for i in range(N) for j in range(N)])  # vars x k
free=[]; cur=sp.zeros(0,len(T))
for r in range(N*N):
    cand=cur.col_join(Tf[r,:])
    if cand.rank()>cur.rank(): free.append(r); cur=cand
    if len(free)==len(T): break
Tfree=cur; Tinv=sp.simplify(Tfree.inv()); D0=sp.lcm([sp.denom(sp.together(x)) for x in Tinv]); D0=sp.factor(D0)
cp=sp.simplify(D0*Tinv*sp.Matrix([mv[f] for f in free]))  # c'_k polynomial
print('free',free,'D0',D0, file=sys.stderr)
# certificate solve: A^T lam = t
K=sp.QQ.frac_field(q)
B=DomainMatrix.from_Matrix(A.T).convert_to(K)
aug=B.hstack(DomainMatrix.eye(N*N,K))
R,piv=aug.rref()
Rm=R.to_Matrix(); nE=len(eqs)
P=Rm[:,nE:]; Rl=Rm[:,:nE]
pivs=[p for p in piv if p<nE]
certs={}
factors=set()
for idx in range(N*N):
    i,j=divmod(idx,N)
    rhs=sum(cp[k]*T[k][i,j] for k in range(len(T)))
    tform=sp.expand(D0*mv[idx]-rhs)
    t=sp.Matrix([tform.coeff(v) for v in mv])
    y=P*t
    lam=[0]*nE
    for r,p in enumerate(pivs): lam[p]=y[r]
    # check
    chk=sp.simplify(sum(lam[e]*eqs[e] for e in range(nE) if lam[e]!=0)-tform)
    assert chk==0,(idx,chk)
    dens=[sp.denom(sp.together(l)) for l in lam if l!=0]
    D1=sp.factor(sp.lcm(dens)) if dens else sp.Integer(1)
    lam2={names[e]:sp.factor(sp.cancel(lam[e]*D1)) for e in range(nE) if lam[e]!=0}
    for f,_ in sp.factor_list(D1)[1]: factors.add(f)
    certs[(i,j)]=(D1,rhs,lam2)
for f,_ in sp.factor_list(D0)[1]: factors.add(f)
print('factors',factors, file=sys.stderr)
import pickle
pickle.dump(dict(n=n,N=N,GK=GK,GE=GE,GF=GF,T=T,Tn=Tn,cp=cp,D0=D0,certs=certs,names=names,factors=factors,free=free),open(f'./n{n}.pkl','wb'))
