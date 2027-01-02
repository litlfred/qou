"""Points, curves and shapes: exact checks for 2027-01-02-why-nine-states.md. Whole numbers and fractions only."""
from collections import Counter
from fractions import Fraction
from itertools import combinations_with_replacement, permutations
from math import comb, gcd


# 1. Weights of the coefficients of x^p = y^m under x -> s^m x, y -> s^p y
def shapes(p, m):
    """Coefficients of x^i y^j, i < p-1, j < m-1: the shapes near the tip."""
    return sorted(p * m - i * m - j * p for i in range(p - 1) for j in range(m - 1))


def step(w):
    d = {b - a for a, b in zip(w, w[1:])}
    return d.pop() if len(d) == 1 else None


assert shapes(3, 5) == [1, 4, 6, 7, 9, 10, 12, 15]
print("T(3,5) weights", shapes(3, 5), " T(2,9) weights", shapes(2, 9))
ladders = [(p, m) for m in range(3, 30) for p in range(2, m) if gcd(p, m) == 1
           and len(shapes(p, m)) > 1 and step(shapes(p, m))]
assert all(p == 2 for p, _ in ladders) and len(ladders) == 14
for g in range(1, 14):
    n = 2 * g + 1
    w = shapes(2, n)
    assert w == list(range(4, 2 * n + 1, 2)) and len(w) == 2 * g
    assert [2] + w == [2 * k for k in range(1, n + 1)]          # with the shift: one for each point
print("one constant step only for two sheets; 2g shapes, 2g + 1 with the shift")


# 2. Swap points: degree in y of the discriminant of a cover with p sheets, and of the closed surface
for p, m in ((2, 9), (3, 5), (2, 10), (4, 7)):
    print("sheets", p, "crossings", m, "-> swap points in the window", (p - 1) * m)
assert [2 * (4 + p - 1) for p in (2, 3)] == [10, 12]            # Riemann-Hurwitz, closed, genus 4

# 3. n points: the configurations kept by the dilation are k points at one end and n-k at the other
for n in range(1, 12):
    fixed = [Counter(c) for c in combinations_with_replacement((1, -1), n)]
    weights = Counter(c[1] - c[-1] for c in fixed)
    assert weights == Counter(range(-n, n + 1, 2))              # [n+1], each once
    one_held = Counter({k + 1: 1 for k in range(1 - n, n, 2)})  # q [n]
    assert weights == one_held + Counter({-n: 1})

# 4. Counts that agree only for genus 4
assert [g for g in range(2, 200) if 3 * g - 3 == 2 * g + 1] == [4]


# 5. Icosahedral group: binary forms as lists, entry i = coefficient of x^(d-i) y^i
def diff(f, a, b):
    """a times d/dx, b times d/dy."""
    for _ in range(a):
        d = len(f) - 1
        f = [(d - i) * f[i] for i in range(d)]
    for _ in range(b):
        d = len(f) - 1
        f = [i * f[i] for i in range(1, d + 1)]
    return f


def mul(f, g):
    r = [Fraction(0)] * (len(f) + len(g) - 1)
    for i, a in enumerate(f):
        for j, b in enumerate(g):
            r[i + j] += a * b
    return r


def transvectant(f, g, k):
    out = None
    for i in range(k + 1):
        t = [(-1) ** i * comb(k, i) * c for c in mul(diff(f, k - i, i), diff(g, i, k - i))]
        out = t if out is None else [a + b for a, b in zip(out, t)]
    return out


def reduce(rows):
    rows, piv, r = [[Fraction(x) for x in row] for row in rows], [], 0
    for c in range(len(rows[0])):
        k = next((i for i in range(r, len(rows)) if rows[i][c]), None)
        if k is None:
            continue
        rows[r], rows[k] = rows[k], rows[r]
        rows[r] = [x / rows[r][c] for x in rows[r]]
        for i in range(len(rows)):
            if i != r and rows[i][c]:
                u = rows[i][c]
                rows[i] = [x - u * y for x, y in zip(rows[i], rows[r])]
        piv.append(c)
        r += 1
    return rows[:r], piv


def kernel(m):
    rows, piv = reduce(m)
    n = len(m[0])
    out = []
    for c in (c for c in range(n) if c not in piv):
        v = [Fraction(0)] * n
        v[c] = Fraction(1)
        for row, p in zip(rows, piv):
            v[p] = -row[c]
        out.append(v)
    return out


