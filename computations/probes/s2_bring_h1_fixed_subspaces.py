"""S2 (2026-12-11, qou-x4qm): fixed-space dimension of every subgroup of S5 on
H^1(Bring) = 2*(W (x) sgn) (BringH1Standard.h1Equiv_equivariant), by exact character averaging.
Minimal subgroups with zero fixed space: <5-cycle>, <(ab),(cd)>, S3 on three points. Cyclic
subgroups of order 2, 4, 6 (the lepton monodromies) and a single transposition fix a nonzero
subspace. Used by QOU/BringsSurface/ColourSingletNullHomology.lean. No measured values."""
import itertools
from sympy.combinatorics import Permutation, PermutationGroup
G=[Permutation(list(p)) for p in itertools.permutations(range(5))]
def chi(g): return (sum(1 for i in range(5) if g(i)==i)-1)*g.signature()  # W⊗sgn
subs={}
for a in G:
  for b in G:
    H=PermutationGroup([a,b]); key=frozenset(tuple(h.array_form) for h in H.elements)
    if key in subs: continue
    subs[key]=H
res={}
for key,H in subs.items():
  els=list(H.elements); d=sum(chi(h) for h in els)//len(els)  # fixed dim in one copy
  has5=any(h.order()==5 for h in els); orders=sorted(set(h.order() for h in els))
  res.setdefault((len(els),d,has5,tuple(orders)),0); res[(len(els),d,has5,tuple(orders))]+=1
for k in sorted(res): print('order',k[0],'fixdim(H1)=',2*k[1],'has5cycle',k[2],'elt orders',k[3],'count',res[k])
print('--- minimal killers')
for key,H in subs.items():
  els=list(H.elements); d=sum(chi(h) for h in els)
  if d==0 and len(els) in (4,6):
    print(len(els),[h.cyclic_form for h in els if h.order()>1]); 
