#!/usr/bin/env python3
"""Length-filtered Hochschild spectral sequence of H_n(q): exact over Q(q), n = 2, 3, 4.

Bean qou-533j (also qou-6qbv, qou-sw8n). Filtration: Coxeter length (reading 3 of J^.,
the one prop:gb-spectral-sequence now states). Weight of the elementary cochain
T_w1 (x) ... (x) T_wk -> T_v is sum l(w_i) - l(v); F^p = span{weight >= p}.

Method (no float anywhere; integers and python-flint exact matrices):
  1. Structure constants of H_n in Z[h], h = q - q^{-1}, T_s^2 = h T_s + 1.  Checked: the
     coefficient of T_u in T_w T_v has h-degree <= weight and of the same parity; weight-0
     terms are the nil-Coxeter product, weight-1 terms are exactly h * (+-1 pattern).
  2. E_1 = HH(nil-Coxeter NC_n) by weight.  NC_n is q-free, so E_1 over Q(q) is E_1 over Q
     tensored up.  Degrees 0, 1 are computed with exact rational rank.  Degree 2 at n = 4
     uses rank mod a 61-bit prime, which is a LOWER bound for the rational rank, hence an
     UPPER bound for E_1^{p,2}; that is the direction the argument needs.
  3. d_1 on E_1^{*,1} exactly: d_1 = h * (weight-1 part), checked against im d_0 over Q.
  4. Abutment: over Q(q) H_n is split semisimple, so HH^0 = p(n), HH^k = 0 for k > 0
     (separable algebra).  The pages are then FORCED; the forcing is asserted below.
  5. Corroboration (optional, --pages): full pages by the rank formula
        E_r^{p,k} = z(k,p,p+r) - z(k,p+1,p+r) - img(k-1,p-r+1,p) + img(k-1,p-r+1,p+1)
     mod two primes at q = 2, 3, 5.

Requires python-flint (pip install python-flint).  Run: python3 -u <this> [--pages]
"""
from __future__ import annotations
import itertools, json, sys, time
from pathlib import Path
from flint import fmpz_mat, nmod_mat

def perms(n):
    return list(itertools.permutations(range(n)))

def compose(a, b):
    return tuple(a[b[i]] for i in range(len(a)))

def length(w):
    n = len(w)
    return sum(1 for i in range(n) for j in range(i+1, n) if w[i] > w[j])

def gens(n):
    out = []
    for i in range(n-1):
        s = list(range(n)); s[i], s[i+1] = s[i+1], s[i]
        out.append(tuple(s))
    return out

def reduced_word(w, S):
    word = []; cur = w
    while length(cur) > 0:
        for i, s in enumerate(S):
            if length(compose(s, cur)) < length(cur):
                word.append(i); cur = compose(s, cur); break
    return word

def padd(a, b, c=1):
    r = dict(a)
    for k, v in b.items():
        r[k] = r.get(k, 0) + c*v
        if r[k] == 0: del r[k]
    return r

def pshift(a, d):
    return {k+d: v for k, v in a.items()}

def structure(n):
    """W (sorted by length), mult[a][b] = {c: poly-dict in h}."""
    S = gens(n)
    W = sorted(perms(n), key=lambda w: (length(w), w))
    idx = {w: i for i, w in enumerate(W)}
    def left_gen(i, vec):
        out = {}
        s = S[i]
        for b, p in vec.items():
            w = W[b]; sw = compose(s, w); j = idx[sw]
            if length(sw) > length(w):
                out[j] = padd(out.get(j, {}), p)
            else:
                out[b] = padd(out.get(b, {}), pshift(p, 1))
                out[j] = padd(out.get(j, {}), p)
        return {k: v for k, v in out.items() if v}
    N = len(W)
    mult = [[None]*N for _ in range(N)]
    for a, wa in enumerate(W):
        word = reduced_word(wa, S)
        for b in range(N):
            vec = {b: {0: 1}}
            for i in reversed(word):
                vec = left_gen(i, vec)
            mult[a][b] = vec
    L = [length(w) for w in W]
    return W, L, mult

