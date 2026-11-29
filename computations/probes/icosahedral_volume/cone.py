import sympy as sp, re
src=open('folio/quantum-observable-universe/lean/QOU/BringsSurface/BringLiftedTriangulation.lean').read()
def lst(name):
  m=re.search(r'def '+name+r'[^=]*:=\s*(\[\[.*?\]\])',src,re.S); return eval(m.group(1))
def kron_to(faces,nv,keep,w_spoke=1):
  # cone over surface: centre index nv; returns Schur complement on keep
  N=nv+1; L=sp.zeros(N)
  E=set()
  for t in faces:
    for k in range(3):
      a,b=t[k],t[(k+1)%3]; E.add((min(a,b),max(a,b)))
  for v in range(nv): E.add((v,nv))
  for a,b in E:
    L[a,b]-=1;L[b,a]-=1;L[a,a]+=1;L[b,b]+=1
  I=[v for v in range(N) if v not in keep]
  A=L.extract(keep,keep);B=L.extract(keep,I);C=L.extract(I,I)
  return sp.simplify(A-B*C.inv()*B.T)
for name,nv in [('icoFaces',12),('triangles',24)]:
  F=lst(name); f=F[0]; keep=[nv]+list(f)
  S=kron_to(F,nv,keep)
  print(name, 'reduced K4 on (centre, face):'); sp.pprint(S)
  alpha=-S[0,1]; print(' centre-face weight', alpha, ' face-face', -S[1,2], [-S[0,j] for j in (1,2,3)],[-S[1,2],-S[1,3],-S[2,3]])
  print(' apex-apex R (two balls glued on this face) =', sp.nsimplify(2/(3*alpha)) if len(set([-S[0,j] for j in (1,2,3)]))==1 else 'asym')
