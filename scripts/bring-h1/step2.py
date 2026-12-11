from model import *
from la import *
import random, json
def sgn(g):
    s=1
    for i in range(5):
        for j in range(i+1,5):
            if g[i]>g[j]: s=-s
    return s
def std(s):
    si=inv(s)
    return [[(1 if si[j]==k else 0)-(1 if si[j]==4 else 0) for k in range(4)] for j in range(4)]
def zsign(g): e=edg[g]; return (e, 1 if E[e][0]==g else -1)
def edgecoords(c):  # dart chain -> edge coords
    return [c[idx[E[e][0]]]-c[idx[E[e][1]]] for e in range(60)]
d0=[[0]*30 for _ in range(60)]
for e,(g,ga) in enumerate(E):
    d0[e][vtx[ga]]+=1; d0[e][vtx[g]]-=1
d1=[[0]*60 for _ in range(24)]
for f,o in enumerate(Fc):
    for g in o:
        e,s=zsign(g); d1[f][e]+=s
# spanning tree BFS on vertices from vertex of identity
root=vtx[I]
parent={root:None}; order=[root]; pdart={}
from collections import deque
q=deque([root])
while q:
    v=q.popleft()
    for g in V[v]:          # darts at v: g with v(g)=v, edge to v(gA)
        w=vtx[mul(g,A)]
        if w not in parent:
            parent[w]=v; pdart[w]=g; q.append(w); order.append(w)
# path chain p_v (dart level, support on tree darts pointing away from root)
pV=[[0]*120 for _ in range(30)]
for v in order:
    if parent[v] is None: continue
    pV[v]=list(pV[parent[v]]); pV[v][idx[pdart[v]]]+=1
treeE={edg[pdart[w]] for w in pdart}
nontree=[e for e in range(60) if e not in treeE]
print("tree edges",len(treeE),"nontree",len(nontree))
def fundcycle(g):  # C_g = e_g + p_v(g) - p_v(gA)
    c=[0]*120; c[idx[g]]+=1
    for m in range(120): c[m]+=pV[vtx[g]][m]-pV[vtx[mul(g,A)]][m]
    return c
def isCycle(c):
    y=edgecoords(c)
    return all(sum(y[e]*d0[e][v] for e in range(60))==0 for v in range(30))
def mk(gamma,m):
    cs=[]
    for j in range(4):
        c=[0]*120
        for u in P:
            co=sgn(u)*std(inv(u))[j][m]
            if co==0: continue
            for d in P:
                c[idx[d]]+=co*gamma[idx[mul(u,d)]]
        cs.append(c)
    return cs
def h1rank(chains):
    Y=[edgecoords(c) for c in chains]
    return rank(Y+d1)-rank(d1)
cands=[fundcycle(E[e][0]) for e in nontree]
best=None
for i,g1 in enumerate(cands):
    c1=mk(g1,0)
    if h1rank(c1)<4: continue
    for g2 in cands[i+1:]:
        c2=mk(g2,0)
        if h1rank(c1+c2)==8:
            best=(c1,c2); break
    if best: break
c=best[0]+best[1]
print("rank",h1rank(c), "max|c|",max(abs(x) for ch in c for x in ch))
assert all(isCycle(ch) for ch in c)
# verify equivariance exactly for S and A (left mult)
for h in (S,A):
    st=std(h); sg=sgn(h)
    for a in range(2):
        for j in range(4):
            for d in P:
                lhs=c[4*a+j][idx[mul(h,d)]]
                rhs=sg*sum(st[j][k]*c[4*a+k][idx[d]] for k in range(4))
                assert lhs==rhs
print("equivariant ok; stdS",std(S),"sgnS",sgn(S),"stdA",std(A))
json.dump(dict(c=c,pV=pV),open("stage2.json","w"))
