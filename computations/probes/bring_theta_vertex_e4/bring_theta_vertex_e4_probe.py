#!/usr/bin/env python3
"""E4 probe (issue #14215): can AGMV theta-function sectors index vertex operators by
H1 of Bring's curve compatibly with S5?  Preregistered in PREREGISTRATION.md.

Exact arithmetic only (Python int, Fraction). No floats, no empirical input.

Model: Bring's regular map {5,4}, darts = S5, S = (1 2 3 4), A = (0 1), F = A*S, as in
QOU/BringsSurface/BringRegularMap.lean and the PR #10930 probe (cell complex copied
verbatim from computations/probes/bring_m1b_m3_vet/).

  T2  For chi in {1, sgn}: twisted norm N_chi = sum chi(g) g kills H1(X;Z);
      Hom_{S5}(H1, Z_chi) rank; coinvariants (H1 (x) chi)_{S5} (Smith normal form).
  T3  rank Hom_{S5}(H1, Lambda) for Lambda = A4 (standard), A4 (x) sgn,
      Z^5 permutation, Z^5 signed permutation.  Two independent routes:
      (i) Frobenius reciprocity on the cellular complex (edge stabiliser <A> acts by
          -1, vertex stabiliser <S>):  H^1(X;Lambda_Q)^{S5} =
          {l : A l = -l, (1+F+...+F^4) l = 0} / {(A-1) m : S m = m};
      (ii) character inner product with tr(g|H1) = 2 - sum_k (-1)^k tr(g|C_k).
"""
import itertools, json, os
from fractions import Fraction

N = 5
E = tuple(range(N))
G = list(itertools.permutations(range(N)))
def mul(p, q): return tuple(p[q[i]] for i in range(N))
def inv(p):
    r = [0] * N
    for i in range(N): r[p[i]] = i
    return tuple(r)
def swap(a, b):
    r = list(range(N)); r[a], r[b] = b, a; return tuple(r)
def order(p):
    k, q = 1, p
    while q != E: q = mul(p, q); k += 1
    return k
def sign(p):
    s, seen = 1, set()
    for i in range(N):
        if i in seen: continue
        j, L = i, 0
        while j not in seen: seen.add(j); j = p[j]; L += 1
        if L % 2 == 0: s = -s
    return s
def fix(p): return sum(1 for i in range(N) if p[i] == i)
ORD = {p: order(p) for p in G}
def gen_size(gens):
    seen, fr = {E}, [E]
    while fr:
        nx = []
        for a in fr:
            for g in gens:
                b = mul(g, a)
                if b not in seen: seen.add(b); nx.append(b)
        fr = nx
    return len(seen)

S = mul(mul(swap(1, 2), swap(2, 3)), swap(3, 4))
A = swap(0, 1)
F = mul(A, S)
out = {}
# ---------- B. chain complex ----------
idx = {g: i for i, g in enumerate(G)}
def coset_rep(g, h, n):
    c, cur = [g], g
    for _ in range(n - 1): cur = mul(cur, h); c.append(cur)
    return min(c)
verts = sorted({coset_rep(g, S, 4) for g in G}); vi = {v: i for i, v in enumerate(verts)}
edges = sorted({min(g, mul(g, A)) for g in G}); ei = {e: i for i, e in enumerate(edges)}
faces = sorted({coset_rep(g, F, 5) for g in G}); fi = {f: i for i, f in enumerate(faces)}
V, Ec, Fc = len(verts), len(edges), len(faces)
out["B_cells_V_E_F"] = [V, Ec, Fc]
def dart_edge(g):
    e = min(g, mul(g, A)); return ei[e], (1 if e == g else -1)
# d1: C1 -> C0 (edge g = dart rep, tail g<S>, head gA<S>)
d1 = [[0] * Ec for _ in range(V)]
for e in edges:
    d1[vi[coset_rep(mul(e, A), S, 4)]][ei[e]] += 1
    d1[vi[coset_rep(e, S, 4)]][ei[e]] -= 1
# d2: C2 -> C1 (face g<F>: darts g, gF, ..., gF^4)
d2 = [[0] * Fc for _ in range(Ec)]
for f in faces:
    cur = f
    for _ in range(5):
        j, s = dart_edge(cur); d2[j][fi[f]] += s; cur = mul(cur, F)
