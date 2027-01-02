"""Independent check of the linking-form test, with no lens-space formula:
compute the Goeritz linking form from an actual diagram of S(p,q)
(4-plat closure of sigma2^a1 sigma1^-a2 sigma2^a3 ..., n odd) and from the
braid closures, by one general PD -> faces -> checkerboard -> Goeritz routine.
The plat diagram is identified as S(p,q) by its bracket matching the
rational-tangle bracket (and det = p)."""
import sympy as sp
from math import gcd
from nucleon_links_two_bridge_check import (braid_pd, bracket_pd, unoriented_class, rational_tangle,
    cont_frac, fraction, numerator, denominator_closure, squares_mod, A, omega)

def plat_pd(cf):
    """4-plat: strands at positions 0..3 going up; bottom caps (0,1),(2,3);
    top cups (0,1),(2,3).  Word sigma_2^{a1} sigma_1^{-a2} sigma_2^{a3} ...
    (lowercase letters act on positions (1,2) as 'b'-type = sigma_2 on 4
    strands; here sigma_1 means positions (0,1), sigma_2 positions (1,2))."""
    assert len(cf) % 2 == 1
    word = []
    for k, a in enumerate(cf):
        word += [('m', +1)] * a if k % 2 == 0 else [('l', -1)] * a
    label = 0; cur = []
    for i in range(4):
        label += 1; cur.append(label)
    start = list(cur)
    pd = []
    for g, e in word:
        i = 1 if g == 'm' else 0
        x, y = cur[i], cur[i+1]
        label += 1; xp = label; label += 1; yp = label
        pd.append((y, yp, xp, x) if e > 0 else (x, y, yp, xp))
        cur[i], cur[i+1] = xp, yp
    # caps/cups identify labels
    par = {}
    def f(u):
        while par.get(u, u) != u: u = par[u]
        return u
    def un(u, v):
        ru, rv = f(u), f(v)
        if ru != rv: par[ru] = rv
    un(start[0], start[1]); un(start[2], start[3]); un(cur[0], cur[1]); un(cur[2], cur[3])
    return [tuple(f(e) for e in X) for X in pd]

def faces(pd):
    # each edge label occurs in exactly two slots
    occ = {}
    for ci, X in enumerate(pd):
        for s, e in enumerate(X):
            occ.setdefault(e, []).append((ci, s))
    for e, v in occ.items():
        assert len(v) == 2, (e, v)
    other = {}
    for e, v in occ.items():
        (c1, s1), (c2, s2) = v
        other[(c1, s1)] = (c2, s2); other[(c2, s2)] = (c1, s1)
    seen = set(); fl = []
    for ci in range(len(pd)):
        for s in range(4):
            if (ci, s) in seen: continue
            face = []; cur = (ci, s)
            while cur not in seen:
                seen.add(cur); face.append(cur)
                c2, s2 = other[cur]
                cur = (c2, (s2 - 1) % 4)   # turn: next slot clockwise
            fl.append(face)
    assert len(fl) == len(pd) + 2, "Euler characteristic check failed"
    return fl

def goeritz_general(pd):
    fl = faces(pd)
    corner_face = {}   # corner (ci, s) = between slot s and slot s+1
    for fi, face in enumerate(fl):
        for (ci, s) in face:
            # dart leaving crossing ci at slot s; the face lies on the side
            # between slot s and slot s+1 (consistent with the turning rule)
            corner_face[(ci, s)] = fi
    # 2-colour faces via crossings: corners s and s+2 share colour
    colour = {0: 0}; changed = True
    adj = []
    for ci in range(len(pd)):
        for s in range(4):
            adj.append((corner_face[(ci, s)], corner_face[(ci, (s+1) % 4)], 1))
    while changed:
        changed = False
        for u, v, par_ in adj:
            if u in colour and v not in colour: colour[v] = colour[u] ^ 1; changed = True
            if v in colour and u not in colour: colour[u] = colour[v] ^ 1; changed = True
    for u, v, _ in adj:
        assert colour[u] != colour[v], "not checkerboard"
    shaded = sorted(f for f in colour if colour[f] == 0)
    ix = {f: k for k, f in enumerate(shaded)}
    G = sp.zeros(len(shaded), len(shaded))
    for ci in range(len(pd)):
        # A-smoothing joins slots (0,1),(2,3) => it merges corners 1 and 3
        sh = [s for s in range(4) if colour[corner_face[(ci, s)]] == 0]
        eta = 1 if set(sh) == {1, 3} else -1
        fa, fb = (corner_face[(ci, s)] for s in sh)
        if fa == fb: continue
        i, j = ix[fa], ix[fb]
        G[i, j] -= eta; G[j, i] -= eta
    for i in range(G.shape[0]):
        G[i, i] = -sum(G[i, j] for j in range(G.shape[0]) if j != i)
    return G[1:, 1:]

def form_classes(G):
    """Return (p, a) with the form value a/p on some element of maximal order
    found among small integer combinations (H1 assumed cyclic)."""
    p = abs(G.det()); Ginv = G.inv(); n = G.shape[0]
    from itertools import product
    for coeffs in product(range(-1, 2), repeat=min(n, 6)):
        v = sp.zeros(n, 1)
        for k, c in enumerate(coeffs): v[k] = c
        w = Ginv * v
        den = sp.ilcm(1, 1, *[sp.fraction(x)[1] for x in w])
        if den == p:
            a = (v.T * Ginv * v)[0] * p
            assert a.q == 1
            return int(p), int(a) % int(p)
    raise ValueError("no generator found")

def same_class(p, a, b):
    sq = squares_mod(p)
    return any((s*a - b) % p == 0 or (s*a + b) % p == 0 for s in sq)

if __name__ == "__main__":
    for (p, q) in [(5, 2), (13, 5), (50, 19), (50, 3), (50, 13), (34, 9), (124, 29)]:
        cf = cont_frac(p, q)
        if len(cf) % 2 == 0:
            cf = cf[:-1] + [cf[-1] - 1, 1]
        pd = plat_pd(cf)
        br = bracket_pd(pd)
        T = rational_tangle(cont_frac(p, q)); F = sp.nsimplify(fraction(T)); Fn, Fd = sp.fraction(F)
        nb = denominator_closure(T) if abs(Fn) == p else numerator(T)
        G = goeritz_general(pd); pp, a = form_classes(G)
        print(f"S({p},{q}) plat cf={cf}: bracket == tangle bracket: {unoriented_class(br)==unoriented_class(nb)}; "
              f"det={pp}; form a={a}; a ~ +-q mod squares: {same_class(p, a, q)}")
    for w in ["aBaBaBaABaa", "aBaBaBaaBaa", "AAAbAbAbb", "AAbbAbbbb", "AAbbbAbAb", "aBaB", "AbbAAb"]:
        pd = braid_pd(w); G = goeritz_general(pd); pp, a = form_classes(G)
        print(f"braid {w}: det={pp} form a={a}")
    print("is AAAbAbAbb the same bracket class as the proton braid:",
          unoriented_class(bracket_pd(braid_pd("AAAbAbAbb"))) == unoriented_class(bracket_pd(braid_pd("aBaBaBaABaa"))))
