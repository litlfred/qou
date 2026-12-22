"""P1 of PREREGISTRATION.md: the free overlap operator in d = 4, exact arithmetic only.

Momenta are rational points of the circle, z = ((1 - t^2) + 2 i t) / (1 + t^2), so cos k and
sin k are rationals; t = oo gives the corner z = -1. Gamma matrices are explicit Euclidean 4x4
(entries in Z[i]). H = g5 X with X the Wilson-Dirac kernel; H^2 is checked to be a scalar,
eps = H / sqrt(H^2) is then exact (a rational matrix over a rational square root), and the
overlap D = 1 + g5 eps is tested for the Ginsparg-Wilson relation and for zeros.

No float is used anywhere: sympy Rational / I / sqrt only. No witness is written.
"""
from itertools import product
import sympy as sp

I = sp.I
s1 = sp.Matrix([[0, 1], [1, 0]])
s2 = sp.Matrix([[0, -I], [I, 0]])
s3 = sp.Matrix([[1, 0], [0, -1]])
Z2 = sp.zeros(2)
E2 = sp.eye(2)


def block(a, b, c, d):
    return sp.Matrix(sp.BlockMatrix([[a, b], [c, d]]))


G = [block(Z2, -I * s, I * s, Z2) for s in (s1, s2, s3)] + [block(Z2, E2, E2, Z2)]
G5 = G[0] * G[1] * G[2] * G[3]
E4 = sp.eye(4)

checks = []


def check(name, ok, detail=""):
    checks.append((name, bool(ok)))
    print(("PASS " if ok else "FAIL ") + name + (" : " + detail if detail else ""))


# Clifford, hermiticity, g5
cliff = all((G[a] * G[b] + G[b] * G[a]) == (2 * E4 if a == b else sp.zeros(4))
            for a in range(4) for b in range(4))
check("Euclidean Clifford g_a g_b + g_b g_a = 2 delta", cliff)
check("gammas hermitian", all(g.H == g for g in G))
check("g5^2 = 1, g5 hermitian, anticommutes with every g", G5 * G5 == E4 and G5.H == G5
      and all(G5 * g + g * G5 == sp.zeros(4) for g in G))

TS = [sp.Integer(0), sp.Rational(1, 3), sp.Rational(-1, 3), sp.Integer(1), sp.Integer(-1),
      sp.Integer(3), sp.oo]


def circle(t):
    if t is sp.oo:
        return sp.Integer(-1), sp.Integer(0)
    return (1 - t**2) / (1 + t**2), 2 * t / (1 + t**2)


def kernel(pt, r, m):
    cs = [circle(t) for t in pt]
    hop = sum((I * sn * g for (c, sn), g in zip(cs, G)), sp.zeros(4))
    B = r * sum(1 - c for c, _ in cs) - m
    return hop + B * E4, sum(sn**2 for _, sn in cs) + B**2


def overlap(pt, r, m):
    X, N2 = kernel(pt, r, m)
    H = G5 * X
    return H, N2, E4 + G5 * H / sp.sqrt(N2)


def is_zero_matrix(M):
    return all(sp.simplify(e) == 0 for e in M)


r = sp.Integer(1)
grid = list(product(TS, repeat=4))
print(f"grid: {len(TS)}^4 = {len(grid)} rational momenta (16 of them Brillouin corners)")

# H^2 scalar on every grid point
sq_ok = True
for pt in grid:
    X, N2 = kernel(pt, r, 1)
    H = G5 * X
    if sp.expand(H * H - N2 * E4) != sp.zeros(4):
        sq_ok = False
        break
check("H^2 = (sum s^2 + B^2) 1 at every grid point (m = 1)", sq_ok)

# Ginsparg-Wilson on a subset (the symbolic sqrt makes full-grid simplification slow)
sub = grid[::97]
gw_ok = all(is_zero_matrix(G5 * D + D * G5 - D * G5 * D) for _, _, D in
            (overlap(pt, r, 1) for pt in sub))
check(f"Ginsparg-Wilson g5 D + D g5 = D g5 D exactly on {len(sub)} grid points", gw_ok)


def zeros(m):
    out = []
    for pt in grid:
        X, N2 = kernel(pt, r, m)
        # D = 0  <=>  X = -sqrt(N2) 1  (D = 1 + X/N since g5 g5 = 1)
        N = sp.sqrt(N2)
        if all(sp.simplify(e) == 0 for e in (X + N * E4)):
            out.append(pt)
    return out


for m, label in [(sp.Rational(1, 2), "window"), (sp.Integer(1), "window"),
                 (sp.Rational(3, 2), "window"), (sp.Integer(3), "control, outside 0<m<2r")]:
    zs = zeros(m)
    names = ["".join("+" if t == 0 else "-" for t in pt) for pt in zs]
    print(f"m = {m} ({label}): {len(zs)} zero(s) of D on the grid: {names}")
    if label == "window":
        check(f"m = {m}: exactly one zero, at the origin", zs == [(0, 0, 0, 0)])
    else:
        # prediction: n = 1 corners have 2r - m < 0 too, so 1 + 4 zeros; recorded, not a fit
        check("m = 3 control: zeros at the origin and the 4 one-doubler corners (5)",
              len(zs) == 5 and all(sum(1 for t in pt if t is sp.oo) <= 1 for pt in zs))

# doublers sit at D = 2 (cutoff scale) for m = 1
ok = True
for pt in product([sp.Integer(0), sp.oo], repeat=4):
    if pt == (0, 0, 0, 0):
        continue
    _, _, D = overlap(pt, r, 1)
    ok &= is_zero_matrix(D - 2 * E4)
check("m = 1: D = 2 at all 15 doubler corners", ok)

print(f"\n{sum(c for _, c in checks)}/{len(checks)} checks pass")
