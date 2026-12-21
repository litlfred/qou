#!/usr/bin/env python3
"""Third-order 1/Z coefficient for the two-electron 1s^2 state (engine check).

This is the validation step for a third-order solver. It must reproduce the
published He-like coefficients before the engine is extended to three
electrons. Model: Z = 1 hydrogenic H0, V = 1/r12, Rayleigh-Schrodinger
perturbation theory; E3 = <psi1|V - E1|psi1> (Wigner 2n+1 rule).

The first-order pair function is expanded in coupled partial waves
Phi_l(a,b) = sum_m (-1)^(l-m)/sqrt(2l+1) |a l m>|b l -m>, with orbitals a, b
the eigenstates of h in the monomial basis r^(l+1+p) e^(-z r). The matrix
elements of 1/r12 between pair channels are
    <Phi_l(ab)|1/r12|Phi_l'(cd)> = sum_k (-1)^(l+l') sqrt((2l+1)(2l'+1)) (l k l';000)^2 R^k(ac;bd).
Radial integrals over monomials are exact rationals (fmpq). The orbital
diagonalisation is done in mpmath at 110 digits; the four-index contraction
is a two-dimensional convolution done with arb ball arithmetic (python-flint),
so every printed digit carries a rigorous error bound from that stage on.
No floating-point (float64) arithmetic anywhere.

Usage: python3 he_third_order.py --N 12 --L 6
"""
import sys, time
from fractions import Fraction as Fr
from functools import lru_cache

import flint
import mpmath as mpm
from flint import arb, arb_poly, fmpq
from sympy.physics.wigner import wigner_3j

flint.ctx.prec = 400
mpm.mp.dps = 110
LOG = lambda *a: print(*a, file=sys.stderr, flush=True)  # noqa: E731

E1_HE = Fr(5, 8)


@lru_cache(None)
def fact(n):
    return flint.fmpz(n).fac_ui(n) if False else flint.fmpz.fac_ui(n)


@lru_cache(None)
def K(k, P1, Z1, P2, Z2):
    """int int r1^P1 e^(-Z1 r1) r2^P2 e^(-Z2 r2) r<^k / r>^(k+1), exact (fmpq)."""
    Z1, Z2 = fmpq(Z1.numerator, Z1.denominator), fmpq(Z2.numerator, Z2.denominator)
    S = Z1 + Z2
    out = fmpq(0)
    # region r2 < r1: x = r1, y = r2
    m, n = P1 - k - 1, P2 + k
    assert m >= 0
    tail = fmpq(0)
    for j in range(n + 1):
        tail += Z2**j / fact(j) * fact(m + j) / S ** (m + j + 1)
    out += fact(n) / Z2 ** (n + 1) * (fact(m) / Z1 ** (m + 1) - tail)
    # region r2 > r1
    m, n = P1 + k, P2 - k - 1
    assert n >= 0
    tail = fmpq(0)
    for j in range(n + 1):
        tail += Z2**j / fact(j) * fact(m + j) / S ** (m + j + 1)
    out += fact(n) / Z2 ** (n + 1) * tail
    return out


def threej_sq(l, k, lp):
    return Fr(str(wigner_3j(l, k, lp, 0, 0, 0) ** 2))


def ang(l, lp, k):
    """(-1)^(l+l') sqrt((2l+1)(2l'+1)) (l k l';000)^2, as arb."""
    t = threej_sq(l, k, lp)
    if t == 0:
        return None
    return (-1) ** (l + lp) * arb((2 * l + 1) * (2 * lp + 1)).sqrt() * arb(fmpq(t.numerator, t.denominator))


def to_arb(x):
    return arb(mpm.nstr(x, 115, strip_zeros=False))


class Channel:
    """Orbitals of one l: eigenstates of h in the monomial basis."""

    def __init__(self, l, N, rates):
        self.l, self.N, self.rates = l, N, rates
        self.f = [(l + 1 + p, z) for z in rates for p in range(N)]  # (power, rate)
        M = len(self.f)
        S = mpm.matrix(M, M)
        H = mpm.matrix(M, M)
        for i, (pi, zi) in enumerate(self.f):
            for j, (pj, zj) in enumerate(self.f):
                P, Z = pi + pj, zi + zj
                ov = Fr(int(fact(P)), 1) / Z ** (P + 1)
                # <f_i|h|f_j>, h f_j = -1/2 f_j'' + l(l+1)/(2r^2) f_j - f_j/r
                def I(p):  # int r^p e^(-Z r)
                    return Fr(int(fact(p)), 1) / Z ** (p + 1)
                hv = (-Fr(pj * (pj - 1), 2) + Fr(l * (l + 1), 2)) * I(P - 2) \
                    + (zj * pj - 1) * I(P - 1) - zj * zj / 2 * I(P)
                S[i, j] = mpm.mpf(ov.numerator) / ov.denominator
                H[i, j] = mpm.mpf(hv.numerator) / hv.denominator
        # generalised eigenproblem via Cholesky (basis is linearly independent)
        Lc = mpm.cholesky(S)
        Li = mpm.inverse(Lc)
        e, W = mpm.eigsy(Li * H * Li.T)
        C = Li.T * W
        self.e = [e[i] for i in range(M)]
        self.C = C
        self.M = M


