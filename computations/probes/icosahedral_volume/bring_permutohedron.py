"""Permutohedron of S4 inside the Bring map {5,4}: embeddings of the truncated-octahedron graph in the
dual graph of the 24 pentagons with squares on vertex stars, their orbits under the 240 map
automorphisms, and the S4 x C2-symmetric table used in QOU/BringsSurface/BringPermutohedron.lean."""
import itertools, networkx as nx
from networkx.algorithms import isomorphism as iso
P=[[0, 6, 12, 18, 24], [0, 6, 27, 21, 15], [0, 15, 9, 28, 22], [0, 22, 16, 10, 24],
   [6, 12, 3, 26, 20], [6, 20, 14, 4, 27], [15, 9, 3, 23, 29], [15, 21, 2, 8, 29],
   [22, 11, 17, 1, 28], [22, 11, 25, 2, 16], [24, 10, 4, 19, 13], [24, 13, 7, 1, 18],
   [12, 18, 8, 2, 25], [12, 25, 19, 9, 3], [20, 26, 7, 13, 5], [20, 14, 8, 29, 5],
   [27, 17, 1, 7, 21], [27, 17, 23, 10, 4], [9, 28, 14, 4, 19], [21, 7, 26, 16, 2],
   [29, 23, 17, 11, 5], [11, 25, 19, 13, 5], [16, 10, 23, 3, 26], [28, 1, 18, 8, 14]]
E=lambda f:{frozenset((f[k],f[(k+1)%5])) for k in range(5)}
D=nx.Graph()
for i in range(24):
  for j in range(i+1,24):
    if E(P[i])&E(P[j]): D.add_edge(i,j)
print("dual graph", D.number_of_nodes(), D.number_of_edges(), set(dict(D.degree()).values()))
# permutohedron of S4: Cayley graph with adjacent transpositions
S4=list(itertools.permutations(range(4)))
def sw(p,i): q=list(p); q[i],q[i+1]=q[i+1],q[i]; return tuple(q)
T=nx.Graph([(p,sw(p,i)) for p in S4 for i in range(3)])
print("permutohedron", T.number_of_nodes(), T.number_of_edges())
from networkx.algorithms import isomorphism as iso
SQ=None
def cyc_sq():
  out=set()
  for p in S4: out.add(frozenset([p,sw(p,0),sw(sw(p,0),2),sw(p,2)]))
  return out
def cyc_hx():
  out=set()
  for p in S4:
    for (i,j) in [(0,1),(1,2)]:
      c=[p]; q=p
      for k in range(5): q=sw(q,[i,j][k%2]); c.append(q)
      out.add(frozenset(c))
  return out
SQ=cyc_sq(); HX=cyc_hx()
verts_of=lambda fs: set.intersection(*[set(P[f]) for f in fs])
# map automorphisms: graph automorphisms of D that preserve the pentagon vertex structure -> use the 'face-vertex' incidence graph
I=nx.Graph()
for f in range(24):
  for v in P[f]: I.add_edge(('f',f),('v',v))
for f in range(24):
  for k in range(5): I.add_edge(('v',P[f][k]),('v',P[f][(k+1)%5]))
auts=[]
for m in iso.GraphMatcher(I,I,node_match=lambda a,b: True).isomorphisms_iter():
  if all((m[('f',f)][0]=='f') for f in range(24)): auts.append({f:m[('f',f)][1] for f in range(24)})
print("map automorphisms", len(auts))
subs={}
for m in iso.GraphMatcher(D,T).subgraph_monomorphisms_iter():
  inv={v:k for k,v in m.items()}
  if all(verts_of([inv[x] for x in s]) for s in SQ):
    key=frozenset(frozenset((inv[a],inv[b])) for a,b in T.edges())
    if key not in subs: subs[key]=inv
print("good subgraphs", len(subs))
orb=[]; seen=set()
for k in subs:
  if k in seen: continue
  o={frozenset(frozenset(a[x] for x in e) for e in k) for a in auts}
  seen|=o; orb.append(len(o))
print("orbits under map automorphisms:", orb)
k,inv=next(iter(subs.items()))
stab=[a for a in auts if frozenset(frozenset(a[x] for x in e) for e in k)==k]
print("stabilizer order", len(stab))
print("hexagons: common Bring vertex of consecutive pairs / total distinct Bring vertices touched")
for h in HX:
  fs=[inv[x] for x in h]
  print(sorted(fs), "vertices shared by >=3 faces:", sorted(v for v in range(30) if sum(v in P[f] for f in fs)>=3))
# leftover dual edges (60-36=24): what are they
used={frozenset((inv[a],inv[b])) for a,b in T.edges()}
left=[e for e in D.edges() if frozenset(e) not in used]
print("unused dual edges", len(left))
print("=== symmetric representative")
for k,inv in subs.items():
  st=[a for a in auts if frozenset(frozenset(a[x] for x in e) for e in k)==k]
  if len(st)==48: break
print("stabilizer", len(st))
print("square Bring vertices:", sorted(min(verts_of([inv[x] for x in s])) for s in SQ))
for h in HX:
  fs=[inv[x] for x in h]
  print("hex", sorted(fs), "vertices in >=3 faces", sorted(v for v in range(30) if sum(v in P[f] for f in fs)>=3), "in 2 faces", len([v for v in range(30) if sum(v in P[f] for f in fs)==2]))
used={frozenset((inv[a],inv[b])) for a,b in T.edges()}
L=nx.Graph([e for e in D.edges() if frozenset(e) not in used])
print("leftover graph degrees", set(dict(L.degree()).values()), "components", [len(c) for c in nx.connected_components(L)])
# do leftover edges join antipodal permutohedron vertices? distance in T
dist=[nx.shortest_path_length(T,inv_r,inv_s) for (a,b) in L.edges() for inv_r in [ {v:k for k,v in inv.items()}[a] ] for inv_s in [ {v:k for k,v in inv.items()}[b] ]]
print("permutohedron distance of leftover edges", sorted(set(dist)), [dist.count(d) for d in sorted(set(dist))])
print("TABLE", [inv[p] for p in S4])
print("S4 order", S4)
