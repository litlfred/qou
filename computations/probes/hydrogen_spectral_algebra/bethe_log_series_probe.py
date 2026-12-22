"""ln k0(1S) as a convergent series of logarithms of rationals, summed with a proved tail bound.

Coordinates x = e^{-s}, y = e^{-phi} turn the so(4,2) integrand of bethe_log_so42_probe.py (retired to fsh-guts 2026-12-22) into
rational functions. Expanding in x and integrating term by term gives (findings doc, "Series of
logarithms"):
  ln k0(1S) = 2 + 4 ln 2 + sum_{k>=1} t_k,   t_k = 2/k - I_k,
  I_k = k int_0^1 w^{2k-3} (1+w)^3 (w^2 - a)/(w + a) dw,   a = (k-1)/(k+1),
and I_k has an exact closed form: a rational plus a rational times ln(2k/(k-1)) (Lean:
QOU/Transcendental/Observations/BetheLogSeries.lean, Ik_integral).

TAIL BOUND (derived 2026-12-22; findings doc, "A proved tail bound").
Lemma 1 (k >= 2):  t_k = A(k) - 2 int_0^1 w^{2k-2} (1+w)^2 (1-w) / ((k-1) + (k+1) w) dw,
  A(k) = 3k / ((4k^2 - 1)(k^2 - 1)). Proof: the difference of integrands is the polynomial
  w^{2k-3} (1+w)^2 (k w^2 + 2w - k) (exact division), whose integral is 2/k - A(k).
Lemma 2: with s = 1 - w, rho = (k+1)/(2k), cutting 1/(1 - rho s) after L terms gives
  F_L(k) - 8 rho^L B(2k-1, L+2)/(k-1) <= t_k <= F_L(k),
  F_L(k) = A(k) - (1/k) sum_{j<L} rho^j [4B(2k-1,j+2) - 4B(2k-1,j+3) + B(2k-1,j+4)],
  B(2k-1, m+1) = m! / prod_{i=0}^{m} (2k-1+i), a rational function of k.
So sum_{k>K} t_k lies in [T - E, T], where T = sum_{k>K} F_L(k) is a finite sum of Hurwitz zeta
(and, for the residue-free simple poles, digamma) values at rational shifts, and
E = rho_max^L 8 (L+1)! / (2K (L+1) (2K-1)^(L+1)) is an exact rational.

Arithmetic: exact rationals (sympy) for every identity; arb ball arithmetic (python-flint), which is
certified, for the logarithms, zeta and digamma values. No floating point, no quadrature, no series
acceleration. The regularisation giving 2 + 4 ln 2 + sum t_k is proved in Lean (one_s_series_identity); the
link from the so(4,2) double integral to the series is still open and is checked here only
numerically, against the so(4,2) value (a separate route)."""
import json, math, os, sys
from fractions import Fraction as Fr
import sympy as sp
from flint import arb, ctx

K = int(sys.argv[1]) if len(sys.argv) > 1 else 200
L = int(sys.argv[2]) if len(sys.argv) > 2 else 24
ctx.prec = 700
k, w = sp.symbols("k w", positive=True)
A_expr = 3 * k / ((4 * k**2 - 1) * (k**2 - 1))

# Lemma 1 for general k: exact division and the rational integral.
N = k * (1 + w) * ((k + 1) * w**2 - k + 1) - 2 * w * (1 - w)
Qq, rem = sp.div(sp.Poly(N, w), sp.Poly((k + 1) * w + k - 1, w))
lemma1_division = bool(sp.simplify(rem.as_expr()) == 0 and sp.expand(Qq.as_expr() - (k * w**2 + 2 * w - k)) == 0)
poly = sp.Poly(sp.expand((1 + w)**2 * Qq.as_expr()), w)
lemma1_integral = bool(sp.simplify(sum(c / (2 * k - 2 + m) for (m,), c in poly.terms()) - (2 / k - A_expr)) == 0)

# Closed form of I_k, exact: I_k = r0 + r1 * ln(2k/(k-1)) with r0, r1 rational (k >= 2).
def closed_parts(kk):
    a = Fr(kk - 1, kk + 1); m = 2 * kk - 3
    r0 = Fr(0); r1 = Fr(0)
    for j, c in enumerate((1, 3, 3, 1)):
        n = m + j
        Jr = sum((-a)**(n - i) / i for i in range(1, n + 1))
        r0 += c * (Fr(1, m + j + 2) - a / (m + j + 1) + a * (a - 1) * Jr)
        r1 += c * a * (a - 1) * (-a)**n
    return kk * r0, kk * r1

