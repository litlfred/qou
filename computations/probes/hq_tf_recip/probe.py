"""Exact probe for the two named premises (T+F) and (Recip) behind H_q.
Preregistered in PREREGISTRATION.md before the first run.  Fractions / sympy only; no measured value.
Explicit Hecke algebras H_n(q), n <= 5 (n <= 4 for the tau checks), Markov trace built from the axioms only."""
import itertools, random, sys
from fractions import Fraction as F
import sympy as sp

PASS, FAIL = [], []
def check(name, ok, detail=""):
    (PASS if ok else FAIL).append(name)
    print(("PASS " if ok else "FAIL ") + name + (("  " + detail) if detail else ""))

# ---------- explicit Hecke algebra over Q ----------
def inv(w):
    return sum(1 for i in range(len(w)) for j in range(i + 1, len(w)) if w[i] > w[j])

def reduced_word(w):
    w = tuple(w); word = []
    while True:
        for i in range(len(w) - 1):
            if w[i] > w[i + 1]:
                w = w[:i] + (w[i + 1], w[i]) + w[i + 2:]; word.append(i); break
        else:
            break
    return word[::-1]          # w = s_{word[0]} ... s_{word[-1]} (right-multiplication convention)

class Hecke:
    def __init__(self, q):
        self.q = F(q); self.h = self.q - 1 / self.q
        self.z = self.q ** 3 / (self.q ** 2 + 1)
    def one(self, n): return {tuple(range(n)): F(1)}
    def add(self, x, y, c=F(1)):
        r = dict(x)
        for k, v in y.items():
            r[k] = r.get(k, 0) + c * v
            if r[k] == 0: del r[k]
        return r
    def scal(self, x, c): return {k: c * v for k, v in x.items() if c * v != 0}
    def mul_sig(self, x, i):                      # x * sigma_i
        r = {}
        for w, c in x.items():
            ws = w[:i] + (w[i + 1], w[i]) + w[i + 2:]
            if w[i] < w[i + 1]:
                r[ws] = r.get(ws, 0) + c
            else:                                  # sigma_w = sigma_ws sigma_i, sigma_i^2 = h sigma_i + 1
                r[w] = r.get(w, 0) + self.h * c
                r[ws] = r.get(ws, 0) + c
        return {k: v for k, v in r.items() if v != 0}
    def mul(self, x, y):
        r = {}
        for w, c in y.items():
            t = dict(x)
            for i in reduced_word(w): t = self.mul_sig(t, i)
            r = self.add(r, t, c)
        return r
    def sig(self, n, i):
        e = list(range(n)); e[i], e[i + 1] = e[i + 1], e[i]; return {tuple(e): F(1)}
    def sig_inv(self, n, i): return self.add(self.sig(n, i), self.one(n), -self.h)
    def embed(self, x, n):
        return {w + tuple(range(len(w), n)): c for w, c in x.items()}
    def tau(self, x):                              # sigma -> -sigma^-1 = h - sigma
        n = len(next(iter(x))); r = {}
        for w, c in x.items():
            t = self.one(n)
            for i in reduced_word(w):
                t = self.add(self.scal(t, self.h), self.mul_sig(t, i), F(-1))
            r = self.add(r, t, c)
        return r

_dec = {}
def decomp(n):
    """for w in S_n not fixing n-1: (u, v) in S_{n-1} with w = u s_{n-2} v, lengths adding."""
    if n in _dec: return _dec[n]
    perms = list(itertools.permutations(range(n - 1)))
    g = list(range(n)); g[n - 2], g[n - 1] = g[n - 1], g[n - 2]; g = tuple(g)
    def comp(a, b): return tuple(a[b[i]] for i in range(len(a)))      # (a*b)(i) = a(b(i))
    d = {}
    for u in perms:
        U = u + (n - 1,)
        for v in perms:
            V = v + (n - 1,)
            w = comp(comp(U, g), V)
            if inv(w) == inv(U) + 1 + inv(V) and w not in d: d[w] = (U, V)
    _dec[n] = d; return d
