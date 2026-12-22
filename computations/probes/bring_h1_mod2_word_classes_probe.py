"""H_1(Bring, Z/2) classes of corpus braid words via the Hurwitz dart walk.

Exact mod-2 bitmask arithmetic (no floats). Reads optWalkTable from
QOU/BringsSurface/HurwitzDartWalkAndChevalleyWeilA5.lean. Owner-requested
2026-12-13 (card "Compute the classes mod 2"); not preregistered. Audit:
docs/audits/2026-12-13-vacuum-loop-extension-and-half-twist.md section 8b."""
import os
LEAN = os.path.join(os.path.dirname(__file__), '..', '..', 'folio', 'quantum-observable-universe', 'lean', 'QOU', 'BringsSurface', 'HurwitzDartWalkAndChevalleyWeilA5.lean')
_src = open(LEAN).read().split('def optWalkTable')[1].split('def optWalk ')[0]
import itertools,re,sys
# perms as tuples p[i]=p(i); (g*h)(i)=g(h(i)) (Lean Perm mul)
def mul(g,h): return tuple(g[h[i]] for i in range(5))
def inv(g):
    r=[0]*5
    for i,x in enumerate(g): r[x]=i
    return tuple(r)
I=tuple(range(5))
def sw(a,b):
    p=list(I); p[a],p[b]=b,a; return tuple(p)
rotS=mul(mul(sw(1,2),sw(2,3)),sw(3,4)); flipA=sw(0,1)
faceL=mul(flipA,rotS); r3=mul(rotS,mul(rotS,rotS)); faceR=mul(flipA,r3); geo=mul(flipA,mul(rotS,rotS))
MV={'geo':geo,'turnL':faceL,'turnR':faceR,'uturn':flipA}
txt=_src
table=[[m for m in re.findall(r'\.(\w+)',e)] for e in re.findall(r'\[([^\[\]]*)\]',txt)]
assert len(table)==120,len(table)
def lehmer(g):
    p0,p1,p2,p3=g[0],g[1],g[2],g[3]
    a1=p1-(p1>p0); a2=p2-(p2>p0)-(p2>p1); a3=p3-(p3>p0)-(p3>p1)-(p3>p2)
    return ((p0*4+a1)*3+a2)*2+a3
def opt(g): return table[lehmer(g)]
def ev(d,w):
    for m in w: d=mul(d,MV[m])
    return d
D=list(itertools.permutations(range(5)))
for g in D: assert ev(I,opt(g))==g
def coset(x,gen,n):
    s=[x];y=x
    for _ in range(n-1): y=mul(y,gen); s.append(y)
    return frozenset(s)
V={};E={};Fc={}
for x in D:
    V.setdefault(coset(x,rotS,4),len(V)); E.setdefault(coset(x,flipA,2),len(E)); Fc.setdefault(coset(x,faceL,5),len(Fc))
print(len(V),len(E),len(Fc))
ve=lambda x:V[coset(x,rotS,4)]; ee=lambda x:E[coset(x,flipA,2)]
# boundary mod 2 as bitmasks
d1=[0]*len(E)
for x in D: d1[ee(x)]=(1<<ve(x))^(1<<ve(mul(x,flipA)))
d2=[]
for f,i in sorted(Fc.items(),key=lambda t:t[1]):
    x=next(iter(f)); m=0;y=x
    for _ in range(5): m^=1<<ee(y); y=mul(y,faceL)
    d2.append(m)
# check d1 d2 =0
for m in d2:
    b=0
    for e in range(60):
        if m>>e&1: b^=d1[e]
    assert b==0
def rank(vs):
    basis={}
    for v in vs:
        while v:
            h=v.bit_length()-1
            if h in basis: v^=basis[h]
            else: basis[h]=v;break
    return basis
# kernel of d1: dim = 60 - rank
r1=len(rank(d1)); r2=len(rank(d2)); print('dim H1 mod2 =',60-r1-r2)
B=rank(d2)
def reduce(v,basis):
    while v:
        h=v.bit_length()-1
        if h in basis: v^=basis[h]
        else: return v  # not fully reduced form uniqueness: do full reduction below
    return 0
def red(v,basis):
    # full reduction to canonical rep: echelon form
    for h in sorted(basis,reverse=True):
        if v>>h&1: v^=basis[h]
    return v
# make B reduced echelon
keys=sorted(B)
for h in keys:
    for k in keys:
        if k!=h and B[k]>>h&1: B[k]^=B[h]