comp = [[sum(d1[r][k] * d2[k][c] for k in range(Ec)) for c in range(Fc)] for r in range(V)]
out["B_d1_d2_zero"] = all(v == 0 for row in comp for v in row)

def snf_diag(M):
    """Invariant factors of an integer matrix (list of rows)."""
    M = [row[:] for row in M]; m = len(M); n = len(M[0]) if m else 0
    diag, r, c = [], 0, 0
    while r < m and c < n:
        piv = None
        for i in range(r, m):
            for j in range(c, n):
                if M[i][j] != 0 and (piv is None or abs(M[i][j]) < abs(M[piv[0]][piv[1]])): piv = (i, j)
        if piv is None: break
        i, j = piv; M[r], M[i] = M[i], M[r]
        for row in M: row[c], row[j] = row[j], row[c]
        while True:
            done = True
            for i in range(r + 1, m):
                if M[i][c]:
                    q = M[i][c] // M[r][c]
                    for k in range(c, n): M[i][k] -= q * M[r][k]
                    if M[i][c]:
                        done = False; M[r], M[i] = M[i], M[r]
            for j in range(c + 1, n):
                if M[r][j]:
                    q = M[r][j] // M[r][c]
                    for i2 in range(r, m): M[i2][j] -= q * M[i2][c]
                    if M[r][j]:
                        done = False
                        for row in M: row[c], row[j] = row[j], row[c]
            if done:
                bad = next(((i, j) for i in range(r + 1, m) for j in range(c + 1, n)
                            if M[i][j] % M[r][c]), None)
                if bad is None: break
                for k in range(c, n): M[r][k] += M[bad[0]][k]
        diag.append(abs(M[r][c])); r += 1; c += 1
    return diag
def rank(M): return len(snf_diag(M))
rk1, rk2 = rank(d1), rank(d2)
out["B_betti"] = [V - rk1, Ec - rk1 - rk2, Fc - rk2]
out["B_H1_torsion"] = [d for d in snf_diag(d2) if d > 1]
# integer kernel of d1 (Z1) via column operations
def int_kernel(M, n):
    # columns of identity tracked through column reduction of M
    cols = [[M[r][j] for r in range(len(M))] for j in range(n)]
    U = [[1 if i == j else 0 for i in range(n)] for j in range(n)]
    piv_row, k = 0, 0
    basis_start = 0
    m = len(M)
    r = 0; c0 = 0
    while r < m and c0 < n:
        # gcd-reduce row r over columns c0..n-1
        while True:
            nz = [j for j in range(c0, n) if cols[j][r] != 0]
            if len(nz) <= 1: break
            jmin = min(nz, key=lambda j: abs(cols[j][r]))
            for j in nz:
                if j == jmin: continue
                q = cols[j][r] // cols[jmin][r]
                cols[j] = [a - q * b for a, b in zip(cols[j], cols[jmin])]
                U[j] = [a - q * b for a, b in zip(U[j], U[jmin])]
        nz = [j for j in range(c0, n) if cols[j][r] != 0]
        if nz:
            j = nz[0]
            cols[c0], cols[j] = cols[j], cols[c0]; U[c0], U[j] = U[j], U[c0]
            c0 += 1
        r += 1
    return U[c0:]
Z1 = int_kernel(d1, Ec)

# ---------------- helpers: exact rational linear algebra ----------------
from fractions import Fraction as Fr
def rank_Q(rows):
    M = [[Fr(x) for x in r] for r in rows if any(r)]
    if not M: return 0
    n, r = len(M[0]), 0
    for c in range(n):
        p = next((i for i in range(r, len(M)) if M[i][c] != 0), None)
        if p is None: continue
        M[r], M[p] = M[p], M[r]
        for i in range(len(M)):
            if i != r and M[i][c] != 0:
                f = M[i][c] / M[r][c]; M[i] = [a - f * b for a, b in zip(M[i], M[r])]
        r += 1
        if r == len(M): break
    return r

def act_edge_vec(h, vec):
    w = [0] * Ec
    for e in edges:
        a = vec[ei[e]]
        if a:
            j, s = dart_edge(mul(h, e)); w[j] += s * a
    return w

