"""Covering of Bring's surface with a quadratic extension (litlfred's choice, 2026-12-27 14:00 UTC). No measured values.
A. Unbranched double covers (classes in H^1(;Z/2)) fixed by S5, A5, and the S4 fixing one Bring coordinate; relation to the S4-maps onto BCC.
B. Six loops through one corner of the {5,4} tiling, one face, genus 3; written as data.
C. Places per site: bond counts of light clusters on the double lift."""
import io,contextlib,os,itertools,json
from collections import Counter,deque
here=os.path.dirname(os.path.abspath(__file__));g={}
with contextlib.redirect_stdout(io.StringIO()): exec(compile(open(here+'/fcc_cover_of_bring.py').read(),'c','exec'),g)
G,V,F,ori,Eidx,mul,t,s,r,ne,act,P,sols,snf=[g[k] for k in('G','V','F','ori','Eidx','mul','t','s','r','ne','act','P','sols','snf_transform')]
def fixed(gens):
    ms=[[[int(act(h)[i,j])%2 for j in range(8)] for i in range(8)] for h in gens]
    return [c for c in itertools.product((0,1),repeat=8) if any(c) and all(tuple(sum(c[i]*m[i][j] for i in range(8))%2 for j in range(8))==c for m in ms)]
a,b=(1,0,2,3,4),(1,2,3,4,0)
print("A. nonzero double covers fixed by S5:",len(fixed([a,b]))," A5:",len(fixed([(1,2,0,3,4),(1,2,3,4,0)]))," S4:",len(S4c:=fixed([a,(1,2,3,0,4)])))
# lattice map M, BCC -> Z/2 pullback: vector w in lattice L; index-2 sublattice of BCC invariant under S4 = SC
import fractions
for ab in((1,0),(0,1),(1,1)):
    v=[ab[0]*x+ab[1]*y for x,y in zip(*sols)]; M=[v[8*i:8*i+8] for i in range(3)]
    H=g['fmpz_mat'](M).transpose().hnf(); B=[[int(H[i,j]) for j in range(3)] for i in range(3)]
    inv=g['fmpz_mat'](B).inv()
    def coord(w): return [int((sum(g['fmpq'](w[i])*inv[i,j] for i in range(3))).p) for j in range(3)]
    cols=[coord([M[i][j] for i in range(3)]) for j in range(8)]
    pulled={tuple(sum(e[k]*cols[j][k] for k in range(3))%2 for j in range(8)) for e in itertools.product((0,1),repeat=3) if any(e)}
    print("   map",ab,": S4-fixed covers",len(S4c),", of these read off the lattice position:",len(pulled&set(S4c)))
# B tree-cotree
base=0; eds={Eidx[x]:(V[x],V[mul(x,t)]) for x in G if ori[x]==1}
rot={}  # vertex -> cyclic list of darts
for x in G:
    if V[x] not in rot:
        y=x;L=[]
        while y not in L: L.append(y);y=mul(y,s)
        rot[V[x]]=L
def tail(x):return V[x]
rev=lambda x:mul(x,t)
best=None
import random
for trial in range(400):
    R=random.Random(trial); par={0:None};q=deque([0])
    while q:
        u=q.popleft();L=rot[u][:];R.shuffle(L)
        for x in L:
            w=V[rev(x)]
            if w not in par: par[w]=x;q.append(w)
    tree={Eidx[x] for x in par.values() if x}
    # dual spanning tree on faces avoiding tree edges
    fp={F[G[0]]:None};q=deque([F[G[0]]]);co=set();byF={}
    for x in G: byF.setdefault(F[x],[]).append(x)
    while q:
        f=q.popleft();L=byF[f][:];R.shuffle(L)
        for x in L:
            h=F[rev(x)]
            if Eidx[x] not in tree and h not in fp: fp[h]=x;co.add(Eidx[x]);q.append(h)
    left=[e for e in range(ne) if e not in tree and e not in co]; assert len(left)==8
    # rotation of loop ends round the contracted tree: walk around the tree
    order=[]
    start=rot[0][0];x=start
    while True:
        if Eidx[x] in tree: x=mul(rev(x),s)
        else:
            if Eidx[x] in left: order.append((Eidx[x],ori[x]))
            x=mul(x,s)
        if x==start: break
    assert len(order)==16
    def pathto(v):
        p=[v]
        while par[v]: v=V[par[v]];p.append(v)
        return p[::-1]
    for six in itertools.combinations(left,6):
        o=[d for d in order if d[0] in six]
        nx={(e,-z):o[(i+1)%12] for i,(e,z) in enumerate(o)}; d=o[0];n=0
        while True:
            d=nx[d];n+=1
            if d==o[0]:break
        if n==12:
            loops={e:pathto(eds[e][0])+pathto(eds[e][1])[::-1] for e in six}
            c=(max(map(len,loops.values())),sum(map(len,loops.values())))
            if best is None or c<best[0]: best=(c,six,o,nx,loops)
c,six,o,nx,loops=best; name={e:"abcdef"[i] for i,e in enumerate(six)}
roots=g['roots'];d=o[0];w=[]
for _ in range(12): w.append(d);d=nx[d]
print("B. longest loop",c[0]-1,"tiling edges, total",c[1]-6," face word:"," ".join(name[e]+("" if z==1 else "'") for e,z in w)," direction sum:",[sum(z*roots[six.index(e)][k] for e,z in w) for k in range(3)])
for e in six: print("  ",name[e],roots[six.index(e)],"corners",loops[e])
json.dump(dict(tiling="{5,4} on Bring's surface; 30 corners, 60 edges, 24 pentagons",corners=30,
  edges=[list(eds[e]) for e in range(ne)],pentagons=[(lambda f:[V[y] for y in f])([x for x in (lambda x0:[x0]+[None]*0)(byF[f][0])] and (lambda x0:(lambda L:L)([x0,mul(x0,r),mul(mul(x0,r),r),mul(mul(mul(x0,r),r),r),mul(mul(mul(mul(x0,r),r),r),r)]))(byF[f][0])) for f in range(24)],
  corner_as_S5_coset={str(V[x]):[list(y) for y in G if V[y]==V[x]] for x in G},base_corner=0,
  loops={name[e]:dict(corners=loops[e],direction=list(roots[six.index(e)]),swaps_sheets=True) for e in six},
  cyclic_order_at_base=[name[e]+("+" if z==1 else "-") for e,z in o],note="Loops share edges of a tree near the base; push them slightly apart in the stated cyclic order and they do not cross. The system is not unique."),open(here+'/six_loops.json','w'))
# C
def maxbonds(Z,N,occ,both):
    """protons on + places, neutrons on - places of FCC; occ nucleons per place; both: may one site carry both places"""
    R=[x for x in itertools.product(range(-1,3),repeat=3) if sum(x)%2==0 and sum(c*c for c in x)<=6]
    nb=lambda x,y:sum((a-b)**2 for a,b in zip(x,y))==2
    bestv=0
    for ps in itertools.combinations_with_replacement(R,Z):
        if (0,0,0) not in ps or max(Counter(ps).values())>occ: continue
        cand=sorted((sum(nb(x,y) for x in ps) for y in R if both or y not in ps),reverse=True)
        bestv=max(bestv,sum(sorted([c for c in cand for _ in range(occ)],reverse=True)[:N]))
    return bestv
print("C. most contacts, by rule for places (Z,N): one nucleon per site | one per place | two per place (spin)")
for Z,N in((1,1),(1,2),(2,2),(3,3),(4,4)): print("  ",(Z,N),maxbonds(Z,N,1,False),maxbonds(Z,N,1,True),maxbonds(Z,N,2,True))
