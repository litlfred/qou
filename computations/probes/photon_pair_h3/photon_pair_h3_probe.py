"""Exact (sympy, symbolic q) check: is the bar-odd join of two PHOTON vertices v = s0 s1^-1 equal to -h^2?
Join: -(v - vbar)(w - wbar), vbar = s0^-1 s1 (bar swaps s -> s^-1). Exploratory, NOT preregistered (run before the rule was written down).
Reps of H3(q): trivial s=q, sign s=-1/q (1-dim, v = 1), and the 2-dim irrep below. Scope (a)."""
import sympy as sp
q = sp.symbols('q'); h = q - 1/q
s0 = sp.Matrix([[q, 1], [0, -1/q]]); s1 = sp.Matrix([[-1/q, 0], [1, q]])
assert sp.simplify(s0*s1*s0 - s1*s0*s1) == sp.zeros(2, 2)
inv = lambda M: sp.simplify(M.inv())
v, vb = s0*inv(s1), inv(s0)*s1
w, wb = s1*inv(s0), inv(s1)*s0
single = sp.simplify(-(s0 - inv(s0))**2)
same = sp.simplify(-(v - vb)**2)
cross = sp.simplify(-(v - vb)*(w - wb))
three = sp.simplify(q**2 + 1 + q**-2)
print("single generator  :", sp.factor(single[0, 0]), " = -h^2:", sp.simplify(single[0, 0] + h**2) == 0)
print("photon vertex pair:", sp.factor(same[0, 0]), " ratio to -h^2:", sp.simplify(same[0, 0]/(-h**2)), " = [3]_q:", sp.simplify(same[0, 0]/(-h**2) - three) == 0)
print("photon cross pair :", sp.factor(cross[0, 0]), " ratio to -h^2:", sp.simplify(cross[0, 0]/(-h**2)))
print("1-dim irreps: v = s0 s1^-1 = 1 = vbar, so the join is 0 there (not -h^2 and not [3]-multiple).")
