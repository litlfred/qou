import re, z3, sys
src=open('folio/quantum-observable-universe/lean/QOU/BringsSurface/BringLiftedTriangulation.lean').read()
def lst(name):
  m=re.search(r'def '+name+r'[^=]*:=\s*(\[\[.*?\]\])',src,re.S); return eval(m.group(1))
def solve(F, nvals=None):
  E={}
  for t in F:
    for k in range(3):
      a,b=t[k],t[(k+1)%3]; E.setdefault((min(a,b),max(a,b)), z3.Int(f"g{min(a,b)}_{max(a,b)}"))
  s=z3.Solver()
  g=lambda a,b: E[(min(a,b),max(a,b))]
  for x in E.values():
    s.add(x>=1)
    if nvals: s.add(x<=nvals)
  for t in F:
    a,b,c=g(t[0],t[1]),g(t[1],t[2]),g(t[2],t[0])
    s.add(z3.Or(z3.And(a<b,b<c),z3.And(b<c,c<a),z3.And(c<a,a<b)))
  r=s.check()
  if r==z3.sat:
    m=s.model(); return r,{k:m[v].as_long() for k,v in E.items()}
  return r,None
for name in ['icoFaces','triangles']:
  F=lst(name)
  for nv in [3,4,5,6,8,None]:
    r,w=solve(F,nv); print(name,'max value',nv,r)
    if r==z3.sat:
      print(sorted(w.items())); break
  # mirror check: reversed orientation
import json
out={}
for name,nv in [('icoFaces',5),('triangles',4)]:
  r,w=solve(lst(name),nv); out[name]=sorted(w.items())
json.dump({k:[[a,b,c] for (a,b),c in v] for k,v in out.items()},open('scalene.json','w'))
