"""H_1 of the n-fold cyclic branched covers of the four nucleon-block closures,
and the bridge-number lower bound it gives for their connected sums.

Exact integer arithmetic only (Python ints, sympy Smith normal form over ZZ,
ranks over F_p by integer Gaussian elimination mod p). No float64.

Facts used (standard, cited in docs/audits/2027-01-01-nucleon-links-bridge-number.md):
 (i)  b(L) = b  =>  Sigma_n(L) (all meridians -> 1 in Z/n) has a Heegaard
      splitting of genus (n-1)(b-1), so dim_{F_p} H_1(Sigma_n(L); F_p) <= (n-1)(b-1);
 (ii) Sigma_n(L1 # L2) = Sigma_n(L1) # Sigma_n(L2), so F_p-dimensions add.

Method A (Fox calculus / regular representation of Z/n).  For a closed braid
beta on m strands, pi = <x_1..x_m | beta(x_i) x_i^{-1}> (Artin action),
phi: x_i -> 1 in G = Z/n.  The cellular chain complex of the n-fold cover of
the presentation complex is Z[G]^m -> Z[G]^m -> Z[G].  Branching adds one
2-cell per component along the lift of x_i^n, whose 1-chain is N e_i,
N = sum_{g in G} g.  H_1(Sigma_n) = ker d1 / (im d2 + <N e_i>).
Cross-checks.  (1) For knots, |H_1(Sigma_n)| = |prod_{zeta^n=1,zeta!=1} Delta(zeta)|
(Fox/Goeritz order formula), with Delta from an independent Fox determinant over Z[t].
(2) Invariance under Markov stabilisation (both signs) and conjugation of the
braid.  (3) n = 2 against the determinants of the earlier probes.
"""
import sys
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form

# ---------------- free group words: list of (gen, exp) -------------------
def inv(w):
    return [(g, -e) for g, e in reversed(w)]

def reduce_word(w):
    out = []
    for x in w:
        if out and out[-1][0] == x[0] and out[-1][1] == -x[1]:
            out.pop()
        else:
            out.append(x)
    return out

def artin_images(word, m):
    """Images of x_1..x_m under the braid automorphism.  Letters: 'a'=sigma_1,
    'b'=sigma_2, 'c'=sigma_3; capitals inverse.  sigma_i: x_i -> x_i x_{i+1} x_i^-1,
    x_{i+1} -> x_i.  Apply letters left to right, as a right action on images."""
    imgs = [[(j, 1)] for j in range(m)]
    def apply_letter(w, ch):
        i = 'abcdefg'.index(ch.lower())
        out = []
        for g, e in w:
            if ch.islower():
                if g == i:
                    piece = [(i, 1), (i + 1, 1), (i, -1)]
                elif g == i + 1:
                    piece = [(i, 1)]
                else:
                    piece = [(g, 1)]
            else:  # inverse: x_i -> x_{i+1}, x_{i+1} -> x_{i+1}^-1 x_i x_{i+1}
                if g == i:
                    piece = [(i + 1, 1)]
                elif g == i + 1:
                    piece = [(i + 1, -1), (i, 1), (i + 1, 1)]
                else:
                    piece = [(g, 1)]
            out += piece if e == 1 else inv(piece)
        return reduce_word(out)
    for ch in word:
        imgs = [apply_letter(w, ch) for w in imgs]
    return imgs

def fox_row(w, m, n):
    """Fox derivatives of w, mapped to Z[Z/n] (x_j -> t): list over j of length-n int lists."""
    row = [[0] * n for _ in range(m)]
    s = 0
    for g, e in w:
        if e == 1:
            row[g][s % n] += 1; s += 1
        else:
            s -= 1; row[g][s % n] -= 1
    return row

def components(word, m):
    perm = list(range(m))
    for ch in word:
        i = 'abcdefg'.index(ch.lower())
        perm[i], perm[i + 1] = perm[i + 1], perm[i]
    end = {perm[k]: k for k in range(m)}
    comp, c = {}, 0
    for s in range(m):
        if s in comp: continue
        u = s
        while u not in comp:
            comp[u] = c; u = end[u]
        c += 1
    return comp, c

