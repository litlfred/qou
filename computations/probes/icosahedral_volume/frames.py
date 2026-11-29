import numpy as np, itertools, re
src=open('computations/probes/icosahedral_volume/bring_lifted_tiling.py').read()
exec(src.split("T0 = faces[0]")[0])  # V, faces, perm_from, n
lean=open('folio/quantum-observable-universe/lean/QOU/BringsSurface/BringLiftedTriangulation.lean').read()
ico=eval(re.search(r'def icoFaces[^=]*:=\s*(\[\[.*?\]\])',lean,re.S).group(1))
# check numbering matches
for t in ico: 
  for a,b in [(t[0],t[1]),(t[1],t[2])]: assert abs(np.linalg.norm(V[a]-V[b])-2)<1e-9
E=sorted({tuple(sorted((t[k],t[(k+1)%3]))) for t in ico for k in range(3)}); assert len(E)==30
mid={e:(V[e[0]]+V[e[1]])/2 for e in E}
anti=[int(np.argmin([np.linalg.norm(V[j]+V[i]) for j in range(12)])) for i in range(12)]
axes={}
for e in E:
  u=mid[e]/np.linalg.norm(mid[e]); key=None
  for k in axes:
    if abs(abs(np.dot(axes[k][0],u))-1)<1e-9: key=k
  if key is None: key=len(axes); axes[key]=(u,[])
  axes[key][1].append(e)
assert len(axes)==15
cls={}; frames=[]
for a in range(15):
  if a in cls: continue
  ortho=[b for b in range(15) if abs(np.dot(axes[a][0],axes[b][0]))<1e-9]
  fr=[a]+ortho; assert len(fr)==3
  for b in fr: cls[b]=len(frames)
  frames.append(fr)
assert len(frames)==5
edgeClass={e:cls[k] for k in axes for e in axes[k][1]}
# A5 generators: rotations from perm_from
g1=perm_from(faces[0], faces[0][1:]+faces[0][:1])  # order 3 about face
# order-5 rotation about vertex 0: map face containing 0 to next around 0
f=[t for t in faces if 0 in t]
def rot(t,v): 
  i=t.index(v); return t[i:]+t[:i]
g2=None
for t in f:
  p=perm_from(rot(f[0],0),rot(t,0))
  if p and p!=tuple(range(12)):
    # check order 5
    q=list(range(12)); k=0
    while True:
      q=[p[x] for x in q]; k+=1
      if q==list(range(12)): break
    if k==5: g2=p; break
print('anti',anti); print('g1',list(g1)); print('g2',list(g2))
print('table', [((a,b),edgeClass[(a,b)]) for (a,b) in E])
