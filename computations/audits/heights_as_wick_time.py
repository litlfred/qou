"""Heights of the passes in a one-point picture: exact checks for 2027-01-02-heights-as-wick-time.md.

Whole numbers only; Alexander polynomials by values mod a prime.
"""
from collections import Counter
from itertools import permutations
from math import gcd
from multiprocessing import Pool

PRIME = 1000003
TS = (2, 3, 5)
T35 = (1, -1, 0, 1, -1, 1, 0, -1, 1)
P = 9


def diagram(h):
    """Relations of the arcs. Pass i has place n*i mod p; every two passes cross once."""
    p = len(h)
    n = p // 2
    place = [n * i % p for i in range(p)]
    arc, c, under = {}, 0, []
    for i in range(p):
        for j in sorted((j for j in range(p) if j != i), key=lambda j: (place[j] - place[i] + n) % p):
            if h[i] < h[j]:
                arc[i, j] = (c, c + 1)
                under.append((i, j))
                c += 1
            else:
                arc[i, j] = c
    return [(arc[j, i] % c, arc[i, j][0], arc[i, j][1] % c, 2 * ((place[j] - place[i]) % p) < p)
            for i, j in under], c


def value(h, t):
    rows, c = diagram(h)
    m = []
    for o, a, b, left in rows[:-1]:
        r = [0] * c
        r[o] += 1 - t
        r[a if left else b] += t
        r[b if left else a] -= 1
        m.append(r[:-1])
    d = 1
    for k in range(c - 1):
        x = next((x for x in range(k, c - 1) if m[x][k] % PRIME), None)
        if x is None:
            return 0
        if x != k:
            m[k], m[x], d = m[x], m[k], -d
        top = m[k]
        d = d * top[k] % PRIME
        inv = pow(top[k], -1, PRIME)
        for x in range(k + 1, c - 1):
            u = m[x][k] * inv % PRIME
            if u:
                r = m[x]
                for y in range(k, c - 1):
                    if top[y]:
                        r[y] = (r[y] - u * top[y]) % PRIME
    return d % PRIME


def fits(h, poly):
    """+-t^k times poly at all test values?"""
    ks = None
    for t in TS:
        g = value(h, t)
        w = sum(a * t ** i for i, a in enumerate(poly))
        new = {(k, e) for k in range(-40, 41) for e in (1, -1) if (e * pow(t, k, PRIME) * w - g) % PRIME == 0}
        ks = new if ks is None else ks & new
        if not ks:
            return False
    return True


def lowest(h):
    """Smallest picture under turning the flower and bringing the top pass to the bottom."""
    p = len(h)
    return min(tuple((h[(i + r) % p] - h[r]) % p for i in range(p)) for r in range(p))


def job(h):
    return fits(h, T35)


def divisors(n, s):
    """Weights (of x, of y) of the blow-ups that resolve x^n = y^s, n < s, in the order they appear."""
    lo, hi, out = (1, 0), (0, 1), []
    while not out or out[-1] != (s, n):
        mid = (lo[0] + hi[0], lo[1] + hi[1])
        out.append(mid)
        if mid[0] * n > s * mid[1]:         # x^n has the higher order here
            lo = mid
        else:
            hi = mid
    return out


def blow_up():
    assert divisors(3, 5) == [(1, 1), (2, 1), (3, 2), (5, 3)]
    assert [(a * 3, b * 5) for a, b in divisors(3, 5)] == [(3, 5), (6, 5), (9, 10), (15, 15)]
    for t in range(2, 40):                  # the last but one: (2t-3, t-1)
        a, b = (2 * t - 3, t - 1)
        assert (a, b) in divisors(t, 2 * t - 1)
        assert b * (2 * t - 1) - a * t == 1 and (a * t == 4 * t - 3) == (t == 3)
    hits = [(n, s) for s in range(3, 16) for n in range(s // 2 + 1, s) if gcd(n, s) == 1
            and 2 * s - 1 in {min(a * n, b * s) for a, b in divisors(n, s)}]
    every = sum(1 for s in range(3, 16) for n in range(s // 2 + 1, s) if gcd(n, s) == 1)
    print("petal number 2s-1 is an order of x^n - y^s on a divisor, s < 16:", hits, "of", every)


def main():
    blow_up()
    start = (5, 7, 4, 9, 3, 8, 2, 6, 1)
    assert fits(start, T35)
    for c in range(9):                      # the top pass goes to the bottom: nothing changes
        assert fits([(x + c) % 9 for x in start], T35)

    tops = lambda h: sum(h[i - 1] < h[i] > h[(i + 1) % len(h)] for i in range(len(h)))
    print("turns from rising to falling, for the nine shifts:",
          [tops([(x + c) % 9 for x in start]) for c in range(9)])
    classes = Counter(lowest((0,) + r) for r in permutations(range(1, P)))
    reps = sorted(classes)
    with Pool() as pool:
        ok = pool.map(job, reps, chunksize=20)
    good = {r for r, o in zip(reps, ok) if o}
    orders = sum(classes[r] for r in good)      # lowest height at pass 0: orders up to bringing down
    print("orders of nine heights, up to top-to-bottom moves:", sum(classes.values()),
          " with the polynomial of T(3,5):", orders, " classes under turning:", len(good), "of", len(reps))
    mirror = {lowest([-x % 9 for x in r]) for r in good}
    assert mirror == good                   # up and down are exchanged by the mirror image

    stay = total = 0                        # exchange two neighbouring heights
    for r in good:
        for a in range(P):
            b = (a + 1) % P
            s = [b if x == a else a if x == b else x for x in r]
            total += 1
            stay += lowest(s) in good
    print("exchanges of neighbouring heights that keep the polynomial:", stay, "of", total)
    unknot = sum(classes[r] for r, v in zip(reps, map(lambda r: fits(r, (1,)), reps)) if v)
    print("orders with the polynomial 1 of the unknotted thread:", unknot)

    for p in range(2, 15):                  # number of threads: each pass joins end x to end x + p
        loops, seen = 0, set()
        for s in range(2 * p):
            loops += s not in seen
            while s not in seen:
                seen |= {s, (s + p) % (2 * p)}
                s = (s + p) % (2 * p)
                s ^= 1                      # petal from end 2i to end 2i + 1
                # the partner of an end is its neighbour on the circle
        assert loops == (1 if p % 2 else p // 2)
    print("p passes: one thread for odd p, p/2 threads for even p")
    assert gcd(4, 9) == 1                   # nine passes turn by 5 full turns: 9 * (1/2 + 1/18) = 5
    assert 9 * (9 + 1) == 18 * 5
    print("all checks pass")


if __name__ == "__main__":
    main()
