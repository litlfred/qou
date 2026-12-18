"""Certified integrals of the site-sum cluster's folded density (arb balls, python-flint). No grid, no float.

The density is the angle-averaged Yukawa-spread FCC ball at spacing d (arms K, F1, F2):

    rho(r) = sum_i (exp(-|r - s_i|/a) - exp(-(r + s_i)/a)) / (8 pi a r s_i),

with s_i the site distances from the centroid. The squared distances are exact rationals (lattice units), so the
distinct radii and their multiplicities are exact. Between consecutive radii the sign of r - s_i is fixed, and

    rho(r) = (exp(-r/a) (Ain - C) + exp(r/a) Bout) / (8 pi a r),

Ain = sum_{inner} m e^{s/a}/s, Bout = sum_{outer} m e^{-s/a}/s, C = sum_all m e^{-s/a}/s: analytic on each piece. On
[0, s_1] this is C sinh(x)/(4 pi a^2 x), x = r/a (entire). Past the last radius rho = K e^{-r/a}/r exactly, so every
tail integral is a closed form in upper incomplete gamma functions. Each piece is integrated by arb's certified
Gauss-Legendre with error bounds (acb.integral); the results are balls whose radius is a proved bound.
"""
from fractions import Fraction

import flint
from flint import acb, arb

flint.ctx.prec = 256


def to_arb(v):
    """An mpmath value (or anything printable) as an arb at its printed digits."""
    import mpmath as mp
    return arb(mp.nstr(v, 75) if isinstance(v, mp.mpf) else str(v))


class Profile:
    def __init__(self, pts, a, d):
        A = len(pts)
        c = [Fraction(sum(Fraction(p[i]) for p in pts), A) for i in range(3)]
        mult = {}
        for p in pts:
            s2 = sum((Fraction(p[i]) - c[i]) ** 2 for i in range(3))
            mult[s2] = mult.get(s2, 0) + 1
        assert min(mult) > 0, "a site at the centroid needs the 1/r branch"
        self.A, self.a = A, a
        unit = d / arb(2).sqrt()
        self.radii = [unit * (arb(s2.numerator) / s2.denominator).sqrt() for s2 in sorted(mult)]
        self.mult = [mult[s2] for s2 in sorted(mult)]
        ep = [m * (r / a).exp() / r for m, r in zip(self.mult, self.radii)]
        em = [m * (-r / a).exp() / r for m, r in zip(self.mult, self.radii)]
        self.C = sum(em, arb(0))
        # piece j: r in [radii[j-1], radii[j]] with inner = radii[:j]; piece 0 is [0, radii[0]]
        self.alpha, self.beta = [], []
        ain, bout = arb(0), self.C
        for j in range(len(self.radii) + 1):
            self.alpha.append(ain - self.C)
            self.beta.append(bout)
            if j < len(self.radii):
                ain += ep[j]
                bout -= em[j]
        self.K = self.alpha[-1] / (8 * arb.pi() * a)  # rho = K e^{-r/a}/r past the last radius

    def rho_drho(self, j, r):
        """rho and rho' on piece j at an acb point r (r away from 0 when j > 0)."""
        a, pi = self.a, acb.pi()
        if j == 0:
            x = r / a
            S = (acb(0, 1) * x).sinc()  # sinh x / x
            pre = self.C / (4 * pi * a * a)
            return pre * S, pre / a * x * _h(x)
        al, be = self.alpha[j], self.beta[j]
        em, ep = (-r / a).exp(), (r / a).exp()
        G = em * al + ep * be
        dG = (-em * al + ep * be) / a
        return G / (8 * pi * a * r), (dG * r - G) / (8 * pi * a * r * r)

    def integrate(self, fn, lo, hi):
        """int_lo^hi fn(r, rho, rho') dr over [lo, hi] inside [0, last radius], split at every radius."""
        cuts = [lo] + [s for s in self.radii if s > lo and s < hi] + [hi]
        total = acb(0)
        for u, v in zip(cuts, cuts[1:]):
            mid = (u + v) / 2
            j = sum(1 for s in self.radii if s < mid)

            def f(r, analytic, j=j):
                rho, drho = self.rho_drho(j, r)
                return fn(r, rho, drho, analytic)
            total += acb.integral(f, u, v, rel_tol=arb(2) ** -150)
        assert total.imag.contains(0)
        return total.real

    def tail_power(self, p):
        """int_R^oo r^2 rho^p dr, R the last radius, closed form."""
        a, R, p = self.a, self.radii[-1], arb(p)
        return self.K ** p * (a / p) ** (3 - p) * (p * R / a).gamma_upper(3 - p)

    def tail_weizsaecker(self):
        """int_R^oo r^2 rho'^2/rho dr = K [ e^{-R/a}(R + a)/a + 2 e^{-R/a} + E1(R/a) ], closed form."""
        a, R = self.a, self.radii[-1]
        e = (-R / a).exp()
        return self.K * (e * (R + a) / a + 2 * e + (R / a).gamma_upper(0))

    def rho_real_ball(self, r):
        """rho on a real arb ball r (any r > 0, may straddle radii): interval evaluation of the defining sum."""
        a, acc = self.a, arb(0)
        for m, s in zip(self.mult, self.radii):
            acc += m * ((-abs(r - s) / a).exp() - (-(r + s) / a).exp()) / s
        return acc / (8 * arb.pi() * a * r)

    def first_below(self, level, lo, hi, tol=arb(10) ** -12):
        """Enclose the first r in [lo, hi] where rho falls to `level`: rho > level is proved on [lo, r_lo], and
        rho < level is proved at r_hi. Returns (r_lo, r_hi). Interval arithmetic on balls, depth-first."""
        def above(u, v):
            return self.rho_real_ball(u.union(v)) > level

        def search(u, v):
            if above(u, v):
                return None
            if (v - u) < tol:
                return (u, v)
            m = (u + v) / 2
            return search(u, m) or search(m, v)
        step = (hi - lo) / 400
        u = lo
        while u < hi:
            hit = search(u, u + step)
            if hit:
                r_lo, r_hi = hit
                for _ in range(10000):
                    if self.rho_real_ball(r_hi) < level:
                        return r_lo, r_hi
                    r_hi += tol
                raise ValueError("crossing not separated")
            u += step
        raise ValueError("no crossing in range")


def _h(x, terms=60):
    """h(x) = (x cosh x - sinh x)/x^3 = sum_{k>=1} 2k x^{2k-2}/(2k+1)!, with a proved tail bound (|x| <= 4)."""
    if not abs(x).upper() <= 4:
        return acb("nan")  # outside the disc where the tail bound holds; the integrator subdivides
    s, x2, fac = acb(0), x * x, arb(6)  # (2k+1)! at k = 1
    pw = acb(1)
    for k in range(1, terms + 1):
        s += 2 * k * pw / fac
        pw *= x2
        fac *= (2 * k + 2) * (2 * k + 3)
    # tail <= sum_{k>terms} 2k 16^{k-1}/(2k+1)! <= 2 * (first omitted term), as the ratio is < 1/2 there
    bound = 2 * (2 * (terms + 1)) * arb(16) ** terms / fac
    err = arb(0, bound.upper())
    return s + acb(err, err)
