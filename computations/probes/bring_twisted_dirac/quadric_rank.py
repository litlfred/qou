"""Exact check: the canonical model of Bring's curve (sum x = sum x^2 = sum x^3 = 0 in P^4) lies on
the quadric sum x^2 = 0 inside the hyperplane sum x = 0. Its Gram matrix on a basis of that
hyperplane has rank 4 (det 5), so the quadric is smooth. A canonical genus-4 curve has a vanishing
even theta-null iff its unique quadric is a cone (Hartshorne IV Ex. 5.2; ACGH). Hence no even spin
structure on Bring carries harmonic spinors. Exact integers; no measured input."""
import sympy as sp
B = sp.Matrix([[1,-1,0,0,0],[0,1,-1,0,0],[0,0,1,-1,0],[0,0,0,1,-1]]).T
G = B.T*B
assert G.rank() == 4 and G.det() == 5
print("rank", G.rank(), "det", G.det())
