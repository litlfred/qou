#!/usr/bin/env python3
"""E4 reducible centralisers, prediction P4 (PREREGISTRATION.md in this directory).

Exact check that n = 10 carries a non-trivial A5-equivariant map f: pi1(X) -> B_10:
  1. Hom_{A5}(H1(X;Z), Z^5) has rank 2 and lands in the sum-zero lattice; pick an
     integral phi with image of rank 4.
  2. Cabled B_5 braids b_g (tubes of 2 strands) conjugate the tube half-twists
     h_i = sigma_{2i-1} of B_10 to h_{g(i)}: checked in the faithful Artin action of
     B_10 on the free group F_10 (no sign flips).
  3. f(z) = prod_i h_i^{phi_i(z)} then satisfies f(g.z) = b_g f(z) b_g^{-1} for every
     z in a Z-basis of H1 and both generators g of A5 (Artin action again).
  4. G meets the centre trivially: exponent sum of f(z) is 0, e(Delta^2) = 90.
Exact arithmetic only (int, Fraction). No floats, no empirical input.
The Bring cell complex (darts = S5, S = (1 2 3 4), A = (0 1)) is copied verbatim from
../bring_theta_vertex_e4/bring_theta_vertex_e4_probe.py (lines 22-182, 235-254).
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

# ======================= P4.1: Hom_{A5}(H1, Q^5) =======================
def perm_mat(g):           # e_i -> e_{g(i)}; P_{gh} = P_g P_h
    return [[1 if g[j] == i else 0 for j in range(5)] for i in range(5)]
A5 = [g for g in G if sign(g) == 1]
g1 = mul(swap(0, 1), swap(2, 3))                       # order 2
g2 = mul(mul(mul(swap(0, 1), swap(1, 2)), swap(2, 3)), swap(3, 4))  # 5-cycle
assert gen_size([g1, g2]) == 60 and all(sign(g) == 1 for g in (g1, g2))
out = {}
NU = 5 * Ec                                  # unknown Phi[e][i] at index 5*e + i
rows = []
for f in faces:                              # cocycle: Phi(boundary of face) = 0
    for i in range(5):
        r = [0] * NU
        for j in range(Ec):
            if d2[j][fi[f]]: r[5 * j + i] += d2[j][fi[f]]
        rows.append(r)
for g in (g1, g2):                           # equivariance Phi(g.e) = P_g Phi(e)
    P = perm_mat(g)
    for e in edges:
        j, s = dart_edge(mul(g, e))          # g.e = s * edge j
        for i in range(5):
            r = [0] * NU
            r[5 * j + i] += s                # s * Phi(edge j)_i
            for k in range(5):
                if P[i][k]: r[5 * ei[e] + k] -= P[i][k]
            rows.append(r)
sol = null_space_Q(rows, NU)
def restrict(Phi):                           # Phi on the Z1 basis: list of vectors in Q^5
    return [[sum(Phi[5 * j + i] * z[j] for j in range(Ec)) for i in range(5)] for z in Z1]
restr = [sum(restrict(Phi), []) for Phi in sol]
out["P4_1_equivariant_cocycle_space_dim"] = len(sol)
out["P4_1_rank_Hom_A5_H1_Q5"] = rank_Q(restr)
# a solution non-trivial on H1, made integral
Phi = next(P for P, r in zip(sol, restr) if any(r))
from math import lcm, gcd
den = 1
for v in Phi: den = lcm(den, v.denominator)
Phi = [int(v * den) for v in Phi]
gg = 0
for v in Phi: gg = gcd(gg, v)
Phi = [v // gg for v in Phi]
# H1 basis: Z1 modulo B1. phi(z) for z in Z1 (B1 maps to 0 by the cocycle condition)
phiZ = restrict(Phi)
out["P4_1_image_rank"] = rank_Q(phiZ)
out["P4_1_image_in_sum_zero"] = all(sum(v) == 0 for v in phiZ)
out["P4_1_B1_maps_to_zero"] = all(sum(Phi[5 * j + i] * b[j] for j in range(Ec)) == 0
                                  for b in B1 for i in range(5))
# equivariance on H1 directly: phi(g z) = P_g phi(z)
def phi_of(vec): return [sum(Phi[5 * j + i] * vec[j] for j in range(Ec)) for i in range(5)]
ok = True
for g in (g1, g2):
    P = perm_mat(g)
    for z in Z1:
        lhs = phi_of(act_edge_vec(g, z)); v = phi_of(z)
        if lhs != [sum(P[i][k] * v[k] for k in range(5)) for i in range(5)]: ok = False
out["P4_1_phi_equivariant_on_Z1"] = ok

# ======================= P4.2: Artin action, cabling =======================
NB = 10
def reduce_w(w):
    st = []
    for a in w:
        if st and st[-1] == -a: st.pop()
        else: st.append(a)
    return st
def inv_w(w): return [-a for a in reversed(w)]
def apply_aut(aut, w):                       # aut: list of images of x_1..x_n
    r = []
    for a in w:
        r += aut[a - 1] if a > 0 else inv_w(aut[-a - 1])
    return reduce_w(r)
ID = [[i + 1] for i in range(NB)]
def gen_aut(i, eps):                         # sigma_i^{eps}, 1-indexed, left action
    aut = [w[:] for w in ID]
    if eps == 1:
        aut[i - 1] = [i, i + 1, -i]; aut[i] = [i]
    else:
        aut[i - 1] = [i + 1]; aut[i] = [-(i + 1), i, i + 1]
    return aut
def compose(a, b):                           # (a o b)(x) = a(b(x))
    return [apply_aut(a, w) for w in b]
def braid_aut(word):                         # word: list of +-i; product left to right
    aut = ID
    for s in word:
        aut = compose(aut, gen_aut(abs(s), 1 if s > 0 else -1))
    return aut
# sanity: braid and Hecke-free relations hold in this action
assert braid_aut([1, 2, 1]) == braid_aut([2, 1, 2]) and braid_aut([1, 3]) == braid_aut([3, 1])
assert braid_aut([1, -1]) == ID
def cable(j): return [2 * j, 2 * j - 1, 2 * j + 1, 2 * j]    # cabled sigma_j of B_5
def cable_word(w5):
    r = []
    for s in w5:
        c = cable(abs(s)); r += c if s > 0 else [-a for a in reversed(c)]
    return r
def half(i): return [2 * i - 1]               # tube i = 1..5
def conj(b, h): return b + h + [-a for a in reversed(b)]
# cabled sigma_j swaps tube half-twists j and j+1 and fixes the others
cab_ok = all(braid_aut(conj(cable(j), half(i))) ==
             braid_aut(half(j + 1 if i == j else j if i == j + 1 else i))
             for j in range(1, 5) for i in range(1, 6))
out["P4_2_cabled_generators_permute_half_twists"] = cab_ok
def perm_braid(p):                            # positive braid in B_5 with permutation p (tubes 1..5)
    w = []                                    # bubble sort by p, recording swaps
    slot = list(range(5))                     # slot[k] = tube in slot k
    for _ in range(25):
        moved = False
        for k in range(4):
            a1, a2 = slot[k], slot[k + 1]
            if p[a1] > p[a2]:
                w.append(k + 1); slot[k], slot[k + 1] = a2, a1; moved = True
        if not moved: break
    return w[::-1]
def check_perm(g, w5):
    b = cable_word(w5)
    return all(braid_aut(conj(b, half(i + 1))) == braid_aut(half(g[i] + 1)) for i in range(5))
bw = {}
for g in (g1, g2):
    w5 = perm_braid(g)
    if not check_perm(g, w5): w5 = perm_braid(inv(g))
    bw[g] = w5
out["P4_2_b_g_conjugates_h_i_to_h_g(i)"] = all(check_perm(g, bw[g]) for g in (g1, g2))
out["P4_2_b_g_B5_words"] = {str(g): bw[g] for g in (g1, g2)}

# ======================= P4.3: equivariance of f in B_10 =======================
def f_word(z):
    v = phi_of(z); w = []
    for i in range(5):
        a = v[i]; w += (half(i + 1) * abs(a)) if a >= 0 else ([-(2 * i + 1)] * abs(a))
    return w
eq_ok = True
for g in (g1, g2):
    b = cable_word(bw[g])
    for z in Z1:
        if braid_aut(f_word(act_edge_vec(g, z))) != braid_aut(conj(b, f_word(z))): eq_ok = False
out["P4_3_f_equivariant_in_B10_on_Z1_basis_both_generators"] = eq_ok
out["P4_3_f_nontrivial"] = any(braid_aut(f_word(z)) != ID for z in Z1)
# ======================= P4.4: G meets the centre trivially =======================
out["P4_4_exponent_sums_of_f_on_Z1"] = sorted({sum(phi_of(z)) for z in Z1})
out["P4_4_exponent_sum_Delta2_B10"] = NB * (NB - 1)
out["phi_on_Z1_basis"] = phiZ
here = os.path.dirname(os.path.abspath(__file__))
with open(os.path.join(here, "n10_counterexample_probe.out.json"), "w") as fh:
    json.dump(out, fh, indent=1, sort_keys=True)
print(json.dumps({k: v for k, v in out.items() if k != "phi_on_Z1_basis"}, indent=1, sort_keys=True))
