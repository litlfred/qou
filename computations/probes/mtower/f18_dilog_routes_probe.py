"""Front F18 (epic qou-mfx2): four dilog routes to close M_tower gaps.

Pre-registration: computations/probes/mtower/f18_preregistration.md (committed first).
Route 4 (multi-slot quantum-cluster dilog = Nahm sum), route 1 (modularity), route 2 (pentagon /
quantum exponential), route 3 (volume). mpmath at 50 dps, sympy exact; no float64. AME is a
diagnostic only.

Run from the repository root:
    python3 computations/probes/mtower/f18_dilog_routes_probe.py
"""
import sys
from itertools import combinations, product
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parents[1]))
import f10m_probe as M  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402

from qou_substrate.precision import set_compute_dps
set_compute_dps(max(50, mp.mp.dps))
q = mp.mpf(M.q)
h = q - 1 / q
p = q ** -2
lnq = mp.log(q)
OK = []


def e(v, d=8):
    return mp.nstr(v, d)


def check(name, cond):
    OK.append((name, bool(cond)))
    print(f"  [{'PASS' if cond else 'FAIL'}] {name}")


# ---------- one-slot objects ----------
def E1(x, J=400):
    """E(x) = prod_m (1 + x q^-(2m+1)) = sum_j p^{j^2/2} x^j/(p;p)_j."""
    out = mp.mpf(1)
    m = 0
    while True:
        t = x * q ** (-(2 * m + 1))
        out *= 1 + t
        if abs(t) < mp.mpf(10) ** -(mp.mp.dps + 5):
            return out
        m += 1


def f(x):
    return h * mp.log(E1(x))


def pochs(J):
    out = [mp.mpf(1)]
    for j in range(1, J + 1):
        out.append(out[-1] * (1 - p ** j))
    return out


# ---------- route 4: Nahm-sum multi-slot functional ----------
def nahm(xs, Lam, J):
    """Phi_Lam(x) = sum_j p^{1/2 j^T (I+Lam) j} x^j / prod (p;p)_{j_i}  (direct, n <= 4)."""
    n = len(xs)
    P = pochs(J)
    a = [[xs[i] ** j / P[j] for j in range(J + 1)] for i in range(n)]
    tot = mp.mpf(0)
    for js in product(range(J + 1), repeat=n):
        ex = mp.mpf(0)
        for i in range(n):
            ex += mp.mpf(js[i]) ** 2 / 2
            for l in range(i + 1, n):
                ex += Lam[i][l] * js[i] * js[l]
        t = p ** ex
        for i in range(n):
            t *= a[i][js[i]]
        tot += t
    return tot


def nahm_uniform(xs, lam, J):
    """Uniform all-pair coupling: exponent = (1-lam)/2 sum j^2 + lam/2 N^2; group by N = sum j."""
    P = pochs(J)
    poly = [mp.mpf(1)]
    for x in xs:
        g = [p ** (mp.mpf(1 - lam) * j * j / 2) * x ** j / P[j] for j in range(J + 1)]
        new = [mp.mpf(0)] * (len(poly) + J)
        for a_, ca in enumerate(poly):
            if ca == 0:
                continue
            for b_, cb in enumerate(g):
                new[a_ + b_] += ca * cb
        poly = new
    return mp.fsum(p ** (mp.mpf(lam) * N * N / 2) * c for N, c in enumerate(poly))


NUC = {"2H": "pn", "3H": "pnn", "3He": "ppn", "4He": "ppnn"}
AME = {"3H": mp.mpf("3.81"), "3He": mp.mpf("3.47"), "4He": mp.mpf("12.72")}


