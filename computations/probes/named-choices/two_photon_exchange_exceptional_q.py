import sympy as sp
exec(open('computations/probes/named-choices/two_photon_exchange_groebner.py').read().split('for qq in')[0])
vs=(f0,f1,f01,p0,p1,p01)
cands={'1':sp.Integer(1),'-1':sp.Integer(-1),'w6':(1+sp.sqrt(3)*sp.I)/2,'w3':(-1+sp.sqrt(3)*sp.I)/2,'z8':sp.exp(sp.I*sp.pi/4)}
for n,qq in cands.items():
    try:
        qq=sp.nsimplify(qq)
        E=[sp.expand(sp.simplify(e)) for e in build(qq)]
        E=[e for e in E if e!=0]
        ext=sp.QQ.algebraic_field(sp.sqrt(3),sp.I,sp.sqrt(2)) if n!='1' and n!='-1' else sp.QQ
        G=sp.groebner(E,*vs,order='grevlex',domain=ext)
        print(n,[G.contains(v) for v in (f0,f1,p0,p1)],len(G.exprs),flush=True)
    except Exception as ex: print(n,'ERR',repr(ex)[:100],flush=True)
