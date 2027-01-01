"""Is the closure of a given 3-braid a 2-bridge link?  Exact arithmetic only.

Braid words: a = sigma_1, b = sigma_2, capitals = inverses.
Invariants compared against every 2-bridge link S(p,q) with p = det:
  (1) Kauffman bracket, up to units +-A^k and mirror A -> 1/A
      (an unoriented link invariant, so no orientation convention enters);
  (2) linking number |lk|;
  (3) linking form of the double branched cover (Goeritz matrix), class of
      a in (Z/p)^* modulo squares and sign;
  (4) multiplicity of the bracket among candidates.
"""
import sympy as sp
from math import gcd
from itertools import product

A = sp.symbols('A')
d = -A**2 - A**-2

# ---------------- braid -> PD code -----------------------------------------
def braid_pd(word, n=3):
    """Edges labelled by integers; strands go upward.
    Crossing between positions i,i+1 with inputs x (left), y (right),
    outputs x' (top-left), y' (top-right); x->y', y->x'.
    'pos' letter (lowercase): over strand x->y'; under y->x';
       X[y, y', x', x]  (under-in first, counterclockwise)
    'neg' letter (capital): over strand y->x'; under x->y';
       X[x, y, y', x']
    """
    label = 0
    cur = []
    start = []
    for i in range(n):
        label += 1; cur.append(label); start.append(label)
    pd = []
    for ch in word:
        i = {'a': 0, 'b': 1}[ch.lower()]
        x, y = cur[i], cur[i+1]
        label += 1; xp = label
        label += 1; yp = label
        if ch.islower():
            pd.append((y, yp, xp, x))
        else:
            pd.append((x, y, yp, xp))
        cur[i], cur[i+1] = xp, yp
    # closure: identify top label cur[i] with bottom label start[i]
    ident = {cur[i]: start[i] for i in range(n)}
    pd = [tuple(ident.get(e, e) for e in X) for X in pd]
    return pd

def bracket_pd(pd):
    """<L> = sum_states A^{#A - #B} d^{loops-1}; A-smoothing joins (a,b),(c,d)
    of X[a,b,c,d]; B-smoothing joins (a,d),(b,c)."""
    edges = sorted({e for X in pd for e in X})
    idx = {e: k for k, e in enumerate(edges)}
    total = 0
    for state in product((0, 1), repeat=len(pd)):
        par = list(range(len(edges)))
        def f(u):
            while par[u] != u:
                par[u] = par[par[u]]; u = par[u]
            return u
        def un(u, v):
            ru, rv = f(u), f(v)
            if ru != rv: par[ru] = rv
        nA = 0
        for s, (a, b, c, dd) in zip(state, pd):
            if s == 0:
                un(idx[a], idx[b]); un(idx[c], idx[dd]); nA += 1
            else:
                un(idx[a], idx[dd]); un(idx[b], idx[c])
        loops = len({f(k) for k in range(len(edges))})
        total += A**(nA - (len(pd) - nA)) * d**(loops - 1)
    return sp.expand(total)

def normalize(poly):
    """Canonical rep of a Laurent polynomial up to multiplication by +-A^k."""
    num, den = sp.fraction(sp.together(sp.expand(poly)))
    P = sp.Poly(sp.expand(num), A)   # den is a monomial +-A^k
    lo = min(m[0] for m in P.monoms())
    q = sp.Poly(sp.expand(P.as_expr() / A**lo), A)
    if q.LC() < 0:
        q = -q
    return q.as_expr()

def unoriented_class(poly):
    m = normalize(poly)
    mm = normalize(poly.subs(A, 1/A))
    return tuple(sorted([str(m), str(mm)]))

# ---------------- linking number and Goeritz for a closed 3-braid -----------
def perm_components(word, n=3):
    perm = list(range(n))  # strand currently at position k started at perm[k]
    for ch in word:
        i = {'a': 0, 'b': 1}[ch.lower()]
        perm[i], perm[i+1] = perm[i+1], perm[i]
    # closure map: strand starting at position s ends at position pos(s)
    end = {perm[k]: k for k in range(n)}
    comp = {}
    c = 0
    for s in range(n):
        if s in comp: continue
        u = s
        while u not in comp:
            comp[u] = c; u = end[u]
        c += 1
    return comp, c

