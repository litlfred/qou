"""ln k0(nS) as a gamma-shaped series of logarithms, for every n (scope (a); mpmath + exact sympy).

Extends bethe_log_series_probe.py (1S) to general N. With x = e^{-s}, y = e^{-phi} the so(4,2)
integrand is rational: Q = num_N(x, y) / ((1+y)^{4N} (1 - T x)^{2N}), T = ((1-y)/(1+y))^2, so
R_k(y) is a finite sum of binomial(k-j+2N-1, 2N-1) T^{k-j} terms, and each
I_k = int_0^1 f_k(y) dy/y  (principal value at y = k/N for k < N) is an integral of a rational
function: a rational plus rational multiples of logs of rationals.

Claim (derived; small-y scaling as in the 1S derivation, see the findings doc):
  N (ln k0(NS) + 2 ln N) = 4N ln 2 + r_N + sum_{k>=1} (2N/k - I_k),
  r_N = -2N gamma + (1/2) int_0^inf ln v rho_N(v) dv - 4N ln 2,  rho_N = inverse Laplace of
  lim_{y->0} Q(e^{-sigma y}, y) / y^2,   which is rational: r_1..r_6 = 2, 7, 13, 59/3, 161/6, 172/5.
  Closed form in N (derived, see r_closed): r_N = 2N H_{2N-1} - 2 sum_j C(N,j)C(N-1,j)(2j+1)!(2N-3-2j)!/(2N-1)!.
Preregistration: 2026-12-19-bloch-and-layer-preregistration.md, addenda 1-2 (r_4 = 20 from a fitted
quadratic vs r_4 = 59/3 derived; the n = 4 run gave 59/3).

Usage: python3 bethe_log_series_nS_probe.py [Nmax_numeric=3] [dps=22]."""
import json, os, sys
import mpmath as mp
import sympy as sp

x, y, sg, u = sp.symbols("x y sigma u", positive=True)

def Q_of(N):
    C = (y + 1 / y) / 2; S2 = ((1 / y - y) / 2)**2; t = (1 - x) / (1 + x)
    P = sum(sp.rf(1 - N, j) * sp.rf(-N, j) / sp.factorial(j)**2 * (t * t * S2 / (1 - t * t))**j for j in range(N))
    return sp.cancel((1 - x)**2 / (4 * x) * (1 - t * t)**N / (1 + t * C)**(2 * N) * P)

def r_exact(N):
    L = sp.factor(sp.simplify(sp.limit(Q_of(N).subs(x, sp.exp(-sg * y)) / y**2, y, 0)))
    rho = sp.expand(sp.simplify(sp.inverse_laplace_transform(L, sg, u) * sp.exp(4 * u)))
    pol = sp.Poly(rho.subs(sp.Heaviside(u), 1), u)
    const = -2 * N * sp.EulerGamma + sp.Rational(1, 2) * sum(
        c * sp.factorial(m) / 4**(m + 1) * (sp.digamma(m + 1) - sp.log(4)) for (m,), c in pol.terms())
    return str(L), sp.nsimplify(sp.expand(sp.simplify(sp.expand_func(const))) - 4 * N * sp.log(2))

def r_closed(N):
    """Derived closed form. The small-y limit is M(t) = 4 t^2 sum_j C(N,j) C(N-1,j) t^{2j} / (1+t)^{2N}
    (sigma = 4t; from Q_of: t ~ sigma y/2, tC -> t, t^2 S2 -> t^2), and Frullani's ln v =
    int (e^{-t} - e^{-tv}) dt/t turns r_N into (1/2) int_0^inf (4N/(1+t) - M(t)/t) dt; the beta
    integrals int t^m/(1+t)^{2N} = m!(2N-2-m)!/(2N-1)! then give
    r_N = 2N H_{2N-1} - 2 sum_{j<=N-2} C(N,j) C(N-1,j) (2j+1)! (2N-3-2j)! / (2N-1)!."""
    f = sp.factorial; C = sp.binomial
    return 2 * N * sp.harmonic(2 * N - 1) - 2 * sum(C(N, j) * C(N - 1, j) * f(2 * j + 1) * f(2 * N - 3 - 2 * j)
                                                  for j in range(N - 1)) / f(2 * N - 1)

def series_constant(N, dps):
    mp.mp.dps = dps
    Q = Q_of(N); T = ((1 - y) / (1 + y))**2
    num = sp.Poly(sp.simplify(sp.expand(sp.cancel(Q * (1 + y)**(4 * N) * (1 - T * x)**(2 * N)))), x)
    D = num.degree()
    cf = [sp.lambdify(y, sp.factor(num.coeff_monomial(x**j)), "mpmath") for j in range(D + 1)]
    def R(k, yv):
        Tv = ((1 - yv) / (1 + yv))**2
        return mp.fsum(cf[j](yv) * mp.binomial(k - j + 2 * N - 1, 2 * N - 1) * Tv**(k - j) for j in range(D + 1) if k >= j) / (1 + yv)**(4 * N)
    h = lambda k, yv: (1 - yv * yv) / (2 * yv**3) * k * R(k, yv)
    def I(k):
        if k < N:
            y0 = mp.mpf(k) / N; h0 = h(k, y0)
            return mp.quad(lambda yv: (h(k, yv) - h0) / (N * yv - k), [0, y0, 1]) + h0 / N * mp.log(mp.mpf(N - k) / k)
        pts = [0, mp.mpf(1) / (4 * k), mp.mpf(1) / k, mp.mpf(4) / k, 1] if k > 4 else [0, 1]
        return mp.quad(lambda yv: h(k, yv) / (N * yv - k), pts)
    return mp.nsum(lambda k: 2 * N / k - I(int(k)), [1, mp.inf], method="levin")

# so(4,2) values with the corrected phi cutoff (bethe_log_so42_probe.py N D)
SO42 = {1: "2.984128555765497610759777090013805277416", 2: "2.81176989312056351521974278594163615072535298",
        3: "2.7676636124918211943099179586187085", 4: None}
if __name__ == "__main__":
    Nmax = int(sys.argv[1]) if len(sys.argv) > 1 else 3; dps = int(sys.argv[2]) if len(sys.argv) > 2 else 22
    out = {"r_exact": {}, "numeric": {}}
    for N in range(1, 7):
        L, r = r_exact(N); out["r_exact"][N] = {"laplace_limit": L, "r_N": str(r), "r_closed": str(r_closed(N)),
                                                 "closed_equals_exact": bool(r_closed(N) == r)}
    out["r_closed_7_to_12"] = {N: str(r_closed(N)) for N in range(7, 13)}
    for N in range(1, Nmax + 1):
        if not SO42.get(N):
            continue
        Ts = series_constant(N, dps); mp.mp.dps = dps
        c = N * (mp.mpf(SO42[N]) + 2 * mp.log(N)) - Ts - 4 * N * mp.log(2)
        rN = sp.Rational(out["r_exact"][N]["r_N"])
        out["numeric"][N] = {"r_numeric": mp.nstr(c, dps - 4), "minus_r_exact": mp.nstr(c - mp.mpf(rN.p) / rN.q, 3)}
    json.dump(out, open(os.path.splitext(os.path.abspath(__file__))[0] + ".out.json", "w"), indent=1)
    print(json.dumps(out, indent=1))
