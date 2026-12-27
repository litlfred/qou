import snappy, itertools
from sympy.combinatorics import Permutation, PermutationGroup
M=snappy.Manifold('4_1')
S5=[Permutation(list(p)) for p in itertools.permutations(range(5))]
idx={tuple(p.array_form):i for i,p in enumerate(S5)}
def ev(w,d):
    r=Permutation(4)
    for c in w: r=r*(d[c] if c.islower() else d[c.lower()]**-1)
    return r
for s in [(2,1),(-2,1)]:
    N=M.copy(); N.dehn_fill(s); G=N.fundamental_group(); rels=G.relators(); found=None
    for x in S5:
        for y in S5:
            d={'a':x,'b':y}
            if all(ev(r,d).is_Identity for r in rels) and PermutationGroup([x,y]).order()==120: found=d; break
        if found: break
    pl=[[idx[tuple((p*found[g]).array_form)] for p in S5] for g in G.generators()]
    C=N.cover(pl); print(s,'cover cusps',C.num_cusps(),'fillings',set(C.cusp_info('filling')),'H1',C.homology(),'Nbase H1',N.homology())
