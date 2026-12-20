# Preregistered precondition for the d<->s vertex route (no mass, no measured value):
# V = s0 s1^{-1} (photon vertex, N1) acting on the 3-dim Hecke (Burau) module, rungs s0^{2g}, g=1,2,3 (N26/N5).
# P1: [V, s0^{2g}] != 0 for g=1,2,3.  P2: V^3 not scalar on the 2-dim irrep (order-three image per N5 is S3 image only).
from sympy import Matrix, symbols, simplify, eye, zeros, Rational
t=symbols('t')
s0=Matrix([[1-t,t,0],[1,0,0],[0,0,1]]); s1=Matrix([[1,0,0],[0,1-t,t],[0,1,0]])
V=(s0*s1.inv()).applyfunc(simplify)
for g in (1,2,3):
    R=(s0**(2*g)).applyfunc(simplify)
    c=(V*R-R*V).applyfunc(simplify)
    print("g=%d commutator zero:"%g, c==zeros(3,3))
V3=(V**3).applyfunc(simplify); print("V^3 == scalar*I:", simplify(V3-V3[0,0]*eye(3))==zeros(3,3))
