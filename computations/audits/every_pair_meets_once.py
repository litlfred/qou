"""Pieces of a thread that meet once: exact checks for 2027-01-02-every-pair-meets-once.md.

Whole numbers and polynomials with whole coefficients only.
"""
from collections import Counter
from itertools import combinations, permutations, product
from math import gcd


def passages(word, d):
    """Crossings met along the closed thread, as (index, over?); None if the closure is a link."""
    if set(word) != set(range(d - 1)):      # a strand that no letter touches is a loop of its own
        return None
    at, out = 0, []
    for _ in range(d):
        for i, s in enumerate(word):
            if at == s:                     # the strand on the left goes over, for a positive letter
                out.append((i, True))
                at = s + 1
            elif at == s + 1:
                out.append((i, False))
                at = s
        if at == 0:
            break
    return out if len(out) == 2 * len(word) else None


def cuts(labels, n):
    """Ways to cut a cyclic list into n pieces of n-1 crossings, every two pieces meeting once."""
    good = []
    for start in range(n - 1):
        row = labels[start:] + labels[:start]
        sets = [set(row[k * (n - 1):(k + 1) * (n - 1)]) for k in range(n)]
        if all(len(s) == n - 1 for s in sets) and all(len(a & b) == 1 for a, b in combinations(sets, 2)):
            good.append(start)
    return good


def torus(p, m):
    return [s for _ in range(m) for s in range(p - 1)]


# 1. The usual diagram of T(p,m), cut before each over-pass: how often do two pieces meet?
for p in range(2, 9):
    for m in range(p + 1, 20):
        if gcd(p, m) > 1:
            continue
        thread = passages(torus(p, m), p)
        # crossing i belongs to step i // (p-1); the thread over there is the piece of that step
        over = [k for k, (i, o) in enumerate(thread) if o and i % (p - 1) == 0]
        piece = {}
        cur = None
        for k in range(over[0], over[0] + len(thread)):
            i, o = thread[k % len(thread)]
            if o and i % (p - 1) == 0:
                cur = i // (p - 1)
            piece[i, o] = cur
        meet = Counter(frozenset((piece[i, True], piece[i, False])) for i in range(m * (p - 1)))
        for i in range(m * (p - 1)):
            step, j = divmod(i, p - 1)
            assert piece[i, True] == step and piece[i, False] == (step - (p - 1 - j)) % m
        times = {meet[frozenset(c)] for c in combinations(range(m), 2)}
        assert (times == {1}) == (m == 2 * p - 1)
        assert (0 not in times) == (m <= 2 * p - 1) and (max(times) <= 1) == (m >= 2 * p - 1)
print("T(p,m), p < 9, m < 20: all pairs of pieces meet exactly once if and only if m = 2p - 1")

