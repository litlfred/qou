"""Preregistered: preregistration-homogeneous-top.md. Exact sympy; no float, no measured input."""
import random

import sympy as sp

import homfly_zdegree_probe as P

a, z = P.a, P.z


def F(word, n):
    e = P.word_element(word, n)
    return sp.expand(sum(c * P.trace_basis(p) for p, c in e.items()))


def top(word, n):
    d = len(word) - (n - 1)
    return sp.simplify(sp.expand(F(word, n) * z ** 40).coeff(z, d + 40))


def product_formula(word, n):
    r = sp.Integer(1)
    for i in range(n - 1):
        cs = [sg for j, sg in word if j == i]
        if not cs:
            r *= a - 1 / a
        else:
            r *= a if cs[0] else sp.Integer(-1) ** (len(cs) - 1) / a
    return sp.simplify(r)


def main():
    rng = random.Random(2)
    bad = 0
    for _ in range(150):
        n = rng.choice([2, 3, 4, 5])
        signs = [rng.choice([True, False]) for _ in range(n - 1)]
        k = rng.randint(1, 8)
        word = [(i, signs[i]) for i in (rng.randrange(n - 1) for _ in range(k))]
        if sp.simplify(top(word, n) - product_formula(word, n)) != 0:
            bad += 1
            print("H1 mismatch", n, word)
    print(f"H1: {150 - bad}/150 homogeneous words match the product formula")
    fails = 0
    tried = 0
    while tried < 60:
        n = rng.choice([3, 4, 5])
        k = rng.randint(2, 8)
        word = [(rng.randrange(n - 1), rng.choice([True, False])) for _ in range(k)]
        if P.homogeneous(word):
            continue
        tried += 1
        if sp.simplify(top(word, n) - product_formula(word, n)) != 0:
            fails += 1
    print(f"H2: product formula fails on {fails}/60 non-homogeneous words")
    print("H1", bad == 0, "H2", fails >= 1)


if __name__ == "__main__":
    main()
