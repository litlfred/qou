#!/usr/bin/env python3
"""One-generation Standard Model operator count WITH derivatives (Henning et al. 1512.03433).

Independent Python re-implementation of the weight-list Weyl functional in
sm_operator_count_eval.lean, extended by the conformal-character method:

* single-particle modules with the equations of motion removed: at derivative order k a
  scalar has Lorentz rep (k/2, k/2), a left-handed fermion ((k+1)/2, k/2), a left-handed
  field strength ((k+2)/2, k/2); right-handed fields swap l and r;
* integration by parts: multiply the integrand by 1/P = prod_v (1 - D x_v) over the four
  weights v of the vector rep;
* Weyl functional of SU(3) x SU(2)_W x SU(2)_l x SU(2)_r x U(1): 48 signed point
  evaluations (the general statement is Alternant.ct_weyl_eq_signed_sum in
  QOU/MathlibExt/WeylAlternant.lean).

Exact integer arithmetic throughout; no floats.  Weights are (2j_l, 2j_r, 2t_3, 6Y, a, b),
(a, b) the SU(3) exponents with e_3 = (-1, -1).  Expected values were preregistered in
docs/audits/2026-12-13-sm-operator-count-one-generation.md before the first run.
"""
from collections import Counter
from itertools import combinations
import sys


def comb(n, k):
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    num = 1
    den = 1
    for i in range(1, k + 1):
        num *= n - k + i
        den *= i
    return num // den

Z = (0, 0, 0, 0, 0, 0)


def add(a, b):
    return tuple(x + y for x, y in zip(a, b))


def smul(k, a):
    return tuple(k * x for x in a)


def lorentz(A, B):
    return [(A - 2 * i, B - 2 * j) for i in range(A + 1) for j in range(B + 1)]


TRI = [(1, 0), (0, 1), (-1, -1)]
TRIBAR = [(-a, -b) for a, b in TRI]
ADJ3 = [(1, -1), (-1, 1), (1, 2), (-1, -2), (2, 1), (-2, -1), (0, 0), (0, 0)]


def internal(col, iso, y):
    return [(t, y, c[0], c[1]) for c in col for t in iso]


FERMIONS = (internal(TRI, [1, -1], 1) + internal(TRIBAR, [0], -4) + internal(TRIBAR, [0], 2)
            + internal([(0, 0)], [1, -1], -3) + internal([(0, 0)], [0], 6))
HIGGS = internal([(0, 0)], [1, -1], 3)
GAUGE = ([(0, 0, a, b) for a, b in ADJ3] + [(t, 0, 0, 0) for t in (2, 0, -2)] + [(0, 0, 0, 0)])


def neg_int(i):
    return tuple(-x for x in i)


def tower(ints, lor, kmax):
    """Graded single-particle module: lor(k) gives the doubled Lorentz rep at order k."""
    c = Counter()
    for k in range(kmax + 1):
        A, B = lor(k)
        for (l, r) in lorentz(A, B):
            for i in ints:
                c[(k, (l, r) + i)] += 1
    return c


def power(tw, n, cap, alt):
    """Graded Sym^n (alt=False) or Lambda^n (alt=True) of a graded multiset, grade <= cap."""
    dp = [Counter() for _ in range(n + 1)]
    dp[0][(0, Z)] = 1
    for (g, w), m in tw.items():
        new = [Counter() for _ in range(n + 1)]
        for d in range(n + 1):
            for (gg, ww), c in dp[d].items():
                for j in range(0, n - d + 1):
                    if gg + j * g > cap:
                        break
                    coef = comb(m, j) if alt else comb(m + j - 1, j)
                    if coef == 0:
                        break
                    new[d + j][(gg + j * g, add(ww, smul(j, w)))] += c * coef
        dp = new
    return dp[n]


def conv(a, b, cap):
    out = Counter()
    for (g1, w1), c1 in a.items():
        for (g2, w2), c2 in b.items():
            if g1 + g2 <= cap:
                out[(g1 + g2, add(w1, w2))] += c1 * c2
    return out


SU3 = [(1, (0, 0)), (-1, (1, -1)), (-1, (1, 2)), (1, (3, 0)), (1, (3, 3)), (-1, (4, 2))]
SU2C = [(1, (0, 0, 0)), (-1, (2, 0, 0)), (-1, (0, 2, 0)), (-1, (0, 0, 2)), (1, (2, 2, 0)),
        (1, (2, 0, 2)), (1, (0, 2, 2)), (-1, (2, 2, 2))]
VEC = [(1, 1), (1, -1), (-1, 1), (-1, -1)]


