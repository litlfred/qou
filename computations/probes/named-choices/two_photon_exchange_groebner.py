import sympy as sp
from sympy import symbols, Matrix, eye
q=sp.symbols('q')
f0,f1,f01,p0,p1,p01=symbols('f0 f1 f01 p0 p1 p01')
def build(qq):
    a_=-1/(qq*(qq**2+1)); c_=(qq**2-qq+1)*(qq**2+qq+1)/(qq**2+1)**2; d_=qq**3/(qq**2+1)
    S0=sp.diag(qq,-1/qq); S1=Matrix([[a_,1],[c_,d_]])
    def rep(w):
        M=eye(2);t=1;s=1
        for i,e in w:
            X=S0 if i==0 else S1
            M=M*(X if e==1 else X.inv()); t*=(qq if e==1 else 1/qq); s*=(-1/qq if e==1 else -qq)
        return t,s,M
    V=[(0,1),(1,-1)]
    def gam(x0,x1,x01):
        t=1;s=1;M=eye(2)
        for co,w in [(x0,[(0,1)]),(x1,[(1,1)]),(x01,V)]:
            tt,ss,MM=rep(w); t+=co*tt;s+=co*ss;M+=co*MM
        return t,s,M
    g=gam(f0,f1,f01);k=gam(p0,p1,p01);t3,s3,M3=rep(V*3)
    eqs=[g[0]*k[0]-t3,g[1]*k[1]-s3]+list(g[2]*k[2]-M3)
    eqs+=list(g[2]*k[2]-k[2]*g[2])   # commutator in 2-dim block (1-dim irreps commute automatically)
    return [sp.expand(sp.numer(sp.together(e))) for e in eqs if e!=0]
for qq in [sp.Integer(2),sp.Integer(3),sp.Rational(3,2),sp.Rational(111,100)]:
    G=sp.groebner(build(qq),f0,f1,f01,p0,p1,p01,order='grevlex',domain='QQ')
    # dimension of quotient via counting standard monomials is heavy; print basis size & whether f0,f1,p0,p1 in ideal
    ins=[G.contains(v) for v in (f0,f1,p0,p1)]
    print(qq,'f0,f1,p0,p1 in ideal:',ins,'|G|=',len(G.exprs),flush=True)