f12 = [Fraction(0)] * 13                    # Klein: x y (x^10 + 11 x^5 y^5 - y^10)
f12[1], f12[6], f12[11] = Fraction(1), Fraction(11), Fraction(-1)
unit = lambda d, i: [Fraction(int(j == i)) for j in range(d + 1)]
assert not any(transvectant(f12, f12, 4))   # the mark of the icosahedral form
images = [transvectant(f12, unit(6, i), 6) for i in range(7)]
op = [[images[j][i] for j in range(7)] for i in range(7)]       # an invariant map on degree 6
spaces = {}
scale = op[0][0] if op[0][0] else next(x for r in op for x in r if x)
for num in range(-400, 401):
    lam = abs(scale) * Fraction(num, 20)
    k = kernel([[op[i][j] - (lam if i == j else 0) for j in range(7)] for i in range(7)])
    if k:
        spaces[lam / abs(scale)] = k
print("invariant map on binary forms of degree 6: eigenvalue (scaled) -> dimension",
      {str(k): len(v) for k, v in spaces.items()})
three = next(v for v in spaces.values() if len(v) == 3)         # the second 3 of the group
assert sum(len(v) for v in spaces.values()) == 7
products = [mul(unit(2, i), v) for i in range(3) for v in three]
rank = len(reduce(products)[1])
print("products (degree 2) x (second 3, degree 6) in degree 8: rank", rank, "of 9")
assert rank == 9


# 6. The form V + t V^T of a tree of curves: the chain of 8 and E8
def padd(a, b, k=1):
    n = max(len(a), len(b))
    return [(a[i] if i < len(a) else 0) + k * (b[i] if i < len(b) else 0) for i in range(n)]


def pmul(a, b):
    r = [0] * (len(a) + len(b) - 1)
    for i, u in enumerate(a):
        for j, v in enumerate(b):
            r[i + j] += u * v
    return r


def tree_det(edges, n):
    """Leaf rule: det = (1+t) det(without leaf) - t det(without leaf and its neighbour)."""
    def go(left):
        if not left:
            return [1]
        nb = {v: [w for w in left if (v, w) in edges or (w, v) in edges] for v in left}
        leaf = next(v for v in left if len(nb[v]) <= 1)
        out = pmul([1, 1], go(left - {leaf}))
        return padd(out, pmul([0, 1], go(left - {leaf, nb[leaf][0]})), -1) if nb[leaf] else out
    return go(frozenset(range(n)))


a8 = tree_det({(i, i + 1) for i in range(7)}, 8)
e8 = tree_det({(i, i + 1) for i in range(6)} | {(2, 7)}, 8)
print("chain of eight:", a8, " E8:", e8, " at t = 1:", sum(a8), sum(e8))
assert a8 == [1] * 9 and e8 == [1, 1, 0, -1, -1, -1, 0, 1, 1]
# 7. Least cost: states killed by the cap-cup on every edge of a tree of strands, at q = 3/2 mod a prime
PRIME = 1000003


def least_cost(n, edges, q=3 * pow(2, -1, PRIME) % PRIME):
    """Dimension of the common kernel. An edge (i, j) passes the strands between on one side."""
    size, qi = 1 << n, pow(q, -1, PRIME)

    def cap_cup(v, i):
        out, a, b = [0] * size, 1 << i, 1 << (i + 1)
        for s in range(size):
            if bool(s & a) != bool(s & b):
                out[s] = ((qi if s & b else q) * v[s] - v[s ^ a ^ b]) % PRIME
        return out

    def crossing(v, i, c):                  # c = q: a crossing; c = 1/q: its inverse
        return [(c * a - b) % PRIME for a, b in zip(v, cap_cup(v, i))]

    def edge(v, i, j):
        for k in range(j - 1, i, -1):
            v = crossing(v, k, qi)
        v = cap_cup(v, i)
        for k in range(i + 1, j):
            v = crossing(v, k, q)
        return v

    total = 0
    for up in range(n + 1):
        states = [s for s in range(size) if s.bit_count() == up]
        m = []
        for s in states:
            v = [0] * size
            v[s] = 1
            m.append([w[t] for i, j in edges for w in [edge(v, i, j)] for t in states])
        rank = 0
        for c in range(len(m[0])):
            x = next((x for x in range(rank, len(m)) if m[x][c]), None)
            if x is None:
                continue
            m[rank], m[x] = m[x], m[rank]
            inv = pow(m[rank][c], -1, PRIME)
            for x in range(rank + 1, len(m)):
                if m[x][c]:
                    u = m[x][c] * inv % PRIME
                    m[x] = [(a - u * b) % PRIME for a, b in zip(m[x], m[rank])]
            rank += 1
            if rank == len(m):
                break
        total += len(states) - rank
    return total


