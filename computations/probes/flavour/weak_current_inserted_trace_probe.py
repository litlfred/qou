"""Exact probe: weak-current-inserted flavour trace on the nucleon weight spaces (front G, Dec 5 2026).

Builds Delta(E), Delta(F) on (C^2)^{x3}, checks they commute with the braid generators, restricts
the loops EF (on W_p) and FE (on W_n) and compares the current-inserted functional with C1.
Lean: QOU/Nuclear/WeakCurrentInsertedTrace.lean. No measured value is used.
"""
import sympy as sp
from sympy import kronecker_product as kp
q=sp.symbols('q',positive=True); qi=1/q
I2=sp.eye(2); K=sp.diag(q,qi); E=sp.Matrix([[0,1],[0,0]]); F=sp.Matrix([[0,0],[1,0]]); Ki=sp.diag(qi,q)
# R-check: standard Rcheck on C2xC2, basis 00,01,10,11 (0=u weight +)
h=q-qi
R=sp.Matrix([[q,0,0,0],[0,0,1,0],[0,1,h,0],[0,0,0,q]])
s1=kp(R,I2); s2=kp(I2,R)
def k3(*a): return kp(kp(a[0],a[1]),a[2])
E3=k3(E,K,K)+k3(I2,E,K)+k3(I2,I2,E)   # Delta(E)=E⊗K+1⊗E
F3=k3(F,I2,I2)+k3(Ki,F,I2)+k3(Ki,Ki,F) # Delta(F)=F⊗1+K^-1⊗F
K3=k3(K,K,K)
# check commutation
for s in (s1,s2):
  assert sp.simplify(s*E3-E3*s)==sp.zeros(8) and sp.simplify(s*F3-F3*s)==sp.zeros(8)
V=s1*s2.inv(); V3=V**3
wt=lambda i: 3-2*bin(i).count('1')   # 2*T3 in units of 1/2: count of 1=d
Wp=[i for i in range(8) if wt(i)==1]; Wn=[i for i in range(8) if wt(i)==-1]
def tr(M,W): return sp.simplify(sum(M[i,i] for i in W))
d=(q+qi)**3
epsP=tr(K3*V3,Wp)/d; epsN=tr(K3*V3,Wn)/d
eps=sp.factor(sp.simplify(epsN-epsP)); print('C1 eps',eps)
P=q**12-3*q**10+3*q**8-5*q**6+3*q**4-3*q**2+1
print('matches fV3',sp.simplify(eps-(q**2-1)*P/(q**4*(q**2+1)**3)))
EF=E3*F3; FE=F3*E3
JP=tr(K3*EF*V3,Wp)/d; JN=tr(K3*FE*V3,Wn)/d
epsJ=sp.factor(sp.simplify(JN-JP)); print('current eps',epsJ)
q3=q**2+1+qi**2
print('epsJ - eps - (qi-q)[3]/[2]^3 =',sp.simplify(epsJ-eps-(qi-q)*q3/d))
print('ratio at q->1', sp.limit(epsJ/eps,q,1))
# other orderings
JP2=tr(K3*FE*V3,Wp)/d; JN2=tr(K3*EF*V3,Wn)/d
print('FE on Wp / EF on Wn diff', sp.factor(sp.simplify(JN2-JP2)), sp.limit((JN2-JP2)/eps,q,1))
# EF eigen on Wp blocks
print('EF on Wp eigen', sp.Matrix([[EF[i,j] for j in Wp] for i in Wp]).eigenvals())
print('FE on Wn eigen', sp.Matrix([[FE[i,j] for j in Wn] for i in Wn]).eigenvals())
print('FE on Wp eigen', sp.Matrix([[FE[i,j] for j in Wp] for i in Wp]).eigenvals())
def res(M,W): return sp.Matrix([[sp.simplify(M[i,j]) for j in W] for i in W])
VA=sp.Matrix([[q,0,0],[0,0,1],[0,1,q-qi]])*sp.Matrix([[-(q-qi),1,0],[1,0,0],[0,0,qi]])
VB=sp.Matrix([[0,1,0],[1,q-qi,0],[0,0,q]])*sp.Matrix([[qi,0,0],[0,-(q-qi),1],[0,1,0]])
import itertools
for W,nm,VX in ((Wp,'p',VA),(Wn,'n',VB)):
  for perm in itertools.permutations(W):
    if sp.simplify(res(V,list(perm))-VX)==sp.zeros(3): print(nm,'basis order',perm); 
print('EF|Wp',res(EF,[4,2,1]),res(EF,[1,2,4]))
print('FE|Wn',res(FE,[3,5,6]),res(FE,[6,5,3]))