def H1_fox(word, m, n):
    """Return the integer relation matrix R (rows = relations) in coordinates of
    a Z-basis of ker d1, so that H_1(Sigma_n) = Z^k / rowspace(R)."""
    imgs = artin_images(word, m)
    rels = [reduce_word(imgs[i] + [(i, -1)]) for i in range(m)]
    idx = lambda g, j: j * n + g          # coordinate of g*e_j in C_1 = Z^{nm}
    vecs = []
    for r in rels:
        fr = fox_row(r, m, n)
        for h in range(n):                  # translate h * r~
            v = [0] * (n * m)
            for j in range(m):
                for g in range(n):
                    if fr[j][g]:
                        v[idx((g + h) % n, j)] += fr[j][g]
            vecs.append(v)
    for j in range(m):                      # branching: N e_j
        v = [0] * (n * m)
        for g in range(n):
            v[idx(g, j)] = 1
        vecs.append(v)
    # ker d1 basis: g e_j - g e_0 (j>=1, all g), and N e_0.  Coordinates of v:
    rows = []
    for v in vecs:
        # check v in ker d1: d1(g e_j) = t g - g
        d = [0] * n
        for j in range(m):
            for g in range(n):
                c = v[idx(g, j)]
                d[(g + 1) % n] += c; d[g] -= c
        assert all(x == 0 for x in d), "relation not a cycle"
        coords = [v[idx(g, j)] for j in range(1, m) for g in range(n)]
        e0 = [v[idx(g, 0)] + sum(v[idx(g, j)] for j in range(1, m)) for g in range(n)]
        assert len(set(e0)) == 1
        coords.append(e0[0])
        rows.append(coords)
    return rows, n * (m - 1) + 1

# ---------------- cross-check: order formula for knots ---------------------
def alexander_knot(word, m):
    """Alexander polynomial (sympy, in t) of a knot closure from the Fox matrix
    over Z[t^{+-1}], one row and one column deleted."""
    import sympy as sp
    t = sp.symbols('t')
    imgs = artin_images(word, m)
    rels = [reduce_word(imgs[i] + [(i, -1)]) for i in range(m)]
    M = sp.zeros(m, m)
    for r_i, r in enumerate(rels):
        s = 0
        for g, e in r:
            if e == 1:
                M[r_i, g] += t**s; s += 1
            else:
                s -= 1; M[r_i, g] -= t**s
    D = sp.expand(M[1:, 1:].det() * t**(4 * len(word)))
    return sp.Poly(sp.cancel(D), t), t

def order_from_alexander(word, m, n):
    """|prod_{zeta^n=1, zeta!=1} Delta(zeta)| = |Res(Delta, 1+t+...+t^{n-1})|;
    0 means infinite H_1."""
    import sympy as sp
    P, t = alexander_knot(word, m)
    Phi = sp.Poly(sum(t**k for k in range(n)), t)
    return abs(int(sp.resultant(P.as_expr(), Phi.as_expr(), t)))

# ---------------- invariants from a relation matrix ------------------------
def snf_invariants(rows, ncols):
    if not rows:
        return [0] * ncols
    S = smith_normal_form(Matrix(rows), domain=ZZ)
    diag = [abs(int(S[i, i])) for i in range(min(S.shape))]
    diag += [0] * (ncols - len(diag))
    return [d for d in diag if d != 1]       # 0 = free summand

def fmt(inv):
    if not inv:
        return "0"
    parts = []
    for d in inv:
        parts.append("Z" if d == 0 else f"Z/{d}")
    return " + ".join(parts)

def dim_Fp(inv, p):
    return sum(1 for d in inv if d == 0 or d % p == 0)

def H1(word, m, n):
    rows, k = H1_fox(word, m, n)
    return sorted(snf_invariants(rows, k))

def stabilised(word, m):
    """Markov stabilisation (extra strand, one sigma_m) and a cyclic conjugate:
    same link, so H_1(Sigma_n) must not change."""
    nxt = 'abcdefg'[m - 1]
    return [(word + nxt, m + 1), (word[3:] + word[:3], m), (word + nxt.upper(), m + 1)]

def order(inv):
    o = 1
    for d in inv:
        o *= d
    return o

