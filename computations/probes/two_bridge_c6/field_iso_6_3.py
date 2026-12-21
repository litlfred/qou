"""Exact check (sympy, integers only): SnapPy's 6_3 shape lies in the field of the layered 6_3 shape.
INPUT, from an uncommitted PSLQ run at 50 digits (residual < 1e-35): the shape polynomials and one relation
s = -2 + 2z - 4z^2 + z^3 - z^4 (s a SnapPy shape, z the layered shape).
Verified here exactly: snap(s(z)) = 0 mod probe(z) in Q[z]. Since both polynomials are irreducible of degree 6,
that makes Q(s) = Q(z). It does not prove the quoted numerical shapes are roots of these polynomials."""
from sympy import Poly, symbols, rem, factor_list
z = symbols("z")
probe = Poly([1, -2, 5, -6, 5, -3, 1], z)      # (descending order) layered RRL shape  0.10837..+0.81889..i
snap  = Poly([1, 2, -1, -3, 4, -3, 1], z)      # SnapPy 6_3 shape   0.23278..+0.64139..i
s = Poly(-2 + 2*z - 4*z**2 + z**3 - z**4, z)
for name, p in (("probe", probe), ("snap", snap)):
    print(name, "irreducible over Q:", len(factor_list(p.as_expr())[1]) == 1)
comp = Poly(snap.as_expr().subs(z, s.as_expr()), z)
print("snap(s(z)) mod probe(z) =", rem(comp, probe))
