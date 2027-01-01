import itertools
from collections import Counter
# octonions by Cayley-Dickson on integer 8-tuples (doubled coordinates)
def cj(a): return (a[0],)+tuple(-x for x in a[1:])
def mul(a,b):
    n=len(a)
    if n==1: return (a[0]*b[0],)
    h=n//2;p,q,r,s=a[:h],a[h:],b[:h],b[h:]
    A=mul(p,r);B=mul(cj(s),q);C=mul(s,p);D=mul(q,cj(r))
    return tuple(x-y for x,y in zip(A,B))+tuple(x+y for x,y in zip(C,D))
# quaternion-closed 4-sets of basis units (as in Kirmse), then swap two coords (Coxeter's correction)
E=[tuple(int(i==j) for j in range(8)) for i in range(8)]
lines=set()
for i in range(1,8):
    for j in range(1,8):
        if i!=j:
            m=mul(E[i],E[j]);k=[t for t in range(8) if m[t]][0];lines.add(frozenset((i,j,k)))
def units(sw):
    f=lambda t:{0:sw,sw:0}.get(t,t)
    S=[frozenset({0}|set(l)) for l in lines]; S+=[frozenset(range(8))-s for s in S]
    U=set(tuple(2*s*x for x in e) for e in E for s in(1,-1))
    for s in S:
        s=sorted(map(f,s))
        for sg in itertools.product((1,-1),repeat=4):
            v=[0]*8
            for t,g in zip(s,sg): v[t]=g
            U.add(tuple(v))
    return U
for sw in (0,1,2):
    U=units(sw); ok=all(tuple(x//2 for x in mul(a,b)) in U and all(x%2==0 for x in mul(a,b)) for a in U for b in U)
    print('swap 0<->',sw,len(U),'closed under product',ok)
    if ok: G=U
print('traces',sorted(Counter(x[0] for x in G).items()))
# loop value of pairs (u trace 0, w trace 1): s = trace(u conj w)
d=lambda a,b:sum(x*y for x,y in zip(a,b))
u=[x for x in G if x[0]==0][0]
print('pair values for one u against all w of trace 1:',Counter(d(u,w)//2 for w in G if w[0]==1))
# automorphisms fixing 1: count images of a generating triple with matching products
print('12096 =',2**6*3**3*7,' divisible by 5:',12096%5==0)
