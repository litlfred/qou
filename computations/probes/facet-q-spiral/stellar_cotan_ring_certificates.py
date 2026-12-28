"""Ring certificates for two identities in QOU/Electrical/FacetStellarCotan.lean (bean qou-en17).

`kenPt_area_ab` and `kenPt_dot_ab` are stated over a commutative ring, with `iA` standing for
`Ring.inverse (area2 a b c)` and `h1 : area2 a b c * iA = 1`. Each goal `G`, written as a
polynomial in `iA`, satisfies `G(1/A) = 0`; the certificate `c` below makes
`G - c * (A * iA - 1)` the zero polynomial, so `linear_combination c * h1` closes the goal.
Exact sympy arithmetic; no floating point. Writes cert_area_ab.txt and cert_dot_ab.txt in the
current directory, in Lean syntax.
"""
import sympy as sp
a1,a2,b1,b2,c1,c2,iA=sp.symbols('a1 a2 b1 b2 c1 c2 iA')
dot=lambda u,v:u[0]*v[0]+u[1]*v[1]
sub=lambda u,v:(u[0]-v[0],u[1]-v[1])
ar=lambda a,b,c:(b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
a,b,c=(a1,a2),(b1,b2),(c1,c2)
Da=dot(sub(b,a),sub(c,a));Db=dot(sub(c,b),sub(a,b));Dc=dot(sub(a,c),sub(b,c));A=ar(a,b,c)
p=((Db*Dc*a1+Dc*Da*b1+Da*Db*c1)*iA**2,(Db*Dc*a2+Dc*Da*b2+Da*Db*c2)*iA**2)
goals={'area_ab': ar(p,a,b)-Da*Db*iA, 'dot_ab': dot(sub(a,p),sub(b,p)) + Da*Db*Dc*iA**2}
def L(e):
    s=str(sp.expand(e))
    for v,r in [('a1','a.1'),('a2','a.2'),('b1','b.1'),('b2','b.2'),('c1','c.1'),('c2','c.2')]:
        s=s.replace(v,r)
    return s.replace('**','^')
for n,G in goals.items():
    P=sp.Poly(sp.expand(G),iA)
    deg=P.degree()
    gs=[P.coeff_monomial(iA**k) for k in range(deg+1)]
    # G = sum g_k iA^k ; cert c with G - c*(A iA - 1) = iA^deg * G(1/A)*A^deg  (zero poly)
    # c = -sum_k g_k * sum_{j<deg-k} ... general: G - G~ where use (A iA)^m - 1 factorization
    # build: G = sum_k g_k iA^k ; write g_k iA^k = g_k A^(deg-k) iA^deg + g_k iA^k (1 - (A iA)^(deg-k))
    c=0
    for k,g in enumerate(gs):
        m=deg-k
        if m>0:
            c += -g*iA**k*sum((A*iA)**j for j in range(m))
    # check
    rem=sp.expand(G - c*(A*iA-1))
    assert sp.expand(rem - iA**deg*sp.expand(sum(g*A**(deg-k) for k,g in enumerate(gs))))==0
    assert sp.expand(sum(g*A**(deg-k) for k,g in enumerate(gs)))==0, n
    cs=L(c).replace('iA','iA')
    print(n, "degree", deg, "certificate length", len(cs))
    open(f'cert_{n}.txt','w').write(cs)
