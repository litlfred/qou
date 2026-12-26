#!/usr/bin/env python3
"""Arbitrary-precision checks behind the source corrections recorded in

  QCalculus/GaroufalidisWheelerFigureEight.lean   (item 45, Thm 1.7)
  QCalculus/GaroufalidisWheelerHypergeometric.lean (item 43, Thm 1.4, reading of eq. (16))

Ref: [modularqholonomicmodules] Garoufalidis-Wheeler, eqs. (11)-(18), (28)-(33), (200)-(211).

No float: everything is mpmath at DPS working digits, with series truncated far below 10^-DPS/2.
These are numerical checks at sample points, not proofs; a residual at the 10^-40 level
against an O(1) value is the evidence quoted in the Lean docstrings.
"""
import functools
from mpmath import mp, mpf, mpc, exp, pi, fabs, nstr
from qou_substrate.precision import set_compute_dps

DPS = 60
set_compute_dps(DPS)
I = mpc(0, 1)


def e(x):
    return exp(2 * pi * I * x)


def show(label, x):
    print(f"{label}: {nstr(x, 5)}")


def figure_eight():
    tau = mpf("0.07") + mpf("0.9") * I
    q = e(tau)

    def qe(a):
        return e(a * tau)

    def theta(x, N=60):
        return sum((-1) ** k * q ** ((k * (k + 1)) // 2) * x ** k for k in range(-N, N + 1))

    def thetaP(x, N=60):
        return sum((-1) ** k * k * q ** ((k * (k + 1)) // 2) * x ** k for k in range(-N, N + 1))

    def poch(x, k):
        p = mpf(1)
        for i in range(k):
            p *= 1 - x * q ** i
        return p

    qinf = poch(q, 400)
    K = 90
    pq = [poch(q, k) for k in range(K + 1)]
    c = [sum(1 / (pq[l] * pq[k - l]) for l in range(k + 1)) for k in range(K)]

    def fm1(t, sign):  # sign=+1: (-1)^k as extracted in (201); sign=-1: (-1)^(k+1) as in (200)
        return sign * qinf ** 2 / theta(t / q) * sum(
            (-1) ** k * q ** ((k * (k + 1)) // 2) * c[k] * t ** k for k in range(K))

    def g00(t):
        return sum((-1) ** k * q ** ((k * (k + 1)) // 2) / pq[k] ** 2 * t ** (-1 - k) for k in range(K))

    E1 = 1 - 4 * sum(q ** j / (1 - q ** j) for j in range(1, 500))

    def g01(t):
        s = 0
        h = 0
        for k in range(K):
            if k > 0:
                h += (1 + q ** k) / (1 - q ** k)
            s += (E1 / 2 - mpf(1) / 2 - thetaP(1 / t) / theta(1 / t) + h) * (-1) ** k * \
                q ** ((k * (k + 1)) // 2) / pq[k] ** 2 * t ** (-1 - k)
        return s

    def eq28(f, t):
        return t * q * f(q * t) + (1 - 2 * t) * f(t) + t / q * f(t / q)

    t0 = mpf("0.37") + mpf("0.21") * I
    print("== item 45: figure-eight module ==")
    show("(28) residual, f^(-1)", fabs(eq28(lambda t: fm1(t, 1), t0)))
    show("(28) residual, g^(0,0)", fabs(eq28(g00, t0)))
    show("(28) residual, g^(0,1)", fabs(eq28(g01, t0)))
    show("|g^(0,1)(t0)|", fabs(g01(t0)))
    show("f^(-1) [(201) sign] + g^(0,1)", fabs(fm1(t0, 1) + g01(t0)))
    show("f^(-1) [(200) sign] - g^(0,1)", fabs(fm1(t0, -1) - g01(t0)))

    KB = 120
    pqB = [poch(q, k) for k in range(KB + 1)]
    coef = [sum((-1) ** k * qe(mpf(k * (k + 1)) / 4 + l * l - l * k) / (pqB[l] * pqB[k - l])
                for l in range(k + 1)) for k in range(KB)]

    def Bser(x):
        return sum(coef[k] * x ** k for k in range(KB))

    q12 = qe(mpf(1) / 2)
    xs = mpf("0.5") + mpf("0.3") * I
    show("|B(xs)|", fabs(Bser(xs)))
    show("(204) as extracted, coefficient 2 xi", fabs((1 - q12 * xs ** 2) * Bser(xs) + 2 * xs * Bser(q12 * xs) - Bser(q * xs)))
    show("(204) corrected, coefficient 2 q^(1/2) xi", fabs((1 - q12 * xs ** 2) * Bser(xs) + 2 * q12 * xs * Bser(q12 * xs) - Bser(q * xs)))

    def _B_orbit(base, k_min, k_max):
        """Evaluate B(q12^k * base) for k in [k_min, k_max] in O(k_max - k_min) steps."""
        cache = {}

        def get(k):
            if k in cache:
                return cache[k]
            xk = qe(mpf(k) / 2) * base
            if fabs(xk) < 1:
                val = Bser(xk)
            else:
                val = (get(k + 2) - 2 * q12 * xk * get(k + 1)) / (1 - q12 * xk * xk)
            cache[k] = val
            return val

        return {k: get(k) for k in range(k_min, k_max + 1)}

    def f1(t, lam, N=30):
        bvals = _B_orbit(lam * t, -N, N)
        s = sum((-1) ** n * qe(mpf(n * (n + 1)) / 4) * lam ** n * bvals[n]
                for n in range(-N, N + 1))
        return theta(t) / (qinf ** 2 * thetaq12(lam)) * s

    def thetaq12(x, N=60):
        return sum((-1) ** k * q12 ** ((k * (k + 1)) // 2) * x ** k for k in range(-N, N + 1))

    def M21(t, l):
        q4 = qe(mpf(1) / 4)
        num = theta(q * t) * theta(t * l) * theta(t * l / q12) * theta(t * l * l / q12)
        den = theta(t * l * q4) * theta(-t * l * q4) * theta(t * l / q4) * theta(-t * l / q4) * \
            theta(l / q) * theta(l / (q * q12))
        return num / den

    lam = e(mpf("0.21") - mpf("0.03") * I)
    show("(28) residual, f^(1) with corrected (204)", fabs(eq28(lambda t: f1(t, lam), t0)))
    for tt in [t0, mpf("0.8") - mpf("0.4") * I, mpf("-0.3") + mpf("0.9") * I]:
        F = f1(tt, lam)
        show(f"  |f^(1)| at {nstr(tt, 3)}", fabs(F))
        show("  f^(1) - (-g00 + M21 g01)  [(30)-(31), (200) sign]", fabs(F - (-g00(tt) + M21(tt, lam) * g01(tt))))

    # weights in (29)/(32): M21(gamma . (z,u,tau)) / M21(z,u,tau) against (c tau + d)
    def M21zut(z, u, tau_):
        qq = e(tau_)
        th = lambda x: sum((-1) ** k * qq ** ((k * (k + 1)) // 2) * x ** k for k in range(-80, 81))
        t, l = e(z), e(u)
        q4, q2 = e(tau_ / 4), e(tau_ / 2)
        num = th(qq * t) * th(t * l) * th(t * l / q2) * th(t * l * l / q2)
        den = th(t * l * q4) * th(-t * l * q4) * th(t * l / q4) * th(-t * l / q4) * th(l / qq) * th(l / (qq * q2))
        return num / den

    def mul(A, Bm):
        a, b, c_, d = A
        e_, f, g, h = Bm
        return (a * e_ + b * g, a * f + b * h, c_ * e_ + d * g, c_ * f + d * h)

    S = (0, -1, 1, 0)
    T = (1, 1, 0, 1)
    z, u, tau1 = mpf("0.13") + mpf("0.05") * I, mpf("0.21") - mpf("0.03") * I, mpf("0.1") + mpf("1.1") * I
    print("weights: M21(gamma.)/M21 compared with (c tau + d)^(-1)")
    for name, g in [("T2", mul(T, T)), ("STS", mul(mul(S, T), S)), ("TST", mul(mul(T, S), T))]:
        a, b, c_, d = g
        j = c_ * tau1 + d
        ratio = M21zut(z / j, u / j, (a * tau1 + b) / j) / M21zut(z, u, tau1)
        show(f"  {name}: |ratio - j^(-1)|", fabs(ratio - 1 / j))
        show(f"  {name}: |ratio - j|", fabs(ratio - j))


def hypergeometric():
    tau = mpf("0.05") + mpf("0.3") * I
    q = e(tau)

    def theta(x, N=80):
        return sum((-1) ** k * q ** ((k * (k + 1)) // 2) * x ** k for k in range(-N, N + 1))

    def poch(x, k):
        p = mpf(1)
        for i in range(k):
            p *= 1 - x * q ** i
        return p

    def pinf(x):
        return poch(x, 900)

    def phi(A, Bs, t, K=1200):  # incremental terms; |t| <= 0.85 needs K ~ 800 for 10^-60
        s, term = 0, mpf(1)
        for k in range(K):
            s += term
            num = 1
            for x in A:
                num *= 1 - x * q ** k
            den = 1 - q ** (k + 1)
            for x in Bs:
                den *= 1 - x * q ** k
            term = term * num / den * t
        return s

    a = [e(mpf("0.13") + mpf("0.02") * I), e(mpf("0.31") - mpf("0.05") * I)]
    b = [q, e(mpf("0.57") + mpf("0.03") * I)]
    r = 2

    def eq11(f, t):
        L = f(t) - (1 + b[1] / q) * f(q * t) + b[1] / q * f(q * q * t)
        R = t * (f(t) - (a[0] + a[1]) * f(q * t) + a[0] * a[1] * f(q * q * t))
        return L - R

    def fsol(j):
        bj = b[j]
        Bj = mpf(1)
        if j != 0:
            for i in range(r):
                Bj *= pinf(a[i]) * pinf(q * b[i] / bj) / (pinf(q * a[i] / bj) * pinf(b[i]))
            Bj *= pinf(q) ** 3 / theta(bj / q)
        A = [q * x / bj for x in a]
        Bs = [q * b[i] / bj for i in range(r) if i != j]
        return lambda t: Bj * theta(bj * t / q) / theta(t) * phi(A, Bs, t)

    def gsol(j):  # reading of the garbled (16): upper q a_j/b_i, lower q a_j/a_i (i != j)
        aj = a[j]
        Aj = pinf(q) ** 2 / theta(aj / q)
        for i in range(r):
            if i != j:
                Aj /= pinf(a[i] / aj)
        for i in range(r):
            Aj *= pinf(a[i]) * pinf(b[i] / aj) / pinf(b[i])
        A = [q * aj / b[i] for i in range(r)]
        Bs = [q * aj / a[i] for i in range(r) if i != j]
        z = q
        for i in range(1, r):
            z *= b[i]
        for i in range(r):
            z /= a[i]
        return lambda t: Aj * theta(aj * t / q) / theta(t / q) * phi(A, Bs, z / t)

    print("== item 43: q-hypergeometric module, r = 2 ==")
    t0 = mpf("0.3") + mpf("0.2") * I
    t1 = mpf(300) - mpf(200) * I
    fs = [fsol(j) for j in range(r)]
    gs = [gsol(j) for j in range(r)]
    for j in range(r):
        show(f"(11) relative residual f^({j}) at t0", fabs(eq11(fs[j], t0)) / fabs(fs[j](t0)))
        show(f"(11) relative residual g^({j}) at t1", fabs(eq11(gs[j], t1)) / fabs(gs[j](t1)))

    tt = mpf("0.85") * e(mpf("0.1"))

    def W(fl, t):
        return [[f(t) for f in fl], [f(q * t) for f in fl]]

    def inv2(m):
        (p, qq), (r_, s) = m
        d = p * s - qq * r_
        return [[s / d, -qq / d], [-r_ / d, p / d]]

    def mmul(A, Bm):
        return [[sum(A[i][k] * Bm[k][j] for k in range(2)) for j in range(2)] for i in range(2)]

    M = mmul(inv2(W(gs, tt)), W(fs, tt))
    Q3 = pinf(q) ** 3

    def m18(i, j):
        bj, ai = b[j], a[i]
        return Q3 * theta(bj * tt) * theta(ai / bj * tt) * theta(ai) / (
            theta(tt) * theta(ai * tt) * theta(bj) * theta(ai / bj))

    for i in range(r):
        show(f"|M[{i}][1]|", fabs(M[i][1]))
        show(f"M[{i}][1] - (18)", fabs(M[i][1] - m18(i, 1)))


if __name__ == "__main__":
    print(f"working dps: {mp.dps}")
    figure_eight()
    hypergeometric()
