"""Continuation of the signed Gibbs weight (issue 13793). Prereg: docs/audits/diatomic/2026-12-13-w-continuation-preregistration.md.

Exact arithmetic throughout (owner card 2026-12-18, "Exact where possible, hold rest").
q is the exact rational of its recorded decimal; every computed quantity is an exact
sympy expression in q, log q, pi and cos/sin of rational multiples of pi. `val`
evaluates one (60 digits) only to decide a sign or to print. No working precision,
no iterative root finder:

  W(x) = A(x) + b B(x),  A = q^x,  B = cos(pi x) q^-x,   N*(x) = -x W'(x)/W(x).

  * For q > 1, |b| <= 1 and x > 0, W(x) >= q^x - q^-x > 0, so N* is smooth on x > 0.
  * Critical points of N*: N*' = -h/W^2 with h = (W' + x W'') W - x W'^2, so a local
    maximum is a sign change of h from - to +.  Each is a rational cut (bisection on
    exact signs, width 2^-CUT) of the exact function h.
  * Roots of N* = 2: rational cuts of x W' + 2 W (same sign as 2 - N* since W > 0).
  * b* (the weight at which the maximum equals exactly 2): at such a point
    x W' + 2 W = 0 and h = 0, which together give x^2 W'' = 6 W.  Both are linear in
    b, so b = -(x A' + 2 A)/(x B' + 2 B) = -(x^2 A'' - 6 A)/(x^2 B'' - 6 B) and x* is a
    zero of the exact one-variable function
        g(x) = (x A' + 2 A)(x^2 B'' - 6 B) - (x^2 A'' - 6 A)(x B' + 2 B),
    cut the same way; b* is the closed form above at the cut.
  * Even x: N*(k) = -k log q (q^2k + 1)/(q^2k - 1), a closed form, negative for q > 1.

The scan grid x = i/20 (the preregistered sampling) only brackets sign changes; every
reported location is a certified cut on that bracket.
"""
import decimal
import json
import sympy as sp

# --- Input table (no measured value enters this probe) ---------------------------------
INPUTS = {
    # q_0, the substrate parameter, as the exact rational of its recorded 50-digit decimal.
    "q": sp.Rational("1.1099785827513808075916690956107688798744991218736"),
}
q = INPUTS["q"]
L = sp.log(q)
PI = sp.pi
CUT = 64                      # bisection steps: cut width 2^-64 times the grid step
GRID = [sp.Rational(i, 20) for i in range(1, 400)]


T, BW, XS = sp.symbols("t b s", real=True)   # x, the weight b, a second x: symbols of the closed forms
A_ = q**T
B_ = sp.cos(PI * T) * q**(-T)
W_ = A_ + BW * B_
W1_, W2_ = sp.diff(W_, T), sp.diff(W_, T, 2)
N_ = -T * W1_ / W_
H_ = (W1_ + T * W2_) * W_ - T * W1_**2          # N*' = -H/W^2
TWO_ = T * W1_ + 2 * W_                          # positive exactly where N* < 2 (W > 0)
A1_, A2_, B1_, B2_ = (sp.diff(A_, T), sp.diff(A_, T, 2), sp.diff(B_, T), sp.diff(B_, T, 2))
G_ = (T * A1_ + 2 * A_) * (T**2 * B2_ - 6 * B_) - (T**2 * A2_ - 6 * A_) * (T * B1_ + 2 * B_)
BOF_ = -(T * A1_ + 2 * A_) / (T * B1_ + 2 * B_)


class At:
    """An exact closed form at exact rational arguments (unevaluated substitution)."""
    def __init__(self, e, x, b=None, extra=None):
        self.e, self.subs = e, {T: x} if b is None else {T: x, BW: b}
        self.subs.update(extra or {})


def val(e):
    """60-digit evaluation, used only to decide a sign or to print."""
    if isinstance(e, At):
        return e.e.evalf(60, subs=e.subs)
    return sp.N(e, 60)


def nstr(e, k):
    """k significant digits of the 60-digit value, correctly rounded (display only)."""
    with decimal.localcontext(decimal.Context(prec=k)):
        return format((+decimal.Decimal(str(val(e)))).normalize(), "f")


def pw(e):
    return sp.Pow(q, e, evaluate=False)


def N(x, b):
    return At(N_, x, b)


def h(x, b):
    return At(H_, x, b)


def two_gap(x, b):
    return At(TWO_, x, b)


def g(x):
    return At(G_, x)


def b_of(x):
    return At(BOF_, x)


def sgn(e):
    v = val(e)
    assert v != 0, "exact zero on a cut node: refine the grid"
    return 1 if v > 0 else -1


def cut(f, lo, hi):
    """Rational cut [lo, hi] of a sign change of the exact function f."""
    slo = sgn(f(lo))
    assert sgn(f(hi)) == -slo
    for _ in range(CUT):
        mid = (lo + hi) / 2
        if sgn(f(mid)) == slo:
            lo = mid
        else:
            hi = mid
    return lo, hi


