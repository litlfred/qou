# Exact test for docs/audits/2026-12-07-colour-antisymmetriser-n30-factor.md (preregistered).
# Run: python3 -I probes/colour_antisymmetriser_item9_probe.py (exact rationals, about a minute).
from fractions import Fraction as F
import itertools
q = F(3,2); qi = 1/q; h = q - qi
def Rcheck(N):
    # Jimbo R-check on C^N (x) C^N, basis index (i,j)
    M = {}
    for i in range(N):
        for j in range(N):
            if i == j: M[(i,j),(i,j)] = q
            elif i < j: M[(j,i),(i,j)] = F(1)
            else:
                M[(j,i),(i,j)] = F(1); M[(i,j),(i,j)] = h
    return M
def gen(N, n, k):
    """g_k acting on (C^N)^{(x) n} as dict-of-dicts sparse matrix: returns function on vectors"""
    R = Rcheck(N)
    def act(v):
        out = {}
        for idx, c in v.items():
            a, b = idx[k], idx[k+1]
            for (out2, in2), r in R.items():
                if in2 == (a, b):
                    new = list(idx); new[k], new[k+1] = out2
                    t = tuple(new); out[t] = out.get(t, 0) + c * r
        return {k2: x for k2, x in out.items() if x != 0}
    return act
def op_from_word(N, n, terms):
    # terms: list of (coef, [k1,k2,...]) meaning coef * g_k1 g_k2 ...
    def act(v):
        tot = {}
        for c, w in terms:
            u = dict(v)
            for k in reversed(w):  # rightmost acts first on column vectors
                u = gen(N, n, k)(u)
            for kk, x in u.items(): tot[kk] = tot.get(kk, 0) + c * x
        return tot
    return act
def qtrace(N, n, op, basis_idx, piv):
    t = F(0)
    for idx in basis_idx:
        out = op({idx: F(1)})
        w = F(1)
        for i in idx: w *= piv[i]
        t += w * out.get(idx, 0)
    return t
def norm_tr(N, n, terms, sub):  # sub = number of basis vectors per site used (V: 2, W: 3)
    piv = [q ** (N + 1 - 2 * (i + 1)) for i in range(N)]
    basis = list(itertools.product(range(sub), repeat=n))
    tr1 = qtrace(N, n, op_from_word(N, n, [(F(1), [])]), basis, piv)
    return qtrace(N, n, op_from_word(N, n, terms), basis, piv) / tr1
qb = h - q  # = -q^{-1}
alt2 = []  # (1 + qb g1)(1 + qb g0 + qb^2 g0 g1)
for c1, w1 in [(F(1), []), (qb, [1])]:
    for c2, w2 in [(F(1), []), (qb, [0]), (qb**2, [0, 1])]:
        alt2.append((c1 * c2, w1 + w2))
qint = lambda n: sum(q**(n-1-2*i) for i in range(n))
z2 = q**3/(q**2+1); z3 = q**5/(q**4+q**2+1)
symScalar = (1 + qb**2) * (1 + qb**2 + qb**4)
print("z2 - z3 =", z2 - z3, " formula:", q**3/((q**2+1)*(q**4+q**2+1)))
# (a)
tV = norm_tr(3, 3, alt2, 2); tW = norm_tr(3, 3, alt2, 3)
print("(a) V^3 in W^3: tr(Alt2) =", tV, " (expect 0)")
print("(a) W^3: tr(Alt2)/symScalar =", tW / symScalar, " [3]^-3 =", 1 / qint(3)**3, tW / symScalar == 1 / qint(3)**3)
# (b) Markov ratio: tr(a g_{n-1}) = z tr(a), a in H_{n-1}; test a = random word products
import random
random.seed(1)
for n in range(2, 5):
    for sub, z in [(2, z2), (3, z3)]:
        ok = True
        for trial in range(4):
            a = [(F(random.randint(-3, 3)), [random.randrange(n - 1) for _ in range(random.randint(0, 3))] if n > 2 else []) for _ in range(3)]
            a = [(c, [k for k in w if k < n - 2]) for c, w in a]
            lhs = norm_tr(3, n, [(c, w + [n - 2]) for c, w in a], sub)
            rhs = z * norm_tr(3, n, a, sub)
            ok &= (lhs == rhs)
        print(f"(b) n={n} {'V (restricted gl3 pivotal)' if sub == 2 else 'W'}: Markov ratio = {'z2' if sub == 2 else 'z3'}:", ok)