def binding_table(xv, lam, J, label):
    lnE = {Y: mp.log(E1(xv[Y])) for Y in "pn"}
    Bsub = {}

    def B(spec):
        if len(spec) < 2:
            return mp.mpf(0)
        if spec not in Bsub:
            Phi = nahm_uniform([xv[c] for c in spec], lam, J)
            Bsub[spec] = h * (mp.fsum(lnE[c] for c in spec) - mp.log(Phi))
        return Bsub[spec]

    out = {}
    for nm, spec in NUC.items():
        out[nm] = B(spec)
    # per-subset Ursell for 4He (ppnn)
    spec = NUC["4He"]
    u = {}
    for s in range(2, 5):
        for S in combinations(range(4), s):
            u[S] = mp.fsum((-1) ** (s - len(T)) * B("".join(spec[i] for i in T))
                           for t in range(2, s + 1) for T in combinations(S, t))
    us = {s: [u[S] for S in u if len(S) == s] for s in (2, 3, 4)}
    print(f"  {label}, lambda = {lam}: B(2H) = {e(out['2H'])}, B(3H) = {e(out['3H'])}, "
          f"B(3He) = {e(out['3He'])}, B(4He) = {e(out['4He'])}")
    print("     ratios 3H/2H, 3He/2H, 4He/2H = " +
          ", ".join(e(out[k] / out["2H"], 5) for k in ("3H", "3He", "4He")) + "   (AME 3.81, 3.47, 12.72)")
    print("     4He Ursell per subset: u2 = [" + ", ".join(e(v, 5) for v in us[2]) + "]")
    print("                            u3 = [" + ", ".join(e(v, 5) for v in us[3]) + "]")
    print(f"                            u4 = {e(us[4][0], 5)}")
    return out, us


