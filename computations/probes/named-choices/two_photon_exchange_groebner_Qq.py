import sympy as sp
exec(open('computations/probes/named-choices/two_photon_exchange_groebner.py').read().split('for qq in')[0])
K=sp.QQ.frac_field(q)
E=build(q)
G=sp.groebner(E,f0,f1,f01,p0,p1,p01,order='grevlex',domain=K)
print('|G|',len(G.exprs),flush=True)
for v in (f0,f1,p0,p1): print(v,G.contains(v),flush=True)
for g in G.exprs: print(sp.factor(g),flush=True)
