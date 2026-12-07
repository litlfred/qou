"""Exact checks behind docs/audits/2026-12-02-adversarial-gaps-doc-review.md (issue #10854).

Every check is exact over Q(q) (SymPy) or uses decimal strings as SymPy Rationals.
No float arithmetic. Writes no witness; prints PASS/FAIL per check and exits 1 on any FAIL.

Hecke convention: (sigma - q)(sigma + q^-1) = 0, balanced [k]_q = (q^k - q^-k)/(q - q^-1).
"""
import sys
import sympy as sp

q = sp.symbols("q", positive=True)
R = sp.Rational
results = []


def check(name, ok, detail=""):
    results.append(ok)
    print(("PASS " if ok else "FAIL ") + name + (" :: " + detail if detail else ""))


def qint(k):
    return sp.cancel((q**k - q**-k) / (q - 1 / q))


def qfact(n):
    return sp.prod([qint(k) for k in range(1, n + 1)])


def hooks(lam):
    conj = [sum(1 for r in lam if r > j) for j in range(lam[0])]
    return [lam[i] - j - 1 + conj[j] - i for i in range(len(lam)) for j in range(lam[i])]


def qdim(lam):
    n = sum(lam)
    return sp.cancel(qfact(n) / sp.prod([qint(h) for h in hooks(lam)]))


# G7a: [2]_q * qbinom(10,2) = [9]_q [10]_q (trivial identity)
qb = sp.cancel(qfact(10) / (qfact(2) * qfact(8)))
check("G7a [2]*[10 choose 2]_q == [9][10]", sp.simplify(qint(2) * qb - qint(9) * qint(10)) == 0)

# G7b: no partition of 9 or 10 has q-dimension [9][10]
target = sp.cancel(qint(9) * qint(10))
hits, near = [], []
for n in (9, 10):
    for p in sp.utilities.iterables.partitions(n):
        lam = sorted([k for k, v in p.items() for _ in range(v)], reverse=True)
        d = qdim(lam)
        if sp.simplify(d - target) == 0:
            hits.append(lam)
        if d.subs(q, 1) == 90:
            near.append((lam, sp.factor(sp.cancel(d / target))))
check("G7b no lambda |- 9,10 with d_q(lambda) = [9][10]", hits == [], "f=90 partitions: %s" % near)

# G4: hook representation S^(2,1) of H_3(q); V = s1 s2^-1
s1 = sp.diag(q, -1 / q)
a, b, c, d = sp.symbols("a b c d")
S2 = sp.Matrix([[a, b], [c, d]])
eqs = list((S2 - q * sp.eye(2)) * (S2 + sp.eye(2) / q)) + list(s1 * S2 * s1 - S2 * s1 * S2)
sols = [s for s in sp.solve([sp.expand(e) for e in eqs], [a, b, c, d], dict=True)
        if sp.simplify(S2.subs(s) - s1) != sp.zeros(2)]
S2 = sp.simplify(S2.subs(sols[0]))
V = sp.simplify(s1 * S2.inv())
h = q - 1 / q
check("G4a tr V on (2,1) = -(1 + h^2)", sp.simplify(V.trace() + 1 + h**2) == 0, str(sp.simplify(V.trace())))
V3mI = sp.simplify(V**3 - sp.eye(2))
e = sp.symbols("e")
ser = sp.series(sp.simplify(V3mI.trace()).subs(q, 1 + e), e, 0, 5).removeO()
check("G4b tr(V^3 - I) on (2,1) is O((q-1)^4), not O(h^3)", sp.expand(ser) == -48 * e**4, str(ser))
check("G4c V^3 = I on S^(3) for all q", sp.simplify((q * (1 / q))**3 - 1) == 0)

# G1: K(x)I weighted trace is not cyclic on the neutral exchange E(x)F, F(x)E
E = sp.Matrix([[0, 1], [0, 0]])
F = E.T
K = sp.diag(q, 1 / q)
kp = sp.kronecker_product
X, Y = kp(E, F), kp(F, E)
defect_KI = sp.simplify((kp(K, sp.eye(2)) * X * Y).trace() - (kp(K, sp.eye(2)) * Y * X).trace())
defect_KK = sp.simplify((kp(K, K) * X * Y).trace() - (kp(K, K) * Y * X).trace())
check("G1 K(x)I trace not cyclic on neutral exchange (defect q - 1/q)", sp.simplify(defect_KI - (q - 1 / q)) == 0, str(defect_KI))
check("G1 K(x)K trace is cyclic on it", defect_KK == 0)

# G6: 244.5 ppb of m_p in MeV (CODATA 2022 m_p, comparison-layer arithmetic only)
m_p = R("938.27208943")
shift = m_p * R("244.5") / 10**9
check("G6 244.5 ppb of m_p is 0.229 keV, not 0.229 MeV", R(228, 10**6) < shift < R(230, 10**6), "%s MeV" % sp.N(shift, 6))
m_e = R("0.51099895069")
d12 = (12 - R("11.9995523222")) * m_e
check("G6 (12 - 11.9995523222) m_e agrees (keV scale)", R(228, 10**6) < d12 < R(230, 10**6), "%s MeV" % sp.N(d12, 6))

# G5: sum_k k^2 q^(2-k) = (1+q)/(1-1/q)^3 for q > 1 (generating function identity)
x = sp.symbols("x")
gf = (1 + x) / (1 - x)**3  # M1(x) = sum_{k>=1} k^2 x^(k-1); checked term by term below
partial = sum(k**2 * x**(k - 1) for k in range(1, 12))
ok = sp.expand(sp.series(gf, x, 0, 11).removeO() - partial) == 0
ok = ok and sp.simplify(q * gf.subs(x, 1 / q) - (1 + q) / (1 - 1 / q)**3) == 0
check("G5 q*M1(1/q) = (1+q)/hbar_q^3 with M1(x) = (1+x)/(1-x)^3", ok)

# G3: alpha m_pi / sqrt2 vs alpha m_pi (point pair at sqrt2 vs 1 in units of lambda_pi), comparison only
alpha_inv = R("137.035999177")
m_pi = R("139.57039")
check("G3 alpha m_pi/sqrt2 = 0.7202 MeV, alpha m_pi = 1.0185 MeV",
      abs(m_pi / alpha_inv / sp.sqrt(2) - R("0.72018")) < R(1, 10**5) and abs(m_pi / alpha_inv - R("1.01849")) < R(1, 10**5))

sys.exit(0 if all(results) else 1)
