"""Exact check of PREREGISTRATION_ALL_REPS.md (sympy, symbolic q)."""
import sympy as sp
from collections import Counter
q = sp.symbols('q', positive=True)
qi = lambda n: (q**n - q**-n) / (q - 1/q)
ok = True
# sl2, X = V_k, amplitude = quantum dims and a unitary character at theta = 2pi/7
th = 2 * sp.pi / 7
chi = lambda n: sp.sin((n + 1) * th) / sp.sin(th)
print("sl2:")
for k in range(1, 5):
    m2 = sp.simplify(qi(k + 1) - (k + 1))
    for n in range(13):
        nb = [n + k - 2 * j for j in range(min(n, k) + 1)]
        assert sp.simplify(sum(qi(b + 1) for b in nb) - qi(k + 1) * qi(n + 1)) == 0
        src = sp.simplify(sum(qi(n + 1) - qi(b + 1) for b in nb) + m2 * qi(n + 1))
        want = -(k - n) * qi(n + 1) if n < k else 0
        ok &= sp.simplify(src - want) == 0
        assert sp.N(sum(chi(b) for b in nb) - chi(k) * chi(n), 40) == 0 or abs(sp.N(sum(chi(b) for b in nb) - chi(k) * chi(n), 40)) < 1e-35
    mu = sp.N(chi(k) - (k + 1), 30)
    print(f"  V_{k}: dim {k+1}, m2 = [{k+1}]-{k+1} = {sp.factor(m2)}; at q=1: {sp.limit(m2, q, 1)}; unitary char shunt {mu} (<= 0)")
    ok &= mu <= 0
# sl3 via weights: V(a,b) x X by Brauer-Klimyk
def weights(a, b):
    # dominant-weight multiset of V(a,b) via Freudenthal is heavy; use the two cases needed
    raise NotImplementedError
W10 = [(1, 0), (-1, 1), (0, -1)]
W11 = [(1, 1), (2, -1), (-1, 2), (0, 0), (0, 0), (1, -2), (-2, 1), (-1, -1)]
def tensor(lam, W):
    """Brauer-Klimyk: V(lam) x X = sum_mu sign * V(reflect(lam+mu+rho)-rho)."""
    out = Counter()
    for mu in W:
        a, b = lam[0] + mu[0] + 1, lam[1] + mu[1] + 1
        sign = 1
        for _ in range(6):
            if a > 0 and b > 0: break
            if a == 0 or b == 0: sign = 0; break
            if a < 0: a, b, sign = -a, a + b, -sign
            elif b < 0: a, b, sign = a + b, -b, -sign
        if sign and a > 0 and b > 0: out[(a - 1, b - 1)] += sign
    return {k: v for k, v in out.items() if v}
def qdim(a, b): return sp.simplify(qi(a + 1) * qi(b + 1) * qi(a + b + 2) / qi(2))
print("sl3:")
for name, W, X in (("V(1,0)", W10, (1, 0)), ("V(1,1)", W11, (1, 1))):
    dimX = len(W); m2 = sp.simplify(qdim(*X) - dimX)
    walls = Counter()
    for a in range(5):
        for b in range(5):
            T = tensor((a, b), W)
            deg = sum(T.values())
            assert sp.simplify(sum(v * qdim(*w) for w, v in T.items()) - qdim(*X) * qdim(a, b)) == 0
            src = sp.simplify(sum(v * (qdim(a, b) - qdim(*w)) for w, v in T.items()) + m2 * qdim(a, b))
            ok &= sp.simplify(src - (deg - dimX) * qdim(a, b)) == 0
            if deg != dimX: walls[(a, b)] = deg - dimX
    print(f"  {name}: dim {dimX}, m2 = {sp.factor(m2)}; sources (deg - dim) at {dict(walls)}")
print("ALL PASS" if ok else "FAIL")
