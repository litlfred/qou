"""Exact recompute of the scored Q_beta cell on weak-vertex words (bean qou-sbgk).

Preregistered in PREREGISTRATION.md (same directory), committed before this file.
Exact sympy rational functions in q; no floats, no measured value.
"""
import itertools
import sympy as sp

q = sp.symbols("q", positive=True)
qi = 1 / q
qd2 = q + qi


def basis(n):
    return list(itertools.product((0, 1), repeat=n))


def gen(n, i, inv=False):
    """Jimbo R-matrix on strands i, i+1 (0-based) of (C^2)^{(x)n}; eigenvalues q, -1/q."""
    B = basis(n)
    idx = {b: k for k, b in enumerate(B)}
    M = sp.zeros(len(B))
    for b in B:
        a, c = b[i], b[i + 1]
        if a == c:
            M[idx[b], idx[b]] = q
        else:
            sw = list(b)
            sw[i], sw[i + 1] = c, a
            M[idx[tuple(sw)], idx[b]] = 1
            if a == 0:  # |01> picks up the (q - 1/q) diagonal term
                M[idx[b], idx[b]] = q - qi
    return M.inv() if inv else M


def word(n, letters):
    """letters: list of signed 1-based generator indices, product left to right."""
    M = sp.eye(2 ** n)
    for s in letters:
        M = M * gen(n, abs(s) - 1, inv=s < 0)
    return M.applyfunc(sp.simplify)


def eps_flavour(n, M):
    """Convention-D trace Tr(K^{(x)n} M)/[2]^n split by the T3 weight of strands 1-3."""
    epsP = epsN = 0
    for k, b in enumerate(basis(n)):
        kw = sp.Mul(*[q if s == 0 else qi for s in b])
        zeros = b[:3].count(0)
        if zeros == 2:
            epsP += kw * M[k, k]
        elif zeros == 1:
            epsN += kw * M[k, k]
    return sp.simplify((epsN - epsP) / qd2 ** n)


def e0_over_me():
    return 1 / (q * (q - 1)) / (1 - (1 - qi) ** 2)


def R(n, M):
    return sp.simplify(e0_over_me() * -eps_flavour(n, M))


def at_one(expr):
    return sp.nsimplify(sp.limit(expr, q, 1))


V3 = [1, -2] * 3
T35 = [1, 2] * 5
P = q**12 - 3*q**10 + 3*q**8 - 5*q**6 + 3*q**4 - 3*q**2 + 1
fV3 = (q**2 - 1) * P / (q**4 * (q**2 + 1) ** 3)
rClosed = -(q + 1) * P / (q**3 * (2*q - 1) * (q**2 + 1) ** 3)

checks = []
mV3 = word(3, V3)
e0 = eps_flavour(3, mV3)
checks.append(("P0 eps_flavour(V3) == fV3 (main)", sp.simplify(e0 - fV3) == 0))
r0 = R(3, mV3)
checks.append(("P0 R(V3) == rClosed (main)", sp.simplify(r0 - rClosed) == 0))
checks.append(("P0 R(V3)(1) == 3/4", at_one(r0) == sp.Rational(3, 4)))

r1 = R(3, word(3, T35 + V3))
v1 = at_one(r1)
print("P1 R(T(3,5) V3) at q=1:", v1)
checks.append(("P1 R(T(3,5) V3)(1) == 0 (prediction)", v1 == 0))

r2 = R(4, word(4, V3))
v2 = at_one(r2)
print("P2 R(V3 (x) 1_e) at q=1:", v2, " identical to V3:", sp.simplify(r2 - r0) == 0)
checks.append(("P2 R(V3 (x) 1_e) == R(V3) identically", sp.simplify(r2 - r0) == 0))
checks.append(("P3 every value <= 3/4 at q=1", all(v <= sp.Rational(3, 4) for v in (at_one(r0), v1, v2))))

for name, ok in checks:
    print("PASS" if ok else "FAIL", name)
print(f"{sum(ok for _, ok in checks)}/{len(checks)}")
