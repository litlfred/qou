import sympy as sp
q=sp.symbols('q',positive=True)
M=sp.Matrix
gen21={0:M([[q,1],[0,-1/q]]),1:M([[-1/q,0],[1,q]]),2:M([[1/q,1],[0,-q]]),3:M([[-q,0],[1,1/q]])}
def rho(w):
    R=sp.eye(2)
    for g in w: R=R*gen21[g]
    return R
W={'e':([0,1,0],3),'mu':([0,0,0,0,3],3),'C0':([0,0,3,0,3],1),'tau':([0]*6+[3],5)}
def strain(w): return rho(list(reversed(w)))*rho(w)
def framed(w,wr): return sp.simplify((q**4+1)+q**(-2*wr)*q**2*strain(w).trace())
def full(w,wr): return sp.simplify((q**4+1)*q**(6+wr)+q**2*rho(w).trace())
def chiT(w): return sp.prod([q if g in (0,1) else 1/q for g in w])
def chiS(w): return sp.prod([-1/q if g in (0,1) else -q for g in w])
def gendeg(w): return sp.simplify(q**3*chiT(w)+(q+1/q)*rho(w).trace()+q**-3*chiS(w))
F={k:framed(*v) for k,v in W.items()}; Fu={k:full(*v) for k,v in W.items()}; G={k:gendeg(v[0]) for k,v in W.items()}
for k in W: print(k,'strain tr*q^2len',sp.factor(sp.expand(q**(2*len(W[k][0]))*strain(W[k][0]).trace())))
# sanity vs Lean: htr_mu, htr_c0, tauGenDeg
assert sp.simplify(q**10*strain(W['mu'][0]).trace()-(q**4+1)*(q**4-q**2+1)*(q**12-q**6+1))==0
assert sp.simplify(q**10*strain(W['C0'][0]).trace()-sp.Poly([1,0,-3,0,5,0,-7,0,10,0,-10,0,10,0,-7,0,5,0,-3,0,1],q).as_expr())==0
assert sp.simplify(G['mu'])==0 and sp.simplify(G['e']-(q**6-q**-6))==0 and sp.simplify(G['C0']-(q**6-q**-6))==0
print('SANITY strain/gendeg reproduce Lean: OK')
print('GenDeg tau =',sp.factor(G['tau']))
def roots_desc(expr,lo,hi,name):
    num,den=sp.fraction(sp.factor(sp.together(expr)))
    P=sp.Poly(sp.expand(num),q)
    rr=[r for r in sp.real_roots(P) if r>0]
    print(name,'=',sp.factor(expr)); print('   positive real roots:',[sp.N(r,12) for r in rr], ' sign of den>0 for q>0')
for a,b in [('mu','e'),('C0','mu'),('tau','mu'),('tau','e'),('tau','C0')]:
    roots_desc(F[a]-F[b],1,sp.Rational(6,5),'framed_%s-framed_%s'%(a,b))
for x in [sp.Rational(21,20),sp.Rational(11,10),sp.Rational(6,5),2]:
    print(' framed at q=%s:'%x,{k:sp.N(F[k].subs(q,x),10) for k in F})
for a,b in [('e','mu'),('mu','C0'),('mu','tau'),('e','tau'),('C0','tau')]:
    roots_desc(Fu[a]-Fu[b],0,0,'full_%s-full_%s'%(a,b))
for x in [sp.Rational(11,10),2]:
    print(' full at q=%s:'%x,{k:sp.N(Fu[k].subs(q,x),10) for k in Fu})
print('full tau:',sp.factor(Fu['tau']),' framed tau:',sp.factor(F['tau']))
# item 5 Alexander
aE=1; aMu=lambda a,b:1+a*b; aT=lambda a,b:1+a*b+(a*b)**2; aC=lambda a,b:(a-1)*(b-1)
print('par: e,mu,tau,C0', aE, aMu(q,q), aT(q,q), sp.expand(aC(q,q)))
print('bar: e,mu,tau,C0', aE, aMu(q,1/q), aT(q,1/q), sp.simplify(aC(q,1/q)))
print('par tau-mu',sp.factor(aT(q,q)-aMu(q,q)))
for k in range(1,6):
    print('GenDeg sigma0^%d sigma1^-1 ='%(2*k), sp.factor(gendeg([0]*(2*k)+[3])))
