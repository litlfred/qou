#!/usr/bin/env python3
"""Residual-symmetry mixing patterns forced by Aut(Bring) = S5 (exact, sympy).

Preregistered in PREREGISTRATION.md (same folder) before the first run.
No measured value enters this script. Output: out.json + stdout table.

Construction (standard: Lam 2008; de Adelhart Toorop-Feruglio-Hagedorn 2011;
Fonseca-Grimus 2014): flavour space W = an H-irreducible 3-dim subspace of a
Bring module; U_e diagonalises an abelian residual G_e acting on W with three
distinct joint characters; U_nu diagonalises a residual Klein four (or Z2) G_nu.
|U_ij|^2 = tr(P_i Q_j) with P_i, Q_j the rank-one orthogonal eigenprojectors.
"""
import itertools, json, sys
import sympy as sp
import mpmath
mpmath.mp.dps = 90

N = 5
ELEMS = list(itertools.permutations(range(N)))
ID = tuple(range(N))

def mul(a, b):  # (a*b)(i) = a(b(i))
    return tuple(a[b[i]] for i in range(N))

def inv(a):
    r = [0]*N
    for i, x in enumerate(a):
        r[x] = i
    return tuple(r)

def sign(p):
    s, seen = 1, set()
    for i in range(N):
        if i in seen: continue
        j, L = i, 0
        while j not in seen:
            seen.add(j); j = p[j]; L += 1
        if L % 2 == 0: s = -s
    return s

def order(p):
    k, x = 1, p
    while x != ID:
        x = mul(p, x); k += 1
    return k

def closure(gens):
    G = {ID}
    frontier = [ID]
    while frontier:
        new = []
        for x in frontier:
            for g in gens:
                y = mul(g, x)
                if y not in G:
                    G.add(y); new.append(y)
        frontier = new
    return frozenset(G)

# ---------------- 1. subgroups of S5 with a 3-dim irreducible representation
def all_subgroups():
    subs = set()
    cyc = {closure([g]) for g in ELEMS}
    subs |= cyc
    for a in ELEMS:
        for b in ELEMS:
            subs.add(closure([a, b]))
    return subs  # every subgroup of S5 is 2-generated

def conj_classes(H):
    H = list(H); seen = set(); cl = []
    for x in H:
        if x in seen: continue
        c = {mul(mul(h, x), inv(h)) for h in H}
        seen |= c; cl.append(c)
    return cl

def derived_order(H):
    comms = {mul(mul(a, b), mul(inv(a), inv(b))) for a in H for b in H}
    return len(closure(list(comms)))

def degree_solutions(n, k, a):
    """multisets of k-a integers d>=2, d | n, sum d^2 = n - a."""
    divs = [d for d in range(2, n+1) if n % d == 0 and d*d <= n]
    sols = []
    def rec(rem, cnt, start, acc):
        if cnt == 0:
            if rem == 0: sols.append(tuple(acc))
            return
        for i in range(start, len(divs)):
            d = divs[i]
            if d*d > rem: break
            rec(rem - d*d, cnt-1, i, acc+[d])
    rec(n - a, k - a, 0, [])
    return sols

def iso_label(H):
    n = len(H); orders = sorted(order(h) for h in H)
    return n, tuple(sorted(set(orders)))

# ---------------- representations on Bring modules
def perm_matrix(p, twist=False):
    M = sp.zeros(N, N)
    for i in range(N):
        M[p[i], i] = 1
    return M * (sign(p) if twist else 1)

PAIRS = list(itertools.combinations(range(N), 2))
def wedge2_matrix(p):
    M = sp.zeros(10, 10)
    for c, (i, j) in enumerate(PAIRS):
        a, b = p[i], p[j]
        s = 1
        if a > b: a, b, s = b, a, -1
        M[PAIRS.index((a, b)), c] = s
    return M

def projector_image_basis(P):
    cols = P.columnspace()
    return sp.Matrix.hstack(*cols)

def orth_proj(B):
    """orthogonal projector onto column span of B (real B)."""
    return sp.simplify(B * (B.T * B).inv() * B.T)

def eig_projectors_cyclic(rho, g, PW, n):
    zeta = sp.exp(2*sp.pi*sp.I/n)
    pows = [sp.eye(PW.shape[0])]
    for _ in range(1, n):
        pows.append(rho(g) * pows[-1]) if False else None
    # explicit powers of the element
    gk = ID; mats = []
    for k in range(n):
        mats.append(rho(gk)); gk = mul(g, gk)
    out = []
    for m in range(n):
        lam = zeta**m
        P = sp.zeros(*PW.shape)
        for k in range(n):
            P += sp.conjugate(lam)**k * mats[k]
        P = (P / n) * PW
        P = P.applyfunc(lambda x: sp.nsimplify(sp.expand_complex(x)) if False else sp.expand_complex(x))
        r = rank_num(P)
        if r: out.append((m, r, P))
    return out

