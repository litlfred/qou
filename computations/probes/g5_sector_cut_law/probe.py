"""Exact probe for PREREGISTRATION.md (P1-P5). Symbolic q, sympy, no floats."""
import itertools
import sympy as sp

q = sp.symbols('q', positive=True)
qi = 1 / q
h = q - qi
n = 4

def simp(x):
    return sp.simplify(sp.factor(sp.expand(x)))

# Jimbo braid generator on (C^2)^{(x)4}; basis = bit strings, weight = (#0 - #1)/2
basis = list(itertools.product([0, 1], repeat=n))
idx = {b: k for k, b in enumerate(basis)}
def Tgen(i):  # acts on strands i, i+1 (0-based)
    M = sp.zeros(2 ** n, 2 ** n)
    for b in basis:
        a, c = b[i], b[i + 1]
        col = idx[b]
        if a == c:
            M[col, col] = q
        else:
            sw = list(b); sw[i], sw[i + 1] = c, a
            M[idx[tuple(sw)], col] += 1
            if a == 1:   # |10> -> |01> + h|10>  ([[0,1],[1,h]] on (|01>,|10>))
                M[col, col] += h
    return M
T = [Tgen(i) for i in range(n - 1)]
I = sp.eye(2 ** n)
# relations
for i in range(n - 1):
    assert (T[i] * T[i] - h * T[i] - I).applyfunc(simp) == sp.zeros(2 ** n)
for i in range(n - 2):
    assert (T[i] * T[i + 1] * T[i] - T[i + 1] * T[i] * T[i + 1]).applyfunc(simp) == sp.zeros(2 ** n)
assert (T[0] * T[2] - T[2] * T[0]).applyfunc(simp) == sp.zeros(2 ** n)

def tz(b):
    return sp.Rational(b.count(0) - b.count(1), 2)
def wtrace(M, w):
    return sum(M[idx[b], idx[b]] for b in basis if tz(b) == w)
def chi(M, Tval):  # sector character: tr on W_T minus tr on W_{T+1}
    return simp(wtrace(M, Tval) - wtrace(M, Tval + 1))
sectors = [0, 1, 2]
f = {t: chi(I, t) for t in sectors}
print("dims f_T:", f)

# P1
c1, c3, c13 = chi(T[0], 0), chi(T[2], 0), chi(T[0] * T[2], 0)
D = simp(f[0] * c13 - c1 * c3)
print("P1: T=0: chi(T1) =", c1, " chi(T1T3) =", c13, " D = f*chi(T1T3) - chi(T1)chi(T3) =", D)
P1 = D != 0 and simp(D - (q + qi) ** 2) == 0
print("P1", "PASS" if D != 0 else "FAIL", "| D == (q+1/q)^2:", simp(D - (q + qi) ** 2) == 0)

# P2 explicit model
A1 = sp.Matrix([[-qi, q], [0, q]]); A2 = sp.Matrix([[q, 0], [qi, -qi]]); A3 = A1
I2 = sp.eye(2)
rel = [A1 * A1 - h * A1 - I2, A2 * A2 - h * A2 - I2, A1 * A2 * A1 - A2 * A1 * A2,
       A2 * A3 * A2 - A3 * A2 * A3, A1 * A3 - A3 * A1]
okrel = all(r.applyfunc(simp) == sp.zeros(2) for r in rel)
pairs = [(A1, T[0]), (A3, T[2]), (A1 * A3, T[0] * T[2]), (A1 * A2, T[0] * T[1])]
okchar = all(simp(a.trace() - chi(b, 0)) == 0 for a, b in pairs)
print("P2", "PASS" if okrel and okchar else "FAIL", "relations:", okrel, "characters:", okchar)

# P3 Markov (quantum) trace
def qnum(k):
    return sum(q ** (k - 1 - 2 * j) for j in range(k))
def trq(M):
    return simp(sum(qnum(2 * t + 1) * chi(M, t) for t in sectors))
P3 = simp(trq(T[0] * T[2]) * trq(I) - trq(T[0]) * trq(T[2])) == 0
print("P3", "PASS" if P3 else "FAIL", " tr_q(T1) =", trq(T[0]), " tr_q(1) =", trq(I))

# P4 first order additivity, tree bonds T1,T2,T3
eps = sp.symbols('epsilon')
P = I
for X in T:
    P = P * (I + eps * X)
ok4 = True
for t in sectors:
    poly = sp.Poly(sp.expand(chi(P, t)), eps)
    e1 = simp(poly.coeff_monomial(eps))
    target = simp(3 * chi(T[0], t))
    ok4 &= simp(e1 - target) == 0
    conn = simp(chi(T[0] * T[1], t) * f[t] - chi(T[0], t) * chi(T[1], t))
    print(f"  T={t}: eps^1 = {e1}  (|E| chi(T1) = {target});  adjacent-bond connected term = {conn}")
print("P4", "PASS" if ok4 else "FAIL")

# P5 q-content identity
def qint(c):
    if c >= 0:
        return qnum(c)
    return -qnum(-c)
def partitions(m, maxpart=None, maxlen=4):
    if m == 0:
        yield []; return
    if maxlen == 0:
        return
    maxpart = m if maxpart is None else maxpart
    for p in range(min(m, maxpart), 0, -1):
        for rest in partitions(m - p, p, maxlen - 1):
            yield [p] + rest
ok5, count = True, 0
for m in range(0, 9):
    for lam in partitions(m):
        jm = sum(qint(j - i) for i, l in enumerate(lam) for j in range(l))
        rows = lam + [0] * (4 - len(lam))
        rhs = sum(q ** (rows[i] - i) + q ** (1 - rows[i] + i) for i in range(4)) \
            - sum(q ** (-i) + q ** (1 + i) for i in range(4))
        ok5 &= simp((q - 1) * (q - qi) * jm - rhs) == 0
        count += 1
print("P5", "PASS" if ok5 else "FAIL", f"({count} shapes)")
