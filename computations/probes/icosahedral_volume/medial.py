import sympy as sp, itertools, re
src=open('folio/quantum-observable-universe/lean/QOU/BringsSurface/BringLiftedTriangulation.lean').read()
def lst(name):
  m=re.search(r'def '+name+r'[^=]*:=\s*(\[\[.*?\]\])',src,re.S); return eval(m.group(1))
def glue(FL,FR,patch,offset):
  # FR is a copy with vertices +offset except patch vertices identified; remove patch faces from both; reverse orientation of R (mirror)
  PV={v for t in patch for v in t}
  mp=lambda v: v if v in PV else v+offset
  P=set(tuple(t) for t in patch)
  L=[t for t in FL if tuple(t) not in P]
  R=[[mp(t[0]),mp(t[2]),mp(t[1])] for t in FR if tuple(t) not in P]
  return L+R
def edges_of(F):
  E={}
  for t in F:
    for k in range(3):
      a,b=t[k],t[(k+1)%3]; E.setdefault(frozenset((a,b)),[]).append(t)
  return E
def components(F):
  # strands: state (face index, edge (u,v) entered at corner u side). walk
  E=edges_of(F)
  faces=[tuple(t) for t in F]
  # arc in face f at corner x joins the two edges of f at x. state = (f, x, e) meaning on arc at corner x of face f, heading to edge e (e contains x)
  seen=set(); comps=0
  def other_face(e,f):
    fs=[tuple(t) for t in E[e]]; assert len(fs)==2, (e,fs); return fs[0] if fs[1]==f else fs[1]
  for f in faces:
    for x in f:
      for y in f:
        if y==x: continue
        st=(f,x,frozenset((x,y)))
        if st in seen: continue
        comps+=1; cur=st
        while cur not in seen:
          seen.add(cur)
          f0,x0,e=cur; (u,)= e-{x0}
          f1=other_face(e,f0)
          # cross edge: continue at corner u in f1, heading to the other edge of f1 at u
          w=[z for z in f1 if z not in e][0]
          cur=(f1,u,frozenset((u,w)))
  return comps
def tau(F):
  V=sorted({v for t in F for v in t}); ix={v:i for i,v in enumerate(V)}
  E=edges_of(F); n=len(V); L=sp.zeros(n)
  # multiedges: count faces pairs? edges_of merges parallel edges; detect multi via face count
  for e,fs in E.items():
    a,b=tuple(e); mult=len(fs)//2
    i,j=ix[a],ix[b]; L[i,j]-=mult;L[j,i]-=mult;L[i,i]+=mult;L[j,j]+=mult
  return L[1:,1:].det(), sum(len(fs)//2 for fs in E.values()), max(len(fs) for fs in E.values())
def star(F,v): return [t for t in F if v in t]
K4=[[0,1,2],[0,3,1],[0,2,3],[1,3,2]]
ico=lst('icoFaces')
def strip(F,m):
  P=[F[0]]
  while len(P)<m:
    for t in F:
      if t not in P and any(len(set(t)&set(p))==2 for p in P): P.append(t); break
  return P
cases=[('K4 single',K4,None),('ico single',ico,None)]
for name,F,patch in [('K4 m=1',K4,[K4[0]]),('ico m=1',ico,strip(ico,1)),('ico m=2',ico,strip(ico,2)),('ico m=3',ico,strip(ico,3)),('ico m=5 star',ico,star(ico,0))]:
  cases.append((name,glue(F,F,patch,100),None))
for name,F,_ in cases:
  try:
    c=components(F)
  except AssertionError as ex: c='nonmanifold'
  t,ne,mx=tau(F)
  print(f'{name}: faces={len(F)} edges={ne} maxfaces/edge={mx} link components={c} det(=spanning trees)={t}')