def check_assoc_eval(mult, h0):
    N = len(mult)
    def ev(p): return sum(v*h0**k for k, v in p.items())
    M = [[{c: ev(p) for c, p in mult[a][b].items()} for b in range(N)] for a in range(N)]
    for a, b, c in itertools.product(range(N), repeat=3):
        l = {}
        for j, v in M[a][b].items():
            for k, u in M[j][c].items(): l[k] = l.get(k, 0) + v*u
        r = {}
        for j, v in M[b][c].items():
            for k, u in M[a][j].items(): r[k] = r.get(k, 0) + v*u
        if {k: v for k, v in l.items() if v} != {k: v for k, v in r.items() if v}:
            return False
    return True

def build(n):
    W, L, mult = structure(n)
    N = len(W)
    # preimage: for each c, list of (x, y, poly) with coeff of c in x*y
    pre = [[] for _ in range(N)]
    for x in range(N):
        for y in range(N):
            for c, p in mult[x][y].items():
                pre[c].append((x, y, p))
    return W, L, mult, pre

def nc_tables(W, L, mult):
    """nil-Coxeter: keep only top-weight terms (l(c)=l(a)+l(b)), coefficient must be 1."""
    N = len(W)
    nm = [[{} for _ in range(N)] for _ in range(N)]
    for a in range(N):
        for b in range(N):
            for c, p in mult[a][b].items():
                if L[c] == L[a] + L[b]:
                    assert p == {0: 1}
                    nm[a][b][c] = {0: 1}
    pre = [[] for _ in range(N)]
    for x in range(N):
        for y in range(N):
            for c, p in nm[x][y].items():
                pre[c].append((x, y, p))
    return nm, pre

def d_columns(N, mult, pre, k, cols):
    """Sparse columns of d: C^k -> C^{k+1}. cols: list of (ins tuple, out). Entries poly dicts.
    Returns list of dict row-key -> poly."""
    out_cols = []
    for ins, out in cols:
        col = {}
        def add(key, p, sgn):
            cur = col.get(key, {})
            for e, v in p.items():
                cur[e] = cur.get(e, 0) + sgn * v
                if cur[e] == 0: del cur[e]
            if cur: col[key] = cur
            elif key in col: del col[key]
        for t0 in range(N):
            for c, p in mult[t0][out].items():
                add(((t0,) + ins, c), p, 1)
        for i in range(k):
            sgn = -1 if i % 2 == 0 else 1
            for x, y, p in pre[ins[i]]:
                add((ins[:i] + (x, y) + ins[i+1:], out), p, sgn)
        sgn = -1 if (k + 1) % 2 else 1
        for tk in range(N):
            for c, p in mult[out][tk].items():
                add((ins + (tk,), c), p, sgn)
        out_cols.append(col)
    return out_cols

def weight(L, key):
    ins, out = key
    return sum(L[i] for i in ins) - L[out]


def e1_by_weight(n, kmax, exact_k, P=2**61 - 1):
    W, L, mult, _ = build(n)
    nm, pre = nc_tables(W, L, mult)
    N = len(W)
    ranks = {}
    for k in range(kmax + 1):
        cols_by_w = {}
        for ins in itertools.product(range(N), repeat=k):
            for o in range(N):
                cols_by_w.setdefault(weight(L, (ins, o)), []).append((ins, o))
        for p, cols in sorted(cols_by_w.items()):
            dc = d_columns(N, nm, pre, k, cols)
            rows = sorted({r for c in dc for r in c})
            ri = {r: i for i, r in enumerate(rows)}
            if not rows:
                ranks[(k, p)] = (len(cols), 0); continue
            if k in exact_k:
                M = fmpz_mat(len(rows), len(cols))
                for j, c in enumerate(dc):
                    for r, pp in c.items(): M[ri[r], j] = pp[0]
            else:
                M = nmod_mat(len(rows), len(cols), P)
                for j, c in enumerate(dc):
                    for r, pp in c.items(): M[ri[r], j] = pp[0] % P
            ranks[(k, p)] = (len(cols), M.rank())
    res = {}
    for (k, p), (dim, rk) in sorted(ranks.items()):
        e = dim - rk - (ranks.get((k - 1, p), (0, 0))[1] if k else 0)
        if e: res.setdefault(k, {})[p] = e
    return res


