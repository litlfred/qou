# H2b: 3-dim Hecke module (unreduced Burau, t = q^2) — exact algebra generated vs M_3 / sl_3.
from sympy import Matrix, symbols, simplify, eye, zeros, Rational, factor
t=symbols('t')
s1=Matrix([[1-t,t,0],[1,0,0],[0,0,1]]); s2=Matrix([[1,0,0],[0,1-t,t],[0,1,0]])
I=eye(3)
hecke_rel=lambda s:(s-I)*(s+t*I)
print("Hecke quadratic (s-1)(s+t)=0:", hecke_rel(s1).applyfunc(simplify)==zeros(3,3), hecke_rel(s2).applyfunc(simplify)==zeros(3,3))
print("braid s1s2s1=s2s1s2:", (s1*s2*s1-s2*s1*s2).applyfunc(simplify)==zeros(3,3))
# associative algebra dimension generated at generic t (sample rational t, several values)
def algdim(tv):
    a=s1.subs(t,tv); b=s2.subs(t,tv)
    basis=[I]; 
    def r(ms): return Matrix([list(m) for m in ms]).rank()
    ch=True
    while ch:
        ch=False
        for x in list(basis):
            for g in (a,b):
                y=x*g
                if r(basis+[y])>r(basis): basis.append(y); ch=True
    return r(basis)
print("assoc algebra dim at t=3,5,7/2:", [algdim(v) for v in (3,5,Rational(7,2))], "(M_3=9; triv(+)2dim irrep => 5)")