def linking_number(word, n=3):
    comp, nc = perm_components(word, n)
    assert nc == 2
    perm = list(range(n))
    tot = 0
    for ch in word:
        i = {'a': 0, 'b': 1}[ch.lower()]
        s1, s2 = perm[i], perm[i+1]
        if comp[s1] != comp[s2]:
            tot += 1 if ch.islower() else -1
        perm[i], perm[i+1] = perm[i+1], perm[i]
    assert tot % 2 == 0
    return tot // 2

def goeritz_3braid(word):
    """Shaded regions: R0 (left of strand 1) and the regions between strands
    2 and 3 (cut by the b-letters, cyclically).  An a-letter joins R0 to the
    2-3 region at its height (shaded regions left/right); a b-letter joins
    the 2-3 regions below and above it (shaded regions below/above), so
    eta(a^e) = e, eta(b^e) = -e."""
    bpos = [k for k, ch in enumerate(word) if ch.lower() == 'b']
    m = len(bpos)
    assert m >= 1
    def region_at(k):  # 2-3 region index containing height of letter k
        # region j lies between bpos[j-1] and bpos[j] (cyclic); region 0 wraps
        j = sum(1 for p in bpos if p < k)
        return j % m
    N = m + 1  # index 0 = R0, 1..m = 2-3 regions
    G = sp.zeros(N, N)
    for k, ch in enumerate(word):
        e = 1 if ch.islower() else -1
        if ch.lower() == 'a':
            i, j, eta = 0, 1 + region_at(k), e
        else:
            r = region_at(k)      # region below letter k
            i, j, eta = 1 + r, 1 + (r + 1) % m, -e
        if i == j:
            continue
        G[i, j] -= eta; G[j, i] -= eta
    for i in range(N):
        G[i, i] = -sum(G[i, j] for j in range(N) if j != i)
    return G[1:, 1:]   # delete the R0 row/column

def form_class(Gred, p):
    Ginv = Gred.inv()
    n = Gred.shape[0]
    for i in range(n):
        v = sp.zeros(n, 1); v[i] = 1
        w = Ginv * v
        order = sp.ilcm(1, 1, *[sp.fraction(sp.nsimplify(x))[1] for x in w])
        if order == p:
            a = sp.Rational(Ginv[i, i]) * p
            assert a.q == 1
            return int(a) % p
    raise ValueError("no standard basis vector generates H1")

def squares_mod(p):
    return {(s * s) % p for s in range(p) if gcd(s, p) == 1}

# ---------------- rational tangles ------------------------------------------
# tangle bracket = (f, g) meaning f<0> + g<inf>; <0> = NW-NE / SW-SE arcs.
ONE = (A, A**-1)
def tsum(T, S):
    f, g = T; f2, g2 = S
    return (sp.expand(f*f2), sp.expand(f*g2 + g*f2 + d*g*g2))
def tprod(T, S):
    f, g = T; f2, g2 = S
    return (sp.expand(d*f*f2 + f*g2 + g*f2), sp.expand(g*g2))
def numerator(T):
    f, g = T
    return sp.expand(f*d + g)
def denominator_closure(T):
    f, g = T
    return sp.expand(f + g*d)
omega = sp.exp(sp.I*sp.pi/4)
def fraction(T):
    f, g = T
    fv = sp.nsimplify(sp.expand(sp.simplify(f.subs(A, omega))))
    gv = sp.nsimplify(sp.expand(sp.simplify(g.subs(A, omega))))
    return sp.nsimplify(sp.simplify(sp.I * fv / gv))

def rational_tangle(cf):
    """cf = [a1, ..., an] (all >= 1): T = a1 horizontal twists, then
    alternately vertical / horizontal twists.  Fraction computed afterwards,
    so the twist-sign convention is verified, not assumed."""
    T = (sp.Integer(1), sp.Integer(0))  # [0]
    horiz = True
    for ai in cf:
        for _ in range(ai):
            T = tsum(T, ONE) if horiz else tprod(T, ONE)
        horiz = not horiz
    return T