def rank_num(P):
    Pn = sp.Matrix(P).evalf(40)
    return Pn.rank(iszerofunc=lambda x: abs(complex(x)) < 1e-25)

def klein_projectors(rho, K, PW):
    """joint eigenprojectors of an abelian group K of exponent 2."""
    K = list(K); gens = []
    for x in K:
        if x != ID and (not gens or x not in closure(gens)):
            gens.append(x)
    chars = list(itertools.product([1, -1], repeat=len(gens)))
    out = []
    elems = []
    for signs in itertools.product([0, 1], repeat=len(gens)):
        e = ID; c = []
        for gi, s in zip(gens, signs):
            if s: e = mul(gi, e)
        elems.append((signs, e))
    for ch in chars:
        P = sp.zeros(*PW.shape)
        for signs, e in elems:
            val = 1
            for cval, s in zip(ch, signs):
                if s: val *= cval
            P += val * rho(e)
        P = sp.expand(P / len(elems)) * PW
        r = rank_num(P)
        if r: out.append((ch, r, P))
    return out

def overlap(P, Q):
    """|<e_i,nu_j>|^2 = tr(P Q); identified in Q(sqrt5) by integer relation at 80 dps,
    then re-verified to 1e-70."""
    v = sp.N(sp.expand_complex((P*Q).trace()), 85)
    re_, im_ = sp.re(v), sp.im(v)
    assert abs(im_) < sp.Float('1e-70'), v
    x = mpmath.mpf(str(re_))
    if abs(x) < mpmath.mpf('1e-70'):
        return sp.Integer(0)
    rel = mpmath.pslq([x, mpmath.mpf(1), mpmath.sqrt(5)], maxcoeff=10**6, maxsteps=10**6)
    assert rel and rel[0] != 0, (v, rel)
    val = -(sp.Integer(rel[1]) + sp.Integer(rel[2])*sp.sqrt(5)) / rel[0]
    assert abs(sp.N(val - re_, 85)) < sp.Float('1e-70')
    return sp.radsimp(val)

def exact_overlap(P, Q):
    v = sp.radsimp(sp.simplify(sp.expand_complex((P*Q).trace())))
    return v

