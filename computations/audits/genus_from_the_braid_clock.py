"""Exact checks for docs/audits/2027-01-02-genus-from-the-braid-clock.md. Integers only.

1. delta = s1...s_(N-1), eps = delta s1 in the permutations of N places: orders, generation, genus.
2. The least genus of a three-point cover with the group of all permutations of N places, N = 4..7,
   against the genus of the triple (crossing, eps, delta).
3. Each strand on its own, and the lines counted as letters.
Run: python3 computations/audits/genus_from_the_braid_clock.py   (about a minute)
"""
from fractions import Fraction
from itertools import permutations

def factorial(n: int) -> int:
    out = 1
    for i in range(2, n + 1):
        out *= i
    return out

def gcd(a: int, b: int) -> int:
    a, b = abs(a), abs(b)
    while b:
        a, b = b, a % b
    return a


def lcm(a: int, b: int) -> int:
    return 0 if a == 0 or b == 0 else abs(a * b) // gcd(a, b)


def mul(a, b):
    """first b, then a"""
    return tuple(a[i] for i in b)


def order(p):
    seen, r = set(), 1
    for i in range(len(p)):
        k, j = 0, i
        while j not in seen:
            seen.add(j)
            j = p[j]
            k += 1
        r = lcm(r, k or 1)
    return r


def cycle_type(p):
    seen, t = set(), []
    for i in range(len(p)):
        k, j = 0, i
        while j not in seen:
            seen.add(j)
            j = p[j]
            k += 1
        if k:
            t.append(k)
    return tuple(sorted(t, reverse=True))


def group_size(gens, stop):
    """size of the generated group; stops as soon as more than `stop` elements are found"""
    e = tuple(range(len(gens[0])))
    seen, todo = {e}, [e]
    while todo:
        x = todo.pop()
        for g in gens:
            y = mul(g, x)
            if y not in seen:
                seen.add(y)
                todo.append(y)
        if len(seen) > stop:
            return stop + 1
    return len(seen)


def is_full(gens, N):
    """more than half of all permutations means all of them"""
    return group_size(gens, factorial(N) // 2) > factorial(N) // 2


def genus(N, orders):
    two = factorial(N) * (1 - sum(Fraction(1, m) for m in orders)) + 2
    assert two.denominator == 1 and two % 2 == 0
    return int(two) // 2


def crossing(N, i):
    p = list(range(N))
    p[i], p[i + 1] = p[i + 1], p[i]
    return tuple(p)


def clock(N):
    d = tuple(range(N))
    for i in range(N - 1):
        d = mul(d, crossing(N, i))
    return d, mul(d, crossing(N, 0))


tower = {3: 0, 4: 0, 5: 4, 6: 49, 7: 481}
for N in range(3, 8):
    d, e = clock(N)
    assert (order(crossing(N, 0)), order(e), order(d)) == (2, N - 1, N)
    assert is_full([d, crossing(N, 0)], N)
    assert genus(N, (2, N - 1, N)) == tower[N] == max(
        0, factorial(N - 2) * (N * N - 5 * N + 2) // 4 + 1)
print("clock triple: genus", tower)

for N in range(4, 8):
    reps = {}
    everything = list(permutations(range(N)))
    for p in everything:
        reps.setdefault(cycle_type(p), p)
    found = {}
    for x in reps.values():
        for y in everything:
            o = tuple(sorted((order(x), order(y), order(mul(x, y)))))
            if 1 in o or o in found:
                continue
            if genus_twice := factorial(N) * (1 - sum(Fraction(1, m) for m in o)) + 2:
                if genus_twice.denominator != 1 or genus_twice / 2 > tower[N]:
                    continue
            if is_full([x, y], N):
                found[o] = genus(N, o)
    print(f"N = {N}: three-point covers with genus at most {tower[N]}:",
          sorted(found.items(), key=lambda kv: (kv[1], kv[0])))



def marked(N, k):
    """genus of the cover given by k ordered letters"""
    points = list(permutations(range(N), k))
    drop = 0
    d, e = clock(N)
    for g in (crossing(N, 0), e, d):
        seen = set()
        for x in points:
            if x not in seen:
                drop -= 1
                while x not in seen:
                    seen.add(x)
                    x = tuple(g[i] for i in x)
        drop += len(points)
    two = -2 * len(points) + drop + 2
    assert two % 2 == 0
    return two // 2


print("N = 5, genus with k marked letters:", {k: marked(5, k) for k in range(1, 6)})
assert marked(5, 4) == 4 and all(marked(N, 1) == 0 for N in range(3, 12))
# four or more branch points: 2 g - 2 >= N!/6
bound = {N: factorial(N) // 12 + 1 for N in (5, 6, 7)}
print("covers that are not of the three-point kind have genus at least", bound)
assert bound[5] > 4 and bound[6] > 49 and bound[7] > 169
print("strand of degree 3 alone:", tower[3], "; degree 2 alone:", genus(2, (2, 1, 2)))
print("five letters and one line counted as a letter: N = 6, genus", tower[6])
print("all checks pass")
