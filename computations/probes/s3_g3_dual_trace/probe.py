"""Preregistered: y_lam(h-z) == y_lam'(z) for the Ocneanu weight, exact Fractions; and for
z_D=q^3/(q^2+1) the dual weight of (A,A,A) is 0 for A>=3 and nonzero for A<=2 (q=2,3,5/3)."""
from fractions import Fraction as F
def cells(l): return [(i,j) for i,r in enumerate(l) for j in range(r)]
def tr(l): return [sum(1 for r in l if r>j) for j in range(l[0])] if l else []
def hook(l,c):
    i,j=c; arm=l[i]-j; leg=sum(1 for r in l[i+1:] if r>j); return arm+leg
def w(q,z,l):
    n=F(1);d=F(1)
    for (i,j) in cells(l):
        n*=q**(2*i)*(q*q-1-q*z)+q**(2*j+1)*z; d*=q**(2*hook(l,(i,j)))-1
    return n/d
def parts(n,m=None):
    m=m or n
    if n==0: yield []; return
    for k in range(min(n,m),0,-1):
        for r in parts(n-k,k): yield [k]+r
for q in (F(2),F(3),F(5,3)):
    h=q-1/q; zs=[F(1,3),F(7,5),q**3/(q*q+1)]
    for n in range(1,9):
        for l in parts(n):
            for z in zs: assert w(q,h-z,l)==w(q,z,tr(l)),(q,l,z)
    zD=q**3/(q*q+1)
    for A in range(1,6):
        v=w(q,h-zD,[A,A,A]); print("q",q,"A",A,"dual weight (A,A,A) at z_D:", "0" if v==0 else "nonzero")
print("identity verified for all partitions of n<=8")