def cont_frac(p, q):
    out = []
    while q:
        out.append(p // q); p, q = q, p % q
    return out

def twobridge_lk(p, q):
    # Schubert normal form: lk = sum_{i=1}^{p/2} (-1)^{floor((2i-1) q / p)}, up to sign
    return sum((-1) ** (((2*i - 1) * q) // p) for i in range(1, p // 2 + 1))

def analyse(name, word, p_expected):
    print(f"==== {name}: {word}")
    pd = braid_pd(word)
    br = bracket_pd(pd)
    det = abs(sp.nsimplify(sp.simplify(sp.expand(br.subs(A, omega)))))
    comp, nc = perm_components(word)
    lk = linking_number(word)
    G = goeritz_3braid(word)
    gdet = abs(G.det())
    print(f"components={nc}  det(bracket)={det}  |det Goeritz|={gdet}  lk={lk}")
    p = int(gdet); assert p == det == p_expected
    # Smith form check: cyclic?
    from sympy.matrices.normalforms import smith_normal_form
    print("Smith normal form of Goeritz diag:", [smith_normal_form(G, domain=sp.ZZ)[i, i] for i in range(G.shape[0])])
    a = form_class(G, p)
    sq = squares_mod(p)
    print(f"linking-form generator value a = {a}/{p}")
    print("bracket:", sp.factor(br))
    cls = unoriented_class(br)
    rows = []
    seen = set()
    for q in range(1, p):
        if gcd(p, q) != 1 or q % 2 == 0:
            continue
        key = min(q, pow(q, -1, p), p - q, p - pow(q, -1, p))
        if key in seen:
            continue
        seen.add(key)
        T = rational_tangle(cont_frac(p, key))
        # Sanity checks show N(T) has det = |den F| and D(T) has det = |num F|
        # (F = fraction(T)).  Take whichever closure is the 2-bridge link with
        # numerator p, and read q off F accordingly (verified, not assumed).
        F = sp.nsimplify(fraction(T))
        Fn, Fd = sp.fraction(F)
        if abs(Fn) == p:
            nb, qe = denominator_closure(T), int(Fd)
        else:
            assert abs(Fd) == p, (key, F)
            nb, qe = numerator(T), int(Fn)
        dv = abs(sp.nsimplify(sp.simplify(sp.expand(nb.subs(A, omega)))))
        assert dv == p, (key, dv, F)
        qe %= p
        assert key in {qe, (-qe) % p, pow(qe, -1, p), (-pow(qe, -1, p)) % p}, (key, F)
        bmatch = unoriented_class(nb) == cls
        formmatch = any(((s * key - a) % p == 0) or ((s * key + a) % p == 0) for s in sq)
        lkq = twobridge_lk(p, key)
        rows.append((key, cont_frac(p, key), str(F), lkq, formmatch, bmatch))
    print(f"{'q':>4} {'cont.frac':>18} {'fraction':>10} {'lk':>4} form? bracket?")
    for r in rows:
        print(f"{r[0]:>4} {str(r[1]):>18} {r[2]:>10} {r[3]:>4} {str(r[4]):>5} {str(r[5]):>5}")
    nm = [r for r in rows if r[5]]
    print("bracket matches:", [r[0] for r in nm])
    print("lk matches (|lk|):", [r[0] for r in rows if abs(r[3]) == abs(lk)])
    print("form matches:", [r[0] for r in rows if r[4]])
    return br, rows

if __name__ == "__main__":
    # sanity: Hopf link a a on 2 strands via 3-braid a a B -> unknotted extra strand? use direct checks
    # trefoil check: closure of 'aaa' plus strand 3 joined by 'b' = trefoil (Markov)
    tref = bracket_pd(braid_pd('aaab'))
    print("sanity trefoil (aaab) bracket:", sp.factor(tref))
    T3 = rational_tangle([3]); print("sanity N([3]) bracket:", sp.factor(numerator(T3)), " fraction", fraction(T3))
    T = rational_tangle([2, 3]); print("sanity [2,3] fraction", fraction(T), " (expect 7/3 up to sign/inverse)")
    analyse("proton, sigma^-1 branch (L9a21 claimed)", "aBaBaBaABaa", 50)
    analyse("neutron, sigma branch (L11a252 claimed)", "aBaBaBaaBaa", 124)
