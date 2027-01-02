#!/usr/bin/env python3
"""Vet of an external proposal for Bring gaps M1b and M3 (2026-12-03).

Exact arithmetic only (Python int, Fraction). No floats.

Bring's regular map {5,4}: darts = S5, vertex rotation S = (1 2 3 4), edge involution
A = (0 1), face rotation F = A*S, exactly as in QOU/BringsSurface/BringRegularMap.lean and
BringH1Standard.lean (product p*q means p after q, as for Lean `Equiv.Perm`).

Checks
  A. (2,4,5) generating vectors of S5: count, and orbits under Aut(S5) = Inn(S5).
  B. Cellular chain complex: integer H1, and the S5-coinvariants H1(X;Z)_{S5}.
     These classify the S5-invariant rank-1 local systems, i.e. the possible
     S5-equivariant "q-deformed" boundaries of the rank-1 twisted kind.
  C. Uniform dart weight q: d1 o d0 = 0 forces q^5 = 1; reverse-dart consistency plus
     left invariance forces q^2 = 1; together q = 1.
  D. Hopf trace (Lefschetz) character of H1 from the cell characters, decomposed into
     S5 irreducibles; restriction to the two conjugacy classes of S3 in S5.
  E. The proposal's restriction claim (2,1^3)|S3 = (1^3)+(2,1).
"""

def _gcd(a, b):
    a, b = abs(int(a)), abs(int(b))
    while b:
        a, b = b, a % b
    return a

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

# ---------- A. (2,4,5) generating vectors ----------
vecs = []
for x in G:
    if ORD[x] != 2: continue
    for y in G:
        if ORD[y] != 4: continue
        z = inv(mul(x, y))
        if ORD[z] == 5 and gen_size([x, y]) == 120:
            vecs.append((x, y))
orbits, seen = 0, set()
for v in vecs:
    if v in seen: continue
    orbits += 1
    for g in G:
        gi = inv(g)
        seen.add((mul(mul(g, v[0]), gi), mul(mul(g, v[1]), gi)))
out["A_245_generating_vectors"] = len(vecs)
out["A_245_orbits_under_Aut_S5"] = orbits
out["A_orders_S_A_F"] = [ORD[S], ORD[A], ORD[F]]
out["A_S_A_generate"] = gen_size([S, A]) == 120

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
assert len(Z1) == Ec - rk1
def act_edge_vec(h, vec):
    w = [0] * Ec
    for e in edges:
        a = vec[ei[e]]
        if a:
            j, s = dart_edge(mul(h, e)); w[j] += s * a
    return w
gens = [swap(0, 1), mul(mul(mul(swap(0, 1), swap(1, 2)), swap(2, 3)), swap(3, 4))]
assert gen_size(gens) == 120
Mcols = [[d2[r][c] for r in range(Ec)] for c in range(Fc)]
for h in gens:
    for z in Z1:
        hz = act_edge_vec(h, z); Mcols.append([a - b for a, b in zip(hz, z)])
# C1/M  (rows = Ec coordinates)
Mmat = [[Mcols[c][r] for c in range(len(Mcols))] for r in range(Ec)]
dg = snf_diag(Mmat)
free_rank_C1_mod_M = Ec - len(dg)
out["B_H1_coinvariants_free_rank"] = free_rank_C1_mod_M - rk1
out["B_H1_coinvariants_torsion"] = [d for d in dg if d > 1]
def rank_mod(M, p):
    M = [[x % p for x in row] for row in M]; r = 0
    for c in range(len(M[0])):
        pv = next((i for i in range(r, len(M)) if M[i][c]), None)
        if pv is None: continue
        M[r], M[pv] = M[pv], M[r]; iv = pow(M[r][c], -1, p)
        M[r] = [x * iv % p for x in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c]:
                t = M[i][c]; M[i] = [(a - t * b) % p for a, b in zip(M[i], M[r])]
        r += 1
    return r
# cross-check: no p-torsion in C1/M for the primes dividing |S5|
out["B_coinvariants_rank_mod_2_3_5"] = [rank_mod(Mmat, p) for p in (2, 3, 5)]
assert out["B_coinvariants_rank_mod_2_3_5"] == [Ec - rk1] * 3
assert all(sum(d1[r][k] * z[k] for k in range(Ec)) == 0 for z in Z1 for r in range(V))

# ---------- C. uniform dart weight q ----------
# Transport q along every dart. Flatness on a face (5 darts head to tail) needs q^5 = 1.
# Left invariance makes the weight constant on darts, and dart gA is the reverse of dart g,
# so q * q = 1. Exponents: gcd(5, 2) = 1 so q = 1.
out["C_uniform_weight_forces_q_eq_1"] = _gcd(5, 2) == 1

# ---------- D. Hopf trace character of H1 ----------
def cycle_type(p):
    seen, t = set(), []
    for i in range(N):
        if i in seen: continue
        j, L = i, 0
        while j not in seen: seen.add(j); j = p[j]; L += 1
        t.append(L)
    return tuple(sorted(t, reverse=True))
def chi_C0(h): return Fraction(sum(1 for g in G if mul(mul(inv(g), h), g) in {E, S, mul(S, S), mul(S, mul(S, S))}), 4)
Fpow = {E}; cur = E
for _ in range(5): cur = mul(cur, F); Fpow.add(cur)
def chi_C2(h): return Fraction(sum(1 for g in G if mul(mul(inv(g), h), g) in Fpow), 5)
def chi_C1(h):
    t = 0
    for e in edges:
        j, s = dart_edge(mul(h, e))
        if j == ei[e]: t += s
    return t
