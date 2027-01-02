#!/usr/bin/env python3
"""Exact check: does any three-dimensional hom space Hom(Y, X^{(x)3}) of U_q(sl3)
carry the conductor-seven crossing spectrum (a scalar times the seventh roots at
the quadratic residues 1,2,4 or at the non-residues 3,5,6), for some root of unity q?
At a root of unity this models the semisimplified category with the GENERIC channel
decomposition; hom spaces that become three-dimensional only by truncation, and X with
a + b > 6, are not covered.

X runs over the dominant weights (a, b), a >= b, a + b <= 6 (the dual (b, a) gives the
same spectra, since C(a, b) = C(b, a)). Channels Z of X (x) X are split into Sym^2 X (sign +1) and
Lambda^2 X (sign -1) by weight multisets. On the channel basis the first crossing acts by
sign_Z * v^{C(Z)} times a common factor, with C(a, b) = a^2 + ab + b^2 + 3a + 3b and v a
root of unity (theta_Z = v^{2 C(Z)}).

For a spectrum with exponent differences d1, d2 (g = gcd) and relative signs s1, s2,
the ratios are seventh roots only if v^(14 g) = 1, so trying v = exp(2 pi i k / (14 g)),
0 <= k < 14 g, is exhaustive. This uses only integers and exact residues mod 7 (no
floating comparison: phases are rationals). No measured input.
Usage: python3 -I docs/audits/2026-12-29-sl3-hom-spectrum-check.py
"""
from collections import Counter
from fractions import Fraction
import math


def weights(a, b):
    w = Counter()
    for x in range(b, a + b + 1):
        for y in range(0, b + 1):
            for z in range(y, x + 1):
                p = (z, x + y - z, (a + 2 * b) - x - y)
                w[(p[0] - p[1], p[1] - p[2])] += 1
    return w


def decompose(wts):
    wts = Counter(wts)
    out = Counter()
    while wts:
        hw = max(wts, key=lambda p: (2 * p[0] + p[1]) + (p[0] + 2 * p[1]))
        m = wts[hw]
        assert hw[0] >= 0 and hw[1] >= 0 and m > 0
        out[hw] += m
        for p, k in weights(*hw).items():
            wts[p] -= m * k
            assert wts[p] >= 0
            if wts[p] == 0:
                del wts[p]
    return out


def sym_alt(x):
    ws = [p for p, m in weights(*x).items() for _ in range(m)]
    s, a = Counter(), Counter()
    for i in range(len(ws)):
        for j in range(i, len(ws)):
            t = (ws[i][0] + ws[j][0], ws[i][1] + ws[j][1])
            s[t] += 1
            if i != j:
                a[t] += 1
    return decompose(s), decompose(a)


def tensor(x, y):
    w = Counter()
    for p, m in weights(*x).items():
        for r, n in weights(*y).items():
            w[(p[0] + r[0], p[1] + r[1])] += m * n
    return decompose(w)


def cas(z):
    a, b = z
    return a * a + a * b + b * b + 3 * a + 3 * b


PDS = [{1, 2, 4}, {3, 5, 6}]


def qr_shape(exps):
    s = {e % 7 for e in exps}
    return len(s) == 3 and any({(e + t) % 7 for e in s} == q for q in PDS for t in range(7))


def survives(sp):
    c0, e0 = sp[0]
    d = [c - c0 for c, _ in sp[1:]]
    sg = [e * e0 for _, e in sp[1:]]
    if not any(d):
        return []  # all twists equal: eigenvalues +-1 times a scalar, never three distinct
    g = math.gcd(*d)
    m = 14 * g
    hits = []
    for k in range(m):
        ex = []
        for di, si in zip(d, sg):
            ph = Fraction(di * k, m) + (0 if si > 0 else Fraction(1, 2))
            r = ph * 7
            if r.denominator != 1:
                break
            ex.append(int(r) % 7)
        else:
            if qr_shape([0] + ex):
                hits.append((k, m))
    return hits


def main():
    checked, found = 0, []
    for a in range(1, 7):
        for b in range(0, a + 1):
            if a + b > 6:
                continue
            x = (a, b)
            s, al = sym_alt(x)
            chans = [(z, 1, m) for z, m in s.items()] + [(z, -1, m) for z, m in al.items()]
            ys = set()
            for z, _, _ in chans:
                ys |= set(tensor(z, x))
            for y in sorted(ys):
                sp = []
                for z, e, m in chans:
                    sp += [(cas(z), e)] * (m * tensor(z, x).get(y, 0))
                if len(sp) != 3:
                    continue
                checked += 1
                h = survives(sp)
                print(x, y, sp, "SURVIVES" if h else "fails")
                if h:
                    found.append((x, y, h[:3]))
    print("three-dimensional hom spaces checked:", checked, "survivors:", len(found))


if __name__ == "__main__":
    main()
