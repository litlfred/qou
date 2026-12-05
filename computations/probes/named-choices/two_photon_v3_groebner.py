# Exact (sympy) system gamma(phi)gamma(psi)=V^3 in H3(q) via its faithful rep triv+sign+2-dim; q=2 Groebner basis. No float64.
import sympy as sp
from sympy import groebner, symbols, Matrix, eye
q=sp.symbols('q')
h=q-1/q
a_=-1/(q*(q**2+1)); c_=(q**2-q+1)*(q**2+q+1)/(q**2+1)**2; d_=q**3/(q**2+1)
S0=sp.diag(q,-1/q); S1=Matrix([[a_,1],[c_,d_]])
def rep(w):
    M2=eye(2); t=1; s=1
    for i,e in w:
        M=S0 if i==0 else S1
        M2=M2*(M if e==1 else M.inv())
        t*= (q if e==1 else 1/q)
        s*= (-1/q if e==1 else -q)
    return t,s,M2
V=[(0,1),(1,-1)]
V3=V*3
f0,f1,f01,p0,p1,p01=symbols('f0 f1 f01 p0 p1 p01')
def gam(x0,x1,x01):
    t=1;s=1;M=eye(2)
    for coef,w in [(x0,[(0,1)]),(x1,[(1,1)]),(x01,V)]:
        tt,ss,MM=rep(w); t+=coef*tt; s+=coef*ss; M+=coef*MM
    return t,s,M
g=gam(f0,f1,f01); k=gam(p0,p1,p01)
t3,s3,M3=rep(V3)
eqs=[g[0]*k[0]-t3, g[1]*k[1]-s3]+list(g[2]*k[2]-M3)
eqs=[sp.expand(sp.numer(sp.together(sp.expand(e)))) for e in eqs]
import pickle; pickle.dump(eqs,open('/tmp/g/eqs.pkl','wb'))
for qq in [2,3,sp.Rational(3,2)]:
    vals=[e.subs(q,qq) for e in eqs]
    G=groebner(vals,f0,f1,f01,p0,p1,p01,order='lex',domain='QQ')
    print(qq,G.exprs)