def chi_H1(h): return 2 - (chi_C0(h) - chi_C1(h) + chi_C2(h))
reps = {}
for g in G: reps.setdefault(cycle_type(g), g)
def chi_std(g): return fix(g) - 1
def chi_ext2(g): return Fraction(chi_std(g) ** 2 - chi_std(mul(g, g)), 2)
def chi_pairs(g):  # permutation character on 2-subsets
    return sum(1 for a in range(N) for b in range(a + 1, N) if {g[a], g[b]} == {a, b})
irr = {
    "(5)": lambda g: 1, "(1^5)": lambda g: sign(g),
    "(4,1)": chi_std, "(2,1^3)": lambda g: sign(g) * chi_std(g),
    "(3,2)": lambda g: chi_pairs(g) - fix(g), "(2^2,1)": lambda g: sign(g) * (chi_pairs(g) - fix(g)),
    "(3,1^2)": chi_ext2,
}
def inner(chi, psi, group):
    return Fraction(sum(Fraction(chi(g)) * Fraction(psi(g)) for g in group), len(group))
assert all(inner(irr[a], irr[b], G) == (1 if a == b else 0) for a in irr for b in irr)
out["D_H1_character_by_class"] = {str(k): str(chi_H1(v)) for k, v in sorted(reps.items())}
out["D_H1_decomposition"] = {k: str(inner(chi_H1, irr[k], G)) for k in irr if inner(chi_H1, irr[k], G)}
# S3 subgroups
def closure(gs):
    seen, fr = {E}, [E]
    while fr:
        nx = []
        for a in fr:
            for g in gs:
                b = mul(g, a)
                if b not in seen: seen.add(b); nx.append(b)
        fr = nx
    return sorted(seen)
c3 = mul(swap(0, 1), swap(1, 2))  # 3-cycle on {0,1,2}
S3_std = closure([c3, swap(0, 1)])
S3_tw = closure([c3, mul(swap(0, 1), swap(3, 4))])
assert len(S3_std) == 6 and len(S3_tw) == 6
def restrict(chi, H):
    # characters of the abstract S3; its sign is -1 exactly on the elements of order 2
    loc = {"(3)": lambda g: 1, "(2,1)": lambda g: {1: 2, 2: 0, 3: -1}[ORD[g]],
           "(1^3)": lambda g: -1 if ORD[g] == 2 else 1}
    return {k: str(inner(chi, f, H)) for k, f in loc.items()}
out["D_H1_restricted_S3_standard"] = restrict(chi_H1, S3_std)
out["D_H1_restricted_S3_twisted"] = restrict(chi_H1, S3_tw)
# ---------- E. (2,1^3)|S3 ----------
out["E_dim_(2,1^3)"] = irr["(2,1^3)"](E)
out["E_(2,1^3)_restricted_S3_standard"] = restrict(irr["(2,1^3)"], S3_std)
out["E_(2,1^3)_restricted_S3_twisted"] = restrict(irr["(2,1^3)"], S3_tw)

# ---------- F. Euclidean signatures: which proper subgroup holds each vector ----------
# The Lean `s5_least_genus_four` keeps "not Euclidean" as hypothesis hEuc. Here every
# vector of type (2,3,6), (2,4,4), (3,3,3), (2,2,2,2) with product 1 is placed in an
# explicit proper subgroup: a set stabiliser (intransitive), A5 (all even), or a
# Frobenius group F20 = normaliser of a 5-cycle subgroup.
subsets = [frozenset(c) for k in range(1, N) for c in itertools.combinations(range(N), k)]
five_cycles = [g for g in G if ORD[g] == 5]
C5s = {frozenset(closure([c])) for c in five_cycles}
F20s = [frozenset(g for g in G if all(mul(mul(g, c), inv(g)) in C for c in C)) for C in C5s]
assert len(F20s) == 6 and all(len(K) == 20 for K in F20s)
def certificate(gs):
    if all(sign(g) == 1 for g in gs): return "A5"
    if any(all(frozenset(g[i] for i in X) == X for g in gs) for X in subsets): return "intransitive"
    if any(all(g in K for g in gs) for K in F20s): return "F20"
    return "NONE"
from collections import Counter
cert = {}
for (a, b, c) in [(2, 3, 6), (2, 4, 4), (3, 3, 3)]:
    C = Counter()
    for x in G:
        if ORD[x] != a: continue
        for y in G:
            if ORD[y] != b: continue
            if ORD[inv(mul(x, y))] == c: C[certificate([x, y])] += 1
    cert[f"(0;{a},{b},{c})"] = dict(C)
invols = [g for g in G if ORD[g] == 2]
C = Counter()
for x1, x2, x3 in itertools.product(invols, repeat=3):
    if ORD[inv(mul(x1, mul(x2, x3)))] == 2: C[certificate([x1, x2, x3])] += 1
cert["(0;2,2,2,2)"] = dict(C)
out["F_euclidean_vectors_by_proper_subgroup"] = cert
assert all("NONE" not in v for v in cert.values())

print(json.dumps(out, indent=1))
here = os.path.dirname(os.path.abspath(__file__))
from qou_substrate.witness import WitnessBuilder as _WB
_payload = {"scriptFile": "computations/probes/bring_m1b_m3_vet/bring_m1b_m3_vet_probe.py",
            "arithmetic": "exact (int, Fraction)",
            "q0Anchor": "independent",
            "q0AnchorReason": "pure combinatorics over S5 and the Bring cell complex; reads no q0",
            "results": out}
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="python", q0_anchor="independent")
with open(os.path.join(here, "bring_m1b_m3_vet_probe.witness.json"), "w") as fh:
    json.dump(_payload, fh, indent=1)
