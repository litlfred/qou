"""Charge-d hop pairs of the A5 representations 4 and 5 in W (x) W, in exact arithmetic.

Preregistered in PREREGISTRATION.md, addendum 3. Exact argument: in the C5 Fourier basis the 4
(Bring's cubic) is s1 + s2 and the 5 is the orthogonal vector 2 s1 - s2 of Sym^2 W. This script
projects s1 = f_{3d} (x) f_{3d} onto the 4- and 5-isotypic parts with the A5 character projectors
(rational matrices), works in Q(w) with w^4 + w^3 + w^2 + w + 1 = 0, and prints the coefficients on
(s1, f_{4d} (x) f_{2d}, f_{2d} (x) f_{4d}). Expected: 4 -> (1, 1, 1)/3, 5 -> (2, -1, -1)/3.
"""
import itertools
import sympy as sp

w = sp.Symbol('w')
CYC = w**4 + w**3 + w**2 + w + 1


def red(e):
    return sp.rem(sp.expand(e), CYC, w)


def sign(p):
    return sp.combinatorics.Permutation(list(p)).signature()


A5 = [p for p in itertools.permutations(range(5)) if sign(p) == 1]


def order(p):
    return sp.combinatorics.Permutation(list(p)).order()


CHI = {'4': lambda p: sum(1 for i in range(5) if p[i] == i) - 1,
       '5': lambda p: {1: 5, 2: 1, 3: -1, 5: 0}[order(p)]}


def projector(rep):
    """(dim/60) sum chi(g) g on V (x) V, as a dict of non-zero rational entries."""
    d = int(rep)
    M = {}
    for p in A5:
        c = sp.Rational(d * CHI[rep](p), 60)
        if c == 0:
            continue
        for i in range(5):
            for j in range(5):
                key = (p[i] * 5 + p[j], i * 5 + j)
                M[key] = M.get(key, 0) + c
    return M


def f(q):  # unnormalised Fourier vector; the common 1/5 cancels in the ratios below
    return [w ** ((q * k) % 5) for k in range(5)]


def conj(e):
    return red(sp.expand(e).subs(w, w**4))


def tens(a, b):
    return [a[i] * b[j] for i in range(5) for j in range(5)]


def coeff(basis, vec):  # <basis, vec> / <basis, basis>, both unnormalised
    num = red(sum(conj(x) * y for x, y in zip(basis, vec)))
    den = red(sum(conj(x) * x for x in basis))
    return sp.simplify(num / den)


if __name__ == '__main__':
    for d in (1, 2):
        s1 = tens(f(3 * d), f(3 * d))
        t2 = tens(f(4 * d), f(2 * d))
        t3 = tens(f(2 * d), f(4 * d))
        for rep in ('4', '5'):
            P = projector(rep)
            v = [0] * 25
            for (r, c), x in P.items():
                v[r] += x * s1[c]
            print(d, rep, [coeff(b, v) for b in (s1, t2, t3)])
