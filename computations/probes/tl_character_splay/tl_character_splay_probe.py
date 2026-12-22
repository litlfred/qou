#!/usr/bin/env python3
"""Probe B of bean qou-splp: Temperley-Lieb character splay of nucleon clusters.

Preregistered in PREREGISTRATION.md (pushed before this script was written).
Exact integer arithmetic only (sympy polynomials over ZZ). No measured input.

The splay of k three-strand nucleons [2,1] in TL_{3k}(q), q generic, is the
two-row part of s_{21}^k (Littlewood-Richardson, then the quotient H -> TL).
"""
from math import comb, factorial
import sympy as sp


def schur(lam, xs):
    """Schur polynomial s_lam(xs) by the bialternant formula (exact)."""
    n = len(xs)
    lam = list(lam) + [0] * (n - len(lam))
    num = sp.Matrix(n, n, lambda i, j: xs[j] ** (lam[i] + n - 1 - i)).det()
    den = sp.Matrix(n, n, lambda i, j: xs[j] ** (n - 1 - i)).det()
    q, r = sp.div(sp.Poly(sp.expand(num), *xs), sp.Poly(sp.expand(den), *xs))
    assert r.is_zero
    return q


def decompose(poly, xs):
    """Write a symmetric polynomial as sum c_lam s_lam by leading monomials."""
    out = {}
    p = poly
    while not p.is_zero:
        mon, c = max(p.terms(), key=lambda t: t[0])  # lex-leading term
        lam = tuple(e for e in mon if e)
        assert list(mon) == sorted(mon, reverse=True), "not symmetric"
        out[lam] = out.get(lam, 0) + int(c)
        p = p - schur(lam, xs) * int(c)
    return out


def hook_dim(lam):
    """f^lam, the number of standard tableaux (hook length formula)."""
    n = sum(lam)
    conj = [sum(1 for r in lam if r > j) for j in range(lam[0])] if lam else []
    h = 1
    for i, r in enumerate(lam):
        for j in range(r):
            h *= (r - j - 1) + (conj[j] - i - 1) + 1
    return factorial(n) // h


def two_rows(d):
    return {l: c for l, c in d.items() if len(l) <= 2}


def fmt(d):
    return " + ".join(f"{c if c != 1 else ''}[{','.join(map(str, l))}]"
                      for l, c in sorted(d.items(), reverse=True))



def partitions(n, maxpart=None):
    maxpart = n if maxpart is None else maxpart
    if n == 0:
        yield ()
        return
    for k in range(min(n, maxpart), 0, -1):
        for rest in partitions(n - k, k):
            yield (k,) + rest


def mn_char(lam, mu):
    """Murnaghan-Nakayama: chi^lam at cycle type mu (exact integer)."""
    lam = list(lam)
    if not mu:
        return 1 if sum(lam) == 0 else 0
    r, rest = mu[0], mu[1:]
    # beta-numbers
    L = len(lam)
    beta = [lam[i] + (L - 1 - i) for i in range(L)]
    total = 0
    bs = set(beta)
    for b in beta:
        if b - r >= 0 and (b - r) not in bs:
            sign = (-1) ** sum(1 for c in beta if b - r < c < b)
            nb = sorted([c for c in beta if c != b] + [b - r], reverse=True)
            nl = [nb[i] - (L - 1 - i) for i in range(L)]
            total += sign * mn_char(tuple(x for x in nl if x), rest)
    return total


def class_size(mu):
    n = sum(mu)
    d = 1
    for k in set(mu):
        m = mu.count(k)
        d *= k ** m * factorial(m)
    return factorial(n) // d


def lr_by_characters(alpha, beta):
    """c^lam_{alpha beta} = <Ind_{S_a x S_b}(chi^alpha x chi^beta), chi^lam>,
    by Frobenius reciprocity as an average over S_a x S_b (exact)."""
    a, b = sum(alpha), sum(beta)
    out = {}
    for lam in partitions(a + b):
        tot = 0
        for m1 in partitions(a):
            for m2 in partitions(b):
                mu = tuple(sorted(m1 + m2, reverse=True))
                tot += (class_size(m1) * class_size(m2)
                        * mn_char(alpha, m1) * mn_char(beta, m2) * mn_char(lam, mu))
        c, r = divmod(tot, factorial(a) * factorial(b))
        assert r == 0
        if c:
            out[lam] = c
    return out


def main():
    # R1: full LR in S_6 by characters (Murnaghan-Nakayama), k = 2
    full = lr_by_characters((2, 1), (2, 1))
    print("R1  s21*s21 via S_6 characters =", fmt(full))
    dim = sum(c * hook_dim(l) for l, c in full.items())
    c1 = comb(6, 3) * hook_dim((2, 1)) ** 2
    print(f"C1  sum c f^lam = {dim}, expected {c1}:", "PASS" if dim == c1 else "FAIL")
    assert dim == c1

    # R2: two variables, k = 2 and 4
    x2 = sp.symbols("y1:3")
    t21 = schur((2, 1), x2)
    r2 = {k: decompose(t21 ** k, x2) for k in (2, 4)}
    ok = two_rows(full) == r2[2]
    print("C2  R1 two-row part == R2 at k=2:", "PASS" if ok else "FAIL")
    assert ok

    for k in (2, 4):
        print(f"RESULT k={k} (TL_{3*k}): {fmt(r2[k])}")
        tl = {l: hook_dim(l) for l in r2[k]}
        print(f"        TL_{3*k} irrep dimensions: "
              + ", ".join(f"[{','.join(map(str, l))}]={v}" for l, v in sorted(tl.items(), reverse=True)))

    p1 = r2[2] == {(4, 2): 1, (3, 3): 1}
    p2 = r2[4] == {(8, 4): 1, (7, 5): 3, (6, 6): 2}
    print("P1 [4,2]+[3,3], multiplicity one each:", "CONFIRMED" if p1 else "REFUTED")
    print("P2 [8,4]+3[7,5]+2[6,6]:", "CONFIRMED" if p2 else "REFUTED")


if __name__ == "__main__":
    main()
