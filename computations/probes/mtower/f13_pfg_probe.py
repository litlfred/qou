"""F13: polylog <-> pexp <-> formal group, tied into one statement.

Owner, 2026-11-30: "do we have polylog,pexp and formal group tightened togheter?  leveraging
where we can?"  Brief: computations/probes/mtower/briefs/f13_polylog_pexp_formal_group.md.

Objects (h = q - 1/q, s = 1/q, Q = q^2):
  f(x) = h * sum_m ln(1 + x q^{-(2m+1)})      the tower polylog = -Li2^q(-x) (production f)
  E(x) = prod_m (1 + x q^{-(2m+1)})            the radial pexp; f = h ln E
  e_Q(y) = sum_n y^n / [n]_Q!                  [n]_Q = 1 + Q + ... + Q^{n-1}: the corpus
                                               divided powers y^(n) = y^n/qFact Q n
                                               (MathlibExt/HasseSchmidtAndQDividedPowerRMatrix.lean)
  log_Gm(t) = ln(1 + t)                        logarithm of the multiplicative formal group
                                               F(x, y) = x + y + xy (QOU/LiftingDescent/
                                               MultiplicativeFormalGroup.lean)

Hypotheses tested (brief H1-H3; H4 is the Lean/KG leverage map in the .out file):
  H1  f is the symmetric Jackson primitive of log_Gm: f(x) = Jackson int_0^x ln(1+t) dt/t.
  H2  E is an ordered product of commuting one-level transports (the abelian hol(w)).
  H3  E = e_{q^2}(x/h): the corpus divided-power exponential at parameter Q = q^2, argument x/h.
      It is group-like for the braided additive law: e(U+V) = e(U) e(V) when V U = Q U V.
      The Gm side enters through the q-log-derivative: E(qx) / E(x/q) = 1 + x.
  H3' (the brief's literal reading) "f is the log of a q-deformed Gm": tested via the formal
      group law F_f(x,y) = f^{-1}(f(x) + f(y)); reported whatever it gives.

Exact checks use sympy over Q(q); numbers use mpmath at COMPUTE_DPS at the proton pin q0.
No fitting, no float64 in reported numbers.

Run from the repository root:
    python3 computations/probes/mtower/f13_pfg_probe.py
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations"))
sys.path.insert(0, str(ROOT / "computations" / "substrate"))
from _precision import set_compute_dps  # noqa: E402

set_compute_dps()
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _li_2_q_util import load_q_50dps  # noqa: E402
import mass_at_3A_proper as M  # noqa: E402

q0 = load_q_50dps()[0]
h0 = q0 - 1 / q0
XS = [mp.mpf(3) / 10, mp.mpf(1), mp.mpf(2)]
NMAX = 12          # exact sympy degree
MTERMS = 4000      # truncation of the radial product: q0^{-2*4000} < 10^{-700}


def line(s=""):
    print(s)


def tol_str(v):
    return mp.nstr(v, 5)


# --------------------------------------------------------------------------- H1
line("== H1: f is the symmetric Jackson primitive of log_Gm(t) = ln(1+t) ==")
line("symmetric Jackson: J[g](x) = h * sum_m t_m g(t_m), nodes t_m = x q^{-(2m+1)}")


def f_tower(x):
    return h0 * mp.fsum(mp.log(1 + x * q0 ** (-(2 * m + 1))) for m in range(MTERMS))


def jackson(g, x):
    return h0 * mp.fsum((x * q0 ** (-(2 * m + 1))) * g(x * q0 ** (-(2 * m + 1)))
                        for m in range(MTERMS))


worst = mp.mpf(0)
for x in XS:
    a = f_tower(x)
    b = jackson(lambda t: mp.log(1 + t) / t, x)
    c = M.tower_term_li2q(x)                  # production f
    d = -mp.polylog(2, -x)                    # classical q -> 1 limit
    worst = max(worst, abs(a - b), abs(a - c))
    line(f"  x={mp.nstr(x, 3)}: f={mp.nstr(a, 30)}  |f-J|={tol_str(abs(a-b))}  "
         f"|f-code|={tol_str(abs(a-c))}  (-Li2(-x)={mp.nstr(d, 12)})")
line(f"  max residual {tol_str(worst)}")
# q-difference: x * D_q^sym f = log_Gm(x)
for x in XS:
    lhs = (f_tower(q0 * x) - f_tower(x / q0)) / h0
    line(f"  (f(qx)-f(x/q))/h - ln(1+x) at x={mp.nstr(x, 3)}: {tol_str(lhs - mp.log(1 + x))}")

line("  exact coefficients: Jackson int_0^x t^{n-1} d_q t = x^n/[n]_sym, so")
line("  f = sum_n (-1)^{n+1} x^n / (n [n]_sym)  vs  log_Gm = sum_n (-1)^{n+1} x^n / n")
qs = sp.symbols("q", positive=True)
hs = qs - 1 / qs


def qsym(n):
    return (qs ** n - qs ** (-n)) / (qs - 1 / qs)


ok = True
for n in range(1, NMAX + 1):
    # Verma-trace coefficient h * sum_m (q^{-(2m+1)})^n / n  in closed form
    verma = hs * qs ** (-n) / (1 - qs ** (-2 * n)) / n
    jack = 1 / (n * qsym(n))
    ok &= sp.simplify(verma - jack) == 0
line(f"  h*sum_m q^(-(2m+1)n)/n == 1/(n [n]_sym) for n=1..{NMAX}: {ok}")

# --------------------------------------------------------------------------- H2
line()
line("== H2: E = prod_m (1 + x q^{-(2m+1)}) is the abelian hol(w) along the framing levels ==")
line("  one-strand framing factor q^{-n-2w} at n=1, w=m gives q^{-(2m+1)} (F3f R1);")
line("  transports g_m = (1 + x q^{-(2m+1)}) eta are scalars, so hol is the ordered product.")
xs_ = sp.symbols("x")


def EN(xx, N):
    return sp.prod([1 + xx * qs ** (-(2 * m + 1)) for m in range(N)])


okc = True
for (Mw, Nw) in [(1, 1), (2, 3), (3, 2)]:
    lhs = EN(xs_, Mw + Nw)
    rhs = EN(xs_, Mw) * EN(xs_ * qs ** (-2 * Mw), Nw)
    okc &= sp.expand(lhs - rhs) == 0
line(f"  concatenation hol(w1++w2) = hol(w1)*hol(w2[x -> q^(-2|w1|) x]) exact (M,N small): {okc}")
for x in XS:
    for N in (50, 200, 1000):
        EN_ = mp.fprod(1 + x * q0 ** (-(2 * m + 1)) for m in range(N))
        line(f"  x={mp.nstr(x, 3)} N={N}: |h ln E_N - f| = {tol_str(abs(h0 * mp.log(EN_) - f_tower(x)))}")

# --------------------------------------------------------------------------- H3
line()
line("== H3: E = e_{q^2}(x/h), the corpus divided-power exponential (Q = q^2) ==")
Qs = qs ** 2


def qint(Qv, n):
    return sum(Qv ** i for i in range(n))


def qfact(Qv, n):
    return sp.prod([qint(Qv, j + 1) for j in range(n)])


def qbinom(Qv, n, k):
    if k < 0 or k > n:
        return 0
    return sp.cancel(qfact(Qv, n) / (qfact(Qv, k) * qfact(Qv, n - k)))


# (a) finite Rothe: prod_{k<N} (1 + Q^k z) = sum_n Q^{C(n,2)} [N,n]_Q z^n   (Lean: rothe)
zs, Qv = sp.symbols("z Q")
okr = True
for N in range(0, 8):
    lhs = sp.prod([1 + Qv ** k * zs for k in range(N)])
    rhs = sum(Qv ** sp.binomial(n, 2) * qbinom(Qv, N, n) * zs ** n for n in range(N + 1))
    okr &= sp.expand(sp.cancel(lhs - rhs)) == 0
line(f"  finite Rothe, N=0..7, exact: {okr}")
# (b) the N -> infinity coefficient, Q = q^{-2}, z = x/q, equals 1/(h^n [n]_{q^2}!)
okk = True
for n in range(0, NMAX + 1):
    Qm = qs ** (-2)
    lim = Qm ** sp.binomial(n, 2) * qs ** (-n) / sp.prod([1 - Qm ** (j + 1) for j in range(n)])
    okk &= sp.simplify(lim - 1 / (hs ** n * qfact(Qs, n))) == 0
line(f"  Q^C(n,2) q^-n /(Q;Q)_n at Q=q^-2 == 1/(h^n [n]_{{q^2}}!)  n=0..{NMAX}: {okk}")
line("  equivalently 1/[n]_{q^2}! = q^{-C(n,2)}/[n]_sym!  (Lusztig E^(n) = E^n/[n]_sym!, "
     "rescaled by the R-matrix twist q^{-C(n,2)})")
oks = all(sp.simplify(1 / qfact(Qs, n) - qs ** (-sp.binomial(n, 2)) /
                      sp.prod([qsym(j + 1) for j in range(n)])) == 0 for n in range(NMAX + 1))
line(f"  checked n=0..{NMAX}: {oks}")
# (c) numerics at q0
for x in XS:
    y = x / h0
    Q0 = q0 ** 2
    ser, term, n = mp.mpf(0), mp.mpf(1), 0
    while True:
        ser += term
        n += 1
        term = term * y / sum(Q0 ** i for i in range(n))
        if abs(term) < mp.mpf(10) ** (-mp.mp.dps - 5) and n > 5:
            break
    EN_ = mp.fprod(1 + x * q0 ** (-(2 * m + 1)) for m in range(MTERMS))
    line(f"  x={mp.nstr(x, 3)}: E={mp.nstr(EN_, 25)}  |E - e_(q^2)(x/h)| / E = "
         f"{tol_str(abs(EN_ - ser) / EN_)}  ({n} terms)")
    line(f"           E(qx)/E(x/q) - (1+x) = "
         f"{tol_str(mp.fprod(1 + q0*x*q0**(-(2*m+1)) for m in range(MTERMS)) / mp.fprod(1 + x/q0*q0**(-(2*m+1)) for m in range(MTERMS)) - (1 + x))}")

# (d) braided group law: e(U+V) = e(U) e(V) when V U = Q U V; and e(V) e(U) != e(U+V)
line("  braided additive law, normal-ordered U^k V^l with V U = Q U V, exact to degree "
     f"{NMAX // 2 + 2}:")
DEG = NMAX // 2 + 2
Qg = sp.symbols("Q")


def nc_mul(A, B):
    C = {}
    for (k1, l1), a in A.items():
        for (k2, l2), b in B.items():
            # U^k1 V^l1 U^k2 V^l2 = Q^{l1 k2} U^{k1+k2} V^{l1+l2}
            if k1 + k2 + l1 + l2 > DEG:
                continue
            key = (k1 + k2, l1 + l2)
            C[key] = C.get(key, 0) + a * b * Qg ** (l1 * k2)
    return C


def nc_pow(A, n):
    R = {(0, 0): sp.Integer(1)}
    for _ in range(n):
        R = nc_mul(R, A)
    return R


def nc_add(A, B, c=1):
    C = dict(A)
    for k, v in B.items():
        C[k] = C.get(k, 0) + c * v
    return C


def e_of(gen):
    S = {}
    for n in range(DEG + 1):
        P = nc_pow(gen, n)
        S = nc_add(S, {k: v / qfact(Qg, n) for k, v in P.items()})
    return S


U, V = {(1, 0): sp.Integer(1)}, {(0, 1): sp.Integer(1)}
eUV = e_of(nc_add(U, V))
prodUV = nc_mul(e_of(U), e_of(V))
prodVU = nc_mul(e_of(V), e_of(U))
diff1 = [k for k in set(eUV) | set(prodUV) if sp.simplify(eUV.get(k, 0) - prodUV.get(k, 0)) != 0]
diff2 = [k for k in set(eUV) | set(prodVU) if sp.simplify(eUV.get(k, 0) - prodVU.get(k, 0)) != 0]
line(f"    e(U+V) == e(U) e(V): {not diff1}   e(U+V) == e(V) e(U): {not diff2} "
     f"(first mismatch {sorted(diff2)[:1]})")

# --------------------------------------------------------------------------- H3'
line()
line("== H3': is f the logarithm of a q-deformed G_m?  F_f(x,y) = f^{-1}(f(x)+f(y)) ==")
X_, Y_ = sp.symbols("x y")
# generic logarithm l(t) = t + a2 t^2 + a3 t^3: F = g(l(x) + l(y)) to degree 3, g = l^{-1}
a2, a3, u = sp.symbols("a2 a3 u")
lg = lambda t: t + a2 * t ** 2 + a3 * t ** 3  # noqa: E731
ginv = u - a2 * u ** 2 + (2 * a2 ** 2 - a3) * u ** 3
Fgen = sp.expand(ginv.subs(u, lg(X_) + lg(Y_)))
Fgen = sum(t for t in Fgen.as_ordered_terms() if sp.Poly(t, X_, Y_).total_degree() <= 3)
coef_f = {a2: sp.Rational(-1, 2) / qsym(2), a3: sp.Rational(1, 3) / qsym(3)}   # f
coef_gm = {a2: sp.Rational(-1, 2), a3: sp.Rational(1, 3)}                     # ln(1+t)
for name, sub in (("f (tower)", coef_f), ("ln(1+t) (G_m)", coef_gm)):
    Fs = sp.expand(Fgen.subs(sub))
    for (i, j) in [(1, 1), (2, 1), (1, 2)]:
        c = sp.factor(sp.simplify(Fs.coeff(X_, i).coeff(Y_, j)))
        lim = sp.limit(c, qs, 1) if c.has(qs) else c
        line(f"  {name}: coeff x^{i} y^{j} = {c}   (q->1: {lim})")
line("  G_m has coeff(x y) = 1 and all degree-3 coeffs 0.")

line()
line("VERDICT (details in the .out header of the report):")
line("  H1 exact (+Lean): f = J[ln(1+t)/t], the unique continuous-at-0 solution of the symmetric")
line("     q-difference x D_q f = log_Gm(x).")
line("  H2 exact (+Lean): E_N = ordered product of scalar framing transports; h ln E_N -> f; the")
line("     hol concatenation law is qPochProd_add. Abelian (scalar) instance only.")
line("  H3 exact (+Lean finite Rothe): E = e_{q^2}(x/h) with the corpus divided powers;")
line("     group-like for the braided additive law (corpus q_divided_power_braided_binomial at q^2).")
line("  H3' refuted-(a): f is not a G_m logarithm; its formal group is a q-deformation of the")
line("     group with logarithm -Li2(-x), with coeff(xy) = 1/[2]_sym (-> 1/2, G_m has 1).")