def route4():
    print("\n=== Route 4: multi-slot quantum-cluster dilog (Nahm sum of the ordered Psi-product) ===")
    # M0: the Weyl-symbol identity behind the construction: X_i^a X_l^b = q^{ab eps}[X^{a e_i + b e_l}],
    # so the symbol of E(X_1)E(X_2) is the Nahm sum with Lam_12 = eps_12 (checked exactly below).
    Q, a, b, eps = sp.symbols("q a b eps", positive=True)
    # symbol of X1^a X2^b with X1 X2 = q^{2 eps} X2 X1: Weyl-ordered [X^(a,b)] = q^{-ab eps} X1^a X2^b
    # => X1^a X2^b = q^{ab eps} [X^(a,b)];  q^{ab eps} = p^{-ab eps/2}... with p = q^-2 this is p^{-ab eps/2}.
    # Our Nahm exponent uses p^{Lam ab}; hence Lam = -eps/2 in the q^2-torus; for X_i X_l = q^{2 eps} X_l X_i
    # with the q-torus normalisation X_i X_l = q^{-4 Lam} X_l X_i.  Record the dictionary:
    print("  dictionary: Lam_il = -eps_il/2 for X_i X_l = q^{2 eps_il} X_l X_i (ordered product i < l)")
    check("M0 Weyl factor: q^{a b eps} == p^{-a b eps/2}", sp.simplify(Q ** (a * b * eps) - (Q ** -2) ** (-a * b * eps / 2)) == 0)

    # M1: cluster decomposition (block-diagonal Lam factorises), numerically on 2 + 1 slots
    xs = [mp.mpf("0.3"), mp.mpf("0.2"), mp.mpf("0.25")]
    Lam = [[0, mp.mpf("0.5"), 0], [0, 0, 0], [0, 0, 0]]
    lhs = nahm(xs, Lam, 28)
    rhs = nahm(xs[:2], [[0, mp.mpf("0.5")], [0, 0]], 28) * nahm([xs[2]], [[0]], 28)
    check("M1 cluster decomposition: Phi(block) = product (|diff| < 1e-40)", abs(lhs - rhs) < mp.mpf(10) ** -40)
    check("M1 one slot: Nahm(x, A=1) = E(x)", abs(nahm([xs[0]], [[0]], 60) - E1(xs[0])) < mp.mpf(10) ** -40)

    # M6: canonicity of eps from a braid word: antisymmetric over/under count = inversion parity
    def eps_from_word(word, n):
        pos = list(range(n))  # pos[k] = strand at position k
        ep = [[0] * n for _ in range(n)]
        for g in word:
            k = abs(g) - 1
            L, R = pos[k], pos[k + 1]
            ep[L][R] += 1
            ep[R][L] -= 1
            pos[k], pos[k + 1] = R, L
        return ep, pos
    pure = [[1, 1], [1, 2, 2, 1], [1, -2, 1, -2, 1, -2], [1, 2, 1, 2, 1, 2]]
    allzero = all(all(v == 0 for row in eps_from_word(w, 3)[0] for v in row)
                  for w in pure if eps_from_word(w, 3)[1] == [0, 1, 2])
    check("M6 over/under eps vanishes on every pure test braid (incl. full twist, Borromean)", allzero)
    ep, _ = eps_from_word([1, 2, 1], 3)
    ep2, _ = eps_from_word([2, 1, 2], 3)
    check("M6 eps respects the braid relation (s1s2s1 vs s2s1s2)", ep == ep2)
    check("M6 eps of s1 s1^-1 = 0 (Reidemeister II)", all(v == 0 for r in eps_from_word([1, -1], 2)[0] for v in r))

    # M2: convexity sign rule, numerically: per-nucleon uniform lambda > 0 and < 0, small x
    # M3/M5: the nucleus table at the two charts
    xdef = {Y: 1 / M.Rdef(*M.WORDS[Y], 1) for Y in "pn"}
    xbar = {Y: 1 / M.Rstar(*M.WORDS[Y], 1) for Y in "pn"}
    xdef = {k: mp.mpf(v) for k, v in xdef.items()}
    xbar = {k: mp.mpf(v) for k, v in xbar.items()}
    print(f"  charts (k = 1): def x_p = {e(xdef['p'])}, x_n = {e(xdef['n'])};  bar x_p = {e(xbar['p'])}, x_n = {e(xbar['n'])}")
    res = {}
    for label, xv in (("def chart 1/R^", xdef), ("bar chart 1/R*", xbar)):
        for lam in (mp.mpf(1), mp.mpf("0.5"), mp.mpf("-0.5"), mp.mpf(-1)):
            # positive definiteness of I + lam(J - I) on n = 4: eigenvalues 1 - lam, 1 + 3 lam
            if 1 + 3 * lam <= 0 or 1 - lam < 0:
                print(f"  {label}, lambda = {lam}: Nahm matrix not positive semidefinite for n = 4 (eigenvalue 1+3lam = {e(1+3*lam,3)}) -> 4He sum DIVERGES; not computed")
                res[(label, lam)] = None
                continue
            if 1 - lam == 0 and max(xv.values()) >= 1:
                print(f"  {label}, lambda = 1: needs x < 1 per slot for the j-direction sums; x_n = {e(xv['n'])} -> DIVERGES")
                res[(label, lam)] = None
                continue
            J = 70 if label.startswith("bar") else 45
            out, us = binding_table(xv, lam, J, label)
            out2, _ = binding_table(xv, lam, J + 15, label + " (J+15 check)") if lam == mp.mpf("0.5") and label.startswith("def") else (None, None)
            if out2:
                check("truncation stable at J vs J+15 (1e-30)", abs(out["4He"] - out2["4He"]) < mp.mpf(10) ** -30)
            res[(label, lam)] = (out, us)
    # decision (c): u4 > u3 > 0 in both charts for some lambda
    passes = [k for k, v in res.items() if v and min(v[1][3]) > 0 and v[1][4][0] > max(v[1][3])]
    print(f"  (c) u4 > u3 > 0 holds for: {passes if passes else 'NONE'}")
    signs3 = [(k[0], e(k[1], 2), "u3<0" if max(v[1][3]) < 0 else "u3>=0 somewhere") for k, v in res.items() if v]
    print(f"  u3 sign by case: {signs3}")
    check("M2 sign rule: every convergent uniform case has all u3 < 0", all(max(v[1][3]) < 0 for v in res.values() if v))

    # M5: extensivity of the all-pair coupling: B(A identical nucleons)/pairs at lambda = 1/2, def chart x_p
    print("  M5 extensivity, lambda = 1/2, A identical p-slots (def chart):")
    prev = None
    for A in range(2, 7):
        Phi = nahm_uniform([xdef["p"]] * A, mp.mpf("0.5"), 45)
        BA = h * (A * mp.log(E1(xdef["p"])) - mp.log(Phi))
        print(f"     A = {A}: B = {e(BA)}, B/A = {e(BA / A)}, B/C(A,2) = {e(BA / (A * (A - 1) / 2))}")

    # M4: per-bond variant on 3 nucleons: bonds 12, 13, 23 coupled pairwise (all share a nucleon)
    print("  M4 per-bond variant, 3 nucleons (triangle of bonds), x_b = def x_p (illustrative):")
    for lam in (mp.mpf("0.5"), mp.mpf("-0.5")):
        xb = [xdef["p"]] * 3
        Phi3 = nahm(xb, [[0, lam, lam], [0, 0, lam], [0, 0, 0]], 30)
        u3 = h * (3 * mp.log(E1(xdef["p"])) - mp.log(Phi3))
        print(f"     lambda = {lam}: first-order 3-body u3 = {e(u3)} (sign {'+' if u3 > 0 else '-'}; prediction sign(lambda))")
        check(f"M4 per-bond u3 has the sign of lambda = {lam}", (u3 > 0) == (lam > 0))
    # M4 4-body: 4He per-bond (6 bonds); connected u4 needs two edges on a path -> second order, negative
    print("     4He per-bond u4: leading order is a product of two bond-bond edges along a path of 4 nucleons,")
    print("     i.e. second order, coefficient -h (ln p)^2 lam^2 <j><j>Var(j) < 0 for either sign: predicted u4 < 0.")

    # Exploratory (flagged post-registration): oriented 3-cycle eps (ordered product gives Lam mixed signs)
    print("  exploratory (not pre-registered): oriented 3-cycle eps -> Lam = (+1/2, +1/2, -1/2) in order (1,2,3):")
    xs3 = [xdef["p"], xdef["n"], xdef["n"]]
    mix = [[0, mp.mpf("0.5"), mp.mpf("-0.5")], [0, 0, mp.mpf("0.5")], [0, 0, 0]]
    lnE = [mp.log(E1(x)) for x in xs3]

    def Bsub(idx):
        if len(idx) < 2:
            return mp.mpf(0)
        L2 = [[mix[i][l] for l in idx] for i in idx]
        return h * (mp.fsum(lnE[i] for i in idx) - mp.log(nahm([xs3[i] for i in idx], L2, 30)))
    b12, b13, b23, b123 = Bsub([0, 1]), Bsub([0, 2]), Bsub([1, 2]), Bsub([0, 1, 2])
    u3m = b123 - b12 - b13 - b23
    print(f"     u2 = {e(b12)}, {e(b13)}, {e(b23)};  u3 = {e(u3m)}  (one pair anti-binds; order-dependent)")
    return res


