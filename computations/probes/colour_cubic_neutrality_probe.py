"""Test (thread 2026-12-06): do the three roots of the corpus colour cubic
X^3+(z+1)X^2+(z^2+z+1)X+(z^3+z^2+z+1) satisfy the tanh-chart RGB neutrality
o_R+o_G+o_B+o_R o_G o_B = 0, or multiplicative neutrality prod = 1, as functions of z?
Prediction (stated before running): generically NO (isolated z only). Exact sympy, no floats."""
import sympy as sp
z, X = sp.symbols('z X')
P = X**3 + (z+1)*X**2 + (z**2+z+1)*X + (z**3+z**2+z+1)
e1 = -(z+1); e3 = -(z**3+z**2+z+1)
print("factor_list over Q[z,X]:", sp.factor_list(P))
print("tanh-neutral sum+prod:", sp.factor(e1+e3))
print("product = -1 at z in:", sp.solve(sp.Eq(e3, -1), z))
D = sp.factor(sp.discriminant(P, X))
print("discriminant:", D, "| is a perfect square in Q[z]:", sp.sqrt(D).is_polynomial(z) is True)
