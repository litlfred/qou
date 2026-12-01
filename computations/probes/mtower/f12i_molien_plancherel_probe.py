"""F12i: is the owner-ruled Molien colour weight the Plancherel measure of the Hecke algebra's
canonical (Frobenius) trace tau_0?  Pre-registered in f12i_preregistration.md. Exact sympy over Q(q).

Molien (ruling 2026-09-05, bean qou-oots): m_lam = f^lam q^(-kappa_lam) qDim(lam) / [n]!,
balanced [m] = (q^m - q^-m)/(q - q^-1), qDim = [n]!/prod_hooks [h] (corpus convention).
tau_0 block mass: D_lam f^lam / P_(S_n)(q^2), generic degree D_lam = q^(2 n(lam)) prod_(i<=n)(1-q^(2i))
/ prod_hooks (1-q^(2h)).  Direct check: tau_0 of central idempotents in H_3 and of the two
1-dim idempotents of H_4 in the T_w basis (T_s^2 = 1 + h T_s).

Run from the repository root:
    python3 computations/probes/mtower/f12i_molien_plancherel_probe.py
"""
import itertools
import sympy as sp
from sympy.utilities.iterables import partitions

q = sp.symbols("q", positive=True)
h = q - 1 / q
ok = fail = 0


def check(name, c):
    global ok, fail
    print(("  PASS " if c else "  FAIL ") + name)
    ok += bool(c); fail += (not c)


br = lambda m: sp.cancel((q ** m - q ** -m) / h)
qfac = lambda n: sp.prod([br(i) for i in range(1, n + 1)])


def parts(n):
    for p in partitions(n):
        lam = []
        for k in sorted(p, reverse=True):
            lam += [k] * p[k]
        yield tuple(lam)


def conj(lam):
    return tuple(sum(1 for r in lam if r > j) for j in range(lam[0]))


def hooks(lam):
    lc = conj(lam)
    return [(lam[i] - j - 1) + (lc[j] - i - 1) + 1 for i in range(len(lam)) for j in range(lam[i])]


def nstat(lam):
    return sum(i * r for i, r in enumerate(lam))


def kappa(lam):
    return sum(j - i for i in range(len(lam)) for j in range(lam[i]))


def flam(lam):
    n = sum(lam)
    return sp.factorial(n) / sp.prod(hooks(lam))


def qdim(lam):
    return sp.cancel(qfac(sum(lam)) / sp.prod([br(x) for x in hooks(lam)]))


def PS(n):
    return sp.expand(q ** sp.Rational(n * (n - 1), 2) * qfac(n))


def molien(lam):
    return flam(lam) * q ** (-kappa(lam)) * qdim(lam) / qfac(sum(lam))


def plancherel(lam):
    n = sum(lam)
    D = q ** (2 * nstat(lam)) * sp.prod([1 - q ** (2 * i) for i in range(1, n + 1)]) / sp.prod([1 - q ** (2 * x) for x in hooks(lam)])
    return flam(lam) * D / PS(n)


print("== L1 by formula: Molien weight = tau_0 Plancherel block mass, every lambda |- n, n <= 7 ==")
for n in range(1, 8):
    good = all(sp.simplify(molien(l) - plancherel(l)) == 0 for l in parts(n))
    tot = sp.simplify(sum(molien(l) for l in parts(n)) - 1) == 0
    check(f"n = {n}: m_lam = mu_lam for all {sum(1 for _ in parts(n))} partitions; sum = 1", good and tot)
check("one-row: m_(n) = 1/P_(S_n)(q^2) (premise C), n = 1..7",
      all(sp.simplify(molien((n,)) - 1 / PS(n)) == 0 for n in range(1, 8)))

# ---- direct tau_0 computation in H_n (T_w basis) ----
def length(w):
    return sum(1 for i in range(len(w)) for j in range(i + 1, len(w)) if w[i] > w[j])


def smul(i, w):
    return tuple(i + 1 if x == i else i if x == i + 1 else x for x in w)


def rword(w):
    w = list(w); out = []
    while True:
        for i in range(len(w) - 1):
            if w[i] > w[i + 1]:
                w[i], w[i + 1] = w[i + 1], w[i]; out.append(i); break
        else:
            return out[::-1]


def Ts(i, vec):
    out = {}
    for w, c in vec.items():
        sw = smul(i, w)
        out[sw] = out.get(sw, 0) + c
        if length(sw) < length(w):
            out[w] = out.get(w, 0) + h * c
    return out


def mul(a, b):
    out = {}
    for w, c in a.items():
        v = dict(b)
        for i in reversed(rword(w)):
            v = Ts(i, v)
        for x, d in v.items():
            out[x] = out.get(x, 0) + c * d
    return {k: sp.simplify(v) for k, v in out.items() if sp.simplify(v) != 0}


print("\n== L1 directly: tau_0 of explicit idempotents ==")
for n in (3, 4):
    perms = list(itertools.permutations(range(n))); e = tuple(range(n))
    y = {w: q ** length(w) for w in perms}; P = sum(q ** (2 * length(w)) for w in perms)
    ys = {w: (-1 / q) ** length(w) for w in perms}; Ps = sp.simplify(sum((1 / q) ** (2 * length(w)) for w in perms))
    yy = mul(ys, ys)
    check(f"H_{n}: sign symmetriser y'^2 = P(q^-2) y'", all(sp.simplify(yy.get(w, 0) - Ps * ys[w]) == 0 for w in perms))
    triv, sgn = sp.simplify(y[e] / P), sp.simplify(ys[e] / Ps)
    check(f"H_{n}: tau_0(e_triv) = Molien((n)) and tau_0(e_sign) = Molien((1^n))",
          sp.simplify(triv - molien((n,))) == 0 and sp.simplify(sgn - molien(tuple([1] * n))) == 0)
    if n == 3:
        check("H_3: tau_0 mass of the (2,1) block = 1 - triv - sign = Molien((2,1))",
              sp.simplify(1 - triv - sgn - molien((2, 1))) == 0)
print(f"\n  PASS {ok}  FAIL {fail}")
