"""Shortest closed curves of Bring's surface, their intersection numbers, and chains among them.
Exact: integers and Z[phi]. For docs/audits/2027-01-02-photon-in-a-chart-and-on-the-surface.md.

The group Delta(2,4,5) acts by 3x3 matrices over Z[phi] (reflections from an integral Cartan matrix).
An element with trace t in SL_2 has trace t^2 - 1 here; the shortest curves have t = 2 + 5 phi
(prop:bring-length-spectrum-traces), so t^2 - 1 = 28 + 45 phi.
Shortest curves are simple and two of them meet at most once (cited), so |algebraic| = geometric."""
from itertools import permutations, product


def mul(x, y):
    return (x[0]*y[0]+x[1]*y[1], x[0]*y[1]+x[1]*y[0]+x[1]*y[1])


def mm(A, B):
    R = []
    for i in range(3):
        row = []
        for j in range(3):
            a = b = 0
            for k in range(3):
                u = mul(A[i][k], B[k][j])
                a, b = a+u[0], b+u[1]
            row.append((a, b))
        R.append(tuple(row))
    return tuple(R)


CARTAN = [[(2, 0), (-1, 0), (0, 0)], [(-2, 0), (2, 0), (0, -1)], [(0, 0), (0, -1), (2, 0)]]
ID = tuple(tuple((int(i == j), 0) for j in range(3)) for i in range(3))


def refl(i):
    M = [list(r) for r in ID]
    for j in range(3):
        M[i][j] = (M[i][j][0]-CARTAN[i][j][0], M[i][j][1]-CARTAN[i][j][1])
    return tuple(map(tuple, M))


def order(M, one, op):
    n, x = 1, M
    while x != one:
        x, n = op(x, M), n+1
        assert n < 100
    return n


s0, s1, s2 = (refl(i) for i in range(3))
Rm, Em = mm(s0, s1), mm(s0, s2)
comp = lambda a, b: tuple(a[b[i]] for i in range(5))
ONE = tuple(range(5))
S5 = list(permutations(range(5)))
inv = lambda a: tuple(sorted(range(5), key=lambda i: a[i]))


def sgn(p):
    return (-1)**sum(p[i] > p[j] for i in range(5) for j in range(i+1, 5))


def generators():
    for r in S5:
        if order(r, ONE, comp) == 4:
            for e in S5:
                if e != ONE and comp(e, e) == ONE and order(comp(inv(r), e), ONE, comp) == 5:
                    g, todo = {ONE}, [ONE]
                    while todo:
                        x = todo.pop()
                        for s in (r, e):
                            y = comp(x, s)
                            if y not in g:
                                g.add(y)
                                todo.append(y)
                    if len(g) == 120:
                        return r, e


