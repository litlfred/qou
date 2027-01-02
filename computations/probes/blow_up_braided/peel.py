"""Peeling full turns off a closed braid: exact checks for
docs/audits/2027-01-02-blow-up-inside-the-braided-category.md. No measured value."""
from math import gcd
from sympy import Poly, eye, symbols, zeros, cancel

t = symbols("t")


def peel(p, m):
    """Strands in each blow-up of the closed braid T(p, m), and strands dropped at each swap."""
    steps, dropped = [], []
    p, m = min(p, m), max(p, m)
    while p > 1:
        while m > p:
            steps.append(p)
            m -= p
        dropped.append(p - m)
        p, m = m, p
    return steps, dropped


def check_counts(top=40):
    n = 0
    for p in range(2, top):
        for m in range(p + 1, top + 1):
            if gcd(p, m) > 1:
                continue
            steps, dropped = peel(p, m)
            assert sum(k * (k - 1) for k in steps) == (p - 1) * (m - 1)            # twice the genus
            assert sum(k * (k - 1) for k in steps) + sum(dropped) == (p - 1) * m   # all crossings
            n += 1
    return n


def alexander(word, n):
    """Alexander polynomial of a closed braid from the reduced Burau matrix, up to a unit."""
    M = eye(n - 1)
    for i in word:
        B = eye(n - 1)
        B[i, i] = -t
        if i > 0:
            B[i, i - 1] = t
        if i < n - 2:
            B[i, i + 1] = 1
        M = (M * B).applyfunc(lambda c: c.expand())
    d = (eye(n - 1) - M).det(method="berkowitz")
    return Poly(cancel(d * (1 - t) / (1 - t**n)), t).monic()


if __name__ == "__main__":
    print("coprime pairs checked:", check_counts())
    for p, m in [(3, 5), (2, 9), (4, 5), (4, 7), (5, 8)]:
        print(f"T({p},{m}): strands in each blow-up, strands dropped:", peel(p, m))
    for p, r in [(3, 2), (4, 3), (5, 3), (5, 2)]:
        a = alexander(list(range(p - 1)) * r, p)
        b = alexander(list(range(r - 1)) * p, r)
        assert a == b
        print(f"closing ({p} strands, power {r}) and ({r} strands, power {p}) agree: {a.as_expr()}")
    five = alexander([0, 1] * 5, 3)
    print("T(3,5), degree of the polynomial:", five.degree(), " after one blow-up:",
          alexander([0, 1] * 2, 3).degree())