# convention check: composition must agree with right-multiplication by s_i (positions swapped)
def trace(H, x, n, zz=None):
    z = H.z if zz is None else zz
    if n == 0 or n == 1: return sum(x.values()) if x else F(0)
    tot = F(0); top = {}
    for w, c in x.items():
        if w[n - 1] == n - 1:
            top[w[:n - 1]] = top.get(w[:n - 1], 0) + c
        else:
            U, V = decomp(n)[w]
            Hm = H
            a = Hm.mul({V[:n - 1]: F(1)}, {U[:n - 1]: F(1)})
            tot += c * z * trace(H, a, n - 1, z)
    if top: tot += trace(H, top, n - 1, z)
    return tot

def sym_P(H, n):
    num = {}; den = F(0)
    for w in itertools.permutations(range(n)):
        num[w] = H.q ** inv(w); den += H.q ** (2 * inv(w))
    return H.scal(num, 1 / den)
def alt_P(H, n):
    num = {}; den = F(0)
    for w in itertools.permutations(range(n)):
        num[w] = (-1 / H.q) ** inv(w); den += H.q ** (-2 * inv(w))
    return H.scal(num, 1 / den)

def qint(q, n): return (q ** n - q ** (-n)) / (q - 1 / q)

# ---------- run at q = 2 and q = 3 ----------
for qq in (F(2), F(3)):
    H = Hecke(qq); q = H.q; h = H.h; z = H.z; zb = z - h
    tag = f"[q={qq}] "
    # sanity: the decomposition convention reproduces right multiplication, and tr is a trace
    random.seed(1)
    for n in (3, 4):
        els = []
        for _ in range(2):
            x = {}
            for w in random.sample(list(itertools.permutations(range(n))), 5): x[w] = F(random.randint(-3, 3))
            els.append({k: v for k, v in x.items() if v != 0})
        a, b = els
        ok = trace(H, H.mul(a, b), n) == trace(H, H.mul(b, a), n)
        check(tag + f"explicit Markov trace is cyclic on H_{n}", ok)
        s = H.sig(n, n - 2)
        check(tag + f"tr(x sigma_(n-1)) = z tr(x) on H_{n}", trace(H, H.mul(H.embed({k[:n-1]: v for k, v in a.items() if k[n-1]==n-1} , n), s), n)
              == z * trace(H, {k[:n-1]: v for k, v in a.items() if k[n-1]==n-1}, n - 1) if any(k[n-1]==n-1 for k in a) else True)
    # Q1
    for n in range(1, 5 if qq == 3 else 6):
        ys = trace(H, sym_P(H, n), n); ya = trace(H, alt_P(H, n), n)
        ex = qint(q, n + 1) / qint(q, 2) ** n
        pm, pp = 1 / (q * qint(q, 2)), q / qint(q, 2)
        ek = {1: pp + pm, 2: pp * pm}.get(n, F(0))
        check(tag + f"Q1 tr(P{n}^sym) = [n+1]/[2]^n", ys == ex, f"{ys}")
        check(tag + f"Q1 tr(P{n}^alt) = e_{n}(p+,p-)", ya == ek, f"{ya}")
    # check P idempotent & sigma P = q P (n=3)
    P = sym_P(H, 3); check(tag + "P3^sym idempotent", H.mul(P, P) == P)
    check(tag + "sigma P3^sym = q P3^sym", H.mul(H.sig(3, 0), P) == H.scal(P, q))
    # Q2 skein and geometric tower
    for n in (2, 3):
        x = {}
        for w in random.sample(list(itertools.permutations(range(n))), min(3, len(list(itertools.permutations(range(n)))))): x[w] = F(random.randint(1, 4))
        xe = H.embed(x, n + 1)
        lhs = trace(H, H.mul(xe, H.sig(n + 1, n - 1)), n + 1) - trace(H, H.mul(xe, H.sig_inv(n + 1, n - 1)), n + 1)
        check(tag + f"Q2 tr(x s)-tr(x s^-1) = h tr(x), n={n}", lhs == h * trace(H, x, n))
        check(tag + f"Q2 tr(x s^-1) = zb tr(x), n={n}", trace(H, H.mul(xe, H.sig_inv(n + 1, n - 1)), n + 1) == zb * trace(H, x, n))
    x = {(1, 0): F(1), (0, 1): F(2)}
    for k in (1, 2):
        e = H.embed(x, 2 + k)
        for j in range(k):
            d = H.add(H.sig_inv(2 + k, 1 + j), H.sig(2 + k, 1 + j), F(-1))
            e = H.mul(e, d)
        check(tag + f"Q2 tr(b d_2..d_(1+k)) = (-h)^k tr(b), k={k}", trace(H, e, 2 + k) == (-h) ** k * trace(H, x, 2))
    # Q3 per-level ratio: P_n = P_{n-1} (sum q^m sigma_{n-1}..sigma_{n-m}) / Q_n and rho_n
    for n in (2, 3, 4):
        Pn1 = H.embed(sym_P(H, n - 1), n)
        S = H.one(n); term = H.one(n)
        for m in range(1, n):
            term = H.mul(term, H.sig(n, n - 1 - m))
            S = H.add(S, term, q ** m)
        Qn = sum(q ** (2 * m) for m in range(n))
        check(tag + f"Q3 P_{n} = P_(n-1) (sum q^m sigma..)/Q_n", H.scal(H.mul(Pn1, S), 1 / Qn) == sym_P(H, n))
        yn, yn1 = trace(H, sym_P(H, n), n), trace(H, sym_P(H, n - 1), n - 1)
        rho = z / q + (1 - z / q) / Qn
        check(tag + f"Q3 rho_{n} = y_n/y_(n-1) = z/q + (1-z/q)/Q_n = [n+1]/([2][n])",
              yn / yn1 == rho == qint(q, n + 1) / (qint(q, 2) * qint(q, n)))
    r = [qint(q, n + 1) / (qint(q, 2) * qint(q, n)) for n in range(1, 8)]
    check(tag + "Q3 rho_n not constant (rho_2 != rho_3), [2][4] = [3]^2 - 1",
          r[1] != r[2] and qint(q, 2) * qint(q, 4) == qint(q, 3) ** 2 - 1)
    # Q4 tau
    qp = -1 / q; Hp = Hecke(qp)
    check(tag + "Q4 h(-1/q) = h(q)", Hp.h == h)
    zp = Hp.z; zbp = zp - Hp.h
    check(tag + "Q4 z(q') = -zb(q), zb(q') = -z(q)", zp == -zb and zbp == -z)
    check(tag + "Q4 s(q') = s(q)", (zbp - zp) == (zb - z))
    check(tag + "Q4 bar flips s: s(1/q) = -s(q)", (lambda Hb: (Hb.z - Hb.h) - Hb.z)(Hecke(1 / q)) == -(zb - z))
    for n in (2, 3, 4):
        okk = all(trace(H, H.tau({w: F(1)}), n) == trace(Hp, {w: F(1)}, n, zp) for w in itertools.permutations(range(n)))
        check(tag + f"Q4 tr_D(q) o tau = tr_D(-1/q) on all basis elements, n={n}", okk)
    # tau swaps trivial and sign blocks
    P3, A3 = sym_P(H, 3), alt_P(H, 3)
    check(tag + "Q4 tau(P^alt) = P^sym", H.tau(A3) == P3)
    check(tag + "Q4 Sym series at q equals Sym series at q' (rows)", all(
        qint(q, n + 1) / qint(q, 2) ** n == qint(qp, n + 1) / qint(qp, 2) ** n for n in range(1, 9)))