row = lambda n: [(i, i + 1) for i in range(n - 1)]
assert [least_cost(n, row(n)) for n in range(2, 9)] == list(range(3, 10))
assert least_cost(6, row(5) + [(2, 5)]) == 7 and least_cost(4, [(0, 1), (2, 3)]) == 9
tree = least_cost(8, row(7) + [(2, 7)])
print("states of least cost of eight strands: row", least_cost(8, row(8)), " tree E8", tree)
assert tree == 9


# 8. Nine places: the 8 pairs a e_i - b e_(i+1) on n places. The determinant of their products is the
#    sum over the place left out (Cauchy-Binet), one power of q for each place.
def small_det(m):
    if not m:
        return Fraction(1)
    m, d = [r[:] for r in m], Fraction(1)
    for c in range(len(m)):
        x = next((x for x in range(c, len(m)) if m[x][c]), None)
        if x is None:
            return Fraction(0)
        if x != c:
            m[c], m[x], d = m[x], m[c], -d
        d *= m[c][c]
        for x in range(c + 1, len(m)):
            u = m[x][c] / m[c][c]
            m[x] = [a - u * b for a, b in zip(m[x], m[c])]
    return d


a, b = Fraction(3), Fraction(2)
for n in range(2, 11):
    pairs = [[a if j == i else -b if j == i + 1 else Fraction(0) for j in range(n)] for i in range(n - 1)]
    gram = [[sum(x * y for x, y in zip(r, s)) for s in pairs] for r in pairs]
    left_out = [small_det([r[:k] + r[k + 1:] for r in pairs]) ** 2 for k in range(n)]
    assert left_out == [a ** (2 * k) * b ** (2 * (n - 1 - k)) for k in range(n)]
    assert small_det(gram) == sum(left_out)
    v = [a ** k * b ** (n - 1 - k) for k in range(n)]      # the state of least cost
    assert all(sum(x * y for x, y in zip(r, v)) == 0 for r in pairs)
    assert sum(x * x for x in v) == small_det(gram)
print("determinant of n-1 curves in a row = sum over the n places, for n < 11")

# 9. Chains of eight arrows between V = {1,2} and W = {3,4,5} (page arrow-chains-five-letters)
V, W = (1, 2), (3, 4, 5)
arrows = [(x, y) for x in V for y in W] + [(y, x) for x in V for y in W]
meet = lambda f, g: (f[1] == g[0]) != (g[1] == f[0])
chains = []


def grow(c):
    if len(c) == 8:
        chains.append(tuple(c))
        return
    for f in arrows:
        if f not in c and meet(c[-1], f) and not any(meet(f, g) for g in c[:-1]):
            grow(c + [f])


for f in arrows:
    grow([f])
rename = [dict(zip((1, 2, 3, 4, 5), v + w)) for v in permutations(V) for w in permutations(W)]
move = lambda c, r: tuple((r[x], r[y]) for x, y in c)
first = chains[0]
keep = [r for r in rename if move(first, r) in (first, first[::-1])]
print("chains of eight, as rows with a direction:", len(chains), " renamings that keep one:", len(keep))
assert {move(first, r) for r in rename} | {move(first[::-1], r) for r in rename} == set(chains)


# 10. Two discs, n strands from one to the other. The order round the second disc is free.
#     Count the orders for which the rest of the closed surface is one disc.
from math import factorial, gcd


def one_disc(n):
    count = 0
    for rest in permutations(range(1, n)):
        cycle = (0,) + rest
        nxt = dict(zip(cycle, cycle[1:] + cycle[:1]))
        x, steps = 0, 0
        while True:
            x, steps = nxt[(x + 1) % n], steps + 1
            if x == 0:
                break
        count += steps == n
    return count


