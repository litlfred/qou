import sympy as sp
exec(open('cone.py').read().split("def kron_to")[0])
def R_after(F,nv,d):
  E=set()
  for t in F:
    for k in range(3):
      a,b=t[k],t[(k+1)%3]; E.add((min(a,b),max(a,b)))
  A=nv; E|={(v,A) for v in range(nv)}
  face=list(F[0]); nxt=nv+1
  for _ in range(d):
    c=nxt; nxt+=1
    for v in face+[A]: E.add((min(v,c),max(v,c)))
    face=[c,face[0],face[1]]
  N=nxt; L=sp.zeros(N)
  for a,b in E: L[a,b]-=1;L[b,a]-=1;L[a,a]+=1;L[b,b]+=1
  free=[v for v in range(N) if v not in face]
  x=L.extract(free,free).LUsolve(sp.Matrix([1 if v==A else 0 for v in free]))
  return 2*sp.nsimplify(x[free.index(A)])
for d in range(4):
  r=R_after(lst('triangles'),24,d); print('bring',d, r, float(r))
