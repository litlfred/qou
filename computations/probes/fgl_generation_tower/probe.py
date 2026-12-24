"""FGL / generation tower probe. Exact (sympy rationals, integers). PREREGISTRATION.md committed first."""
import itertools, json, sys
import sympy as sp

x, y, z = sp.symbols("x y z")
STAGES = range(1, 13)
out = {}

def proj_iter(law, g):
    """Exact projective iterate (a, b) of the law on (x, 1): (a, b) * (x, 1) = (a + x b, b + e a x),
    e = -1 arctan, +1 tanh. Closed form: [g](x) = a/b with a, b in Z[x], b(0) = 1."""
    e = -1 if law == "c" else 1
    a, b = sp.Integer(0), sp.Integer(1)
    for _ in range(g):
        a, b = sp.expand(a + x * b), sp.expand(b + e * a * x)
    return sp.Poly(a, x), sp.Poly(b, x)

def coeffs_of_quotient(A, B, N):
    """Exact power-series coefficients of A/B up to x^N (B(0) = 1), by the integer recursion
    c_n = a_n - sum_{k>=1} b_k c_{n-k}. The quotient A/B itself is the closed form."""
    a = [A.coeff_monomial(x**n) for n in range(N + 1)]
    b = [B.coeff_monomial(x**n) for n in range(N + 1)]
    assert b[0] == 1
    c = []
    for n in range(N + 1):
        c.append(a[n] - sum(b[k] * c[n - k] for k in range(1, n + 1)))
    return c

class _P:
    def __init__(self, c): self.c = c
    def all_coeffs(self): return list(self.c)
    def monoms(self): return [(n,) for n, v in enumerate(self.c) if v != 0]
    def coeffs(self): return [v for v in self.c if v != 0]
    def as_expr(self): return sum(v * x**n for n, v in enumerate(self.c))

def it(law, g, N):  # [g]_F(x) = f^{-1}(g f(x)) = a/b, coefficients up to x^N
    A, B = proj_iter(law, g)
    return _P(coeffs_of_quotient(A, B, N))

# Q1 integrality, stage by stage
q1 = {}
for law in "ch":
    for g in range(1, 7):
        P = it(law, g, 12)
        q1[f"{law}{g}"] = all(sp.Rational(c).q == 1 for c in P.all_coeffs())
out["Q1"] = all(q1.values()); out["Q1_detail"] = q1