# ---------------------------------------------------------------------------
def main():
    NS = [2, 3, 4, 5, 6]
    PS = [2, 3, 5, 7, 11, 13]
    print("== Validation on known cases ==")
    checks = [
        ("trefoil  aaa (m=2)", "aaa", 2, {2: [3], 3: [2, 2], 6: [0, 0]}),
        ("fig-8    aBaB (m=3)", "aBaB", 3, {2: [5], 3: [4, 4]}),
        ("Hopf     aa (m=2)", "aa", 2, {2: [2], 3: [3], 4: [4]}),
        ("T(2,4)   aaaa (m=2)", "aaaa", 2, {2: [4]}),
        ("trefoil  aaab (m=3, Markov)", "aaab", 3, {2: [3], 3: [2, 2]}),
    ]
    ok = True
    for name, w, m, exp in checks:
        for n, e in exp.items():
            a = H1(w, m, n)
            good = (a == sorted(e))
            ok &= good
            print(f"  {name:30s} n={n}: H1={fmt(a):18s} expected={fmt(sorted(e)):12s} {'OK' if good else 'FAIL'}")
    print("  -- order formula for knots, n = 2..6 --")
    for w in ["aaa", "aBaB", "aaabAb", "aaaaab", "aaBaBB", "aabAbbb", "aBBaBB"]:
        m = 3 if any(c in 'bB' for c in w) else 2
        comp, nc = components(w, m)
        if nc != 1:
            continue
        for n in NS:
            a = H1(w, m, n)
            o = 0 if 0 in a else order(a)
            r = order_from_alexander(w, m, n)
            good = (o == r)
            ok &= good
            print(f"  knot {w:8s} n={n}: H1={fmt(a):22s} |H1|={o:6d}  |Res(Delta,Phi)|={r:6d} {'OK' if good else 'FAIL'}")
    print("  validation passed" if ok else "  VALIDATION FAILED")
    if not ok:
        sys.exit(1)

    pieces = [
        ("proton  sigma    (L9n10?)",   "aBaBaBaabaa"),
        ("neutron sigma    (L11a252?)", "aBaBaBaaBaa"),
        ("proton  sigma^-1 (L9a21?)",   "aBaBaBaABaa"),
        ("neutron sigma^-1 (L11n202?)", "aBaBaBAABaa"),
    ]
    print("\n== Nucleon pieces: H_1(Sigma_n) over Z (invariant under stabilisation/conjugation: checked) ==")
    table = {}
    for name, w in pieces:
        comp, nc = components(w, 3)
        print(f"-- {name}: {w}   components={nc}")
        assert nc == 2
        for n in NS:
            a = H1(w, 3, n)
            for w2, m2 in stabilised(w, 3):
                assert H1(w2, m2, n) == a, (name, n, w2)
            table[(w, n)] = a
            dims = {p: dim_Fp(a, p) for p in PS}
            print(f"   n={n}: H1 = {fmt(a):34s} dim_Fp " +
                  " ".join(f"p{p}:{dims[p]}" for p in PS) + f"   bound 2(n-1)={2*(n-1)}")
    print("\n== Best F_p-dimension ratio d/(n-1) per piece (3-bridge cap: 2) ==")
    for name, w in pieces:
        best = max(((dim_Fp(table[(w, n)], p), n, p) for n in NS for p in PS),
                   key=lambda x: (x[0] / (x[1] - 1), x[0]))
        print(f"   {name}: max d/(n-1) = {best[0]}/{best[1]-1} at (n,p)=({best[1]},{best[2]})")
    print("\n== Common (n,p): min over pieces of d, per branch ==")
    branches = {"sigma": [pieces[0][1], pieces[1][1]], "sigma^-1": [pieces[2][1], pieces[3][1]]}
    for br, ws in branches.items():
        for n in NS:
            for p in PS:
                ds = [dim_Fp(table[(w, n)], p) for w in ws]
                if min(ds) > 0:
                    print(f"   {br:9s} n={n} p={p}: dims (proton, neutron) = {ds}; "
                          f"attains 2(n-1) for both: {all(d == 2*(n-1) for d in ds)}")

if __name__ == "__main__":
    main()
