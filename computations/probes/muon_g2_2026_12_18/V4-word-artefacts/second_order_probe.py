import sympy as sp
q,eps=sp.symbols('q epsilon',positive=True)
d=-(q+1/q); a=q; b=sp.Integer(1); bp=sp.simplify(-b/(a*(a+b*d)))  # = 1
# TL_3 = (1-dim block, e->0) + (2-dim cell module); Markov weights
y3=(d**2-2)/d**2; y21=1/d**2
E0=sp.Matrix([[d,1],[0,0]]); E1=sp.Matrix([[0,0],[1,d]]); I=sp.eye(2)
def letter(i,s,ep):
    e=E0 if i==0 else E1
    return ((a*I+ep*b*e),a) if s>0 else ((1/a)*I+ep*bp*e,1/a)
def word(w,ep):
    M=I; z=sp.Integer(1)
    for i,s in w:
        L,zz=letter(i,s,ep); M=M*L; z=z*zz
    return M,z
def tr(w,ep):
    M,z=word(w,ep); return y3*z+y21*M.trace()
V=[(0,1),(1,-1)]
leps={'e':[(0,1),(1,1),(0,1)],'mu':[(0,1)]*4+[(1,-1)],'tau':[(0,1)]*6+[(1,-1)]}
# braid defect of the eps-line
s0,_=letter(0,1,eps); s1,_=letter(1,1,eps)
print('braid defect (2-dim block):',sp.factor(sp.simplify(s0*s1*s0-s1*s0*s1)))
def coeffs(expr,n): 
    s=sp.series(expr,eps,0,n+1).removeO(); return [sp.factor(sp.simplify(s.coeff(eps,k))) for k in range(n+1)]
# components F, G of words via series in eps of the 2-dim block + scalar
def parts(w):
    M,z=word(w,eps)
    t=lambda X: y21*X.trace()
    Ms=[M.applyfunc(lambda x: sp.series(x,eps,0,3).removeO().coeff(eps,k)) for k in range(3)]
    return z, Ms
t1=y3+2*y21
for n,l in leps.items():
    r=tr(l+V,eps)/tr(l,eps)
    c=coeffs(r,2)
    # covariance formula
    zl,(Ml0,Ml1,Ml2)=parts(l); zv,(Mv0,Mv1,Mv2)=parts(V)
    tF=lambda X: y21*X.trace()  # F,G live in the cup ideal: vanish on 1-dim block
    GV=tF(Mv2); FlFv=tF(Ml1*Mv1); Fl=tF(Ml1); Fv=tF(Mv1)
    rho2=GV/t1 + (FlFv*t1-Fl*Fv)/(zl*t1**2)
    print(n,'rho1=',c[1],' rho2=',c[2],' q->1:',sp.limit(c[2],q,1),' formula ok:',sp.simplify(rho2-c[2])==0)
    cov=sp.factor(sp.simplify((FlFv*t1-Fl*Fv)/(zl*t1**2)))
    print('   universal part t(G_V)/t1 =',sp.factor(sp.simplify(GV/t1)),' lepton part =',cov,' q->1:',sp.limit(cov,q,1))