# 2. Torus knots with N(N-1)/2 crossings, by the count alone
lone = []
for n in range(3, 41):
    c = n * (n - 1) // 2
    ks = [(p, c // (p - 1)) for p in range(2, c) if c % (p - 1) == 0 and p < c // (p - 1)
          and gcd(p, c // (p - 1)) == 1]
    if n < 10:
        print("  N", n, "pairs", c, "torus knots", ks)
    if len(ks) == 1:
        lone.append((n, ks[0]))
print("only one torus knot, N <= 40:", lone)


# 3. Alexander polynomial from the reduced Burau matrix, as a tuple of coefficients
def padd(a, b, s=1):
    n = max(len(a), len(b))
    r = [(a[i] if i < len(a) else 0) + s * (b[i] if i < len(b) else 0) for i in range(n)]
    while r and r[-1] == 0:
        r.pop()
    return r


def pmul(a, b):
    r = [0] * (len(a) + len(b) - 1) if a and b else []
    for i, u in enumerate(a):
        for j, v in enumerate(b):
            r[i + j] += u * v
    return r


def det(m):
    if not m:
        return [1]
    out = []
    for j, x in enumerate(m[0]):
        if x:
            out = padd(out, pmul(x, det([r[:j] + r[j + 1:] for r in m[1:]])), (-1) ** j)
    return out


def alexander(word, d):
    n = d - 1
    mat = [[[1] if i == j else [] for j in range(n)] for i in range(n)]
    for s in word:                          # column operation: times the Burau matrix of letter s
        for r in mat:
            x = r[s]
            if s > 0:
                r[s - 1] = padd(r[s - 1], pmul([0, 1], x))
            if s < n - 1:
                r[s + 1] = padd(r[s + 1], x)
            r[s] = pmul([0, -1], x)
    f = det([[padd([1] if i == j else [], mat[i][j], -1) for j in range(n)] for i in range(n)])
    q, last = [], 0                         # divide by 1 + t + ... + t^(d-1)
    f = f[:]
    while f:
        c = f[-1]
        k = len(f) - d
        assert k >= 0
        q += [0] * (len(q) and last - k - 1) + [c]
        last = k
        f = padd(f, [0] * k + [c] * d, -1)
    low = q[::-1]
    assert sum(q) in (1, -1)               # a knot has the value 1 at t = 1
    return tuple(c * (1 if q[0] > 0 else -1) for c in low)


assert alexander([0] * 3, 2) == (1, -1, 1)
assert alexander(torus(3, 5), 3) == (1, -1, 0, 1, -1, 1, 0, -1, 1)
assert alexander(torus(5, 3), 5) == alexander(torus(3, 5), 3)
t35, t29 = alexander(torus(3, 5), 3), alexander([0] * 9, 2)
for d in (3, 5):
    found, n_knots, n_full = {}, 0, 0
    for w in product(range(d - 1), repeat=10):
        th = passages(w, d)
        if th is None:
            continue
        n_knots += 1
        if cuts([i for i, _ in th], 5):
            n_full += 1
            assert d == 3 or min(Counter(w).values()) == 1      # that crossing can be untwisted
            f = alexander(w, d)
            assert sum(f) == 1 and len(f) == 10 - d + 2     # degree 2g of a positive braid
            found.setdefault(f, []).append(w)
    print("strands", d, "words with a knot as closure:", n_knots, " with a full cut:", n_full)
    for f, ws in found.items():
        print("    ", len(ws), f, "example", ws[0], "= T(3,5)" if f == t35 else "= T(2,9)" if f == t29 else "")

    if d == 3:                              # every one of these words is T(3,5), not only its polynomial
        orbit, todo = {tuple(torus(3, 5))}, [tuple(torus(3, 5))]
        while todo:
            w = todo.pop()
            new = [w[1:] + w[:1]] + [w[:i] + (w[i + 1], w[i], w[i + 1]) + w[i + 3:]
                                     for i in range(8) if w[i] == w[i + 2] != w[i + 1]]
            for v in new:
                if v not in orbit:
                    orbit.add(v)
                    todo.append(v)
        assert all(w in orbit for ws in found.values() for w in ws)
        print("     all reached from T(3,5) by braid moves and rotation; orbit", len(orbit))
assert alexander(torus(3, 4), 3) in found and len(found) == 1       # on five strands

# 4. Every choice of signs keeps the pieces: the alternating one is another knot with ten crossings
#    (see the note). 5. The three counts for all t
for t in range(2, 60):
    n = 2 * t - 1
    pairs, steps = n * (n - 1) // 2, 2 * n - 1
    assert pairs == n * (t - 1) and steps == 4 * t - 3
    assert len({a - b for d in (t - 1, t) for e in (t - 1, t)
                for a in range(1 - d, d, 2) for b in range(1 - e, e, 2)}) == steps
    assert (pairs == steps + 1) == (t == 3) == ((t - 1) ** 2 == 2 * (t - 1))
    assert pairs - steps - 1 == (2 * t - 1) * (t - 3)

# 6. Petal pictures: p passes over one point, pass i at height h[i]; the thread turns by half a turn
#    less 1/(2p) from pass to pass. Alexander polynomial by values mod a prime.
PRIME = 1000003


def petal_values(h, ts):
    p = len(h)
    n = p // 2
    place = [n * i % p for i in range(p)]
    visits = []                             # crossings in the order of the thread, drawn apart slightly
    for i in range(p):
        gap = lambda j: (place[j] - place[i] + n) % p - n
        visits += [(i, j) for j in sorted((j for j in range(p) if j != i), key=gap)]
    arc, c = {}, 0
    for i, j in visits:
        if h[i] < h[j]:                     # an under-pass ends an arc
            arc[i, j] = (c, c + 1)
            c += 1
        else:
            arc[i, j] = c
    rows = []
    for i, j in visits:
        if h[i] < h[j]:
            left = 2 * ((place[j] - place[i]) % p) < p
            rows.append((arc[j, i] % c, arc[i, j][0], arc[i, j][1] % c, left))
    out = []
    for t in ts:
        m = [[0] * c for _ in rows]
        for r, (o, a, b, left) in zip(m, rows):
            r[o] += 1 - t
            r[a if left else b] += t
            r[b if left else a] -= 1
        m = [r[:-1] for r in m[:-1]]
        d = 1
        for k in range(c - 1):
            q = next((x for x in range(k, c - 1) if m[x][k] % PRIME), None)
            if q is None:
                d = 0
                break
            if q != k:
                m[k], m[q], d = m[q], m[k], -d
            d = d * m[k][k] % PRIME
            inv = pow(m[k][k], -1, PRIME)
            for x in range(k + 1, c - 1):
                u = m[x][k] * inv % PRIME
                if u:
                    m[x] = [(v - u * w) % PRIME for v, w in zip(m[x], m[k])]
        out.append(d)
    return out


def fits(h, poly, ts=(2, 3, 5)):
    """Is the polynomial of the petal picture +-t^k times poly, at all the test values?"""
    got = petal_values(h, ts)
    want = [sum(a * t ** i for i, a in enumerate(poly)) for t in ts]
    return any(all((e * pow(t, k, PRIME) * w - g) % PRIME == 0 for t, w, g in zip(ts, want, got))
               for k in range(-40, 41) for e in (1, -1))


def stairs(n, rest):
    """Heights n+1, ..., 1 in turn with the heights in rest."""
    return [x for pair in zip(range(n + 1, 0, -1), rest) for x in pair] + [1]


for n in (2, 3, 4):                         # Lee and Lee, proof of Corollary 4.10: T(n,n+1)
    assert fits(stairs(n, range(2 * n + 1, n + 1, -1)), alexander(torus(n, n + 1), n))
nine = [r for r in permutations(range(6, 10)) if fits(stairs(4, r), t35)]
print("nine passes with the polynomial of T(3,5), among the 24 tried:", [stairs(4, r) for r in nine][:3])
assert not any(fits((7,) + r, t35) for r in permutations(range(1, 7)))
print("no picture with seven passes has it")


# 7. Outside closed braids (diagram found by the independent reader). All crossings positive.
def drawing(code):
    """code: list of (crossing, over?) along the thread. Faces, loops after smoothing, reduced?"""
    n = len(code)
    at = {x: k for k, x in enumerate(code)}
    # counterclockwise at a positive crossing: over out, under out, over in, under in
    turn = {}
    for c in {c for c, _ in code}:
        o, u = at[c, True], at[c, False]
        ring = [(o, "out"), (u, "out"), (o, "in"), (u, "in")]
        for i in range(4):
            turn[ring[i]] = ring[(i + 1) % 4]
    far = lambda x: ((x[0] + 1) % n, "in") if x[1] == "out" else ((x[0] - 1) % n, "out")
    left, faces = set(turn), []
    while left:
        x = start = min(left)
        face = []
        while True:
            left.discard(x)
            face.append(code[x[0]][0])
            x = turn[far(x)]
            if x == start:
                break
        faces.append(face)
    seen, loops = set(), 0
    for k in range(n):                      # smoothing: come in on one strand, go out on the other
        if k not in seen:
            loops += 1
        while k not in seen:
            seen.add(k)
            c, o = code[(k + 1) % n]
            k = at[c, not o]
    return len(faces), loops, all(len(set(f)) == len(f) for f in faces)


word = "2u 1o 0u 3o 6u 0o 4u 5o 7u 4o 1u 8o 9u 2o 5u 7o 3u 6o 8u 9o"
other = [(int(x[0]), x[1] == "o") for x in word.split()]
ours = passages(torus(3, 5), 3)
for name, code in (("T(3,5)", ours), ("the other", other)):
    faces, loops, reduced = drawing(code)
    assert faces == 12 and reduced          # 10 - 20 + 12 = 2: it can be drawn on the sphere
    assert cuts([c for c, _ in code], 5)
    alternating = all(code[i][1] != code[i - 1][1] for i in range(20))
    print(name, "loops", loops, "genus", (10 - loops + 1) // 2, "alternating", alternating)
print("all checks pass")
