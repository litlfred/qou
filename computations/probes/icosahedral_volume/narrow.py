import sympy as sp
exec(open('cone.py').read().split("def kron_to")[0])
ico=lst('icoFaces')
def R_after(d):
  E=set()
  for t in ico:
    for k in range(3):
      a,b=t[k],t[(k+1)%3]; E.add((min(a,b),max(a,b)))
  A=12; E|={(v,A) for v in range(12)}
  face=list(ico[0]); nxt=13
  for _ in range(d):
    c=nxt; nxt+=1
    for v in face+[A]: E.add((min(v,c),max(v,c)))
    face=[c,face[0],face[1]]
  N=nxt; L=sp.zeros(N)
  for a,b in E: L[a,b]-=1;L[b,a]-=1;L[a,a]+=1;L[b,b]+=1
  free=[v for v in range(N) if v not in face]
  x=L.extract(free,free).LUsolve(sp.Matrix([1 if v==A else 0 for v in free]))
  return 2*sp.nsimplify(x[free.index(A)])
for d in range(6):
  r=R_after(d); print(d, r, float(r))
