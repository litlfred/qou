"""Exact checks for docs/audits/2027-01-02-torus-knot-operators.md.

Laurent polynomials in q with integer coefficients, as dicts {exponent: coefficient}. No floats.
Run: python3 computations/audits/torus_knot_operators.py
"""
from fractions import Fraction
from itertools import combinations_with_replacement

def gcd(a: int, b: int) -> int:
    a, b = abs(a), abs(b)
    while b:
        a, b = b, a % b
    return a


def add(*ps):
    r = {}
    for p in ps:
        for e, c in p.items():
            r[e] = r.get(e, 0) + c
    return {e: c for e, c in r.items() if c}


def mul(a, b):
    r = {}
    for e, c in a.items():
        for f, d in b.items():
            r[e + f] = r.get(e + f, 0) + c * d
    return {e: c for e, c in r.items() if c}


def prod(ps):
    r = {0: 1}
    for p in ps:
        r = mul(r, p)
    return r


def num(n, s=1):
    """[n] at q^s"""
    return {s * (n - 1 - 2 * k): 1 for k in range(n)}


def at(p, x):
    return sum((Fraction(x) ** e) * c for e, c in p.items())


def genus(p, n):
    return ((p - 1) * (n - 1) + 1 - gcd(p, n)) // 2


def factorisations(n, least=2):
    if n == 1:
        yield ()
    for d in range(least, n + 1):
        if n % d == 0:
            for rest in factorisations(n // d, d):
                yield (d,) + rest


# 1. torus links with a fibre of genus at most 4
links = [(p, n) for p in range(2, 30) for n in range(p, 30) if genus(p, n) <= 4]
four = [(p, n, (p - 1) * n) for p, n in links if genus(p, n) == 4]
assert len(links) == 14 and sum(gcd(p, n) == 1 for p, n in links) == 6
assert four == [(2, 9, 9), (2, 10, 10), (3, 5, 10), (3, 6, 12)]
print("genus 4 (p, n, crossings):", four)

# 2. one-variable Alexander polynomials: T(2, n) at t = -q^2 and at t = q^2
for n in range(1, 25):
    at_minus = {2 * k: 1 for k in range(n)}
    assert at_minus == mul({n - 1: 1}, num(n))
    at_plus = {2 * k: (-1) ** k for k in range(n)}
    # [2] times it, balanced: +-(q^n - (-1/q)^n), the coefficient of the crossing in sigma^n
    left = mul(mul({1 - n: 1}, at_plus), num(2))
    assert left == {n: (-1) ** (n + 1), -n: 1}
t35 = {8: 1, 7: -1, 5: 1, 4: -1, 3: 1, 1: -1, 0: 1}
assert mul(mul({3: 1, 0: -1}, {5: 1, 0: -1}), t35) == mul({15: 1, 0: -1}, {1: 1, 0: -1})
print("T(3,5) at t = -q^2:", {2 * e: c * (-1) ** e for e, c in t35.items()}, " determinant", at(t35, -1))

# 3. cabling of q-numbers; and the product at one q
assert num(9) == mul(num(3), num(3, 3)) and num(10) == mul(num(2), num(5, 2))
nine_ten, small = mul(num(9), num(10)), prod([num(3), num(3), num(2), num(5)])
assert nine_ten != small and max(nine_ten) == 17 and max(small) == 9
print("[9][10] has top power q^17, [3][3][2][5] has q^9; at q = 1 both are", at(nine_ten, 1), at(small, 1))
# one q per factor: which powers s give [3]_(q^a) [3]_(q^b) [2]_(q^c) [5]_(q^d) = [9][10]?
hits = [(a, b, c, d) for a in range(1, 10) for b in range(a, 10) for c in range(1, 10) for d in range(1, 10)
        if 2 * a + 2 * b + c + 4 * d == 17 and prod([num(3, a), num(3, b), num(2, c), num(5, d)]) == nine_ten]
print("powers (3, 3, 2, 5) that give [9][10]:", hits)

# 4. connected sums of two-strand torus links with total genus 4
sums = [m for k in range(1, 6) for m in combinations_with_replacement(range(2, 11), k)
        if sum((n - 1) // 2 for n in m) == 4]


def det(m):
    r = 1
    for n in m:
        r *= n
    return r


print("multisets with at most 5 factors:", len(sums), " with determinant 90:", [m for m in sums if det(m) == 90])
allsums = [m for m in factorisations(90) if sum((n - 1) // 2 for n in m) == 4]
print("any number of factors, determinant 90, genus 4:", allsums)
dets = sorted({det(m) for m in sums})
print("different determinants among them:", len(dets))
print("genus of T(2,9) # T(2,10):", genus(2, 9) + genus(2, 10))

# 5. full turns: coefficient of sigma^2 in sigma^(2n) is [n] at q^2; the smallest genus that gives [9], [10] so
print("T(2,18), T(2,20) have genus", genus(2, 18), genus(2, 20))

# 6. braid minus mirror on the two eigenvalues; full turns of N strands
for n in range(1, 25):
    h_n = mul({1: 1, -1: -1}, num(n))
    assert add({n: 1}, {-n: -1}) == h_n
    assert add({-n: (-1) ** n}, {n: -((-1) ** n)}) == {e: c * (-1) ** (n + 1) for e, c in h_n.items()}
for N in range(2, 7):
    for k in range(1, 7):
        assert mul(num(N), num(k, N)) == num(N * k)
print("full turns that fit genus 4 (N, k):",
      [(N, max(k for k in range(1, 20) if genus(N, N * k) <= 4)) for N in range(2, 12) if genus(N, N) <= 4])
print("genus of T(3,9):", genus(3, 9))
assert mul(num(9), num(10, 9)) == num(90)
print("all checks pass")
