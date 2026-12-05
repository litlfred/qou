"""g from the circumcentric dual (premise D). Preregistered in PREREGISTRATION_DEC_GAP.md."""
import sympy as sp
a=sp.symbols("a",positive=True)
A=sp.sqrt(3)/4*a**2
r_tet=sp.sqrt(6)/12*a          # circumradius = inradius of the regular tet to a face distance
R_tet=sp.sqrt(6)/4*a           # tet circumradius
r_oct=a/sp.sqrt(6)             # octahedron centre-to-face distance
g_to=r_tet+r_oct; g_tt=2*r_tet
print("g_to =",sp.simplify(g_to),"; equals tet circumradius:",sp.simplify(g_to-R_tet)==0)
print("g_tt =",sp.simplify(g_tt))
Cto=sp.simplify(A/g_to); Ctt=sp.simplify(A/g_tt)
print("A/g_to =",Cto,"  expected a/sqrt2:",sp.simplify(Cto-a/sp.sqrt(2))==0)
print("A/g_tt =",Ctt,"  expected 3a/(2 sqrt2):",sp.simplify(Ctt-3*a/(2*sp.sqrt(2)))==0)
print("ratio =",sp.simplify(Cto/Ctt))