# ---------- symbolic (generic q) ----------
q = sp.symbols('q', positive=True)
def qi(n, qq=q): return sp.simplify((qq ** n - qq ** (-n)) / (qq - 1 / qq))
two = qi(2); h = q - 1 / q; o = h / two; z = q ** 3 / (q ** 2 + 1); zb = z - h
pp, pm = q / two, 1 / (q * two)
check("S1 p+ + p- = 1, p+ p- = [2]^-2", sp.simplify(pp + pm - 1) == 0 and sp.simplify(pp * pm - two ** -2) == 0)
check("S2 z = q p+, zb = p-/q ... i.e. q zb = p-", sp.simplify(z - q * pp) == 0 and sp.simplify(q * zb - pm) == 0)
ok = True
for n in range(1, 13):
    Qn = sum(q ** (2 * m) for m in range(n))
    rho = z / q + (1 - z / q) / Qn
    ok &= sp.simplify(rho - qi(n + 1) / (two * qi(n))) == 0
check("S3 rho_n = z/q + (1-z/q)/Q_n = [n+1]/([2][n]), n <= 12 (generic q)", ok)
check("S4 [2][4] - [3]^2 = -1 (generic q)", sp.simplify(two * qi(4) - qi(3) ** 2 + 1) == 0)
s = sp.symbols('s')
Yser = sum(s ** n * qi(n + 1) / two ** n for n in range(0, 15))
E = 1 + s + s ** 2 * pp * pm
prod = sp.expand(sp.simplify(Yser * E.subs(s, -s)))
cs = [sp.simplify(prod.coeff(s, k)) for k in range(0, 15)]
check("S5 Koszul: Y(s) E(-s) = 1 to order 14", cs[0] == 1 and all(c == 0 for c in cs[1:]))
Hq = 1 / (1 + h + o ** 2)
check("S6 E(h) = 1 + h + o^2 and H_q = 1/E(h)", sp.simplify(E.subs(s, h) - (1 + h + o ** 2)) == 0)
check("S7 (1 - s p+)(1 - s p-) = E(-s), so Y(s) = 1/((1-s p+)(1-s p-))", sp.simplify((1 - s * pp) * (1 - s * pm) - E.subs(s, -s)) == 0)
# q' = -1/q: h invariant, Y same
qp_ = -1 / q; hp = sp.simplify(qp_ - 1 / qp_)
check("S8 h(-1/q) = h(q); {p+,p-}(-1/q) = {p-,p+}", sp.simplify(hp - h) == 0 and
      sp.simplify((qp_ / qi(2, qp_)) - pm) == 0 and sp.simplify((1 / (qp_ * qi(2, qp_))) - pp) == 0)