def walk_chain(w,d=I):
    m=0
    for mv in w:
        m^=1<<ee(d); d=mul(d,MV[mv])
    assert d==I
    return m
def hstep(g,t):
    a,b,c=t
    if g=='s0': return (mul(mul(a,b),inv(a)),a,c)
    if g=='s0Inv': return (b,mul(mul(inv(b),a),b),c)
    if g=='s1': return (a,mul(mul(b,c),inv(b)),b)
    if g=='s1Inv': return (a,c,mul(mul(inv(c),b),c))
def act(w,t):
    for g in w: t=hstep(g,t)
    return t
def fcw(w,t):
    h0,h1,h2=act(w,t)
    return opt(h0)+opt(h1)+opt(h2)+opt(inv(mul(mul(h0,h1),h2)))
tau=(flipA,rotS,inv(faceL))
assert mul(mul(tau[0],tau[1]),tau[2])==I
nuc9=['s0','s1','s0','s1','s0','s1','s0','s0','s1']; sc6=['s0','s1Inv']*3
W={'empty':[],'wOpenA':['s1','s0'],'wOpenB':['s0','s1'],'wDoubleHopf':['s0','s0','s1','s1'],'wTrefoil4':['s0','s1','s0','s1'],
 'nuc9Pos':nuc9,'nuc11PosA':nuc9+['s1','s0'],'nuc11PosB':nuc9+['s0','s1'],'signedCore6':sc6,'signedCore8A':sc6+['s1','s0'],'signedCore8B':sc6+['s0','s1'],
 'photonV':['s0','s1Inv'],'photonV3':['s0','s1Inv']*3,'electron':['s0','s1','s0'],'sigma0':['s0'],'sigma1':['s1'],'fullTwist':['s0','s1']*3}
res={}
for n,w in W.items():
    c=walk_chain(fcw(w,tau)); r=red(c,B); res[n]=r
    print(f"{n:14s} triple={act(w,tau)==tau} len={len(fcw(w,tau))} edges_odd={bin(c).count('1')} class0={r==0}")
# classes in H1: span rank
cl=rank([v for v in res.values()])
print('rank of span of classes:',len(cl))
names=list(res)
grp={}
for n in names: grp.setdefault(res[n],[]).append(n)
for k,v in grp.items(): print('same class:',v, 'zero' if k==0 else '')
# S5 action (left mult) on H1: is any class invariant?
print('--- triples ---')
for n,w in W.items(): print(n, act(w,tau))
# atlas ambiguity: all walks of minimal cost to each dart; homology of differences
cost={'geo':2,'turnL':3,'turnR':3,'uturn':6}
import heapq
best={I:0}; pq=[(0,I)]
while pq:
    c,d=heapq.heappop(pq)
    if c>best[d]: continue
    for m,g in MV.items():
        y=mul(d,g); nc=c+cost[m]
        if nc<best.get(y,1e9): best[y]=nc; heapq.heappush(pq,(nc,y))
# chains (mod 2 edge sets) of all optimal walks, by DP over optimal predecessor graph
chains={I:{0}}
for d in sorted(D,key=lambda x:best[x]):
    if d==I: continue
    s=set()
    for m,g in MV.items():
        p=mul(d,inv(g))
        if best[p]+cost[m]==best[d]:
            for ch in chains[p]: s.add(ch^(1<<ee(p)))
    chains[d]=s
amb=0
for d in D:
    cl={red(c,B) for c in chains[d]}
    if len(cl)>1: amb+=1
print('darts whose optimal walks are NOT all homologous mod 2:',amb,'of 120; max #optimal chains',max(len(chains[d]) for d in D))
print('--- atlas dependence per word ---')
def segs(w):
    h0,h1,h2=act(w,tau); return [h0,h1,h2,inv(mul(mul(h0,h1),h2))]
def classes(w):
    poss={0}; d=I
    for g in segs(w):
        # optimal walk from d to d*g: left-translate chains of walks 1->g by d
        new=set()
        for ch in chains[g]:
            # translate edge set: edge coset of x maps to coset of d*x
            t=0
            new.add(ch)
        # left translation needed
        tr=set()
        for ch in chains[g]:
            t=0
            for e in range(60):
                if ch>>e&1:
                    x=next(iter([k for k,v in E.items() if v==e][0]))
                    t^=1<<ee(mul(d,x))
            tr.add(t)
        poss={p^t for p in poss for t in tr}
        d=mul(d,g)
    assert d==I
    return {red(p,B) for p in poss}
for n,w in W.items():
    c=classes(w); print(f"{n:14s} possible classes={len(c)} zero_possible={0 in c}")
