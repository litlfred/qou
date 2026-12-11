"""Preregistered (thread, 2026-12-06): does the RGB structure (Z3 / S3 on three leaves) explain the 12
icosahedron branch points?  Exact permutations.  Vertices = cosets A5/C5 (stabiliser of a vertex is C5).
P1: a Z3 acts freely on the 12 vertices (4 orbits of 3).  P2: N_A5(Z3)=S3 (order 6) acts on 12 vertices;
count orbits and stabilisers.  P3: the Z3 orbits are 'RGB triples' only in the sense of an orbit of size 3;
no claim that 12 = 3 colours x 4 is forced beyond the orbit count."""
from itertools import permutations
def comp(a,b): return tuple(a[b[i]] for i in range(5))
def inv(p):
    q=[0]*5
    for i,x in enumerate(p): q[x]=i
    return tuple(q)
def sign(p):
    s=1;seen=set()
    for i in range(5):
        if i in seen: continue
        j=i;l=0
        while j not in seen: seen.add(j);j=p[j];l+=1
        s*=-1 if l%2==0 else 1
    return s
A5=[p for p in permutations(range(5)) if sign(p)==1]; e=tuple(range(5))
def order(p):
    k=1;q=p
    while q!=e: q=comp(q,p);k+=1
    return k
c5=next(p for p in A5 if order(p)==5)
C5=[e]; q=c5
while q!=e: C5.append(q); q=comp(q,c5)
cos=sorted({frozenset(comp(g,h) for h in C5) for g in A5},key=sorted)
print("cosets (vertices):",len(cos))
def act(g,c): return frozenset(comp(g,x) for x in c)
def orbits(G):
    seen=set();orbs=[]
    for c in cos:
        if c in seen: continue
        o={act(g,c) for g in G}; seen|=o; orbs.append(len(o))
    return sorted(orbs)
c3=next(p for p in A5 if order(p)==3)
Z3=[e,c3,comp(c3,c3)]
N=[g for g in A5 if {comp(comp(g,x),inv(g)) for x in Z3}==set(Z3)]
print("Z3 orbits on 12 vertices:",orbits(Z3),"; N_A5(Z3) order",len(N),"orbits",orbits(N))
stab=[sum(1 for g in N if act(g,c)==c) for c in cos]
print("stabiliser orders in S3=N(Z3):",sorted(set(stab)))
print("N(Z3) nonabelian:",any(comp(a,b)!=comp(b,a) for a in N for b in N))
print("faces fixed by Z3: 20 faces / Z3 fixes 2 face-centres; vertices fixed by an element of order 3: none ->",all(act(c3,c)!=c for c in cos))