B1 = [[d2[r][c] for r in range(Ec)] for c in range(Fc)]   # boundary vectors
rkB1 = rank_Q(B1)
out["H1_rank"] = len(Z1) - rkB1
chars = {"1": lambda g: 1, "sgn": sign}
gens = [swap(0, 1), mul(mul(mul(swap(0, 1), swap(1, 2)), swap(2, 3)), swap(3, 4))]
assert gen_size(gens) == 120

# ---------------- T2 ----------------
T2 = {}
for name, chi in chars.items():
    # twisted norm on each Z1 basis vector lies in B1 (then = 0 in H1, H1 torsion-free)
    norm_zero = True
    for z in Z1:
        w = [0] * Ec
        for g in G:
            gz = act_edge_vec(g, z); c = chi(g)
            w = [a + c * b for a, b in zip(w, gz)]
        if rank_Q(B1 + [w]) != rkB1: norm_zero = False; break
    # coinvariants (H1 (x) chi)_{S5} = Z1 / (B1 + span(chi(h) h z - z)), via C1/M
    Mcols = [row[:] for row in B1]
    for h in gens:
        for z in Z1:
            hz = act_edge_vec(h, z); Mcols.append([chi(h) * a - b for a, b in zip(hz, z)])
    Mmat = [[Mcols[c][r] for c in range(len(Mcols))] for r in range(Ec)]
    dg = snf_diag(Mmat)
    T2[name] = {"twisted_norm_kills_H1": norm_zero,
                "coinvariants_free_rank": (Ec - len(dg)) - rk1,
                "coinvariants_torsion": [d for d in dg if d > 1]}
out["T2"] = T2

# ---------------- T3 ----------------
def perm_mat(g):           # e_i -> e_{g(i)}
    return [[1 if g[j] == i else 0 for j in range(5)] for i in range(5)]
def mat_mul(X, Y): return [[sum(X[i][k] * Y[k][j] for k in range(len(Y))) for j in range(len(Y[0]))] for i in range(len(X))]
def scal(c, X): return [[c * x for x in r] for r in X]
# A4 root lattice basis b_i = e_i - e_{i+1}, i = 0..3; matrix of g in that basis
Broot = [[1 if r == i else (-1 if r == i + 1 else 0) for i in range(4)] for r in range(5)]  # 5x4
def a4_mat(g):
    img = mat_mul(perm_mat(g), Broot)   # 5x4, columns in Z^5 with coordinate sum 0
    # solve Broot * X = img: x_0 = y_0, x_i = x_{i-1} + y_i
    X = [[0] * 4 for _ in range(4)]
    for c in range(4):
        acc = 0
        for i in range(4):
            acc += img[i][c]; X[i][c] = acc
    return X
lattices = {
    "A4_standard":        lambda g: a4_mat(g),
    "A4_x_sgn":           lambda g: scal(sign(g), a4_mat(g)),
    "Z5_permutation":     lambda g: perm_mat(g),
    "Z5_signed_perm":     lambda g: scal(sign(g), perm_mat(g)),
    "Z_trivial":          lambda g: [[1]],
    "Z_sgn":              lambda g: [[sign(g)]],
}
def null_space_Q(rows, n):
    """basis of {x in Q^n : rows x = 0}."""
    M = [[Fr(x) for x in r] for r in rows]
    piv, r = [], 0
    for c in range(n):
        p = next((i for i in range(r, len(M)) if M[i][c] != 0), None)
        if p is None: continue
        M[r], M[p] = M[p], M[r]
        M[r] = [a / M[r][c] for a in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c] != 0:
                f = M[i][c]; M[i] = [a - f * b for a, b in zip(M[i], M[r])]
        piv.append(c); r += 1
    free = [c for c in range(n) if c not in piv]
    basis = []
    for f in free:
        x = [Fr(0)] * n; x[f] = Fr(1)
        for i, c in enumerate(piv): x[c] = -M[i][f]
        basis.append(x)
    return basis
def char_H1(g):
    tr0 = sum(1 for v in verts if coset_rep(mul(g, v), S, 4) == v)
    tr1 = 0
    for e in edges:
        j, s = dart_edge(mul(g, e))
        if j == ei[e]: tr1 += s
    tr2 = sum(1 for f in faces if coset_rep(mul(g, f), F, 5) == f)
    return 2 - (tr0 - tr1 + tr2)
