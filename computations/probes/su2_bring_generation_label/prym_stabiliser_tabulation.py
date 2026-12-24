"""Preregistered: stabiliser orders of nonzero classes of D(+)D, D = V_std(F3) (x) sgn, under S5.
Split case only (the corpus proves facts for every extension of D by D but not which one is Pic0[3]).
Exact integer arithmetic mod 3. No empirical input."""
import itertools
from collections import Counter, defaultdict
S5=list(itertools.permutations(range(5)))
def sign(p):
    s=1
    for i in range(5):
        for j in range(i+1,5):
            if p[i]>p[j]: s=-s
    return s
def comp(p,q): return tuple(p[q[i]] for i in range(5))
def order(p):
    e=tuple(range(5));k=1;x=p
    while x!=e: x=comp(x,p);k+=1
    return k
# V_std(F3): sum-zero vectors in F3^5 (5 = 2 mod 3 invertible, so std is a summand). 81 vectors.
V=[v for v in itertools.product(range(3),repeat=5) if sum(v)%3==0]
def act(p,v):  # (p.v)_{p(i)} = v_i, twisted by sgn
    w=[0]*5
    for i in range(5): w[p[i]]=v[i]
    s=sign(p)
    return tuple((s*x)%3 for x in w)
vecs=[(u,v) for u in V for v in V if not (all(x==0 for x in u) and all(x==0 for x in v))]
assert len(vecs)==3**8-1
def stab(x):
    u,v=x
    return [p for p in S5 if act(p,u)==u and act(p,v)==v]
def has_v4(H):
    inv=[p for p in H if order(p)==2]
    for a,b in itertools.combinations(inv,2):
        if comp(a,b)==comp(b,a) and order(comp(a,b))==2: return True
    return False
def has_z3(H): return any(order(p)==3 for p in H)
rows=Counter(); orbits=defaultdict(set)
seen=set()
for x in vecs:
    H=stab(x)
    key=(len(H),has_v4(H),has_z3(H))
    rows[key]+=1
# orbit counting per key: orbit of x is {(p.u,p.v)}
done=set();orbcount=Counter()
for x in vecs:
    if x in done: continue
    orb={(act(p,x[0]),act(p,x[1])) for p in S5}
    done|=orb
    H=stab(x); orbcount[(len(H),has_v4(H),has_z3(H))]+=1
print("stabiliser order, contains V4, contains Z3 : classes, orbits")
for k in sorted(rows): print(k,rows[k],orbcount[k])
print("total nonzero classes",sum(rows.values()))