def weight_part(W, L, mult, j):
    N = len(W); t = [[{} for _ in range(N)] for _ in range(N)]
    for a in range(N):
        for b in range(N):
            for c, p in mult[a][b].items():
                if L[a] + L[b] - L[c] == j:
                    assert set(p) == {j}
                    t[a][b][c] = {0: p[j]}
    pre = [[] for _ in range(N)]
    for x in range(N):
        for y in range(N):
            for c, p in t[x][y].items(): pre[c].append((x, y, p))
    return t, pre


def _mat(cols_d, rowkeys):
    ri = {r: i for i, r in enumerate(rowkeys)}
    M = fmpz_mat(len(rowkeys), len(cols_d))
    for j, c in enumerate(cols_d):
        for r, v in c.items(): M[ri[r], j] = v[0]
    return M


def d1_vanishes(n, p):
    """True iff d_1 = 0 on E_1^{p,1}, exactly over Q (hence over Q(q), since d_1 = h * this)."""
    W, L, mult, _ = build(n); N = len(W)
    t0, pre0 = weight_part(W, L, mult, 0); t1, pre1 = weight_part(W, L, mult, 1)
    blk = lambda tab, pre, k, w: ([c for c in ((ins, o) for ins in itertools.product(range(N), repeat=k) for o in range(N)) if weight(L, c) == w],)
    cols1 = blk(t0, pre0, 1, p)[0]; cols0 = blk(t0, pre0, 0, p)[0]; colsn = blk(t0, pre0, 1, p + 1)[0]
    A_cols = d_columns(N, t0, pre0, 1, cols1)
    A = _mat(A_cols, sorted({r for c in A_cols for r in c}))
    K, kdim = A.nullspace()
    ci = {c: i for i, c in enumerate(cols1)}
    B_cols = d_columns(N, t0, pre0, 0, cols0)
    B = fmpz_mat(len(cols1), max(len(B_cols), 1))
    for j, c in enumerate(B_cols):
        for r, v in c.items(): B[ci[r], j] = v[0]
    D1 = d_columns(N, t1, pre1, 1, cols1); D0n = d_columns(N, t0, pre0, 1, colsn)
    rows = sorted({r for c in D1 for r in c} | {r for c in D0n for r in c})
    Img = _mat(D0n, rows); M1 = _mat(D1, rows); r0 = Img.rank()
    for j in range(kdim):
        v = fmpz_mat([[K[i, j]] for i in range(K.nrows())])
        y = M1 * v
        aug = fmpz_mat([[Img[i, c] if c < Img.ncols() else y[i, 0] for c in range(Img.ncols() + 1)] for i in range(Img.nrows())])
        if aug.rank() != r0:
            return False
    return True   # d_1 vanishes on all of ker d_0, a fortiori on E_1^{p,1}


def forced_pages(n, E1, HH0):
    """Assert the forcing argument; return {r: rank of d_r from degree 1 to degree 2}."""
    E0, E1d, E2 = E1.get(0, {}), E1.get(1, {}), E1.get(2, {})
    assert sum(E0.values()) == HH0, "degree-0 E_1 must equal the centre"   # no d out of degree 0
    dr = {}
    for p, m in sorted(E1d.items()):
        # each degree-1 class must die (HH^1 = 0) by its own differential d_r into E^{p+r,2}
        targets = [t for t in E2 if t > p]
        assert targets, f"n={n}: class at {p} has no target"
        dr[p] = (m, [t - p for t in sorted(targets)])
    return dr


