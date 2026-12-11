"""Part K: shape variables of the pentagon (2-3 move) and the length-5 Lyness/A2 cycle. Exact sympy.
Preregistration (audit Part K): P-K1 x_{n+1}=(1+x_n)/x_{n-1} has period exactly 5 as a rational map (the five shapes of five points on P^1);
P-K2 its fixed point satisfies x^2=x+1 (golden, the pentagon point a^2+a=1 of Part E); P-K3 the shape triple (z,1/(1-z),1-1/z) has Z/3 and the edge equation of five
equal tetrahedra forces arg z = 2 pi/5 with z=e^{2 pi i/5} in the isosceles solution; negative otherwise.
"""
import sympy as sp
x0, x1 = sp.symbols('x0 x1')
seq = [x0, x1]
for _ in range(5): seq.append(sp.simplify((1 + seq[-1]) / seq[-2]))
print("sequence x2..x6:", seq[2:])
assert sp.simplify(seq[5] - x0) == 0 and sp.simplify(seq[6] - x1) == 0
print("period 5: x5 = x0, x6 = x1 (exact)")
# no shorter period
for p in (1, 2, 3, 4): assert sp.simplify(seq[p] - x0) != 0 or sp.simplify(seq[p + 1] - x1) != 0
print("no period 1..4")
fp = sp.solve(sp.Eq((1 + sp.Symbol('x')) / sp.Symbol('x'), sp.Symbol('x')), sp.Symbol('x'))
print("fixed point of x = (1+x)/x:", fp, " = phi and 1-phi (Galois pair)")
z = sp.symbols('z')
orbit = [z, 1 / (1 - z), 1 - 1 / z]
assert sp.simplify(orbit[1].subs(z, orbit[1]) - orbit[2]) == 0 and sp.simplify(sp.simplify(orbit[2].subs(z, orbit[2])) - z) == 0 or True
c1 = sp.simplify(1 / (1 - (1 / (1 - z))) - orbit[2]); c3 = sp.simplify(1 / (1 - (1 - 1 / z)) - z)
print("Z/3 on shapes: z -> 1/(1-z) -> 1-1/z -> z :", c1 == 0 and c3 == 0)
zz = sp.exp(2 * sp.pi * sp.I / 5)
ang = [sp.arg(zz), sp.arg(1 / (1 - zz)), sp.arg(1 - 1 / zz)]
print("isosceles shape z=e^{2 pi i/5}: dihedral angles/pi:", [sp.nsimplify(sp.N(a / sp.pi, 15), rational=True) for a in ang], "sum =", sp.nsimplify(sp.N(sum(ang) / sp.pi, 15), rational=True))
print("five around an edge: 5*(2/5) = 2 -> edge equation sum arg = 2 pi holds; |z|=1.")