if __name__ == "__main__":
    assert (order(Rm, ID, mm), order(Em, ID, mm), order(mm(s1, s2), ID, mm)) == (4, 2, 5)
    r, e = generators()
    rp = [ONE, r, comp(r, r), comp(r, comp(r, r))]
    Rp = [ID, Rm, mm(Rm, Rm), mm(Rm, mm(Rm, Rm))]
    EP, EM = [comp(e, x) for x in rp], [mm(Em, x) for x in Rp]
    # darts g; turn g r; other end g e. vertex = coset g<r>
    vert = {}
    for g in S5:
        orb = [comp(g, x) for x in rp]
        m = min(orb)
        vert[g] = (m, orb[0] and [comp(m, x) for x in rp].index(g))
    V = sorted({v for v, _ in vert.values()})
    darts = {g: i for i, g in enumerate(S5)}

    def flow(word, g):
        """outflow at each dart of the closed walk: leave along g, arrive at g e, turn by k, leave ..."""
        x = [0]*120
        for k in word:
            x[darts[g]] += 1
            h = comp(g, e)
            x[darts[h]] -= 1
            g = comp(h, rp[k])
        return tuple(x), g

    def pair(x, y):
        t = 0
        for v in V:
            d = [darts[comp(v, p)] for p in rp]
            for i in range(4):
                for j in range(i+1, 4):
                    t += x[d[i]]*y[d[j]]-x[d[j]]*y[d[i]]
        assert t % 2 == 0
        return t//2

    for target, name in (((28, 45), "2+5phi"), ((33, 55), "3+5phi")):
        for nmax in (6, 7):
            words = []
            for n in range(1, nmax+1):
                for w in product((1, 2, 3), repeat=n):
                    if w != min(w[i:]+w[:i] for i in range(n)):
                        continue
                    p, M = ONE, ID
                    for k in w:
                        p, M = comp(p, EP[k]), mm(M, EM[k])
                    if p == ONE:
                        tr = (sum(M[i][i][0] for i in range(3)), sum(M[i][i][1] for i in range(3)))
                        if tr == target:
                            words.append(w)
            # homology classes up to sign, recorded by pairing with a spanning set of cycles
            fl = {flow(w, g)[0] for w in words for g in S5}
            fl = sorted(fl)
            probe = fl[:]
            cl = {}
            for x in fl:
                key = tuple(pair(x, y) for y in probe)
                key = max(key, tuple(-a for a in key))
                cl.setdefault(key, x)
            if nmax == 6:
                print(name, "words with at most 6 edges (turns at the corners):", words)
            print(name, "walks up to", nmax, "edges: words", len(words), "walks", len(fl), "classes up to sign", len(cl))
            if nmax == 7:
                break
        C = list(cl.values())
        I = [[pair(x, y) for y in C] for x in C]
        print("   intersection numbers:", sorted({abs(a) for r_ in I for a in r_}),
              "degree of each:", sorted({sum(map(abs, r_)) for r_ in I}))
        if name != "2+5phi":
            continue
        n = len(C)
        adj = [{j for j in range(n) if abs(I[i][j]) == 1} for i in range(n)]

        def chains(k):
            out = []

            def rec(ch):
                if len(ch) == k:
                    out.append(tuple(ch))
                    return
                for c in adj[ch[-1]]:
                    if c not in ch and all(c not in adj[d] for d in ch[:-1]):
                        rec(ch+[c])
            for i in range(n):
                rec([i])
            return out
        idx = {}
        for i, x in enumerate(C):
            idx[tuple(pair(x, y) for y in C)] = i
            idx[tuple(-pair(x, y) for y in C)] = i
        perm = []
        for s in S5:
            mv = [darts[comp(s, g)] for g in S5]
            im = []
            for x in C:
                y = [0]*120
                for i, a in enumerate(x):
                    y[mv[i]] = a
                im.append(idx[tuple(pair(y, z) for z in C)])
            perm.append(im)
        fix = [S5[k] for k, p in enumerate(perm) if p[0] == 0]
        print("   stabiliser of one curve: orders", sorted(order(x, ONE, comp) if x != ONE else 1 for x in fix),
              "moved letters", sorted(sum(x[i] != i for i in range(5)) for x in fix))
        by3 = {}
        for i in range(n):
            z = min(S5[k] for k, p in enumerate(perm) if p[i] == i and S5[k] != ONE
                    and comp(S5[k], comp(S5[k], S5[k])) == ONE)
            by3.setdefault(tuple(j for j in range(5) if z[j] == j), []).append(i)
        print("   curves for each pair of letters fixed by the element of order 3:",
              sorted({len(v) for v in by3.values()}), "pairs:", len(by3))
        rel = {}
        for u, l in by3.items():
            for w, m in by3.items():
                rel.setdefault(len(set(u) & set(w)), set()).add(
                    tuple(tuple(abs(I[i][j]) for j in m) for i in l))
        print("   meetings by common letters of the pairs:", {k: sorted(v) for k, v in rel.items()})
        print("   orbits of S5 on the curves:", len({min(p[i] for p in perm) for i in range(n)}))
        for k in range(2, 11):
            cs = chains(k)
            un = {min(c, c[::-1]) for c in cs}
            orb = {min(min(d, d[::-1]) for p in perm for d in [tuple(p[i] for i in c)]) for c in un}
            stab = sorted({sum(min(d, d[::-1]) == c for p in perm for d in [tuple(p[i] for i in c)]) for c in un})
            print("   chains of", k, "curves:", len(un), "orbits under S5:", len(orb), "stabilisers", stab)
            if not un:
                break

        # number of closed curves, not only of classes: free homotopy classes of closed walks.
        # The group elements of this trace form classes under the surface group; S5 acts on them.
        # A class is a cyclic word up to the relations; the stabiliser in S5 of the curve is counted
        # from the centraliser: rotations of the curve (from cyclic symmetry) and reversals.
        st = sorted({sum(p[i] == i for p in perm) for i in range(n)})
        print("   stabiliser in S5 of a class up to sign:", st)
        E8 = [(0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 6), (4, 7)]
        nb = [[int((a, b) in E8 or (b, a) in E8) for b in range(8)] for a in range(8)]
        cnt = [0]

        def rec8(ch):
            t = len(ch)
            if t == 8:
                cnt[0] += 1
                return
            for c in range(n):
                if c not in ch and all((c in adj[ch[a]]) == bool(nb[t][a]) for a in range(t)):
                    rec8(ch+[c])
        rec8([])
        print("   trees E8 among the curves:", cnt[0])
        # mod 2: basis from a chain of 8, order of the group generated by its twists, and of all 20
        ch = chains(8)[0]
        G = [[I[a][b] % 2 for b in ch] for a in ch]

        def solve(v):
            A = [row[:]+[v[i]] for i, row in enumerate(G)]
            for c in range(8):
                p_ = next(i for i in range(c, 8) if A[i][c])
                A[c], A[p_] = A[p_], A[c]
                for i in range(8):
                    if i != c and A[i][c]:
                        A[i] = [a ^ b for a, b in zip(A[i], A[c])]
            return [A[i][8] for i in range(8)]
        vec = [sum(b << i for i, b in enumerate(solve([I[a][j] % 2 for a in ch]))) for j in range(n)]
        row = [sum(G[i][j] << j for j in range(8)) for i in range(8)]
        om = lambda x, y: sum(bin(row[i] & y).count("1") for i in range(8) if x >> i & 1) % 2
        print("   classes mod 2:", len(set(vec)))
        forms = []
        for m in range(256):       # quadratic form with given values on the basis
            def Q(x):
                b = [i for i in range(8) if x >> i & 1]
                return (sum(m >> i & 1 for i in b)+sum(G[i][j] for i in b for j in b if i < j)) % 2
            if all(Q(v) == 1 for v in vec):
                forms.append(sum(Q(x) == 0 for x in range(256)))
        print("   quadratic forms with value 1 on all 20 (number of zeros of each):", forms)

        def grp(vs, cap=10**6):
            tw = [tuple(x ^ (v if om(x, v) else 0) for x in range(256)) for v in vs]
            base = [1 << i for i in range(8)]
            start = tuple(base)
            seen, todo = {start}, [start]
            while todo:
                x = todo.pop()
                for t in tw:
                    y = tuple(t[a] for a in x)
                    if y not in seen:
                        seen.add(y)
                        todo.append(y)
                        if len(seen) > cap:
                            return ">10^6"
            return len(seen)
        print("   order mod 2 of the twists of the chain:", grp([vec[a] for a in ch]), " of all 20:", grp(vec))