orders = {n: one_disc(n) for n in range(2, 10)}
print("orders round the cap that leave one disc:", orders)
assert all(c == (2 * factorial(n - 1) // (n + 1) if n % 2 else 0) for n, c in orders.items())

# 11. The same genus from d discs with N = d+e strands and from e discs with n strands.
print("d e | N  2g  n  one hole on both sides")
for d in range(3, 9):
    for e in range(2, d):
        N, two_g = d + e, (d - 1) * (d + e - 1)
        n = 1 + Fraction(two_g, e - 1)
        ok = n.denominator == 1 and gcd(int(n), e) == 1 and gcd(N, d) == 1
        if n.denominator == 1:
            assert (d - 1) * N - (e - 1) * n == d - e
        print(d, e, "|", N, two_g, n, ok)


# 12. One sorted, closed row of n strands: the share of every word of letters u, d (weights q, 1/q).
def q_shares(n, q):
    words = [[w >> k & 1 for k in range(n)] for w in range(1 << n)]      # 1 = d; place 0 first
    comp = {}
    for w in words:                                    # square of the entry of the least-cost state
        pairs = sum((1 if w[i] > w[j] else -1 if w[i] < w[j] else 0) for i in range(n) for j in range(i + 1, n))
        comp[tuple(w)] = q ** pairs
    norm = [sum(c for w, c in comp.items() if sum(w) == k) for k in range(n + 1)]
    whole = sum(q ** (n - 2 * k) for k in range(n + 1))
    return norm, {w: q ** (n - 2 * sum(w)) * c / norm[sum(w)] / whole for w, c in comp.items()}


Q = Fraction(3, 2)
br = lambda n: sum(Q ** (n - 1 - 2 * k) for k in range(n))
# the cap-cup [[q, -1], [-1, 1/q]] on (ud, du) kills entries in the ratio du/ud = q, and closing its
# last strand gives 1, so the order of the entries and the weights of the closing belong together
assert Q * 1 - Q == 0 and -1 + Q / Q == 0 and Q * (1 / Q) == 1
before = None
for n in range(1, 11):
    norm, share = q_shares(n, Q)
    assert norm[1 if n else 0] == br(n) and sum(share.values()) == 1
    left = {w: c * Q ** (4 * sum(w) - 2 * n) for w, c in share.items()}       # closed from the left
    if n > 1:
        end = [(1,) + (0,) * (n - 1), (0,) + (1,) * (n - 1), (0,) * (n - 1) + (1,)]
        assert [left[w] * br(n) * br(n + 1) for w in end] == [Q, 1 / Q, Q ** (3 - 2 * n)]
    assert all(Q ** (k + 1) * br(n - k) + Q ** (k - n) * br(k + 1) == br(n + 1) for k in range(n))
    if before:
        assert all(share[w + (0,)] + share[w + (1,)] == c for w, c in before.items())
    ud, du = (0,) * (n - 1) + (1,), (1,) * (n - 1) + (0,)
    if n > 1:
        whole = br(n) * br(n + 1)
        assert share[ud] == 1 / (Q * whole) and share[du] == Q / whole
        assert share[(1,) + (0,) * (n - 1)] == Q ** (2 * n - 3) / whole
        assert share[ud] == Q ** (n - 1) / br(n) - Q ** n / br(n + 1)
        same = [w for w, c in share.items() if c == share[ud]]
        if n in (3, 9):
            print("n =", n, " words with the share 1/(q[n][n+1]):", ["".join("ud"[x] for x in w) for w in same])
    if n > 1:                          # the next letter after n-1 equal ones; weights exchanged do not nest
        assert share[ud] / before[ud[:-1]] == Q ** -n / br(n + 1)
        wrong = [x + y * c / br(n) for x, y, c in ((Q, 1 / Q, Q ** (n - 1)), (1 / Q, Q, Q ** (1 - n)))]
        assert wrong[0] != wrong[1]
        assert Q + 1 / Q * Q ** (1 - n) / br(n) == 1 / Q + Q * Q ** (n - 1) / br(n) == br(n + 1) / br(n)
    before = share
# one strand taken out and put back at each place, weight q for each crossing, on a sorted row
for n in range(2, 10):
    assert sum(Q ** k * Q ** k for k in range(n)) == Q ** (n - 1) * br(n)
# E F on the whole row, closed: not [n][n+1]
ef = lambda n: sum(Q ** (n - 2 * k) * br(k + 1) * br(n - k) for k in range(n))
assert ef(2) == Q * br(2) ** 2 != br(2) * br(3)
print("all checks pass")