# Q2/Q3: [p] mod p
q23 = {}
for p in (3, 5, 7, 11, 13):
    N = 2 * p + 1
    for law in "ch":
        P = it(law, p, N)
        coeffs = {m[0]: int(c) % p for m, c in zip(P.monoms(), P.coeffs())}
        nz = {k: v for k, v in coeffs.items() if v}
        sign = 1 if law == "h" else (-1) ** ((p - 1) // 2)
        q23[f"{law}{p}"] = {"mod_p_nonzero_terms": nz, "predicted": {p: sign % p}, "ok": nz == {p: sign % p}}
out["Q2"] = all(v["ok"] for k, v in q23.items() if k[0] == "h")
out["Q3"] = all(v["ok"] for k, v in q23.items() if k[0] == "c")
out["Q23_detail"] = {k: {"terms": {str(a): b for a, b in v["mod_p_nonzero_terms"].items()}, "ok": v["ok"]} for k, v in q23.items()}

# Q4: twisted G(x,y) = F(x,-y): associativity defect, lowest total degree
q4 = {}
for law, s in (("c", -1), ("h", 1)):
    F = lambda a, b: (a + b) / (1 + s * a * b)
    G = lambda a, b: F(a, -b)
    t = sp.symbols("t")
    d = sp.together(G(G(x, y), z) - G(x, G(y, z)))
    num, den = sp.fraction(d)
    num = sp.Poly(sp.expand(num.subs({x: t * x, y: t * y, z: t * z})), t)
    den0 = sp.expand(den).subs({x: 0, y: 0, z: 0})
    low = min(num.monoms()) if not num.is_zero else None
    fassoc = sp.simplify(F(F(x, y), z) - F(x, F(y, z)))
    q4[law] = {"F_associative": fassoc == 0, "twisted_defect_lowest_degree": low[0] if low else None,
               "twisted_defect_deg1": str(sp.expand(num.as_expr().coeff(t, 1) / den0))}
out["Q4"] = all(v["F_associative"] and v["twisted_defect_lowest_degree"] is not None for v in q4.values())
out["Q4_detail"] = q4

# Q5: first stage where [g]_c, [g]_h differ
q5 = {}
for g in range(1, 7):
    first = None
    for N in STAGES:
        if sp.expand(it("c", g, N).as_expr() - it("h", g, N).as_expr()) != 0:
            first = N; break
    q5[g] = first
out["Q5"] = all(q5[g] == 3 for g in range(2, 7)) and q5[1] is None
out["Q5_detail"] = q5

# Q6: element orders across the transition
def perm_order(p):
    n, k, cur = len(p), 1, list(p)
    ident = list(range(n))
    while cur != ident:
        cur = [p[i] for i in cur]; k += 1
    return k
def sign(p):
    s, seen = 1, set()
    for i in range(len(p)):
        if i in seen: continue
        j, L = i, 0
        while j not in seen: seen.add(j); j = p[j]; L += 1
        s *= (-1) ** (L - 1)
    return s
S5 = list(itertools.permutations(range(5)))
oS5 = sorted({perm_order(p) for p in S5}); oA5 = sorted({perm_order(p) for p in S5 if sign(p) == 1})
oddOrders = sorted({perm_order(p) for p in S5 if sign(p) == -1})
SL25 = [((a, b), (c, d)) for a, b, c, d in itertools.product(range(5), repeat=4) if (a * d - b * c) % 5 == 1]
def mm(A, B): return tuple(tuple(sum(A[i][k] * B[k][j] for k in range(2)) % 5 for j in range(2)) for i in range(2))
I2 = ((1, 0), (0, 1))
def morder(A):
    k, C = 1, A
    while C != I2: C = mm(C, A); k += 1
    return k
o2I = sorted({morder(A) for A in SL25})
gens = lambda orders: sorted(o // 2 for o in orders if o % 2 == 0)
out["Q6"] = {"S5_orders": oS5, "S5_ladder_g": gens(oS5), "A5_orders": oA5, "A5_ladder_g": gens(oA5),
             "2I_size": len(SL25), "2I_orders": o2I, "2I_ladder_g": gens(o2I),
             "S5_odd_element_orders": oddOrders}

# Q7: icosahedral level q = e^{i pi/5}: ratio q^{4g}; exponent 4g/10 of a full turn
rungs = []
for g in range(1, 20):
    if (4 * g) % 10 == 0: break
    rungs.append(g)
out["Q7_rungs_before_repeat"] = rungs; out["Q7"] = len(rungs) == 4

# Q8: SU(2)_k fusion tower, k = l - 2: max spin after n strands
q8 = {}
for l in range(3, 11):
    k = l - 2
    spins = {0}  # 2j
    hist = []
    for n in range(1, 10):
        new = set()
        for j in spins:
            for jj in (j - 1, j + 1):
                if 0 <= jj <= k: new.add(jj)
        spins = new
        hist.append(max(spins))
    sat = next(n for n in range(1, 10) if hist[n - 1] == k)
    q8[l] = {"max_2j_by_n": hist, "saturates_at_n": sat}
out["Q8"] = all(v["saturates_at_n"] == l - 2 for l, v in q8.items()) and q8[5]["saturates_at_n"] == 3
out["Q8_detail"] = q8

# Q9: chief series lengths by brute force on normal subgroups (S5, A5, SL(2,5))
def normal_closure(G, mul, inv, elts):
    H = set(elts); H.add(G[0] if False else None); H.discard(None)
    frontier = list(H)
    while True:
        new = set()
        for h in list(H):
            for g in G:
                c = mul(mul(g, h), inv(g)); 
                if c not in H: new.add(c)
            for h2 in list(H):
                p = mul(h, h2)
                if p not in H: new.add(p)
        if not new: return frozenset(H)
        H |= new
def normal_subgroups(G, mul, inv, e):
    Ns = {frozenset([e]), frozenset(G)}
    for g in G:
        Ns.add(normal_closure(G, mul, inv, [g, e]))
    # joins of pairs
    changed = True
    while changed:
        changed = False
        for A in list(Ns):
            for B in list(Ns):
                C = normal_closure(G, mul, inv, list(A | B))
                if C not in Ns: Ns.add(C); changed = True
    return Ns
def chief_length(G, mul, inv, e):
    Ns = sorted(normal_subgroups(G, mul, inv, e), key=len)
    # longest chain under inclusion
    best = {N: 0 for N in Ns}
    for N in Ns:
        for M in Ns:
            if len(M) < len(N) and M < N: best[N] = max(best[N], best[M] + 1)
    return best[frozenset(G)], sorted(len(N) for N in Ns)
pm = lambda a, b: tuple(a[i] for i in b)
pinv = lambda a: tuple(sorted(range(len(a)), key=lambda i: a[i]))
A5 = [p for p in S5 if sign(p) == 1]
def minv(A):
    (a, b), (c, d) = A
    return ((d % 5, (-b) % 5), ((-c) % 5, a % 5))
q9 = {"S5": chief_length(S5, pm, pinv, tuple(range(5))),
      "A5": chief_length(A5, pm, pinv, tuple(range(5))),
      "2I": chief_length(SL25, mm, minv, I2)}
out["Q9_detail"] = {k: {"chief_length": v[0], "normal_subgroup_orders": v[1]} for k, v in q9.items()}
out["Q9_computed"] = {k: v[0] for k, v in q9.items()}
json.dump(out, sys.stdout, indent=1, default=str)
