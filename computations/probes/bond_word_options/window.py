import sys; sys.path.insert(0,'.')
from hecke_exact import *
from sympy import symbols, Poly, real_roots, factor, nsimplify, Rational, QQ
R=Rep(6); qs=symbols('q')
F=V(0)*3+V(3)*3
words={'B10':V(1)+V(2)*2+V(1)+V(2)*2,'B10rev':V(2)*2+V(1)+V(2)*2+V(1),'Tz':[HALF(2)],'e':[E(2)],'V3':V(2)*3}
for name,w in words.items():
    tr,chi=R.evaluate(F+w)
    crit=[]
    for m in range(1,7):
        for rr,c in enumerate(chi[m]):
            if c==0: continue
            N=Poly(c.numer.as_expr(),qs); D=Poly(c.denom.as_expr(),qs)
            roots=[r for r in real_roots(N*D) if r>1 and r<Rational(13,10)]
            v1=c.as_expr().subs(qs,1)
            crit.append((m,(m-rr,rr),str(v1),[str(r.evalf(12)) for r in roots]))
    print(name)
    for x in crit:
        if x[3] or x[2].startswith('-'): print('  ',x)