# Independent exact values I_2..I_5 (sympy partial fractions of the original rational integrand).
ln2, ln3, ln5 = sp.log(2), sp.log(3), sp.log(5)
EXACT = {2: 64 * ln2 / 729 + sp.Rational(1166, 1215), 3: 3 * ln3 / 256 + sp.Rational(1483, 2240),
         4: (139968 * ln2 - 46656 * ln3) / 9765625 + sp.Rational(20467168, 41015625),
         5: 1280 * (ln5 - ln2) / 531441 + sp.Rational(21809635, 54561276)}
closed_vs_exact = {}
for kk, v in EXACT.items():
    r0, r1 = closed_parts(kk)
    d = sp.expand_log(sp.Rational(r0.numerator, r0.denominator) + sp.Rational(r1.numerator, r1.denominator)
                      * sp.log(sp.Rational(2 * kk, kk - 1)) - v, force=True)
    closed_vs_exact[kk] = bool(sp.simplify(d) == 0)

def arbq(x):
    x = sp.Rational(x)
    return arb(int(x.p)) / int(x.q)

# Head: t_1 = 2 - 15/4 exactly; t_k (2 <= k <= K) from the exact parts, logs in arb.
head_rat = Fr(2) - Fr(15, 4)
head_log = arb(0)
for kk in range(2, K + 1):
    r0, r1 = closed_parts(kk)
    head_rat += Fr(2, kk) - r0
    head_log -= arb(r1.numerator) / r1.denominator * (arb(2 * kk) / (kk - 1)).log()
head = arb(head_rat.numerator) / head_rat.denominator + head_log

# Tail: sum_{k>K} F_L(k) by partial fractions.
def Bt(mm):
    return sp.factorial(mm) / sp.prod([2 * k - 1 + i for i in range(mm + 1)])
F = A_expr
for j in range(L):
    F -= ((k + 1) / (2 * k))**j / k * (4 * Bt(j + 1) - 4 * Bt(j + 2) + Bt(j + 3))
coef = {}
for tm in sp.Add.make_args(sp.apart(sp.cancel(sp.together(F)), k, full=False)):
    c, rest = tm.as_independent(k)
    b, e = rest.as_base_exp()
    lc, c0 = sp.Poly(b, k).all_coeffs()
    key = (-c0 / lc, -e)
    coef[key] = coef.get(key, 0) + c / lc**(-e)
simple_residue_sum = sum(v for (r, p), v in coef.items() if p == 1)
assert simple_residue_sum == 0 and min(p for (r, p) in coef) >= 1
tail = arb(0)
for (r, p), c in coef.items():
    s = arb(K + 1) - arbq(r)
    tail += arbq(c) * (-s.digamma() if p == 1 else arb.zeta(arb(int(p)), s))
rho_max = Fr(K + 2, 2 * (K + 1))
E = rho_max**L * 8 * math.factorial(L + 1) / Fr(2 * K * (L + 1) * (2 * K - 1)**(L + 1))
E_arb = arb(E.numerator) / E.denominator
const = 2 + 4 * arb(2).log()
lo, hi = const + head + tail - E_arb, const + head + tail
enc = lo.union(hi)
SO42_FIXED = arb("2.984128555765497610759777090013805277416")   # bethe_log_so42_probe.py, phi cutoff fixed (45 dps)
out = {"K": K, "L": L, "lemma1_exact_division": lemma1_division, "lemma1_integral_is_2/k-A(k)": lemma1_integral,
       "closed_form_equals_exact_I2_to_I5": closed_vs_exact, "tail_remainder_bound_E": f"{E.numerator}/{E.denominator}",
       "tail_remainder_bound_E_upper": E_arb.str(5),
       "ln_k0_1S_enclosure": enc.str(46, radius=True), "enclosure_radius_upper": enc.rad().str(3),
       "so42_fixed_dps45": "2.984128555765497610759777090013805277416",
       "abs_diff_to_so42_upper": (enc - SO42_FIXED).abs_upper().str(3)}
json.dump(out, open(os.path.splitext(os.path.abspath(__file__))[0] + ".out.json", "w"), indent=1)
print(json.dumps(out, indent=1))
