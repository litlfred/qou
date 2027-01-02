"""Closed turns in the traces of powers of a Hodge-Dirac operator D = d + d' with phases.

Exact: integers, Laurent polynomials with integer coefficients, or a prime field. No float.
Note: docs/audits/2027-01-02-why-exactly-one-vacuum-pair.md
"""
import itertools
import random
from collections import Counter

P = None  # prime field for the closed surfaces, set in main


def incidence(faces, phase, mul, inv, one, neg):
    """d and d' of a cell complex. faces: lists of corners; phase(a, b): phase of the step a -> b."""
    verts = sorted({v for f in faces for v in f})
    edges = sorted({tuple(sorted((f[i], f[(i + 1) % len(f)]))) for f in faces for i in range(len(f))})
    idx = {("v", v): i for i, v in enumerate(verts)}
    idx.update({("e", e): len(verts) + i for i, e in enumerate(edges)})
    idx.update({("f", i): len(verts) + len(edges) + i for i in range(len(faces))})
    d, dd = {}, {}  # sparse: (row, col) -> value
    for (a, b) in edges:  # (d phi)(a,b) = u phi(b) - phi(a)
        e, u = idx["e", (a, b)], phase(a, b)
        d[e, idx["v", b]], dd[idx["v", b], e] = u, inv(u)
        d[e, idx["v", a]], dd[idx["v", a], e] = neg(one), neg(one)
    for k, f in enumerate(faces):  # transport along the corners, from the first corner
        t = one
        for i in range(len(f)):
            a, b = f[i], f[(i + 1) % len(f)]
            s = phase(min(a, b), max(a, b))
            if a < b:
                w, t2 = t, mul(t, s)
            else:
                w, t2 = neg(mul(t, inv(s))), mul(t, inv(s))
            e = idx["e", (min(a, b), max(a, b))]
            d[idx["f", k], e], dd[e, idx["f", k]] = w, inv(w)
            t = t2
    return len(idx), d, dd, (len(verts), len(edges), len(faces)), idx


# ---- Laurent polynomials as Counters ----
def lmul(a, b):
    r = Counter()
    for i, x in a.items():
        for j, y in b.items():
            r[i + j] += x * y
    return Counter({k: v for k, v in r.items() if v})


def linv(a):  # monomial, coefficient +-1
    (k, v), = a.items()
    return Counter({-k: v})


def laurent_traces(faces, turned, top):
    """traces of D^2, D^4, ... with a turn x on the steps listed in `turned`."""
    ph = lambda a, b: Counter({1: 1}) if (a, b) in turned else Counter({0: 1})
    n, d, dd, _, _ = incidence(faces, ph, lmul, linv, Counter({0: 1}), lambda a: Counter({k: -v for k, v in a.items()}))
    rows = [dict() for _ in range(n)]
    for m in (d, dd):
        for (i, j), v in m.items():
            rows[i][j] = v
    def mult(A, B):
        C = []
        for r in A:
            acc = {}
            for k, v in r.items():
                for j, w in B[k].items():
                    acc.setdefault(j, Counter()).update(lmul(v, w))
            C.append({j: Counter({a: b for a, b in c.items() if b}) for j, c in acc.items()})
        return C
    D2 = mult(rows, rows)
    cur, out = D2, {}
    for m in range(2, top + 1, 2):
        t = Counter()
        for i in range(n):
            t.update(cur[i].get(i, Counter()))
        out[m] = {k: v for k, v in sorted(t.items()) if v}
        cur = mult(cur, D2)
    return out


# ---- closed surfaces over a prime field ----
def perm_group_maps(p, r):
    """The regular maps {p, r} with rotation group S5 (or A5): pairs x of order p, y of order r, xy of order 2."""
    S = list(itertools.permutations(range(5)))
    mul = lambda a, b: tuple(a[b[i]] for i in range(5))
    e = tuple(range(5))
    def order(a):
        k, b = 1, a
        while b != e:
            b, k = mul(b, a), k + 1
        return k
    for x in S:
        if order(x) != p: continue
        for y in S:
            if order(y) != r or order(mul(x, y)) != 2: continue
            G, todo = {e}, [e]
            while todo:
                g = todo.pop()
                for h in (x, y):
                    w = mul(g, h)
                    if w not in G: G.add(w); todo.append(w)
            coset = lambda g, h: frozenset(_cyc(g, h, mul, e))
            vs = {}
            vid = lambda g: vs.setdefault(coset(g, y), len(vs))
            faces, seen = [], set()
            for g in sorted(G):
                c = coset(g, x)
                if c in seen: continue
                seen.add(c)
                f, h = [], g
                for _ in range(p):
                    f.append(vid(h)); h = mul(h, x)
                faces.append(f)
            yield faces, len(G)


def _cyc(g, h, mul, e):
    out, k = [g], mul(g, h)
    while k != g:
        out.append(k); k = mul(k, h)
    return out


def conditions(faces):
    """no double edge, no loop, each edge in two faces, two faces share at most one edge"""
    steps = Counter(tuple(sorted((f[i], f[(i + 1) % len(f)]))) for f in faces for i in range(len(f)))
    es = [frozenset(tuple(sorted((f[i], f[(i + 1) % len(f)]))) for i in range(len(f))) for f in faces]
    return (all(a != b for a, b in steps) and set(steps.values()) == {2}
            and all(len(f) == len(set(f)) for f in faces)
            and all(len(a & b) <= 1 for a, b in itertools.combinations(es, 2)))


