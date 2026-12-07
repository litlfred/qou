"""D4/Klein leaf test (exact integer arithmetic, permutations only; no floats).
Leaves of the C^2/Q8 star <-> the 3 involutions of V4 in A5.  Tests: the 5 V4's in A5,
N_A5(V4)=A4 acting on the 3 axes as Z3 (no swap), N_S5(V4)=S4 acting as S3,
and that every element swapping two axes is odd."""
from itertools import permutations
def comp(a,b): return tuple(a[b[i]] for i in range(5))
def sign(p):
    s=1; seen=set()
    for i in range(5):
        if i in seen: continue
        j=i; l=0
        while j not in seen: seen.add(j); j=p[j]; l+=1
        s*= -1 if l%2==0 else 1
    return s
S5=list(permutations(range(5))); A5=[p for p in S5 if sign(p)==1]
e=tuple(range(5))
invs=[p for p in A5 if p!=e and comp(p,p)==e]
def inv(p):
    q=[0]*5
    for i,x in enumerate(p): q[x]=i
    return tuple(q)
V4s=set()
for a in invs:
    for b in invs:
        if a!=b and comp(a,b)==comp(b,a):
            V4s.add(frozenset([e,a,b,comp(a,b)]))
print("involutions",len(invs),"V4 subgroups in A5",len(V4s))
V=sorted(next(iter(V4s))-{e}); 
def act(g,x): return comp(comp(g,x),inv(g))
for name,G in (("A5",A5),("S5",S5)):
    N=[g for g in G if frozenset([e]+[act(g,x) for x in V])==frozenset([e]+V)]
    perms={tuple(V.index(act(g,x)) for x in V) for g in N}
    print(name,"normaliser order",len(N),"induced perms of 3 axes",len(perms),sorted(perms))
    swaps=[g for g in N if sum(1 for x in V if act(g,x)==x)==1]
    print(name,"elements inducing a transposition (fix one axis, swap two):",len(swaps),"all odd:",all(sign(g)==-1 for g in swaps))
    C=[g for g in G if all(act(g,x)==x for x in V[:1])]
    print(name,"centraliser of one involution order",len(C))