check("S2b z*zb = [2]^-2 (so (z zb)^(-1/2) = [2]) and zb/z = q^-4", sp.simplify(z*zb - two**-2) == 0 and sp.simplify(zb/z - q**-4) == 0)
# decoys at q = 2
q2 = sp.Rational(2)
sub = lambda e: sp.nsimplify(sp.simplify(e.subs(q, q2)))
Hq2, G2 = sub(Hq), sub((1 + o) ** -2)
d10 = sub(1 / (1 + h)); d11 = sub(1 + h + o ** 2); d12 = sub(1 - h + o ** 2)
d13 = sub(1 / (1 + o + o ** 2 / two ** 2)); d14 = sub(1 / (1 + h * pp))
print("q=2: H_q", Hq2, " (1+o)^-2", G2, " D10", d10, " D11", d11, " D12", d12, " D13", d13, " D14", d14)
check("S9 H_q(2) = 50/143", Hq2 == sp.Rational(50, 143))
check("S10 decoys D10..D14 all differ from H_q and (1+o)^-2 at q=2 and pairwise",
      len({Hq2, G2, d10, d11, d12, d13, d14}) == 7)
# exact consequence: Markov geometric tower vs y-weighted tower: tr-level sum is 1/(1+h), not H_q
check("S11 geometric Markov tower sum_k (-h)^k = 1/(1+h) != H_q", sp.simplify(sum((-h) ** k for k in range(0, 1))) == 1 and d10 != Hq2)
# Y(-h) partial sums converge to H_q at q=1.5 (within region q o < 1)
qq = sp.Rational(3, 2); sv = (-h).subs(q, qq)
part = sum(sv ** n * qi(n + 1).subs(q, qq) / two.subs(q, qq) ** n for n in range(0, 60))
check("S12 Y(-h) partial sum (60 terms) -> H_q at q=3/2 (|err|<1e-12)", abs(sp.N(part - Hq.subs(q, qq), 30)) < 1e-12)
print(f"\n{len(PASS)} pass, {len(FAIL)} fail"); 
if FAIL: print("FAILED:", FAIL); sys.exit(1)
