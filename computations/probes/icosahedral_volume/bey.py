import sympy as sp, itertools
# two tets (a,b,c,p) and (a,b,c,q) sharing face abc; 1->8 red refinement: midpoints of all edges,
# fine edges = edges of the 8 child tets (Bey: corner tets + octahedron split along one diagonal)
def red(t):
  a,b,c,d=t; m=lambda x,y: ('m',)+tuple(sorted((x,y)))
  ab,ac,ad,bc,bd,cd=m(a,b),m(a,c),m(a,d),m(b,c),m(b,d),m(c,d)
  ch=[(a,ab,ac,ad),(b,ab,bc,bd),(c,ac,bc,cd),(d,ad,bd,cd)]
  # octahedron ab,ac,ad,bc,bd,cd split along diagonal ab-cd
  ch+=[(ab,cd,ac,ad),(ab,cd,ad,bd),(ab,cd,bd,bc),(ab,cd,bc,ac)]
  return ch
E=set()
for t in [('a','b','c','p'),('a','b','c','q')]:
  for ch in red(t):
    for x,y in itertools.combinations(ch,2): E.add(frozenset((x,y)))
V=sorted({v for e in E for v in e},key=str); ix={v:i for i,v in enumerate(V)}
L=sp.zeros(len(V))
for e in E:
  x,y=tuple(e); i,j=ix[x],ix[y]; L[i,j]-=1;L[j,i]-=1;L[i,i]+=1;L[j,j]+=1
K=[ix[v] for v in 'abcpq']; I=[i for i in range(len(V)) if i not in K]
S=L.extract(K,K)-L.extract(K,I)*L.extract(I,I).inv()*L.extract(I,K)
print('coupling p-q after eliminating midpoints:', sp.nsimplify(S[3,4]))
LII=L.extract(I,I); LIq=L.extract(I,[ix['q']]); LpI=L.extract([ix['p']],I)
x=LII.inv()*LIq
print([V[i] for i in I])
print("LII !![" + ";\n ".join(", ".join(str(LII[i,j]) for j in range(9)) for i in range(9))+"]")
print("LIq", list(LIq), "LpI", list(LpI), "x", list(x), "check", -(LpI*x)[0], L[ix['p'],ix['q']])
