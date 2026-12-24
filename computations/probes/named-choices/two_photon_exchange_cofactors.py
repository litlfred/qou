import sympy as sp, itertools, sys, pickle
from sympy.polys.matrices import DomainMatrix
exec(open('computations/probes/named-choices/two_photon_exchange_groebner.py').read().split('for qq in')[0])
vars6=[f0,f1,f01,p0,p1,p01]
E=build(q)
E=[sp.cancel(e/ sp.factor(e).as_independent(*vars6)[0]) if False else e for e in E]
# strip pure-q factors
def strip(e):
    c,rest=sp.factor_list(e)
    out=1
    for fac,m in rest:
        if fac.has(*vars6): out*=fac**m
    return sp.expand(out)
E=[strip(e) for e in E]
E=[(-e if sp.Poly(e,*vars6,q).LC()<0 else e) for e in E]
deg=int(sys.argv[1]); target=sys.argv[2]
def monos(d):
    r=[]
    for k in range(d+1):
        for c in itertools.combinations_with_replacement(vars6,k): r.append(sp.Mul(*c))
    return r
M=monos(deg)
K=sp.QQ.frac_field(q)
cols=[];colmeta=[]
for i,e in enumerate(E):
    for m in M:
        cols.append(sp.Poly(sp.expand(e*m),*vars6,domain=K)); colmeta.append((i,m))
tgt=sp.Poly(sp.sympify(target),*vars6,domain=K)
allm=set()
for p in cols+[tgt]: allm|=set(p.as_dict(native=True).keys())
allm=sorted(allm); idx={m:i for i,m in enumerate(allm)}
rows=len(allm);ncol=len(cols)
dm=[[K.zero]*(ncol+1) for _ in range(rows)]
for j,p in enumerate(cols):
    for m,c in p.as_dict(native=True).items(): dm[idx[m]][j]=c
for m,c in tgt.as_dict(native=True).items(): dm[idx[m]][ncol]=c
D=DomainMatrix(dm,(rows,ncol+1),K)
print(rows,ncol,flush=True)
R,piv=D.rref()
if ncol in piv: print('NO solution at degree',deg); sys.exit()

rows_=R.to_ddm()
sol=[None]*ncol
for r,p in enumerate(piv): sol[p]=rows_[r][ncol]
res=[(colmeta[j],sol[j]) for j in range(ncol) if sol[j] is not None and sol[j]!=K.zero]

from functools import reduce
Z=K.domain.get_ring() if hasattr(K.domain,'get_ring') else None
KK=[c for _,c in res]; nd=[(K.numer(c),K.denom(c)) for c in KK]
Dp=reduce(lambda a,b:a.lcm(b),[d for _,d in nd])
print('D =',sp.factor(Dp.as_expr()),flush=True)
terms=[]
for ((i,m),c),(n,d) in zip(res,nd):
    num=(n*(Dp.exquo(d))).as_expr()
    terms.append("(%s)*(%s)*e%d"%(sp.expand(num),m,i+1))
open(f'/tmp/lc_{target}.txt','w').write(' + '.join(terms).replace('**','^')+'\n')
pickle.dump(E,open('/tmp/E.pkl','wb'))
print(len(terms))
