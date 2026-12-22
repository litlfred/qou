import sympy as sp
q=sp.symbols('q',positive=True); x=(2*q-1)/q
P=[('P11',(2*q-1)/q**2,1/q,1),('P12',(2*q-1)/q**3,q**-2,1),('P13',2*q-1,q,1),('P14',(2*q-1)**2/q**3,1/q,2)]
for nm,XA,XV,m in P:
    r=sp.simplify(XA/XV); K=sp.factor(sp.together(XA*XV/(XA-XV)))
    c=sp.factor(sp.Rational(3,4)*K*m)   # coefficient of ln x
    n,_=sp.fraction(sp.together(c-1))
    rr=[sp.N(z,8) for z in sp.Poly(sp.expand(n),q).nroots() if abs(sp.im(z))<1e-12]
    req=sp.factor(sp.together(XV/c))   # X_V/m_pi^2 needed for coefficient 1, holding ratio fixed
    # full identity test D(q) == 1+ln x ?
    D=sp.Rational(3,4)*K*sp.log(r)
    full = sp.simplify(sp.expand_log(D-(1+sp.log(x)),force=True))
    print(nm,'| r =',sp.factor(r),'| K =',K,'| coef of ln x =',c,'| coef=1 real roots:',rr,'| X_V needed:',req,'| D-(1+ln x) ==0?',full==0)
print('constant-term: DGMLY D(q)->0 as q->1:', sp.limit(sp.Rational(3,4)*((2*q-1)/q**2)*(1/q)/((2*q-1)/q**2-1/q)*sp.log(x),q,1))