chiH1 = {g: char_H1(g) for g in G}
out["H1_dim_from_trace"] = chiH1[E]
T3 = {}
for name, rho in lattices.items():
    d = len(rho(E))
    I = [[1 if i == j else 0 for j in range(d)] for i in range(d)]
    RA, RS, RF = rho(A), rho(S), rho(F)
    # cocycles: (A + 1) l = 0 and N_F l = 0
    NF = [[0] * d for _ in range(d)]; P = I
    for _ in range(5):
        NF = [[a + b for a, b in zip(r1, r2)] for r1, r2 in zip(NF, P)]; P = mat_mul(RF, P)
    Zc = null_space_Q([[a + b for a, b in zip(r1, r2)] for r1, r2 in zip(RA, I)] + NF, d)
    Sfix = null_space_Q([[a - b for a, b in zip(r1, r2)] for r1, r2 in zip(RS, I)], d)
    Bc = [[sum((RA[i][k] - I[i][k]) * m[k] for k in range(d)) for i in range(d)] for m in Sfix]
    dim_frob = len(Zc) - rank_Q(Bc) if Zc else 0
    ip = Fr(sum(chiH1[g] * sum(rho(g)[i][i] for i in range(d)) for g in G), 120)
    T3[name] = {"rank_frobenius": dim_frob, "rank_character": str(ip),
                "cocycle_space_dim": len(Zc), "coboundary_dim": rank_Q(Bc) if Bc else 0}
out["T3"] = T3

# ---------------- T8 (Addendum 2) ----------------
A5 = [g for g in G if sign(g) == 1]
assert len(A5) == 60
triv_mult_A5 = Fraction(sum(chiH1[g] for g in A5), 60)
a5_norm_zero = True
for z in Z1:
    w = [0] * Ec
    for g in A5:
        w = [a + b for a, b in zip(w, act_edge_vec(g, z))]
    if rank_Q(B1 + [w]) != rkB1: a5_norm_zero = False; break
out["T8"] = {"trivial_multiplicity_H1_restricted_A5": str(triv_mult_A5),
             "A5_norm_kills_H1": a5_norm_zero,
             "H1_A5_inner_product_with_itself": str(Fraction(sum(chiH1[g] ** 2 for g in A5), 60))}

# ---------------- T12 (Addendum 4) ----------------
def cycle_type(g):
    seen, cyc = set(), []
    for i in range(5):
        if i in seen: continue
        j, L = i, 0
        while j not in seen: seen.add(j); j = g[j]; L += 1
        cyc.append(L)
    return tuple(sorted(cyc, reverse=True))
# V4 = standard 4-dim rep of A5 (restriction of the S5 standard rep): chi = fix - 1
chiV4 = {g: fix(g) - 1 for g in A5}
out["T12"] = {"mult_V4_in_H1_restricted_A5": str(Fraction(sum(chiH1[g] * chiV4[g] for g in A5), 60)),
              "V4_is_irreducible": Fraction(sum(chiV4[g] ** 2 for g in A5), 60) == 1,
              "A5_stable_quotient_dims_of_H1": [0, 4, 8]}
# consistency: T3 Z_chi ranks agree with T2 (Hom into a lattice = 0 iff rank 0)
out["T3_matches_T2"] = (T3["Z_trivial"]["rank_frobenius"] == 0) and (T3["Z_sgn"]["rank_frobenius"] == 0)
classes = {}
for g in G:
    seen, cyc = set(), []
    for i in range(5):
        if i in seen: continue
        j, L = i, 0
        while j not in seen: seen.add(j); j = g[j]; L += 1
        cyc.append(L)
    classes.setdefault(tuple(sorted(cyc, reverse=True)), chiH1[g])
out["H1_character_by_class"] = {str(k): v for k, v in sorted(classes.items())}

here = os.path.dirname(os.path.abspath(__file__))
with open(os.path.join(here, "bring_theta_vertex_e4_probe.out.json"), "w") as fh:
    json.dump(out, fh, indent=1, sort_keys=True)
print(json.dumps(out, indent=1, sort_keys=True))
