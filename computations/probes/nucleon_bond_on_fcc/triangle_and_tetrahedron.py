"""Exact checks for one triangle and one tetrahedron of contacts with e = q - sigma. Rational arithmetic only. Not preregistered.
R(u) = 1 + u e. A triangle is order-independent when R1 R2 R1 = R2 R1 R2 (strands side by side, any q)."""
from fractions import Fraction as F
import itertools
def mul(A,B): return [[sum(a*b for a,b in zip(r,c) if a and b) for c in zip(*B)] for r in A]
def lin(*t): n=len(t[0][1]); return [[sum(c*M[i][j] for c,M in t) for j in range(n)] for i in range(n)]
def I(n): return [[F(i==j) for j in range(n)] for i in range(n)]
def kron(A,B): return [[a*b for a in r for b in s] for r in A for s in B]
def e2(q): return [[0,0,0,0],[0,q,F(-1),0],[0,F(-1),1/q,0],[0,0,0,0]]
print("A. three strands, any q: R1R2R1 - R2R1R2 = u(1 + [2]u + u^2)(e1 - e2)")
for q in (F(1),F(2),F(3,2),F(7,5)):
    e1=kron(e2(q),I(2)); e3=kron(I(2),e2(q)); d=q+1/q; assert mul(e1,e1)==lin((d,e1)); assert mul(mul(e1,e3),e1)==e1
    ok=True
    for u in (F(1),F(-1),F(1,3),-q,-1/q,F(5,2)):
        a,b=lin((1,I(8)),(u,e1)),lin((1,I(8)),(u,e3)); L=lin((1,mul(mul(a,b),a)),(-1,mul(mul(b,a),b))); ok&=L==lin((u*(1+d*u+u*u),e1),(-u*(1+d*u+u*u),e3))
    s=lin((q,I(8)),(-1,e1)); print(f" q={q}: identity holds {ok}; roots -q and -1/q; 1 - e/q = sigma/q: {lin((1,I(8)),(-1/q,e1))==lin((1/q,s))}")
print("B. q = 1, contacts between any two of n sites; swap P = 1 - e")
def swap(n,i,j):
    N=2**n; M=[[F(0)]*N for _ in range(N)]
    for x in range(N):
        a,b=(x>>i)&1,(x>>j)&1; y=x^((a^b)<<i)^((a^b)<<j); M[y][x]=F(1)
    return M
P={(i,j):swap(4,i,j) for i,j in itertools.combinations(range(4),2)}; one=I(16); g=lambda i,j:P[min(i,j),max(i,j)]
def face(i,j,k): return mul(mul(g(i,j),g(j,k)),g(k,i))
for f in ((0,1,2),(0,1,3),(0,2,3),(1,2,3)): print(" round triangle",f,"the swaps leave the swap of",[p for p in P if face(*f)==P[p]])
w=mul(mul(g(0,1),face(1,2,3)),g(0,1)); print(" faces 012*023 = 123(from 0)*013:",mul(face(0,1,2),face(0,2,3))==mul(w,face(0,1,3)))
def R(i,j,u): return lin((1+u,one),(-u,g(i,j)))
inv=lambda i,j,u:R(i,j,-u/(1+2*u))
for u in (F(1,2),F(2),F(-3)):
    fc=lambda i,j,k:mul(mul(R(i,j,u),R(j,k,u)),inv(i,k,u)); w=mul(mul(R(0,1,u),fc(1,2,3)),inv(0,1,u))
    print(f" same identity with R(u), u={u}: {mul(fc(0,1,2),fc(0,2,3))==mul(w,fc(0,1,3))}; triangle trivial: {fc(0,1,2)==one}")
E=lambda i,j:lin((1,one),(-1,g(i,j))); S=lin(*[(1,E(*p)) for p in P]); tri=[lin(*[(1,E(*p)) for p in itertools.combinations(t,2)]) for t in itertools.combinations(range(4),3)]
def minpoly(M,rs):
    X=one
    for r in rs: X=mul(X,lin((1,M),(-r,one)))
    return all(x==0 for r in X for x in r)
print("C. sum over contacts: tetrahedron values in {0,4,6}:",minpoly(S,(0,4,6))," triangle values in {0,3}:",all(minpoly(t,(0,3)) for t in tri)," sum over tetrahedron = half the sum over its four triangles:",lin((1,S))==lin(*[(F(1,2),t) for t in tri]))