# ---------------- main
def main():
    S5 = frozenset(ELEMS)
    subs = all_subgroups()
    have3 = {}
    for H in subs:
        n = len(H); k = len(conj_classes(H)); a = n // derived_order(H)
        sols = degree_solutions(n, k, a)
        has3 = all(3 in s for s in sols) if sols else False
        may3 = any(3 in s for s in sols)
        if may3:
            have3.setdefault((n, k, a), []).append(H)
    report = {"subgroups_with_3dim_irrep": {}}
    for key, Hs in sorted(have3.items()):
        n, k, a = key
        report["subgroups_with_3dim_irrep"][f"order{n}"] = {
            "classes": k, "abelianisation": a, "count": len(Hs),
            "degree_solutions": [list(s) for s in degree_solutions(n, k, a)]}
    print("subgroups of S5 with a 3-dim irrep (order, #classes, |H^ab|, #subgroups):")
    for key, Hs in sorted(have3.items()):
        print("  ", key, len(Hs), degree_solutions(*key))

    # representatives
    A5 = frozenset(p for p in ELEMS if sign(p) == 1)
    S4 = frozenset(p for p in ELEMS if p[4] == 4)
    A4 = frozenset(p for p in A5 if p[4] == 4)

    # flavour spaces W
    spaces = []
    # (i) zero-sum on coords 0..3 inside K^5 (perm) for A4 and S4; twisted (x sgn) for S4
    B = sp.Matrix([[1, 0, 0], [-1, 1, 0], [0, -1, 1], [0, 0, -1], [0, 0, 0]])
    PW5 = orth_proj(B)
    spaces.append(("A4", A4, "K5 (perm): 4|A4 = 1+3", lambda p: perm_matrix(p), PW5))
    spaces.append(("S4", S4, "K5 (perm): 4|S4 = 1+3", lambda p: perm_matrix(p), PW5))
    spaces.append(("S4", S4, "K5 (x) sgn: 4'|S4 = 1'+3'", lambda p: perm_matrix(p, True), PW5))
    # (ii) A5: 3 and 3' inside Lambda^2 K^5
    g5 = (1, 2, 3, 4, 0)
    cls5A = {mul(mul(h, g5), inv(h)) for h in A5}
    phi = (1 + sp.sqrt(5)) / 2
    def chi3(p, swap=False):
        o = order(p)
        if o == 1: return 3
        if o == 2: return -1
        if o == 3: return 0
        inA = p in cls5A
        if swap: inA = not inA
        return phi if inA else 1 - phi
    for swap, nm in [(False, "3"), (True, "3'")]:
        P = sp.zeros(10, 10)
        for p in A5:
            P += chi3(p, swap) * wedge2_matrix(p)
        P = (P * sp.Rational(3, 60)).applyfunc(sp.radsimp)
        assert sp.simplify(P*P - P) == sp.zeros(10, 10)
        assert sp.simplify(P.trace()) == 3
        spaces.append(("A5", A5, f"Lambda^2 K^5: {nm} of A5", wedge2_matrix, P))
    # check: H^0(K) / K^5 4-dim contains no A5 3 (character inner product)
    chk = sum(chi3(p) * (perm_matrix(p).trace() - 1) for p in A5) / 60
    report["A5_3_in_standard_4_multiplicity"] = str(sp.simplify(chk))

    results = []
    for (Hname, H, Wname, rho, PW) in spaces:
        Hl = list(H)
        # abelian residual candidates for charged leptons: cyclic groups of order >= 3, and Klein fours
        cyc = {closure([g]) for g in Hl if order(g) >= 3}
        kleins = set()
        invols = [g for g in Hl if order(g) == 2]
        for a in invols:
            for b in invols:
                if a != b and mul(a, b) == mul(b, a):
                    kleins.add(closure([a, b]))
        z2s = {closure([a]) for a in invols}
        Ge_list = []
        for C in cyc:
            g = next(x for x in C if order(x) == len(C))
            prj = eig_projectors_cyclic(rho, g, PW, len(C))
            if len(prj) == 3 and all(r == 1 for _, r, _ in prj):
                Ge_list.append((f"Z{len(C)}", C, [P for _, _, P in prj]))
        for K in kleins:
            prj = klein_projectors(rho, K, PW)
            if len(prj) == 3 and all(r == 1 for _, r, _ in prj):
                Ge_list.append(("Z2xZ2", K, [P for _, _, P in prj]))
        Gn_list = []
        for K in kleins:
            prj = klein_projectors(rho, K, PW)
            if len(prj) == 3 and all(r == 1 for _, r, _ in prj):
                Gn_list.append(("Z2xZ2", K, [P for _, _, P in prj]))
        for Z in z2s:
            prj = klein_projectors(rho, Z, PW)
            ones = [P for _, r, P in prj if r == 1]
            if ones:
                Gn_list.append(("Z2", Z, ones))
        seen = {}
        for (en, Ge, Pe) in Ge_list:
            for (nn, Gn, Qn) in Gn_list:
                gen = closure(list(Ge) + list(Gn))
                if len(gen) != len(H):
                    continue  # residuals must generate the flavour group H (standard requirement)
                M = [[overlap(P, Q) for Q in Qn] for P in Pe]
                key_rows = tuple(sorted(tuple(sorted(str(x) for x in row)) for row in M))
                tag = (en, nn, key_rows)
                if tag in seen: continue
                seen[tag] = M
                results.append({"H": Hname, "W": Wname, "G_e": en, "G_nu": nn,
                                "abs_U_sq": [[str(x) for x in row] for row in M],
                                "pattern": classify(M)})
    report["patterns"] = results
    for r in results:
        print(r["H"], "|", r["W"], "|", r["G_e"], "x", r["G_nu"], "->", r["pattern"], r["abs_U_sq"])
    json.dump(report, open(sys.argv[1] if len(sys.argv) > 1 else "out.json", "w"), indent=1)

def classify(M):
    vals = sorted(sp.nsimplify(x) for row in M for x in row) if len(M[0]) == 3 else None
    r = sp.Rational
    phi = (1 + sp.sqrt(5))/2
    def multiset(M): return sorted(tuple(sorted(sp.simplify(x) for x in row)) for row in M) if False else None
    flat = sorted(float(x) for row in M for x in row)
    def near(a, b): return all(abs(x-y) < 1e-12 for x, y in zip(sorted(a), sorted(b)))
    if len(M[0]) == 1:
        col = [float(row[0]) for row in M]
        if near(col, [1/3]*3): return "TM2-type: one column trimaximal (1/3,1/3,1/3), other two columns free (one angle + phase)"
        return f"one fixed column {sorted(col)}"
    TBM = [2/3, 1/3, 0, 1/6, 1/3, 1/2, 1/6, 1/3, 1/2]
    BM = [1/2, 1/2, 0, 1/4, 1/4, 1/2, 1/4, 1/4, 1/2]
    MAG = [1/3]*9
    p = float(phi)
    GR1 = [p/(p+2)*p/p, 1/(p+2)*p/p, 0] if False else None
    s12 = 1/(1+p*p)  # tan th12 = 1/phi
    c12 = 1 - s12
    GR1 = [c12, s12, 0, s12/2, c12/2, 1/2, s12/2, c12/2, 1/2]
    for name, pat in [("TBM", TBM), ("BM", BM), ("all-1/3 (magic/trimaximal-both)", MAG), ("GR1 (tan th12 = 1/phi)", GR1)]:
        if near(flat, pat): return name
    return "other"

if __name__ == "__main__":
    main()
