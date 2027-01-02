"""Exact integer checks for docs/audits/2027-01-02-blow-up-from-the-sphere-to-the-strand-surface.md.

No measured value, no floating point. Needs sympy for part 3 only.
"""
from itertools import product
from math import gcd


def chain(p, m):
    """Divisors of the smallest embedded resolution of x^p = y^m, by creation and by position."""
    left, right = (1, 0), (0, 1)          # axes: vector (a, b) = (weight of x, weight of y)
    made, row = [], [left, right]
    while True:
        v = (left[0] + right[0], left[1] + right[1])
        made.append(v)
        row.insert(row.index(right), v)
        d = p * v[0] - m * v[1]
        if d == 0:
            return made, row
        left, right = (v, right) if d > 0 else (left, v)


def part1():
    print("1. orders of x^p and y^m; self-intersection; number of other divisors met")
    for p, m in [(3, 5), (2, 9), (3, 4), (4, 5), (4, 7), (5, 8)]:
        made, row = chain(p, m)
        zeta = {}
        print(f"  T({p},{m}): made in the order {made}")
        for i in range(1, len(row) - 1):
            a, b = row[i]
            u, w = row[i - 1], row[i + 1]
            k = (u[0] + w[0]) // a if a else (u[1] + w[1]) // b
            assert (u[0] + w[0], u[1] + w[1]) == (k * a, k * b)
            met = (i > 1) + (i < len(row) - 2)
            curve = (a, b) == (m, p)
            chi = 2 - met - curve
            n = min(p * a, m * b)
            zeta[n] = zeta.get(n, 0) + chi
            near = abs(a * p - b * m) == 1 and (row[i - 1] == (m, p) or row[i + 1] == (m, p))
            print(f"    ({a},{b}) orders {p*a},{m*b} self {-k} meets {met}"
                  f"{' + the curve' if curve else ''} chi {chi}{'  NEIGHBOUR' if near else ''}")
        i = row.index((m, p))
        for a, b in (row[i - 1], row[i + 1]):
            assert abs(p * a - m * b) == 1
        print("    Euler numbers by order, non-zero:", {n: c for n, c in zeta.items() if c})
        # A'Campo: sum chi * order = Euler number of the fibre = 1 - (p-1)(m-1)
        assert sum(n * c for n, c in zeta.items()) == 1 - (p - 1) * (m - 1)


def part2():
    print("2. d^2 - de - e^2 = +-1 for 0 <= e, 1 <= d <= 400:")
    hits = [(d, e) for d in range(1, 401) for e in range(0, d + 1) if abs(d*d - d*e - e*e) == 1]
    print("  ", hits)
    print("   curves x^p = y^m (p < m <= 12, coprime) that have (3,2) as a neighbour, with its orders:")
    print("  ", [((p, m), 3*p, 2*m) for m in range(3, 13) for p in range(2, m)
                 if gcd(p, m) == 1 and abs(3*p - 2*m) == 1])


def part3():
    from sympy import symbols, expand
    x, y = symbols("x y")
    f = x*y*(x**10 + 11*x**5*y**5 - y**10)
    H = -(x**20 + y**20) + 228*(x**15*y**5 - x**5*y**15) - 494*x**10*y**10
    T = x**30 + y**30 + 522*(x**25*y**5 - x**5*y**25) - 10005*(x**20*y**10 + x**10*y**20)
    print("3. T^2 + H^3 = 1728 f^5 with the page's f and H:", expand(T**2 + H**3 - 1728*f**5) == 0)


def mul(s, t):
    return tuple(s[t[i]] for i in range(3))


def part4(n=10):
    """Covers with 3 sheets and n simple branch points: orbits of the moves of the branch points."""
    tr = [(1, 0, 2), (0, 2, 1), (2, 1, 0)]
    e = (0, 1, 2)
    conj = [[tr.index(mul(mul(a, b), a)) for b in tr] for a in tr]
    classes = {}
    for w in product(range(3), repeat=n):
        g = e
        for i in w:
            g = mul(g, tr[i])
        if len(set(w)) > 1:
            classes.setdefault(g, set()).add(w)
    print(f"4. {n} simple branch points, 3 connected sheets: product at the edge, number, orbits")
    for g, todo in sorted(classes.items()):
        size, orbits = len(todo), 0
        while todo:
            orbits += 1
            stack = [todo.pop()]
            while stack:
                w = stack.pop()
                for i in range(n - 1):
                    a, b = w[i], w[i + 1]
                    for c in ((conj[a][b], a), (b, conj[b][a])):
                        v = w[:i] + c + w[i + 2:]
                        if v in todo:
                            todo.remove(v)
                            stack.append(v)
        loops = {e: 3}.get(g, 1)
        print(f"   {g}: {size} covers, {orbits} orbit(s), edge loops {loops}, genus {(2 - loops - (3 - n)) // 2}")


if __name__ == "__main__":
    part1(); part2(); part3(); part4()