def sign_changes(f, xs):
    s = [sgn(f(x)) for x in xs]
    return [(xs[i], xs[i + 1], s[i], s[i + 1]) for i in range(len(xs) - 1) if s[i] != s[i + 1]]


def mid(c):
    return (c[0] + c[1]) / 2


# W > 0 on x > 0 for |b| <= 1 (q > 1): checked on the grid as a sanity test of the bound.
assert q > 1 and all(sgn(pw(x) - pw(-x)) > 0 for x in GRID[:3])

# Maximum of N*(x), b = -1: all local maxima on the scan range, each a certified cut.
crit = [cut(lambda t: h(t, -1), lo, hi) for lo, hi, s0, s1 in sign_changes(lambda t: h(t, -1), GRID)
        if (s0, s1) == (-1, 1)]
peaks = sorted(((c, N(mid(c), -1)) for c in crit), key=lambda t: val(t[1]))
xm_cut, vm = peaks[-1]
xm = mid(xm_cut)
assert val(vm) > max(val(N(GRID[0], -1)), val(N(GRID[-1], -1)))   # not at a scan end
# enclosure check: N* at the two cut ends agrees with the midpoint value
assert abs(val(N(xm_cut[0], -1)) - val(vm)) < sp.Rational(1, 10**30)

# N* = 2 on each side of the maximum
roots = []
if val(vm) > 2:
    left = [x for x in GRID if 1 <= x < xm_cut[0]] + [xm_cut[0]]
    right = [xm_cut[1]] + [x for x in GRID if xm_cut[1] < x <= 9]
    for side in (left, right):
        ch = sign_changes(lambda t: two_gap(t, -1), side)
        # first crossing away from the peak, as the old bracketed solve returned
        lo, hi, _, _ = ch[-1] if side is left else ch[0]
        roots.append(mid(cut(lambda t: two_gap(t, -1), lo, hi)))

# b*: the weight at which the maximum of N* equals exactly 2.  Every local maximum of
# height 2 is a zero x* of g with b = b(x*) in (-1, 0) and h changing sign - to + across x*.
# Each hump's height falls as |b| falls, so the global maximum reaches 2 last on the hump
# whose b(x*) is nearest 0: that is b*.  Checked below: at b* no grid point has N* > 2.
cands = []
for lo, hi, _, _ in sign_changes(g, [x for x in GRID if 1 <= x <= 9]):
    xs = mid(cut(g, lo, hi))
    bs = b_of(xs)
    Nb, d = At(N_.subs(BW, BOF_), xs), sp.Rational(1, 100)
    hb = lambda t: At(H_.subs(BW, BOF_.subs(T, XS)), t, extra={XS: xs})
    if -1 < val(bs) < 0 and abs(val(Nb) - 2) < sp.Rational(1, 10**15) \
            and sgn(hb(xs - d)) < 0 < sgn(hb(xs + d)):
        cands.append((xs, bs))
xstar, bstar = max(cands, key=lambda c: val(c[1]))
assert all(val(At(N_.subs(BW, BOF_.subs(T, XS)), x, extra={XS: xstar})) < 2 + sp.Rational(1, 10**15)
           for x in GRID)

ev = {k: -k * L * (q**(2 * k) + 1) / (q**(2 * k) - 1) for k in range(2, 15, 2)}

P1 = bool(1.9 < val(vm) < 2.3 and 4 < xm < 6)
P2 = bool((val(vm) > 2) and all(r is not None for r in roots) and abs(roots[1] / roots[0] - 2) < 0.4)
P3 = bool(abs(abs(val(bstar)) - 1) < 0.1)
P4 = bool(all(val(v) < 0 for v in ev.values()))
pos = [x for x in GRID if abs(x - 5) < 3 and sgn(N(x, -1)) > 0]
pos_ends = [mid(cut(lambda t: N(t, -1), lo, hi))
            for lo, hi, _, _ in sign_changes(lambda t: N(t, -1), [x for x in GRID if abs(x - 5) < 3])]

s10 = lambda e: nstr(e, 10)
out = dict(peak_x=s10(xm), peak_N=s10(vm), roots=[s10(r) for r in roots], bstar=s10(bstar),
           even_N={str(k): s10(v) for k, v in ev.items()}, P1=P1, P2=P2, P3=P3, P4=P4)
json.dump(out, open("docs/audits/diatomic/2026-12-13-w-continuation-output.json", "w"), indent=1)
print({k: (nstr(v, 6) if not isinstance(v, (dict, list, bool)) else v) for k, v in
       dict(peak_x=xm, peak_N=vm, roots=[nstr(r, 20) for r in roots], bstar=bstar,
            even_N={k: nstr(v, 20) for k, v in ev.items()}, P1=P1, P2=P2, P3=P3, P4=P4).items()})
print("b* attained at x =", nstr(xstar, 10), "; other height-2 maxima (x, b):",
      [(nstr(x, 10), nstr(b, 10)) for x, b in cands if x != xstar])
print("pos interval around 5:", float(min(pos)), float(max(pos)),
      "(scan grid); sign changes of N* (cuts):", [nstr(x, 10) for x in pos_ends])