# ---------- route 1: modularity ----------
def route1():
    print("\n=== Route 1: modularity ===")
    tau = mp.mpc(0, lnq / mp.pi)  # p = e^{2 pi i tau}
    def eta(t):
        qq = mp.exp(2j * mp.pi * t)
        return mp.exp(2j * mp.pi * t / 24) * mp.qp(qq)
    weber = lambda t: eta(t) ** 2 / (eta(t / 2) * eta(2 * t))
    E1v = E1(mp.mpf(1))
    lhs = E1v * p ** (-mp.mpf(1) / 48)
    check("N1 E(1) = p^{1/48} f_Weber(tau) (|diff| < 1e-40)", abs(lhs - weber(tau)) < mp.mpf(10) ** -40)
    check("N1 Weber f is S-invariant: f(-1/tau) = f(tau)", abs(weber(-1 / tau) - weber(tau)) < mp.mpf(10) ** -35)
    f1_closed = h * (mp.pi ** 2 / (24 * lnq) - lnq / 24)
    tail = mp.exp(-mp.pi ** 2 / lnq)
    print(f"  f(1) = {e(f(mp.mpf(1)), 30)};  closed form h(pi^2/(24 ln q) - ln q/24) = {e(f1_closed, 30)}")
    print(f"  dual-nome remainder e^(-pi^2/ln q) = {e(tail, 4)}")
    check("N1 f(1) = h(pi^2/(24 ln q) - ln q/24) + O(e^{-pi^2/ln q})", abs(f(mp.mpf(1)) - f1_closed) < 10 * h * tail)
    # N2: the def-trace cable sum is rational in q
    Q, y = sp.symbols("q y", positive=True)
    qint = lambda n: (Q ** n - Q ** -n) / (Q - 1 / Q)
    Y = y / qint(2)
    closed = 1 / ((1 - Q * Y) * (1 - Y / Q))
    ser = sp.series(closed, y, 0, 6).removeO()
    direct = sum(qint(j + 1) / qint(2) ** j * y ** j for j in range(6))
    check("N2 sum_j tau(P_j) y^j = 1/((1 - qY)(1 - Y/q)), Y = y/[2] (rational in q)", sp.simplify(sp.expand(ser - direct)) == 0)
    # N3: orientation: f(x) + f(1/x) - 2 f(1) - h ln^2 x/(4 ln q) is O(dual nome)
    for xv in (mp.mpf("0.2475"), mp.mpf("1.69"), mp.mpf("5")):
        r = f(xv) + f(1 / xv) - 2 * f(mp.mpf(1)) - h * mp.log(xv) ** 2 / (4 * lnq)
        print(f"  x = {e(xv, 5)}: f(x)+f(1/x) - 2f(1) - h ln^2x/(4 ln q) = {e(r, 4)};  f(x) - f(1/x) = {e(f(xv) - f(1 / xv), 10)}")
        check(f"N3 Gaussian inversion exact to the dual nome at x = {e(xv, 4)}", abs(r) < mp.mpf(10) ** -30)


