import sympy as sp, itertools
q,p,s=sp.symbols('q p s')
def VV(t):
    return sp.Matrix([[-1,1],[-(t**4+t**2+1),-t**2]]), sp.Matrix([[-t**2,-1],[(t**4+t**2+1),-1]])
Vq,Viq=VV(q);Vp,Vip=VV(p)
K=sp.kronecker_product
a11,a12,a21,a22=sp.symbols('s11 s12 s21 s22')
D=sp.diag(a11,a12,a21,a22)
U=K(Vq,Vp);Ui=K(Viq,Vip);S=U*D*Ui;N=(q**2+1)**2*(p**2+1)**2
YB=(N*D*S*D-S*D*S).applyfunc(sp.expand)
import pickle;pickle.dump(YB,open('/tmp/ijqk/yb4.pkl','wb'))
allowed={p,q,q-1,q+1,q**2+1,p**2+1,p**2+p+1,p**2-p+1,s}
def ok(e):
    if e==0: return False
    _,fl=sp.factor_list(e)
    return all(f in allowed or sp.expand(-f) in allowed for f,_ in fl)
# cases: col beta=0: s21 = r1 s11 ; col beta=1: s22 = r2 s12 ; row alpha=0: s12 = t s11
qs={'eq':lambda x:x,'A':lambda x:-q**2*x,'B':None}  # 'B': q^2 x2 + x1=0 -> x2=-x1/q^2: use s11 = -q^2 s21 param
mons=[1,p,q,p**2,q**2,p*q,p**3,q**3]
def param(c1,c2,c3):
    # free s; build substitution polynomially
    # row: s11,s12 with p-side case
    if c3=='eq': s11v,s12v=s,s
    elif c3=='A': s11v,s12v=s,-p**2*s
    else: s11v,s12v=-p**2*s,s
    def col(x1,c):
        # returns (x1',x2') scaling so polynomial
        if c=='eq': return x1,x1
        if c=='A': return x1,-q**2*x1
        return -q**2*x1, x1   # x1 = -q^2 x2
    return s11v,s12v,col,
out=[]
for c1,c2,c3 in itertools.product(['eq','A','B'],repeat=3):
    if c1==c2: continue
    # p-side row
    if c3=='eq': r=(s,s)
    elif c3=='A': r=(s,-p**2*s)
    else: r=(-p**2*s,s)
    # columns: col0 (s11,s21) case c1 ; col1 (s12,s22) case c2; pick free scalars u,v with s11,s12 fixed
    def col(top,c):
        if c=='eq': return top
        if c=='A': return -q**2*top
        return None
    sub={a11:r[0],a12:r[1]}
    # case B: q^2 x2 + x1 = 0 -> x2 = -x1/q^2 ; scale whole by q^2 to stay polynomial
    sc=1
    v21=col(r[0],c1); v22=col(r[1],c2)
    if v21 is None or v22 is None:
        sub={a11:q**2*r[0],a12:q**2*r[1]}
        v21=(-r[0] if c1=='B' else (q**2*r[0] if c1=='eq' else -q**4*r[0]))
        v22=(-r[1] if c2=='B' else (q**2*r[1] if c2=='eq' else -q**4*r[1]))
    sub[a21]=v21;sub[a22]=v22
    E=[(k,sp.factor(YB[k].subs(sub))) for k in range(16)]
    E=[(k,e) for k,e in E if e!=0]
    res=next(((k,e) for k,e in E if ok(e)),None)
    if not res:
        for (i,ei),(j,ej) in itertools.combinations(E,2):
            for m1,m2,sg in itertools.product(mons,mons,(1,-1)):
                rr=sp.factor(sp.expand(m1*ei+sg*m2*ej))
                if ok(rr): res=(i,j,m1,sg*m2,rr);break
            if res: break
    print(c1,c2,c3,sub,res,flush=True)