def haar(ch, g, ibp=True):
    total = 0
    subsets = [()] if not ibp else [s for r in range(5) for s in combinations(VEC, r)]
    for S in subsets:
        gg = g - len(S)
        if gg < 0:
            continue
        sl = sum(v[0] for v in S)
        sr = sum(v[1] for v in S)
        sign_s = (-1) ** len(S)
        for s3, (a, b) in SU3:
            for s2, (l, r, t) in SU2C:
                total += sign_s * s3 * s2 * ch.get((gg, (l - sl, r - sr, t, 0, a, b)), 0)
    return total


def fields(kmax):
    F = tower(FERMIONS, lambda k: (k + 1, k), kmax)
    Fb = tower([neg_int(i) for i in FERMIONS], lambda k: (k, k + 1), kmax)
    H = tower(HIGGS, lambda k: (k, k), kmax)
    Hb = tower([neg_int(i) for i in HIGGS], lambda k: (k, k), kmax)
    X = tower(GAUGE, lambda k: (k + 2, k), kmax) + tower(GAUGE, lambda k: (k, k + 2), kmax)
    return F, Fb, H, Hb, X


def count(nf, nx, ns, g):
    F, Fb, H, Hb, X = fields(g)
    ferm = Counter()
    for a in range(nf + 1):
        ferm.update(conv(power(F, a, g, True), power(Fb, nf - a, g, True), g))
    scal = Counter()
    for c in range(ns + 1):
        scal.update(conv(power(H, c, g, False), power(Hb, ns - c, g, False), g))
    ch = conv(conv(ferm, power(X, nx, g, False), g), scal, g)
    return haar(ch, g)


# (label, fermions, field strengths, scalars, derivatives, expected or None)
CLASSES = [
    ("d=6 psi^4", 4, 0, 0, 0, 38), ("d=6 psi^2 phi^3", 2, 0, 3, 0, 6),
    ("d=6 phi^6", 0, 0, 6, 0, 1), ("d=6 psi^2 X phi", 2, 1, 1, 0, 16),
    ("d=6 X^2 phi^2", 0, 2, 2, 0, 8), ("d=6 X^3", 0, 3, 0, 0, 4), ("d=6 X phi^4", 0, 1, 4, 0, 0),
    ("d=6 phi^4 D^2", 0, 0, 4, 2, 2), ("d=6 psi^2 phi^2 D", 2, 0, 2, 1, 9),
    ("d=6 phi^2 D^4", 0, 0, 2, 4, 0), ("d=6 psi^2 phi D^2", 2, 0, 1, 2, 0),
    ("d=6 psi^2 D^3", 2, 0, 0, 3, 0), ("d=6 X phi^2 D^2", 0, 1, 2, 2, 0),
    ("d=6 X^2 D^2", 0, 2, 0, 2, 0), ("d=6 X psi^2 D", 2, 1, 0, 1, 0),
    ("d=6 X phi D^3", 0, 1, 1, 3, 0), ("d=6 phi^3 D^3", 0, 0, 3, 3, 0),
    ("d=6 X^2 phi D", 0, 2, 1, 1, 0), ("d=6 X phi^3 D", 0, 1, 3, 1, 0),
    ("d=6 phi^5 D", 0, 0, 5, 1, 0), ("d=6 psi^2 phi^3 (check)", 2, 0, 3, 0, 6),
    ("d=5 psi^2 phi D", 2, 0, 1, 1, 0), ("d=5 phi^3 D^2", 0, 0, 3, 2, 0),
    ("d=5 X phi D^2", 0, 1, 1, 2, 0), ("d=5 phi D^4", 0, 0, 1, 4, 0),
    ("d=5 X phi^2 D", 0, 1, 2, 1, 0), ("d=5 phi^4 D", 0, 0, 4, 1, 0),
    ("d=4 phi^2 D^2 (not compared)", 0, 0, 2, 2, None),
    ("d=4 psi^2 D (not compared)", 2, 0, 0, 1, None),
]


def main():
    ok = True
    d6 = 0
    for label, nf, nx, ns, g, exp in CLASSES:
        n = count(nf, nx, ns, g)
        mark = "" if exp is None else ("ok" if n == exp else "MISMATCH")
        ok &= exp is None or n == exp
        if label.startswith("d=6") and "(check)" not in label:
            d6 += n
        print(f"{label:32s} {n:4d}  expected {exp}  {mark}", flush=True)
    print(f"d=6 total {d6} (expected 84)")
    ok &= d6 == 84
    print("ALL AGREE" if ok else "DISAGREEMENT")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
