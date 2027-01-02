# PREREGISTERED (written before evaluation). Exact sympy, no floats, no measured values.
# Owner datum (2026-12-29 card, option A): identify the custodial diagonal SU(2) of the bidoublet V(x)V*
# with spatial rotations. Only the rotation content is tested; no Lorentz metric role is claimed.
# Claims (exact, characters of SU(2), z = e^{i theta}):
#   R1 V(x)V* = V0 + V1 under the diagonal SU(2) (spin 1/2 (x) spin 1/2).
#   R2 Sym^2(V1) = V2 + V0, so the traceless symmetric square of the rank-3 residual is the 5 = V2.
#   R3 Sym^2(V0+V1) = 2 V0 + V1 + V2 (dimension 10).
#   R4 Rotation content of the Lorentz traceless symmetric tensor (1,1) of so(3,1) is V0+V1+V2 (dim 9),
#      so V2 occurs there once; and of the Weyl pair (2,0)+(0,2) is 2 V2 (dim 10).
# Scope: (a). A positive R2/R4 shows rotation-content compatibility only, not a Lorentz metric role.
# Selection hazard: 4 claims, no continuous parameter, search space has no coupling value.
from sympy import symbols, simplify, expand, Rational
z = symbols('z')
def chi(j2):  # character of spin j2/2
    return sum(z**(j2-2*k) for k in range(j2+1))
def sym2(c): return expand((c**2 + c.subs(z, z**2))/2)
def mult(c, top):  # multiplicities of spins 0..top by peeling the highest weight
    c = expand(c); m = {}
    for J in range(top, -1, -1):
        a = c.coeff(z, 2*J) if J>0 else c.coeff(z, 0)
        a = expand(a) if J>0 else expand(a)
        # coefficient of z^{2J} equals total mult of spins >= J (integer spins only)
        tot = a
        known = sum(m.get(K,0) for K in range(J+1, top+1))
        m[J] = tot - known
    return m
V0, V1 = chi(0), chi(2)
bid = expand(chi(1)*chi(1))
R1 = simplify(bid - (V0+V1)) == 0
s1 = sym2(V1); m1 = mult(s1, 2)
R2 = (m1 == {2:1,1:0,0:1})
m3 = mult(sym2(V0+V1), 2)
R3 = (m3 == {2:1,1:1,0:2}) and sym2(V0+V1).subs(z,1) == 10
lor = V0+V1+chi(4)
R4 = (mult(lor,2) == {2:1,1:1,0:1}) and lor.subs(z,1)==9 and (mult(2*chi(4),2)=={2:2,1:0,0:0}) and (2*chi(4)).subs(z,1)==10
print("R1",R1,"R2",R2,m1,"R3",R3,m3,"R4",R4)
assert R1 and R2 and R3 and R4
