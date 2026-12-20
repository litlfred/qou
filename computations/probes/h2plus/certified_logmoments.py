#!/usr/bin/env python3
"""Closed-form log moments for the H2+ certificates (issue 14736, step C5.4a).

  m_n(b) = int_1^inf x^n e^{-b(x-1)} L(x) dx,  L(x) = ln((x+1)/(x-1)),  n >= 0,
is an EXACT rational combination of three constants,
  m_n = r_n + s_n ln 2 + t_n Ehat + v_n GL,   Ehat = e^{2b} E_1(2b),   GL = gamma + ln b,
because, with u = x - 1 and u = x + 1,
  int_1^inf x^n e^{-b(x-1)} ln(x-1) = sum_j C(n,j) j!/b^(j+1) (H_j - GL)          (Gamma'(j+1) = j!(H_j - gamma)),
  int_1^inf x^n e^{-b(x-1)} ln(x+1) = sum_j C(n,j) (-1)^(n-j) k_j,  k_j = e^{2b} int_2^inf u^j e^{-bu} ln u,
  k_0 = (ln 2 + Ehat)/b,  k_j = (2^j ln 2 + j k_{j-1} + g_{j-1})/b,  g_m = e^{2b} int_2^inf u^m e^{-bu} (rational).
The remaining moment m_{-1} = int_1^inf e^{-b(x-1)} L(x)/x is enclosed once per b by certified_logint.py.

So I(A, b) = int e^{-b(x-1)} A(x) L(x)/x = A_0 m_{-1} + sum_{k>=1} A_k m_{k-1} is evaluated with every
cancellation done in exact rationals, and only four constant enclosures enter at the end.

Constants (no floating point):
  Ehat   Stieltjes continued fraction e^z E_1(z) = 1/(z+ 1/(1+ 1/(z+ 2/(1+ 2/(z+ ...))))), z > 0: positive
         partial numerators, so consecutive convergents bracket the value (cited: Wall, Analytic theory
         of continued fractions, Ch. XVIII; Abramowitz-Stegun 5.1.22).
  GL     gamma + ln(2b) = Ein(2b) - E_1(2b), Ein(z) = sum_{k>=1} (-1)^(k+1) z^k/(k k!) (alternating with
         decreasing terms past k > z, so the first omitted term bounds the tail); GL = that - ln 2.
"""
from __future__ import annotations

from fractions import Fraction as F
from functools import lru_cache

import certified_logint as LI

I = LI.I


def _fact(n):
    out = 1
    for k in range(2, n + 1):
        out *= k
    return out


@lru_cache(maxsize=None)
def ehat(z, depth=4000, tol=F(1, 10 ** 70)):
    """Interval for e^z E_1(z), z > 0 rational, from two consecutive Stieltjes convergents."""
    z = F(z)
    # S-fraction coefficients: z, 1, z, 1, z, ... with numerators 1, 1, 1, 2, 2, 3, 3, ...
    def conv(N):
        nums = [1] + [((k + 1) // 2) for k in range(1, N)]
        dens = [z if k % 2 == 0 else F(1) for k in range(N)]
        v = dens[N - 1]
        for k in range(N - 2, -1, -1):
            v = dens[k] + nums[k + 1] / v
        return nums[0] / v
    N = 40
    while True:
        a, b = conv(N), conv(N + 1)
        lo, hi = min(a, b), max(a, b)
        if hi - lo < tol:
            return I(LI.dn(lo), LI.up(hi))
        N *= 2
        assert N <= depth


@lru_cache(maxsize=None)
def ein(z, tol=F(1, 10 ** 80)):
    """Interval for Ein(z) = sum_{k>=1} (-1)^(k+1) z^k/(k k!)."""
    z = F(z)
    s, k, t = F(0), 1, z
    while True:
        term = t / k
        s += term if k % 2 else -term
        k += 1
        t = t * z / k
        nxt = t / k
        if k > z + 1 and nxt < tol:
            return I(LI.dn(s - nxt), LI.up(s + nxt))


@lru_cache(maxsize=None)
def constants(b):
    b = F(b)
    z = 2 * b
    E = ehat(z)
    E1 = E * LI.exp_I(-z)
    GL = ein(z) - E1 - LI.LN2
    return {"ln2": LI.LN2, "E": E, "GL": GL}


@lru_cache(maxsize=None)
def m_minus1(b, K=96):
    old = LI.K
    LI.K = K
    try:
        return LI.logint([F(1)], F(b), tol=F(1, 10 ** 70))
    finally:
        LI.K = old


@lru_cache(maxsize=None)
def moments(b, nmax):
    """[(r, s, t, v)] for n = 0..nmax: m_n = r + s ln2 + t Ehat + v GL (exact rationals)."""
    b = F(b)
    # g_m = e^{2b} int_2^inf u^m e^{-bu} du, m >= 0
    g = [sum(F(_fact(m), _fact(m - i)) * 2 ** (m - i) / b ** (i + 1) for i in range(m + 1)) for m in range(nmax + 1)]
    # k_j as (r, s, t) over (1, ln2, Ehat)
    k = [(F(0), 1 / b, 1 / b)]
    for j in range(1, nmax + 1):
        pr, ps, pt = k[-1]
        k.append(((j * pr + g[j - 1]) / b, (2 ** j + j * ps) / b, j * pt / b))
    H = [F(0)]
    for j in range(1, nmax + 1):
        H.append(H[-1] + F(1, j))
    out = []
    for n in range(nmax + 1):
        r = s = t = v = F(0)
        for j in range(n + 1):
            c = _fact(n) // (_fact(j) * _fact(n - j))
            sg = -1 if (n - j) % 2 else 1
            r += c * sg * k[j][0]
            s += c * sg * k[j][1]
            t += c * sg * k[j][2]
            f = c * F(_fact(j)) / b ** (j + 1)
            r -= f * H[j]
            v += f
        out.append((r, s, t, v))
    return out


def logint(A, b):
    """Interval for int_1^inf e^{-b(x-1)} A(x) L(x)/x dx (same contract as certified_logint.logint)."""
    b = F(b)
    A = [F(x) for x in A]
    C = constants(b)
    total = I(0)
    if A and A[0]:
        total = total + m_minus1(b) * A[0]
    if len(A) > 1:
        mo = moments(b, len(A) - 2)
        R = S = T = V = F(0)
        for kk in range(1, len(A)):
            if A[kk]:
                r, s, t, v = mo[kk - 1]
                R += A[kk] * r
                S += A[kk] * s
                T += A[kk] * t
                V += A[kk] * v
        total = total + I(R) + C["ln2"] * S + C["E"] * T + C["GL"] * V
    return total


if __name__ == "__main__":
    import mpmath as mp
    q = lambda x: mp.nstr(mp.mpf(x.numerator) / x.denominator, 15)
    b = F(28, 10)
    C = constants(b)
    print("Ehat", q(C["E"].lo), q(C["E"].hi - C["E"].lo))
    print("GL  ", q(C["GL"].lo), q(C["GL"].hi - C["GL"].lo))
    for A in ([F(0), F(1)], [F(0)] * 11 + [F(1)], [F(1), F(-2), F(3)]):
        v, w = logint(A, b), LI.logint(A, b)
        print(len(A) - 1, q(v.lo), q(v.hi - v.lo), "| old", q(w.lo), q(w.hi - w.lo))
