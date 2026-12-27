# exact check: pi1(4_1)/<<2-slope>> -> Delta(2,4,5) -> S5, and the 120-fold cover
import snappy, itertools
from sympy.combinatorics import Permutation, PermutationGroup
M=snappy.Manifold('4_1'); 
for s in [(2,1),(-2,1)]:
    N=M.copy(); N.dehn_fill(s); print(s,N.homology(), N.fundamental_group())
G=M.fundamental_group(); print(G, G.peripheral_curves(), G.meridian(), G.longitude())
gens=G.generators(); rels=G.relators(); mer,lon=G.peripheral_curves()[0]
S5=[Permutation(list(p)) for p in itertools.permutations(range(5))]
def ev(w,d):
    r=Permutation(4)
    for c in w: r=r*(d[c] if c.islower() else d[c.lower()]**-1)
    return r
from collections import Counter
C=Counter(); ex={}
for x in S5:
  for y in S5:
    d={'a':x,'b':y}
    if any(not ev(r,d).is_Identity for r in rels): continue
    if PermutationGroup([x,y]).order()!=120: continue
    m,l=ev(mer,d),ev(lon,d)
    for s in (2,-2):
        if (m**s*l).is_Identity:
            k=(s,tuple(sorted(m.cycle_structure.items())),m.order()); C[k]+=1; ex.setdefault(k,d)
    C[('all',m.order(),l.order())]+=1
for k,v in C.items(): print(k,v,'classes',v/120)
for k,d in ex.items():
    perms=[]
    idx={tuple(p.array_form):i for i,p in enumerate(S5)}
    pl=[[idx[tuple((p*d[g]).array_form)] for p in S5] for g in gens]
    cov=M.cover(pl); print(k,'deg',cov.num_tetrahedra()/2,'cusps',cov.num_cusps(),'vol/Vol41',cov.volume()/M.volume(), 'H1',cov.homology())
    # S5-equivariant filling killing lifts of slope: orbifold slope m^s l lifts
    print(cov.cusp_info('shape')[:2])
