from fractions import Fraction as F
import itertools
class K:  # a+b*sqrt5
    __slots__=('a','b')
    def __init__(s,a,b=0): s.a=F(a); s.b=F(b)
    def __add__(s,o): return K(s.a+o.a,s.b+o.b)
    def __mul__(s,o): return K(s.a*o.a+5*s.b*o.b, s.a*o.b+s.b*o.a)
    def __neg__(s): return K(-s.a,-s.b)
    def key(s): return (s.a,s.b)
def qm(p,q):
    a1,b1,c1,d1=p; a2,b2,c2,d2=q
    return (a1*a2+(-(b1*b2))+(-(c1*c2))+(-(d1*d2)),
            a1*b2+b1*a2+c1*d2+(-(d1*c2)),
            a1*c2+(-(b1*d2))+c1*a2+d1*b2,
            a1*d2+b1*c2+(-(c1*b2))+d1*a2)
def key(p): return tuple(x.key() for x in p)
h=F(1,2); phi=K(h,h); phii=K(-h,h)
g1=(K(h),K(h),K(h),K(h)); g2=(phi*K(h),phii*K(h),K(h),K(0))
one=(K(1),K(0),K(0),K(0))
G={key(one):one}; fr=[one]
while fr:
    nf=[]
    for x in fr:
        for g in (g1,g2):
            y=qm(x,g); k=key(y)
            if k not in G: G[k]=y; nf.append(y)
    fr=nf
print("order",len(G))
els=list(G.values())
def inv(p): return (p[0],-p[1],-p[2],-p[3])
# 2T: units +-1,+-i,+-j,+-k, (+-1+-i+-j+-k)/2
T=[]
for k_,p in G.items():
    if all(x.b==0 for x in p):
        c=[x.a for x in p]
        if sorted(abs(x) for x in c) in ([0,0,0,1],[F(1,2)]*4): T.append(p)
print("2T",len(T))
Tk=set(key(p) for p in T)
# conjugates
conj=set()
for g in els:
    S=frozenset(key(qm(qm(g,t),inv(g))) for t in T); conj.add(S)
print("conjugates",len(conj))
def parts(S,side):
    P=set()
    for g in els:
        if side=='L': c=frozenset(key(qm(g,qm_h)) for qm_h in [G[k] for k in S])
        else: c=frozenset(key(qm(G[k],g)) for k in S)
        P.add(c)
    return frozenset(P)
L=set();R=set()
for S in conj:
    L.add(parts(S,'L')); R.add(parts(S,'R'))
print("left partitions",len(L),"right partitions",len(R),"shared",len(L&R),"union",len(L|R))
print("pieces per partition",{len(p) for p in L|R},"piece sizes",{len(c) for p in L|R for c in p})
# pairs of disjoint 24-cells: check all 10 partitions are distinct 24-cell sets
cells=set(c for p in L|R for c in p); print("distinct 24-cells",len(cells))
