"""Flow test: exact 1x1, 2x2, 1x1 blocks of H_3, symbolic q."""
import sympy as sp
q, a, b, c = sp.symbols('q a b c'); h = q - 1/q
def M(x, y, z): return (sp.Matrix([[x]]), y, sp.Matrix([[z]]))
s0 = M(q, sp.Matrix([[q, 1], [0, -1/q]]), -1/q); s1 = M(q, sp.Matrix([[-1/q, 0], [1, q]]), -1/q)
# lower entry sign is checked by the braid relation
mul = lambda X, Y: tuple((x*y).applyfunc(sp.cancel) for x, y in zip(X, Y))
inv = lambda X: tuple(x.inv().applyfunc(sp.cancel) for x in X)
def lin(*t): return tuple(sum((k*x[i] for k, x in t[1:]), t[0][0]*t[0][1][i]) for i in range(3))
eq = lambda X, Y: all((x-y).applyfunc(sp.cancel).is_zero_matrix for x, y in zip(X, Y))
assert eq(mul(mul(s0, s1), s0), mul(mul(s1, s0), s1)), "braid relation"
one = M(1, sp.eye(2), 1)
# weights of the trace from tr(1)=1, tr(s0)=z, tr(s0 s1)=z^2
z = q**3/(q**2+1); y = sp.symbols('y1:4')
raw = lambda X: sum(w*x.trace() for w, x in zip(y, X))
sol = sp.solve([raw(one)-1, raw(s0)-z, raw(mul(s0, s1))-z**2], y, dict=True)[0]
print("trace weights:", [sp.factor(sol[t]) for t in y])
tr = lambda X: sp.factor(sp.cancel(raw(X).subs(sol)))
ph = lin((1, one), (a, s0), (b, s1), (c, mul(s0, inv(s1))))
D3 = mul(mul(s0, s1), s0); F = mul(D3, D3)
print("F1", F[0], F[1], F[2], eq(mul(F, s0), mul(s0, F)))
P = mul(s0, s0); u = mul(s0, s1); cj = lambda g, X: mul(mul(g, X), inv(g))
print("F2", sp.cancel(tr(mul(cj(u, ph), cj(u, P))) - tr(mul(ph, P))) == 0)
hp = cj(D3, ph); sw = lin((1, one), (b, s0), (a, s1), (c, mul(s1, inv(s0))))
print("F3", eq(hp, sw), "(the vertex becomes s1 s0^-1)")
print("F4 change of reading, bare photon on three plain strands:", sp.factor(sp.cancel(tr(F) - 1)))
det = [sp.factor(x.det()) for x in ph]; print("photon on the three blocks, determinants:", det)