def field_traces(faces, phase, top):
    n, d, dd, cells, idx = incidence(faces, phase, lambda a, b: a * b % P, lambda a: pow(a, -1, P), 1, lambda a: -a % P)
    rows = [dict() for _ in range(n)]
    for m in (d, dd):
        for (i, j), v in m.items(): rows[i][j] = v
    def mult(A, B):
        C = []
        for r in A:
            acc = {}
            for k, v in r.items():
                for j, w in B[k].items(): acc[j] = (acc.get(j, 0) + v * w) % P
            C.append(acc)
        return C
    D2 = mult(rows, rows); cur, out, sgn = D2, {}, {}
    nv, ne, nf = cells
    for m in range(2, top + 1, 2):
        even = sum(cur[i].get(i, 0) for i in range(n) if not nv <= i < nv + ne)
        odd = sum(cur[i].get(i, 0) for i in range(nv, nv + ne))
        out[m], sgn[m] = (even + odd) % P, (even - odd) % P
        cur = mult(cur, D2)
    return out, sgn, cells


def holonomy(f, phase):
    t = 1
    for i in range(len(f)):
        a, b = f[i], f[(i + 1) % len(f)]
        s = phase(min(a, b), max(a, b))
        t = t * (s if a < b else pow(s, -1, P)) % P
    return t


def flat_exponents(faces, r, rng):
    """a random additive 1-cocycle mod the prime r"""
    edges = sorted({tuple(sorted((f[i], f[(i + 1) % len(f)]))) for f in faces for i in range(len(f))})
    pos = {e: i for i, e in enumerate(edges)}
    M = []
    for f in faces:
        row = [0] * len(edges)
        for i in range(len(f)):
            a, b = f[i], f[(i + 1) % len(f)]
            row[pos[min(a, b), max(a, b)]] += 1 if a < b else -1
        M.append([x % r for x in row])
    piv, k = {}, 0
    for c in range(len(edges)):
        p = next((i for i in range(k, len(M)) if M[i][c]), None)
        if p is None: continue
        M[k], M[p] = M[p], M[k]
        iv = pow(M[k][c], -1, r); M[k] = [x * iv % r for x in M[k]]
        for i in range(len(M)):
            if i != k and M[i][c]:
                q = M[i][c]; M[i] = [(x - q * y) % r for x, y in zip(M[i], M[k])]
        piv[c] = k; k += 1
    x = [0 if c in piv else rng.randrange(r) for c in range(len(edges))]
    for c, i in piv.items(): x[c] = -sum(M[i][j] * x[j] for j in range(len(edges)) if j not in piv) % r
    return {e: x[pos[e]] for e in edges}, len(edges) - len(piv)


def is_prime(n):
    return n > 1 and all(n % k for k in range(2, int(n ** .5) + 1))


def main():
    global P
    poly = lambda p: [list(range(p))]
    print("== one face with a turn x, and the same face with neighbours ==")
    patches = {f"one {p}-gon": (poly(p), {(0, 1)}) for p in (3, 4, 5, 6)}
    patches["two triangles"] = ([[0, 1, 2], [1, 3, 2]], {(0, 1)})
    patches["two pentagons"] = ([[0, 1, 2, 3, 4], [1, 5, 6, 7, 2]], {(0, 1)})
    patches["fan of four triangles"] = ([[0, 1, 2], [0, 2, 3], [0, 3, 4], [0, 4, 5]], {(0, 1)})
    for name, (faces, turned) in patches.items():
        tr = laurent_traces(faces, turned, 12)
        print(name, {m: {k: v for k, v in t.items() if k > 0} for m, t in tr.items()})
        for m, t in tr.items():
            assert all(t.get(k, 0) == t.get(-k, 0) for k in t)
            assert max(abs(k) for k in t) == m // 4
            if m % 4 == 0: assert t[m // 4] == 4 * (-1) ** (m // 4)

    print("== Bring's surface ==")
    r = 1000003
    P = next(k * r + 1 for k in range(2, 10 ** 6, 2) if is_prime(k * r + 1))
    g = next(h for h in (pow(a, (P - 1) // r, P) for a in range(2, 99)) if h != 1)
    rng = random.Random(1)
    for p, s in ((5, 4), (4, 5), (5, 5)):
        found = {}
        for faces, order in perm_group_maps(p, s):
            nv = len({v for f in faces for v in f})
            ne = len({tuple(sorted((f[i], f[(i + 1) % len(f)]))) for f in faces for i in range(len(f))})
            if nv - ne + len(faces) == -6: found.setdefault((nv, ne, len(faces), conditions(faces)), faces)
        for key, faces in found.items():
            edges = {tuple(sorted((f[i], f[(i + 1) % len(f)]))) for f in faces for i in range(len(f))}
            base, sgn0, _ = field_traces(faces, lambda a, b: 1, 12)
            ok4 = True
            for _ in range(3):
                u = {e: pow(g, rng.randrange(r), P) for e in edges}
                t, sgn, _ = field_traces(faces, lambda a, b: u[a, b], 12)
                hs = [holonomy(f, lambda a, b: u[a, b]) for f in faces]
                w = 4 * sum(2 - h - pow(h, -1, P) for h in hs) % P
                ok4 &= t[2] == base[2] and (t[4] - base[4] - w) % P == 0
                assert all(v == 0 for v in sgn.values())
            a, dimZ = flat_exponents(faces, r, rng)
            tf, _, _ = field_traces(faces, lambda x, y: pow(g, a[x, y], P), 12)
            first = next((m for m in tf if tf[m] != base[m]), None)
            print(f"{{{p},{s}}} cells {key[:3]} conditions {key[3]}: tr D^2 {base[2]}, tr D^4 {base[4]}; "
                  f"tr D^4 = const + 4 sum(2-H-1/H): {ok4}; signed traces zero: True; "
                  f"harmonic classes {dimZ - key[0] + 1}, seen first by D^{first}")


if __name__ == "__main__":
    main()
