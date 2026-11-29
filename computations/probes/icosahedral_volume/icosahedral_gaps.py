"""Exact gap structure of icosahedral subdivisions (2026-11-29, epic qou-tpzf).

Everything is exact (sympy algebraic numbers); floats are printed only for reading.
Run: python3 -I icosahedral_gaps.py
"""
import sympy as sp

s5 = sp.sqrt(5)
# Dihedral angles (cosines are exact).
cos_tet = sp.Rational(1, 3)              # regular tetrahedron
cos_ico = -s5 / 3                        # regular icosahedron
th_tet, th_ico = sp.acos(cos_tet), sp.acos(cos_ico)
gap_edge = 2 * sp.pi - 5 * th_tet        # five regular tetrahedra round an edge
print("tetrahedron dihedral  =", sp.N(th_tet * 180 / sp.pi, 12), "deg")
print("icosahedron dihedral  =", sp.N(th_ico * 180 / sp.pi, 12), "deg")
print("5-tetrahedra edge gap =", sp.N(gap_edge * 180 / sp.pi, 12), "deg  (> 0: Euclidean frustration)")
print("3 icosahedra per edge overshoot by", sp.N((3 * th_ico - 2 * sp.pi) * 180 / sp.pi, 12), "deg")

# Icosahedron from 20 tetrahedra meeting at its centre: radial edge R vs boundary edge a.
R_over_a = sp.sqrt(10 + 2 * s5) / 4
print("circumradius / edge   =", sp.nsimplify(R_over_a), "=", sp.N(R_over_a, 12),
      "-> radial edges are", sp.N((1 - R_over_a) * 100, 6), "% short of regular")

# Mackay icosahedral shells: cumulative magic numbers and shell sizes.
n = sp.symbols("n", integer=True, nonnegative=True)
mackay = (10 * n**3 + 15 * n**2 + 11 * n + 3) / 3
print("Mackay magic numbers  =", [int(mackay.subs(n, k)) for k in range(6)])
print("shell k adds          =", sp.factor(sp.expand(mackay - mackay.subs(n, n - 1))), "atoms")

# Curvature closes the gap: two regular honeycombs with icosahedral symmetry.
def stab_orders(group_order, f):
    return {k: sp.Rational(group_order, v) for k, v in f.items()}
f600 = {"vertices": 120, "edges": 720, "triangles": 1200, "tetrahedra": 600}
assert f600["vertices"] - f600["edges"] + f600["triangles"] - f600["tetrahedra"] == 0
print("600-cell {3,3,5} in S^3: f =", f600, " |[3,3,5]| = 14400")
print("  stabilizer orders     =", stab_orders(14400, f600),
      " (vertex: [3,5] = full icosahedral; edge: 2 x D5; face: D3 x 2; cell: [3,3] = S4)")
print("{3,5,3} in H^3: icosahedral cells, 3 per edge; stabilizers from the Coxeter diagram:")
print("  vertex [5,3] = 120, edge [ ]x[3] = 12, face [3]x[ ] = 12, cell [3,5] = 120")
