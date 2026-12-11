import sympy as sp, re
from fractions import Fraction as Fr
exec(open('cone.py').read().split("def kron_to")[0])
import numpy as np
def build(faces,nv,levels):
  c=nv; tets=[tuple(t)+(c,) for t in faces]; N=nv+1
  W={}
  def add(a,b,w=1):
    k=(min(a,b),max(a,b)); W[k]=W.get(k,0)+w
  for t in tets:
    for i in range(4):
      for j in range(i+1,4):
        k=(min(t[i],t[j]),max(t[i],t[j])); W[k]=1
  for _ in range(levels):
    new=[]
    for t in tets:
      g=N; N+=1
      for v in t: add(g,v)
      for i in range(4):
        new.append(tuple(t[:i])+(g,)+tuple(t[i+1:]))
    tets=new
  return N,W
def R_apex(faces,nv,levels):
  N,W=build(faces,nv,levels)
  f=faces[0]
  # two copies glued on f by identity
  def idx(copy,v):
    if v in f: return v
    return v if copy==0 else v+N
  M=2*N
  L=np.zeros((M,M))
  for copy in (0,1):
    for (a,b),w in W.items():
      i,j=idx(copy,a),idx(copy,b)
      L[i,j]-=w;L[j,i]-=w;L[i,i]+=w;L[j,j]+=w
  c1,c2=idx(0,nv),idx(1,nv)
  used=[i for i in range(M) if L[i,i]!=0 and i!=c2]
  b=np.zeros(len(used)); b[used.index(c1)]=1
  x=np.linalg.solve(L[np.ix_(used,used)],b)
  return x[used.index(c1)], N
for lv in range(4):
  print(lv, R_apex(lst('icoFaces'),12,lv))
