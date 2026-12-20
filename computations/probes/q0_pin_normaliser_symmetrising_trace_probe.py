#!/usr/bin/env python3
"""Preregistered probe (bean qou-694w): is F_Bor = |tr_M(beta_Bor)|*[3]_q!/q^3 a
symmetrising-trace quantity of beta_Bor up to a unit +-q^m of Z[q, q^-1]?

Preregistration: docs/audits/2026-12-19-q0-pin-normaliser-symmetrising-trace.md
(committed b5206e757e before this script first ran). Exact arithmetic over Q(q)
with sympy; no floats. Writes no witness; prints its checks and verdicts.
"""
from itertools import permutations
import sympy as sp

q = sp.symbols("q", positive=True)
h = q - 1 / q
S3 = list(permutations(range(3)))
E = (0, 1, 2)


def compose(a, b):  # (a*b)(i) = a(b(i))
    return tuple(a[b[i]] for i in range(3))


def length(w):
    return sum(1 for i in range(3) for j in range(i + 1, 3) if w[i] > w[j])


S = [(1, 0, 2), (0, 2, 1)]  # s0, s1


def left_mult(i, x):
    """sigma_i * x for x a dict perm -> coeff, sigma_i^2 = h sigma_i + 1."""
    out = {}
    for w, c in x.items():
        sw = compose(S[i], w)
        if length(sw) > length(w):
            out[sw] = out.get(sw, 0) + c
        else:
            out[sw] = out.get(sw, 0) + c
            out[w] = out.get(w, 0) + h * c
    return {k: sp.simplify(v) for k, v in out.items() if sp.simplify(v) != 0}


def mult(x, y):
    """x*y with x written in sigma_w; expand sigma_w as a word of sigma_i."""
    out = {}
    for w, c in x.items():
        # reduced word for w
        word = reduced_word(w)
        z = dict(y)
        for i in reversed(word):
            z = left_mult(i, z)
        for k, v in z.items():
            out[k] = out.get(k, 0) + c * v
    return {k: sp.simplify(v) for k, v in out.items() if sp.simplify(v) != 0}


def reduced_word(w):
    word, cur = [], w
    while cur != E:
        for i in (0, 1):
            sc = compose(S[i], cur)
            if length(sc) < length(cur):
                word.append(i)
                cur = sc
                break
    return word  # w = s_{word[0]} s_{word[1]} ...


one = {E: sp.Integer(1)}
s0 = {S[0]: sp.Integer(1)}
s1 = {S[1]: sp.Integer(1)}
s1inv = {S[1]: sp.Integer(1), E: -h}
assert mult(s1, s1inv) == one
V = mult(s0, s1inv)
beta = mult(V, mult(V, V))

# characters
M0 = sp.Matrix([[q, 1], [0, -1 / q]])
M1 = sp.Matrix([[-1 / q, 0], [1, q]])
assert sp.simplify(M0 * M1 * M0 - M1 * M0 * M1) == sp.zeros(2)
assert sp.simplify(M0**2 - h * M0 - sp.eye(2)) == sp.zeros(2)


def chi(lam, w):
    word = reduced_word(w)
    if lam == "3":
        return q ** len(word)
    if lam == "111":
        return (-1 / q) ** len(word)
    m = sp.eye(2)
    for i in word:
        m = m * (M0 if i == 0 else M1)
    return sp.simplify(m.trace())


def chi_x(lam, x):
    return sp.simplify(sum(c * chi(lam, w) for w, c in x.items()))


lams = ["3", "21", "111"]
a = sp.symbols("a0:3")
eqs = [sum(a[k] * chi(lams[k], w) for k in range(3)) - (1 if w == E else 0) for w in S3]
sol = sp.solve(eqs, a, dict=True)
assert len(sol) == 1
inv_c = {lams[k]: sp.factor(sol[0][a[k]]) for k in range(3)}
c = {k: sp.factor(1 / v) for k, v in inv_c.items()}
qn = lambda n: sp.simplify((q**n - q**-n) / (q - 1 / q))
qfact3 = sp.simplify(qn(1) * qn(2) * qn(3))
print("Schur elements c_lambda:", c)
assert sp.simplify(c["111"] - qfact3 / q**3) == 0, "c_sign != [3]_q!/q^3"
print("check: c_sign = [3]_q!/q^3  OK")

# convention-D Markov trace
y = {"3": qn(4) / qn(2) ** 3, "21": 1 / qn(2) ** 2, "111": sp.Integer(0)}
tr = lambda x: sp.simplify(sum(y[l] * chi_x(l, x) for l in lams))
assert sp.simplify(tr(one) - 1) == 0
assert sp.simplify(tr(s0) - q**3 / (q**2 + 1)) == 0
trb = sp.factor(tr(beta))
closed = (4 + h**2 - 3 * h**4 - h**6) / (h**2 + 4)
assert sp.simplify(trb - closed) == 0
print("check: tr_M(beta_Bor) matches BorromeanMarkovTrace closed form  OK")
F = sp.factor(sp.Abs(trb) if False else -trb if sp.N(trb.subs(q, sp.Rational(111, 100))) < 0 else trb)
F = sp.factor(F * qfact3 / q**3)
print("F_Bor =", F)

X = {"X1 tau(beta)": sp.factor(sum(chi_x(l, beta) * inv_c[l] for l in lams))}
X["X2 tau_TL(beta)"] = sp.factor(sum(chi_x(l, beta) * inv_c[l] for l in ["3", "21"]))
for l in lams:
    X[f"X3_{l} chi/c"] = sp.factor(chi_x(l, beta) * inv_c[l])
assert sp.simplify(X["X1 tau(beta)"] - beta.get(E, 0)) == 0
print("check: tau(beta) equals the identity coefficient of beta  OK")


def unit_multiple(r):
    """Return (sign, m) if r == sign*q^m exactly, else None."""
    r = sp.factor(sp.simplify(r))
    for sgn in (1, -1):
        t = sp.factor(sp.simplify(sgn * r))
        m = sp.simplify(sp.diff(sp.log(t), q) * q)
        if m.is_integer and sp.simplify(t - q**m) == 0:
            return sgn, int(m)
    return None


print("\nPreregistered tests: F_Bor == +-q^m * X ?")
hits = 0
for name, val in X.items():
    if val == 0:
        print(f"  {name} = 0  -> FAIL (zero)")
        continue
    ratio = sp.factor(sp.simplify(F / val))
    um = unit_multiple(ratio)
    hits += um is not None
    print(f"  {name} = {val}\n      F_Bor/X = {ratio}\n      -> {'PASS ' + str(um) if um else 'FAIL'}")
print(f"\nVERDICT: {hits} of {len(X)} candidates pass.")
