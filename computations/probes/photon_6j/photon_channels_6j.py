"""Check the 2->2 photon recoupling matrix on channels {0,2,4} against exact quantum Racah 6j at real q (QOU/BraidsAndKnots/PhotonSixJ.lean, bean qou-g2ph)."""
import sympy as sp
from functools import lru_cache
q=sp.Rational(3,2)  # real q>1 test point; also q=1 limit via small offset
def qn(n,q): return (q**n-q**-n)/(q-q**-1)
def qf(n,q):
    r=1
    for k in range(1,n+1): r*=qn(k,q)
    return r
def tri(a,b,c,q): return sp.sqrt(qf(a+b-c,q)*qf(a-b+c,q)*qf(-a+b+c,q)/qf(a+b+c+1,q))
def sixj(j1,j2,j3,j4,j5,j6,q):  # integer spins
    pre=tri(j1,j2,j3,q)*tri(j1,j5,j6,q)*tri(j4,j2,j6,q)*tri(j4,j5,j3,q)
    s=0
    for z in range(0,20):
        den=[z-j1-j2-j3,z-j1-j5-j6,z-j4-j2-j6,z-j4-j5-j3,j1+j2+j4+j5-z,j2+j3+j5+j6-z,j3+j1+j6+j4-z]
        if min(den)<0: continue
        t=(-1)**z*qf(z+1,q)
        for x in den: t/=qf(x,q)
        s+=t
    return pre*s
for qq in [sp.Rational(3,2), sp.Rational(5,4)]:
    d=qq+1/qq
    U=sp.Matrix(3,3,lambda i,k: (-1)**(i+k)*sp.sqrt(qn(2*i+1,qq)*qn(2*k+1,qq))*sixj(1,1,i,1,1,k,qq))
    claim22=(d**2-3)/(d**2-2)
    print("q",qq,"U22",sp.nsimplify(sp.N(U[1,1],30)),"claim",claim22, "U00",sp.N(U[0,0]),"1/D2",sp.N(1/(d**2-1)), "orth",sp.N((U*U.T-sp.eye(3)).norm()))
    print("U44",sp.N(U[2,2]),"claim",sp.N(1/((d**2-1)*(d**2-2))))
