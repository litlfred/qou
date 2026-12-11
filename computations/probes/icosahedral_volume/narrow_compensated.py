"""Hourglass narrowing on the coned icosahedron WITH stellar_tet_exact compensation.

Each step adds a 4-leg star of weight w at the centroid of [A, u, v, w0] and subtracts w/4 from
the six parent edges; the new sub-facet {c, u, v} is grounded and w0 is released. narrow.py is the
uncompensated version (unit legs, nothing subtracted), which dips at d = 1.
Output: R(d) for w = 1/2, 1, 2, 3; then the w at which step 1 stops rising (bisection).
Run from the repository root: python3 computations/probes/icosahedral_volume/narrow_compensated.py
"""
import sympy as sp
exec(open(__import__('os').path.join(__import__('os').path.dirname(__file__),'cone.py')).read().split("def kron_to")[0])
ico=lst('icoFaces')
def R_after(d,w):
  W={}
  def add(a,b,x):
    k=(min(a,b),max(a,b)); W[k]=W.get(k,0)+x
  for t in ico:
    for k in range(3):
      a,b=t[k],t[(k+1)%3]
      if (min(a,b),max(a,b)) not in W: add(a,b,1)
  A=12
  for v in range(12): add(v,A,1)
  face=list(ico[0]); nxt=13
  for _ in range(d):
    c=nxt; nxt+=1; vs=face+[A]
    for i in range(4):
      for j in range(i+1,4): add(vs[i],vs[j],-w/4)
    for v in vs: add(v,c,w)
    face=[c,face[0],face[1]]
  if min(W.values())<0: return None
  N=nxt; L=sp.zeros(N)
  for (a,b),x in W.items(): L[a,b]-=x;L[b,a]-=x;L[a,a]+=x;L[b,b]+=x
  free=[v for v in range(N) if v not in face]
  x=L.extract(free,free).LUsolve(sp.Matrix([1 if v==A else 0 for v in free]))
  return 2*x[free.index(A)]
for w in [sp.Rational(1,2),1,2,3]:
  out=[]
  for d in range(4):
    r=R_after(d,w); out.append('neg weight' if r is None else round(float(r),5))
  print('w',w,out)
r0=R_after(0,1)
lo,hi=sp.Rational(2),sp.Rational(3)
for _ in range(30):
  m=(lo+hi)/2
  if R_after(1,m)>r0: lo=m
  else: hi=m
print('threshold ~',float(lo))
