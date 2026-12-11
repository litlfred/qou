import sympy as sp
exec(open('cone.py').read().split("def kron_to")[0])
def R(F,nv,patch):
  E=set()
  for t in F:
    for k in range(3):
      a,b=t[k],t[(k+1)%3]; E.add((min(a,b),max(a,b)))
  N=nv+1;A=nv;L=sp.zeros(N)
  for a,b in list(E)+[(v,A) for v in range(nv)]:
    L[a,b]-=1;L[b,a]-=1;L[a,a]+=1;L[b,b]+=1
  G={v for t in patch for v in t}
  free=[v for v in range(N) if v not in G]
  x=L.extract(free,free).LUsolve(sp.Matrix([1 if v==A else 0 for v in free]))
  return 2*sp.nsimplify(x[free.index(A)]), len(G)
def grow(F,m,start):
  # contiguous patch: BFS by adjacency (sharing edge), strip-like order
  P=[F[start]]
  while len(P)<m:
    for t in F:
      if t in P: continue
      if any(len(set(t)&set(p))==2 for p in P[-1:]) or (len(P)>1 and any(len(set(t)&set(p))==2 for p in P)):
        P.append(t); break
  return P
def star(F,v): return [t for t in F if v in t]
ico=lst('icoFaces'); br=lst('triangles')
for m in [1,2,3]:
  r,nv=R(ico,12,grow(ico,m,0)); print('ico strip m=%d verts=%d R=%s ~%.5f'%(m,nv,r,float(r)))
r,nv=R(ico,12,star(ico,0)); print('ico star m=5 verts=%d R=%s ~%.5f'%(nv,r,float(r)))
r,nv=R(ico,12,ico); print('ico all m=20 R=',r)
for m in [1,2]:
  r,nv=R(br,24,grow(br,m,0)); print('bring strip m=%d verts=%d R~%.5f'%(m,nv,float(r)))
r,nv=R(br,24,star(br,12)); print('bring star of deg-5 vertex m=5 verts=%d R~%.5f'%(nv,float(r)))
r,nv=R(br,24,star(br,0)); print('bring star of deg-10 vertex m=10 verts=%d R~%.5f'%(nv,float(r)))
r,nv=R(br,24,br); print('bring all m=60 R=',r)
