# PREREGISTERED (before evaluation). Exact sympy, no floats, no measured values.
# E3 order-1 + order-2 twist-jet test on V3 (x) V4 (dims; sl2), channels n_c in {2,4,6}.
# Casimir C(n)=(n^2-1)/2; omega_c = C(n_c)-C(3)-C(4)  (order-1 jet Omega on channel c).
# Quantities (fixed): T1=sum_c [n_c] omega_c (order 1), T2=sum_c [n_c] omega_c^2 (order 2 cross/square),
#   P=[3][4]=sum_c [n_c], 1.  Test: integer combination a*T1+b*T2+c*P+d (a,b,c,d in -2..2) == 2[3][4]-1 in q.
# Success: exact function equality with the combination fixed by the grid; any hit is reported as grid-search
# (a fit risk), not a derivation. Else scope-(a) negative.
from sympy import symbols, cancel, Rational
import itertools
q=symbols('q',positive=True)
qn=lambda n:(q**n-q**-n)/(q-q**-1)
C=lambda n:Rational(n*n-1,2)
om={n:C(n)-C(3)-C(4) for n in (2,4,6)}
T1=sum(qn(n)*om[n] for n in om); T2=sum(qn(n)*om[n]**2 for n in om); P=qn(3)*qn(4)
T=2*P-1
print("omega:",om,"T1(q=1)",cancel(T1).subs(q,1),"T2(q=1)",cancel(T2).subs(q,1))
hits=[(a,b,c,d) for a,b,c,d in itertools.product(range(-2,3),repeat=4) if cancel(a*T1+b*T2+c*P+d-T)==0]
print("exact hits:",hits)
