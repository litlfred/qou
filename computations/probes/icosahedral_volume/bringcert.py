import sympy as sp
exec(open('cone.py').read().split("def kron_to")[0])
T=lst('triangles'); print('one vertex >=12 in every triangle:', all(sum(v>=12 for v in t)==1 for t in T))
E=set()
for t in T:
  for k in range(3):
    a,b=t[k],t[(k+1)%3]; E.add((min(a,b),max(a,b)))
N=25; A=24
L=sp.zeros(N)
for a,b in list(E)+[(v,A) for v in range(24)]:
  L[a,b]-=1;L[b,a]-=1;L[a,a]+=1;L[b,b]+=1
D=set(T[0]); free=[v for v in range(N) if v not in D]
b=sp.Matrix([1 if v==A else 0 for v in free])
x=L.extract(free,free).LUsolve(b)
phi=[0]*N
for v,val in zip(free,x): phi[v]=sp.nsimplify(val)
print('phiA',phi[A], 2*phi[A])
print('[' + ', '.join(f'{p}' for p in phi) + ']')
Dn=138345439436
ints=[int(p*Dn) for p in phi]; assert all(sp.Rational(i,Dn)==p for i,p in zip(ints,phi))
open('phi_int.txt','w').write('[' + ', '.join(map(str,ints)) + ']')
