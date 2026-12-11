import sympy as sp
exec(open('cone.py').read().split("def kron_to")[0])
T=lst('triangles'); f=T[0]  # [12,2,1]
E=set()
for t in T:
  for k in range(3):
    a,b=t[k],t[(k+1)%3]; E.add((min(a,b),max(a,b)))
E|={(v,24) for v in range(24)}
# ball2 vertex x -> 25+x, except face: ball2's f[i] identified with ball1's f[perm[i]]
perm=(1,0,2)
ident={f[i]: f[perm[i]] for i in range(3)}
m2=lambda x: ident[x] if x in ident else 25+x
allE=[(a,b) for a,b in E]+[(m2(a),m2(b)) for a,b in E]
V=sorted({v for e in allE for v in e}); ix={v:i for i,v in enumerate(V)}; n=len(V)
L=sp.zeros(n)
for a,b in allE:
  i,j=ix[a],ix[b]; L[i,j]-=1;L[j,i]-=1;L[i,i]+=1;L[j,j]+=1
A,B=ix[24],ix[m2(24)]
free=[i for i in range(n) if i!=B]
x=L.extract(free,free).LUsolve(sp.Matrix([1 if i==A else 0 for i in free]))
phi={V[i]:sp.Integer(0) for i in range(n)}
for i,val in zip(free,x): phi[V[i]]=sp.nsimplify(val)
R=phi[24]; print('R mismatched =',R,float(R), ' matched =',sp.Rational(5518385468,34586359859))
D=sp.ilcm(*[sp.fraction(p)[1] for p in phi.values()])
print('D=',D)
ints={v:int(phi[v]*D) for v in V}
open('mismatch_cert.txt','w').write(repr((V,[ints[v] for v in V],int(D),allE)))
print(len(V), len(allE))