# ---------- route 2: pentagon / quantum exponential ----------
def route2():
    print("\n=== Route 2: pentagon / quantum exponential ===")
    Qs = sp.symbols("Q", positive=True)  # U V = Q V U
    N = 6
    # (U+V)^n in normal order U^k V^(n-k): coefficient binom(n,k) in Q^-1 ... derive by noncommutative expansion
    def normal_order_power(n):
        terms = {(): 1}
        for _ in range(n):
            new = {}
            for w, c in terms.items():
                for L in "UV":
                    new[w + (L,)] = new.get(w + (L,), 0) + c
            terms = new
        out = {}
        for w, c in terms.items():
            inv = sum(1 for i in range(len(w)) for j in range(i + 1, len(w)) if w[i] == "V" and w[j] == "U")
            k = w.count("U")
            out[k] = out.get(k, 0) + c * Qs ** (-inv)  # V U = Q^-1 U V
        return out
    c = sp.symbols("c1")
    coeffs = [sp.Integer(1), c]
    ok = True
    for n in range(2, N + 1):
        no = normal_order_power(n)
        cn = sp.simplify(coeffs[1] * coeffs[n - 1] / no[1])  # from the k = 1 term
        coeffs.append(cn)
        for k in range(0, n + 1):
            if sp.simplify(cn * no[k] - coeffs[k] * coeffs[n - k]) != 0:
                ok = False
    check("P1 E(U+V) = E(U)E(V) (UV = Q VU) has a unique solution given c1, consistent for all k, n <= 6", ok)
    # identify: c_n = c1^n / [n]_{Q^-1}!  with [n]_t! = prod (1 - t^i)/(1 - t)
    t = 1 / Qs
    ident = all(sp.simplify(coeffs[n] - c ** n * sp.prod([(1 - t) / (1 - t ** i) for i in range(1, n + 1)])) == 0
                for n in range(1, N + 1))
    check("P1 c_n = c1^n (1-t)^n/(t;t)_n, t = Q^-1: Euler's 1/(x;t)_inf exponential", ident)
    # the opposite ordering (UV = Q^-1 VU) gives t = Q: (1-Q)^n/(Q;Q)_n = Q^{n(n+1)/2}... (-x;Q^-1) type
    tt = Qs
    opp = [c ** n * sp.prod([(1 - tt) / (1 - tt ** i) for i in range(1, n + 1)]) for n in range(N + 1)]
    pq = 1 / Qs
    other = [c ** n * (1 - tt) ** n * (-1) ** n * pq ** (n * (n + 1) // 2) / sp.prod([(1 - pq ** i) for i in range(1, n + 1)]) for n in range(N + 1)]
    check("P1 reversed ordering gives the other Euler exponential, p^{n(n+1)/2}/(p;p)_n with p = Q^-1 (our E-type)",
          all(sp.simplify(opp[n] - other[n]) == 0 for n in range(N + 1)))
    print("  => the level product of E (per-level additivity of f) is DERIVED from the quantum-exponential law,")
    print("     and the ORDER of the Weyl pair selects (-x;p)_inf [f = -Li2^q(-x)] vs 1/(x;p)_inf [Li2^q(x)]:")
    print("     the pentagon converts the polylog SIGN into an ordering, not the x <-> 1/x orientation.")


# ---------- route 3: volume ----------
def route3():
    print("\n=== Route 3: Bloch-Wigner / volume ===")
    w = mp.exp(1j * mp.pi / 3)
    D = mp.im(mp.polylog(2, w)) + mp.arg(1 - w) * mp.log(abs(w))
    vol41 = 2 * D
    print(f"  Vol(4_1) = 2 D(e^(i pi/3)) = {e(vol41, 20)};  Re Li2(e^(i pi/3)) = {e(mp.re(mp.polylog(2, w)), 20)} = pi^2/36 = {e(mp.pi**2/36, 20)}")
    check("V2 Re Li2(e^{i pi/3}) = pi^2/36", abs(mp.re(mp.polylog(2, w)) - mp.pi ** 2 / 36) < mp.mpf(10) ** -40)
    # f at complex fugacity x = -w: f(-w) = h sum ln(1 - w q^-(2m+1)) -> -Li2(w) as h -> 0 (h/(2 ln q) -> 1)
    fq = h * mp.fsum(mp.log(1 - w * q ** (-(2 * m + 1))) for m in range(4000))
    cl = -mp.polylog(2, w)
    print(f"  q0: f(-e^(i pi/3)) = {e(fq, 15)};  classical -Li2(e^(i pi/3)) = {e(cl, 15)}")
    print(f"  -2 Im f_q0(-w) = {e(-2 * mp.im(fq), 15)} vs Vol(4_1) = {e(vol41, 15)} (ratio {e(-2 * mp.im(fq) / vol41, 12)})")
    for qq in (mp.mpf("1.01"), mp.mpf("1.001")):
        hh = qq - 1 / qq
        Mmax = int(60 / mp.log(qq)) + 10
        fv = hh * mp.fsum(mp.log(1 - w * qq ** (-(2 * m + 1))) for m in range(Mmax))
        print(f"     q = {qq}: -2 Im f(-w) = {e(-2 * mp.im(fv), 15)}")
    check("V1 classical limit: -2 Im f(-w) -> Vol(4_1) (q = 1.001 within 1e-3)",
          abs(-2 * mp.im((mp.mpf('1.001') - 1 / mp.mpf('1.001')) * mp.fsum(mp.log(1 - w * mp.mpf('1.001') ** (-(2 * m + 1))) for m in range(int(60 / mp.log(mp.mpf('1.001'))) + 10))) - vol41) < mp.mpf('1e-3'))
    print("  integers from dilog torsion identities are rationals times pi^2 (Rogers L at torsion Bloch elements);")
    print("  CS(4_1) = 0 (amphichiral): the real part of 4_1's complex volume carries no integer. Neither 12 nor the")
    print("  explicit factor 2 of m_p/m_e = 2(Vol/hbar_q^2)F_Bor - 12 is output; Vol = 2D(w) is the tetrahedron count.")


def main():
    print(f"q0 = {e(q, 25)}, h = {e(h, 15)}, p = q^-2 = {e(p, 15)}, ln q = {e(lnq, 15)}")
    route4()
    route1()
    route2()
    route3()
    npass = sum(1 for _, v in OK if v)
    print(f"\nSUMMARY: {npass}/{len(OK)} checks PASS")
    for nm, v in OK:
        if not v:
            print(f"  FAIL: {nm}")


if __name__ == "__main__":
    main()