def run(N, L, rates=(Fr(1), Fr(2))):
    t0 = time.time()
    ch = [Channel(l, N, rates) for l in range(L + 1)]
    LOG(f"orbitals done ({time.time()-t0:.0f}s); lowest l=0 energy {mpm.nstr(ch[0].e[0], 30)}")
    # first-order coefficients t_ab and T = C t C^T (monomial basis), per l
    T, E2 = [], {}
    norm_l = []
    norm2 = arb(0)
    for c in ch:
        l, M = c.l, c.M
        # R^l(a 1s; b 1s), 1s = 2 r e^(-r): monomial integrals with an extra (1, 1)
        I = [[K(l, pi + 1, zi + 1, pj + 1, zj + 1) * 4 for (pj, zj) in c.f] for (pi, zi) in c.f]
        Imp = mpm.matrix([[mpm.mpf(int(x.p)) / int(x.q) for x in row] for row in I])
        R = c.C.T * Imp * c.C
        pref = mpm.mpf((-1) ** l) / mpm.sqrt(2 * l + 1)
        t = mpm.matrix(M, M)
        e2 = mpm.mpf(0)
        for a in range(M):
            for b in range(M):
                if l == 0 and abs(c.e[a] + mpm.mpf(1) / 2) < mpm.mpf(10) ** -60 \
                        and abs(c.e[b] + mpm.mpf(1) / 2) < mpm.mpf(10) ** -60:
                    continue  # the reference pair (1s, 1s)
                v = pref * R[a, b]
                t[a, b] = v / (-1 - c.e[a] - c.e[b])
                e2 += t[a, b] * v
        E2[l] = e2
        Tm = c.C * t * c.C.T
        T.append([[to_arb(Tm[i, j]) for j in range(M)] for i in range(M)])
        nl = to_arb(sum(t[a, b] ** 2 for a in range(M) for b in range(M)))
        norm_l.append(nl)
        norm2 += nl
    LOG(f"first order done ({time.time()-t0:.0f}s); E2 truncated {mpm.nstr(sum(E2.values()), 20)}")
    # E3 = sum_{l,l'} sum_k ang * S_{ll'k} - E1 <psi1|psi1>
    nr = len(rates)
    E3 = {}
    for l in range(L + 1):
        for lp in range(L + 1):
            ks = [k for k in range(abs(l - lp), l + lp + 1) if ang(l, lp, k) is not None]
            acc = arb(0)
            for bi in range(nr):
                for bj in range(nr):
                    for bp in range(nr):
                        for bq in range(nr):
                            B = 2 * N - 1
                            pa = [arb(0)] * (B * N)
                            pb = [arb(0)] * (B * N)
                            for a in range(N):
                                for b in range(N):
                                    pa[a + B * b] = T[l][bi * N + a][bj * N + b]
                                    pb[a + B * b] = T[lp][bp * N + a][bq * N + b]
                            G = (arb_poly(pa) * arb_poly(pb)).coeffs()
                            Z1 = rates[bi] + rates[bp]
                            Z2 = rates[bj] + rates[bq]
                            for idx, g in enumerate(G):
                                s1, s2 = idx % B, idx // B
                                if s1 > 2 * N - 2:
                                    continue
                                P1, P2 = l + lp + 2 + s1, l + lp + 2 + s2
                                for k in ks:
                                    kv = K(k, P1, Z1, P2, Z2)
                                    acc += ang(l, lp, k) * g * arb(kv)
            E3[(l, lp)] = acc
        LOG(f"  E3 row l={l} done ({time.time()-t0:.0f}s)")
    e3 = sum(E3.values(), arb(0)) - arb(fmpq(5, 8)) * norm2
    # partial sums: everything with max(l, l') <= Lam
    cum = []
    for Lam in range(L + 1):
        c = sum((E3[(l, lp)] for l in range(Lam + 1) for lp in range(Lam + 1)), arb(0))
        c -= arb(fmpq(5, 8)) * sum(norm_l[:Lam + 1], arb(0))
        cum.append(c)
    run.cum = cum
    return E2, E3, norm2, e3


if __name__ == "__main__":
    N = int(sys.argv[sys.argv.index("--N") + 1]) if "--N" in sys.argv else 8
    L = int(sys.argv[sys.argv.index("--L") + 1]) if "--L" in sys.argv else 3
    rates = (Fr(1), Fr(2))
    if "--rates" in sys.argv:
        rates = tuple(Fr(x) for x in sys.argv[sys.argv.index("--rates") + 1].split(","))
    E2, E3, n2, e3 = run(N, L, rates)
    print("E2 truncated", mpm.nstr(sum(E2.values()), 15), "by l", [mpm.nstr(E2[l], 6) for l in E2])
    print("E3 truncated", e3.str(15), "norm", n2.str(10))
    for Lam, c in enumerate(run.cum):
        print("cum", Lam, c.str(15))