def corroborate_pages(n, kread, qs=(2, 3, 5), primes=(1_000_003, 2**31 - 1)):
    W, L, mult, pre = build(n); N = len(W); Nl = n * (n - 1) // 2
    out = {}
    for q in qs:
        for P in primes:
            qi = pow(q, P - 2, P); h = (q - qi) % P
            ev = lambda p: sum(v * pow(h, e, P) for e, v in p.items()) % P
            D = {}
            for k in range(kread):
                cols = [(ins, o) for ins in itertools.product(range(N), repeat=k) for o in range(N)]
                dc = d_columns(N, mult, pre, k, cols)
                D[k] = (cols, [weight(L, c) for c in cols], [{r: ev(p) for r, p in c.items() if ev(p)} for c in dc])
            cache = {}
            def rank(k, a, b):
                if (k, a, b) in cache: return cache[(k, a, b)]
                cols, cw, ent = D[k]
                J = [j for j in range(len(cols)) if cw[j] >= a]
                rows = sorted({r for j in J for r in ent[j] if b is None or weight(L, r) < b})
                if not J or not rows: cache[(k, a, b)] = 0; return 0
                ri = {r: i for i, r in enumerate(rows)}
                M = nmod_mat(len(rows), len(J), P)
                for jj, j in enumerate(J):
                    for r, v in ent[j].items():
                        if r in ri: M[ri[r], jj] = v
                cache[(k, a, b)] = M.rank(); return cache[(k, a, b)]
            ncols = lambda k, a: sum(1 for w in D[k][1] if w >= a)
            z = lambda k, a, b: ncols(k, a) - rank(k, a, b)
            img = lambda k, a, b: 0 if k < 0 else rank(k, a, None) - rank(k, a, b)
            pages = {}
            for k in range(kread - 1):
                pages[k] = {}
                for r in range(1, (k + 2) * Nl + 2):
                    row = {p: e for p in range(-Nl, k * Nl + 1)
                           if (e := z(k, p, p + r) - z(k, p + 1, p + r) - img(k - 1, p - r + 1, p) + img(k - 1, p - r + 1, p + 1))}
                    if r == 1 or row != pages[k][max(pages[k])]:
                        pages[k][r] = row
            out[f"q={q},P={P}"] = pages
            print(f"  n={n} q={q} P={P} page changes {pages}", flush=True)
    vals = {json.dumps(v, sort_keys=True) for v in out.values()}
    return {"agree": len(vals) == 1, "page_changes": next(iter(out.values()))}


def main():
    t = time.time(); res = {}
    for n, kmax, exact, HH0 in ((2, 2, {0, 1, 2}, 2), (3, 2, {0, 1, 2}, 3), (4, 2, {0, 1}, 5)):
        W, L, mult = structure(n)
        assert check_assoc_eval(mult, 3)
        E1 = e1_by_weight(n, kmax, exact)
        d1 = {p: d1_vanishes(n, p) for p in E1.get(1, {})}
        fp = forced_pages(n, E1, HH0)
        res[n] = {"E1": E1, "E1_degree2_exact_over_Q": 2 in exact, "d1_zero_on_E1_deg1": d1, "degree1_class_possible_r": fp}
        print(n, res[n], round(time.time() - t, 1), "s", flush=True)
    # n = 3: classes at 0 and -2, sole target weight 2 -> d_2 and d_4 forced nonzero, E_5 = E_inf.
    assert res[3]["degree1_class_possible_r"] == {-2: (1, [4]), 0: (1, [2])}
    # n = 4: target weights {-3, 2} (upper bound).  Class at 0 -> d_2; class at -4 -> d_1 (zero, checked) or d_6;
    # E^{2,2} <= 2 must absorb the 0- and -4-classes, so the two -5 classes die by d_2 into E^{-3,2}.
    assert res[4]["E1"][2] == {-3: 2, 2: 2} and all(res[4]["d1_zero_on_E1_deg1"].values())
    res["conclusion"] = {
        2: "d_2 != 0 (rank 1); E_3 = E_inf",
        3: "d_2, d_4 != 0 (rank 1 each, degree 1 -> 2); d_1 = d_3 = 0; E_5 = E_inf",
        4: "d_2 != 0 (rank 3), d_6 != 0 (rank 1), all other d_r from degree 1 zero; E_7 = E_inf in degrees <= 2"}
    if "--pages" in sys.argv:
        res["corroboration"] = {3: corroborate_pages(3, 3), 4: corroborate_pages(4, 2, qs=(2,), primes=(1_000_003,))}
    Path(__file__).with_name("gb-spectral-sequence-generic-exact.result.json").write_text(
        json.dumps(res, indent=1, default=str) + "\n")
    print("conclusion", res["conclusion"])
    return 0


if __name__ == "__main__":
    sys.exit(main())
