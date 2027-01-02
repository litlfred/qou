"""tr D^4, D^6, D^8 on a square grid, as a sum of products of face turns, for two choices of the first
corner of the faces. Exact. Note: docs/audits/2027-01-02-why-exactly-one-vacuum-pair.md, section 12."""
from collections import Counter


def grid(L, shift):
    """L x L torus; shift(x, y) in 0..3 is the first corner of the face (x, y)."""
    faces = {}
    for x in range(L):
        for y in range(L):
            c = [(x, y), ((x + 1) % L, y), ((x + 1) % L, (y + 1) % L), (x, (y + 1) % L)]
            s = shift(x, y)
            faces[x, y] = c[s:] + c[:s]
    return faces


def steps(L, faces):
    """neighbours of each cell with the sign and the phase, a tuple of (edge, +-1)"""
    def edge(a, b):  # the edge runs to the right or up
        return (a, b, 1) if b in (((a[0] + 1) % L, a[1]), (a[0], (a[1] + 1) % L)) else (b, a, -1)
    nb = {}
    def add(i, k, sign, ph):  # entry (i, k) of d, and the inverse for d'
        nb.setdefault(i, []).append((k, sign, ph))
        nb.setdefault(k, []).append((i, sign, tuple((e, -s) for e, s in ph)))
    for f, c in faces.items():
        t = []
        for i in range(4):
            a, b, s = edge(c[i], c[(i + 1) % 4])
            e = ("e", a, b)
            ph = list(t) + ([(e, -1)] if s < 0 else [])
            add(("f",) + f, e, s, tuple(ph))
            t.append((e, s))
    for x in range(L):
        for y in range(L):
            for b in (((x + 1) % L, y), (x, (y + 1) % L)):
                e = ("e", (x, y), b)
                add(e, ("v",) + b, 1, ((e, 1),)); add(e, ("v", x, y), -1, ())
    return nb


def boundary(f, L):
    x, y = f; r, u = (x + 1) % L, (y + 1) % L
    return Counter({("e", (x, y), (r, y)): 1, ("e", (r, y), (r, u)): 1,
                    ("e", (x, u), (r, u)): -1, ("e", (x, y), (x, u)): -1})


def turns(L, faces, n, cells):
    """closed walks of n steps from the given cells, by their turn"""
    nb = steps(L, faces)
    out = Counter()
    for start in cells:
        layer = {(start, frozenset()): 1}
        for _ in range(n):
            new = Counter()
            for (c, ph), w in layer.items():
                for k, s, p in nb[c]:
                    a = dict(ph)
                    for e, v in p:
                        a[e] = a.get(e, 0) + v
                        if not a[e]: del a[e]
                    new[k, frozenset(a.items())] += w * s
            layer = new
        for (c, ph), w in layer.items():
            if c == start and w: out[ph] += w
    return Counter({k: v for k, v in out.items() if v})


def name(ph, L, lookup):
    return lookup.get(ph, "other")


def main():
    L = 8
    near = [(x, y) for x in range(2, 7) for y in range(2, 7)]
    lookup = {frozenset(): "1"}
    for f in near:
        B = boundary(f, L)
        for k in (1, 2): lookup[frozenset((e, k * v) for e, v in B.items())] = "H" if k == 1 else "H^2"
        for g in near:
            if g > f:
                C = Counter(B); C.update(boundary(g, L))
                d = abs(f[0] - g[0]) + abs(f[1] - g[1])
                lookup[frozenset((e, v) for e, v in C.items() if v)] = "H H' side" if d == 1 else "H H' other"
                D = Counter(B); D.subtract(boundary(g, L))
                for S in (D, Counter({e: -v for e, v in D.items()})):
                    lookup[frozenset((e, v) for e, v in S.items() if v)] = "H / H'"
    def table(shift, period):
        faces = grid(L, shift)
        cells = []
        for x in range(4, 4 + period):
            for y in range(4, 4 + period):
                cells += [("v", x, y), ("f", x, y), ("e", (x, y), (x + 1, y)), ("e", (x, y), (x, y + 1))]
        res = {}
        for n in (2, 4, 6, 8):
            t = Counter()
            for ph, w in turns(L, faces, n, cells).items():
                inv = frozenset((e, -v) for e, v in ph)
                t[lookup.get(ph) or ("conj" if inv in lookup else "other")] += w
            res[n] = {k: f"{v}/{period ** 2}" for k, v in sorted(t.items()) if k not in ("1", "conj")}
        return res
    print("same first corner   ", table(lambda x, y: 0, 1))
    # the first corners of four faces meet in one point
    print("four meet in a point", table(lambda x, y: {(0, 0): 2, (1, 0): 3, (1, 1): 0, (0, 1): 1}[x % 2, y % 2], 2))


if __name__ == "__main__":
    main()
