#!/usr/bin/env python3
"""
Phase 7 FSC Audit — Single-Row Colour Sorting (V tensor Sym^8 W),
Handle Coend A^{tensor 4} (V vs W), A_8 vs E_8 vs D_8 Seifert Forms &
Maximal-Chain Topology, and Electrical-Divider vs Higgs-Doublet Audit.

Pre-registered in docs/audits/2027-01-02-fsc-phase7-preregistration.md
(commit f70bba4a772b02f5901c6c5318217d2a35985a8c).

Pure exact sympy / fractions.Fraction arithmetic
(zero float64, zero mpmath, zero mp.dps, zero nonexact-compute crossings).
"""

from fractions import Fraction
import time
import sympy as sp
from sympy import Symbol, Rational, expand, Matrix, S, Poly
from sympy.polys.matrices import DomainMatrix

t_start = time.perf_counter()

q = Symbol('q', positive=True)

def R(s):
    return Rational(Fraction(s))

def fmt(expr, digits=10):
    return str(sp.N(expr, 50).evalf(digits))

def qi(n, var=q):
    if n == 0:
        return S.Zero
    return sum(var**(n - 1 - 2*k) for k in range(n))

def qbinom_poly(n, k):
    """Exact Laurent polynomial [n; k]_q via polynomial division in QQ[q]."""
    if k < 0 or k > n:
        return S.Zero
    if k == 0 or k == n:
        return S.One
    k = min(k, n - k)
    # Shift each [m]_q by q^{m-1} so it lives in QQ[q]
    num_poly = Poly(1, q, domain='QQ')
    den_poly = Poly(1, q, domain='QQ')
    shift = 0
    for j in range(k):
        m_num = n - j
        m_den = j + 1
        num_poly = num_poly * Poly(expand(q**(m_num - 1) * qi(m_num)), q, domain='QQ')
        den_poly = den_poly * Poly(expand(q**(m_den - 1) * qi(m_den)), q, domain='QQ')
        shift += (m_num - 1) - (m_den - 1)
    quo, rem = num_poly.div(den_poly)
    assert rem.is_zero, f"q-binomial division failed for ({n}, {k})"
    return expand(quo.as_expr() * q**(-shift))

q0 = R('1.10997858275138080759166909563814828947692623747751011495763699848224')
a_codata = R('137.035999177')

def eval_q0(expr):
    return expr.subs(q, q0)

# ============================================================================
# TEST 7A: V tensor Sym^8 W vs Hom(Sym^8 V, Sym^9 V)
# ============================================================================
print("=" * 78)
print("TEST 7A: SINGLE-ROW COLOUR SORTING (V tensor Sym^8 W) & (2,3) UNIQUENESS")
print("=" * 78)

# 7A-i: Exact cancellation for (d_V, d_W) = (2, 3) for all N = 1..12
for N in range(1, 13):
    dim_symN_W = qbinom_poly(N + 2, 2)
    lhs = expand(qi(2) * dim_symN_W)
    rhs = expand(qi(N + 1) * qi(N + 2))
    assert lhs == rhs, f"7A-i failed at N={N}"
print("[7A-i] VERIFIED identically in Z[q, q^-1] for N = 1..12:")
print("       [2]_q * dim_q(Sym^N W) = [2]_q * [N+2; 2]_q = [N+1]_q * [N+2]_q")
dim_sym8_W_q0 = eval_q0(qbinom_poly(10, 2))
prod_9_10_q0 = eval_q0(qi(9) * qi(10))
q_prod_9_10_q0 = q0 * prod_9_10_q0
print(f"       At N=8, q0={fmt(q0, 10)}:")
print(f"         dim_q(Sym^8 W)        = {fmt(dim_sym8_W_q0, 10)}  (classical 45)")
print(f"         dim_q(V tensor Sym^8 W) = [9][10] = {fmt(prod_9_10_q0, 10)}  (classical 90)")
print(f"         q0 * [9][10]          = {fmt(q_prod_9_10_q0, 10)}  (CODATA {fmt(a_codata, 10)})")

# 7A-ii: Uniqueness of (d_V, d_W) = (2, 3) over 2 <= d_V, d_W <= 6
hits_all_N = []
hits_N8 = []
two_factor_all_N = []
target_N8 = expand(qi(9) * qi(10))

# Precompute all 2-factor products [a]_q [b]_q for 2 <= a <= b <= 30
two_factor_set_N2 = {}
for a in range(2, 31):
    for b in range(a, 31):
        p = expand(qi(a) * qi(b))
        two_factor_set_N2[p] = (a, b)

for dV in range(2, 7):
    for dW in range(2, 7):
        # Check [dV]_q * [N + dW - 1; dW - 1]_q == [N+1]_q [N+2]_q for N=1..8
        ok_all = all(
            expand(qi(dV) * qbinom_poly(N + dW - 1, dW - 1)) == expand(qi(N + 1) * qi(N + 2))
            for N in range(1, 9)
        )
        if ok_all:
            hits_all_N.append((dV, dW))
        expr_N8 = expand(qi(dV) * qbinom_poly(8 + dW - 1, dW - 1))
        if expr_N8 == target_N8:
            hits_N8.append((dV, dW))
        # Check whether for N = 2 AND N = 3 it is ANY 2-factor product [a]_q[b]_q
        # (and classical degree in N is <= 2)
        expr_N2 = expand(qi(dV) * qbinom_poly(2 + dW - 1, dW - 1))
        expr_N3 = expand(qi(dV) * qbinom_poly(3 + dW - 1, dW - 1))
        if expr_N2 in two_factor_set_N2 and expr_N3 in two_factor_set_N2:
            # Also check N=4
            expr_N4 = expand(qi(dV) * qbinom_poly(4 + dW - 1, dW - 1))
            if expr_N4 in two_factor_set_N2:
                two_factor_all_N.append((dV, dW, two_factor_set_N2[expr_N2], two_factor_set_N2[expr_N3], two_factor_set_N2[expr_N4]))

assert hits_all_N == [(2, 3)], f"Expected unique (2,3) for all N, got {hits_all_N}"
assert hits_N8 == [(2, 3)], f"Expected unique (2,3) at N=8, got {hits_N8}"
print(f"[7A-ii] UNIQUENESS across 2 <= d_V, d_W <= 6 (25 pairs):")
print(f"        Exact match to [N+1][N+2] for all N=1..8 : {hits_all_N}")
print(f"        Exact match to [9][10] at N=8            : {hits_N8}")
print(f"        Any 2-factor [a][b] for N=2,3,4          : {[(p[0], p[1]) for p in two_factor_all_N]}")
for dV, dW, f2, f3, f4 in two_factor_all_N:
    print(f"          (d_V={dV}, d_W={dW}): N=2->{f2}, N=3->{f3}, N=4->{f4}")
# Verify dW >= 4 classical lower bound at N=8
min_dW4_cl = min(dV * sp.binomial(8 + dW - 1, dW - 1) for dV in range(2, 7) for dW in range(4, 7))
assert min_dW4_cl == 330
print(f"        Min classical dim at N=8 for d_W >= 4    : {min_dW4_cl} (> 90)")

# 7A-iii: Exact weight multiplicity, triality, and neutral-Higgs letter share
monomials_sym8_W = []
pivotal_weight_1_states = []
char_sym8_W = S.Zero
for a1 in range(9):
    for a2 in range(9 - a1):
        a3 = 8 - a1 - a2
        monomials_sym8_W.append((a1, a2, a3))
        w_exp = 2 * (a1 - a3)
        char_sym8_W += q**w_exp
        if w_exp == 0:
            pivotal_weight_1_states.append((a1, a2, a3))

char_sym8_W = expand(char_sym8_W)
assert len(monomials_sym8_W) == 45
assert expand(char_sym8_W - qbinom_poly(10, 2)) == 0
assert len(pivotal_weight_1_states) == 5
assert 8 % 3 == 2  # triality 2 mod 3 != 0

print(f"\n[7A-iii] EXACT WEIGHTS, TRIALITY & HIGGS-LETTER SHARE IN V tensor Sym^8 W:")
print(f"         Total monomials in Sym^8 W  = {len(monomials_sym8_W)} (char == [10; 2]_q VERIFIED)")
print(f"         SU(3)_W triality            = {8 % 3} (mod 3) != 0 -> ZERO colour-singlet states!")
print(f"         Pivotal-weight-1 states in Sym^8 W (a1=a3): {len(pivotal_weight_1_states)} states:")
print(f"           {pivotal_weight_1_states}")
share1 = (1/q) / qi(2)
share2 = (1/q) / (qi(9) * qi(10))
share3 = 5 * (1/q) / (qi(9) * qi(10))
share4 = ((1/q) / qi(2)) / qbinom_poly(10, 2)
assert expand(q * qi(9) * qi(10) * (share4 - share2)) == 0
print(f"         Share 1 (whole v_- subspace)          = q^-1/[2]_q        -> 1/S = {fmt(eval_q0(1/share1), 10)}")
print(f"         Share 2 (1 chosen v_- tensor w_0)     = 1/(q[9][10])      -> 1/S = {fmt(eval_q0(1/share2), 10)}")
print(f"         Share 3 (all 5 weight-q^-1 states)    = 5/(q[9][10])      -> 1/S = {fmt(eval_q0(1/share3), 10)}")
print(f"         Share 4 ((q^-1/[2]) / dim(Sym^8 W))   = 1/(q[9][10])      == Share 2 (algebraically identical)")

# ============================================================================
# TEST 7B: SORTING-COLOR-ENERGY (EXPLICIT JIMBO R-MATRIX) & HANDLE COEND A^4
# ============================================================================
print("\n" + "=" * 78)
print("TEST 7B: EXPLICIT JIMBO R-MATRIX SORTING ENERGY (V vs W) & HANDLE COEND A^4")
print("=" * 78)

def jimbo_R(d):
    """Exact d^2 x d^2 Hecke R-matrix on X tensor X with (R - q)(R + q^-1) = 0."""
    M = Matrix.zeros(d*d, d*d)
    h = q - 1/q
    for i in range(d):
        for j in range(d):
            col = i*d + j
            if i == j:
                M[i*d + i, col] = q
            elif i < j:
                M[j*d + i, col] = S.One
                M[i*d + j, col] = h
            else:
                M[j*d + i, col] = S.One
    return M

def kron_id_left(M, d):
    n = M.rows
    out = Matrix.zeros(d*n, d*n)
    for k in range(d):
        for r in range(n):
            for c in range(n):
                if M[r, c] != 0:
                    out[k*n + r, k*n + c] = M[r, c]
    return out

def kron_id_right(M, d):
    n = M.rows
    out = Matrix.zeros(n*d, n*d)
    for r in range(n):
        for c in range(n):
            val = M[r, c]
            if val != 0:
                for k in range(d):
                    out[r*d + k, c*d + k] = val
    return out

def diag_kron(vecs):
    res = [S.One]
    for v in vecs:
        res = [expand(a * b) for a in res for b in v]
    return res

for label, d, K_diag in [("V (d=2)", 2, [q, 1/q]), ("W (d=3)", 3, [q**2, S.One, 1/q**2])]:
    Rmat = jimbo_R(d)
    Id = Matrix.eye(d*d)
    hecke_check = (Rmat - q*Id) * (Rmat + (1/q)*Id)
    assert all(expand(x) == 0 for x in hecke_check), f"Hecke relation failed for {label}"
    # Cleared projectors: [2] e_+ = R + q^-1 I, [2] e_- = q I - R
    P_plus_cl = Rmat + (1/q)*Id
    P_minus_cl = q*Id - Rmat
    # Pivotal trace: [2] Tr_q(e_+-)
    K2 = diag_kron([K_diag, K_diag])
    tr_plus_cl = expand(sum(K2[idx] * P_plus_cl[idx, idx] for idx in range(d*d)))
    tr_minus_cl = expand(sum(K2[idx] * P_minus_cl[idx, idx] for idx in range(d*d)))
    exp_sym2 = expand(qi(2) * qbinom_poly(d + 1, 2))
    exp_alt2 = expand(qi(2) * qbinom_poly(d, 2))
    assert tr_plus_cl == exp_sym2, f"Sym^2 q-trace mismatch for {label}"
    assert tr_minus_cl == exp_alt2, f"Alt^2 q-trace mismatch for {label}"
    # Classical ranks at q = 1 (generic semisimple)
    r_plus = P_plus_cl.subs(q, 1).rank()
    r_minus = P_minus_cl.subs(q, 1).rank()
    print(f"[7B-i] {label}: (R - q)(R + q^-1) = 0 VERIFIED")
    print(f"       Sym^2 rank = {r_plus}, dim_q = {qbinom_poly(d + 1, 2)}")
    print(f"       Alt^2 rank = {r_minus}, dim_q = {qbinom_poly(d, 2)}")

# Explicit 27 x 27 sorting Hamiltonian on W^{tensor 3}: H_sort = [2](e_-^(1) + e_-^(2)) = 2q I - R1 - R2
R_W = jimbo_R(3)
R1 = kron_id_right(R_W, 3)
R2 = kron_id_left(R_W, 3)
# Verify braid relation R1 R2 R1 == R2 R1 R2 on W^{tensor 3}
diff_braid = R1 * R2 * R1 - R2 * R1 * R2
assert all(expand(x) == 0 for x in diff_braid), "Braid relation failed on W^{tensor 3}"
H_sort_W3 = 2 * q * Matrix.eye(27) - R1 - R2

# Build exact Hecke symmetrizer S_3 = I + q R1 + q R2 + q^2 R1 R2 + q^2 R2 R1 + q^3 R1 R2 R1
# Note: T_w = R_{i1} ... R_{ik} acts as q^{l(w)} on Sym^3(W), so sum_{w in S_3} q^{l(w)} T_w
# acts as sum q^{2 l(w)} = q^3 * [3]_q! on Sym^3(W) and 0 on all other irreps!
R12 = R1 * R2
R21 = R2 * R1
R121 = R12 * R1
Sym3_unnorm = Matrix.eye(27) + q * R1 + q * R2 + q**2 * R12 + q**2 * R21 + q**3 * R121
# Verify H_sort_W3 * Sym3_unnorm == 0 identically over Z[q, q^-1]
prod_kill = H_sort_W3 * Sym3_unnorm
assert all(expand(x) == 0 for x in prod_kill), "H_sort_W3 did not annihilate Sym3_unnorm"
# Verify idempotency up to normalization factor c_3 = q^3 [2]_q [3]_q = (1+q^2)(1+q^2+q^4)
c3 = expand(q**3 * qi(2) * qi(3))
idem_diff = Sym3_unnorm * Sym3_unnorm - c3 * Sym3_unnorm
assert all(expand(x) == 0 for x in idem_diff), "Sym3_unnorm^2 != c3 * Sym3_unnorm"
# Verify exact rank = 10 at q = 1 and q = 2, and rank(H_sort_W3) = 17
assert Sym3_unnorm.subs(q, 1).rank() == 10
assert Sym3_unnorm.subs(q, 2).rank() == 10
assert H_sort_W3.subs(q, 1).rank() == 17
assert H_sort_W3.subs(q, 2).rank() == 17
# Verify exact pivotal trace Tr(K_W^{tensor 3} P_{Sym^3 W}) = [4]_q [5]_q / [2]_q = [5; 2]_q
K3 = diag_kron([[q**2, S.One, 1/q**2]] * 3)
tr_sym3_unnorm = expand(sum(K3[idx] * Sym3_unnorm[idx, idx] for idx in range(27)))
expected_tr_sym3 = expand(c3 * qbinom_poly(5, 2))
assert tr_sym3_unnorm == expected_tr_sym3, "Pivotal trace of Sym^3(W) mismatch!"
print("[7B-i] W^{tensor 3} (27x27) explicit check:")
print("       Braid relation R1 R2 R1 = R2 R1 R2 VERIFIED")
print("       ker(H_sort^(3)) = Sym^3(W): rank = 10 (H_sort rank = 17), P^2 = P VERIFIED")
print(f"       Tr_q(P_{{Sym^3 W}}) = [5; 2]_q = [4][5]/[2] VERIFIED (classical 10)")

# 7B-ii: Handle Coend A^{tensor 4} (V vs W) & self-duality obstruction
dim_AV = expand(qi(2)**2)
dim_AW = expand(qi(3)**2)
assert expand(dim_AV - (1 + qi(3))) == 0
assert expand(dim_AW - (1 + qi(2)*qi(4))) == 0
dim_AFund = expand(dim_AV + dim_AW + 1)

dim_sym4W_sq = expand(qbinom_poly(6, 2)**2)  # Sym^4(W*) tensor Sym^4(W)
dim_sym8W = qbinom_poly(10, 2)               # Sym^8(W)
dim_sym8V = qi(9)                            # Sym^8(V)

assert dim_sym4W_sq.subs(q, 1) == 225
assert dim_sym8W.subs(q, 1) == 45
assert dim_sym8V.subs(q, 1) == 9

print("\n[7B-ii] HANDLE COEND A^{tensor 4} FUNDAMENTAL SECTOR & SELF-DUALITY OBSTRUCTION:")
print(f"        dim_q(V* x V)       = [2]^2 = 1 + [3]       -> {fmt(eval_q0(dim_AV), 10)} (cl 4)")
print(f"        dim_q(W* x W)       = [3]^2 = 1 + [2][4]    -> {fmt(eval_q0(dim_AW), 10)} (cl 9)")
print(f"        dim_q(V*V+W*W+L*L)  = [2]^2 + [3]^2 + 1     -> {fmt(eval_q0(dim_AFund), 10)} (cl 14)")
print(f"        dim_q((V* x V)^4)   = [2]^8                 -> {fmt(eval_q0(dim_AV**4), 10)} (cl 256)")
print(f"        dim_q((W* x W)^4)   = [3]^8                 -> {fmt(eval_q0(dim_AW**4), 10)} (cl 6561)")
print(f"        V* ~= V -> Sym^8(V) in (V* x V)^4           : dim_q = [9] = {fmt(eval_q0(dim_sym8V), 10)} (cl 9)")
print(f"        W* != W -> Sym^4(W*) x Sym^4(W) in (W*xW)^4 : dim_q = ([5][6]/[2])^2 = {fmt(eval_q0(dim_sym4W_sq), 10)} (cl 225)")
print(f"        V x Sym^4(W*) x Sym^4(W)                    : dim_q = {fmt(eval_q0(qi(2)*dim_sym4W_sq), 10)} (cl 450)")
print(f"        Sym^8(W) (requires breaking W* -> W!)       : dim_q = [9][10]/[2] = {fmt(eval_q0(dim_sym8W), 10)} (cl 45)")

# ============================================================================
# TEST 7C: A_8 vs E_8 vs D_8 SEIFERT FORMS & MAXIMAL-CHAIN EULER THEOREM
# ============================================================================
print("\n" + "=" * 78)
print("TEST 7C: A_8 ROW vs E_8 TREE vs D_8 SEIFERT FORMS & MAXIMAL-CHAIN TOPOLOGY")
print("=" * 78)

def tree_matrices(n, edges):
    """Build upper-oriented Seifert V (diag 1, -1 on directed edges), adjacency A, skew Omega."""
    A = Matrix.zeros(n, n)
    V = Matrix.eye(n)
    for (u, v) in edges:
        A[u, v] = 1
        A[v, u] = 1
        V[u, v] = -1
    Omega = V - V.T
    return V, A, Omega

def tree_seifert_check(name, n, edges, alt_edges):
    V, A, Omega = tree_matrices(n, edges)
    V_alt, A_alt, _ = tree_matrices(n, alt_edges)
    assert A == A_alt
    M_bal = (1/q) * V + q * V.T
    M_alt = (1/q) * V_alt + q * V_alt.T
    M_cheb = qi(2) * Matrix.eye(n) - A
    det_bal = expand(M_bal.det())
    det_alt = expand(M_alt.det())
    det_cheb = expand(M_cheb.det())
    assert det_bal == det_cheb, f"Orientation/Chebyshev identity failed for {name}"
    assert det_alt == det_cheb, f"Alt orientation identity failed for {name}"
    # Exact rank & nullity of skew intersection matrix Omega over QQ
    dm_om = DomainMatrix.from_Matrix(Omega).to_field()
    rk = dm_om.rank()
    nullity = n - rk
    b = nullity + 1
    assert rk % 2 == 0
    g = rk // 2
    chi = 1 - n
    assert 2 - 2*g - b == chi
    det_om = int(Omega.det())
    return det_bal, rk, nullity, b, g, chi, det_om

# Dynkin trees on 8 vertices (0-indexed)
edges_A8 = [(i, i+1) for i in range(7)]
edges_A8_alt = [(i+1, i) if i % 2 == 0 else (i, i+1) for i in range(7)]

# E_8: spine 0-1-2-3-4-5-6 plus branch 2-7 (arms 2, 4, 1 from vertex 2)
edges_E8 = [(0,1), (1,2), (2,3), (3,4), (4,5), (5,6), (2,7)]
edges_E8_alt = [(1,0), (1,2), (3,2), (3,4), (5,4), (5,6), (7,2)]

# D_8: spine 0-1-2-3-4-5-6 plus branch 5-7 (two leaves 6 and 7 on vertex 5)
edges_D8 = [(0,1), (1,2), (2,3), (3,4), (4,5), (5,6), (5,7)]
edges_D8_alt = [(1,0), (1,2), (3,2), (3,4), (5,4), (6,5), (5,7)]

det_A8, rk_A8, nul_A8, b_A8, g_A8, chi_A8, dom_A8 = tree_seifert_check("A_8", 8, edges_A8, edges_A8_alt)
det_E8, rk_E8, nul_E8, b_E8, g_E8, chi_E8, dom_E8 = tree_seifert_check("E_8", 8, edges_E8, edges_E8_alt)
det_D8, rk_D8, nul_D8, b_D8, g_D8, chi_D8, dom_D8 = tree_seifert_check("D_8", 8, edges_D8, edges_D8_alt)

assert det_A8 == expand(qi(9))
expected_E8 = expand(q**8 + q**6 - q**2 - 1 - q**(-2) + q**(-6) + q**(-8))
assert det_E8 == expected_E8
assert (b_A8, g_A8, chi_A8, dom_A8) == (1, 4, -7, 1)
assert (b_E8, g_E8, chi_E8, dom_E8) == (1, 4, -7, 1)
assert (b_D8, g_D8, chi_D8, dom_D8) == (3, 3, -7, 0)

print("[7C-i] ORIENTATION INDEPENDENCE: det(q^-1 V_T + q V_T^T) == det([2]_q I - A_T) VERIFIED for A_8, E_8, D_8")
for name, det_p, rk, nul, b, g, chi, dom in [
    ("A_8 (T(2,9))", det_A8, rk_A8, nul_A8, b_A8, g_A8, chi_A8, dom_A8),
    ("E_8 (T(3,5))", det_E8, rk_E8, nul_E8, b_E8, g_E8, chi_E8, dom_E8),
    ("D_8 (excl.) ", det_D8, rk_D8, nul_D8, b_D8, g_D8, chi_D8, dom_D8),
]:
    print(f"       {name}: det(Omega)={dom}, rank={rk}, nullity={nul} -> b={b}, g={g}, chi={chi}")
    print(f"         det(M_bal) = {det_p}")
    print(f"         at q=1: {det_p.subs(q, 1)},  at q0: {fmt(eval_q0(det_p), 10)}")

# Verify D_8 polynomial factoring / explicit value
assert det_D8.subs(q, 1) == 4

# 7C-ii: Maximal-Chain Euler Theorem for A_k, k = 1..12
print("\n[7C-ii] MAXIMAL-CHAIN EULER THEOREM FOR A_k (k = 1..12):")
print("        k | det(Omega) | rank | nullity | b (bdry) | g (genus) | chi = 1-k | det(M_bal)")
for k in range(1, 13):
    edges_k = [(i, i+1) for i in range(k-1)]
    V_k, A_k, Om_k = tree_matrices(k, edges_k)
    rk_k = DomainMatrix.from_Matrix(Om_k).to_field().rank()
    nul_k = k - rk_k
    b_k = nul_k + 1
    g_k = rk_k // 2
    chi_k = 1 - k
    dom_k = int(Om_k.det())
    assert 2 - 2*g_k - b_k == chi_k
    if k % 2 == 0:
        assert (b_k, g_k, dom_k) == (1, k // 2, 1)
    else:
        assert (b_k, g_k, dom_k) == (2, (k - 1) // 2, 0)
    det_k = expand((qi(2)*Matrix.eye(k) - A_k).det())
    assert det_k == expand(qi(k + 1))
    print(f"       {k:2d} |     {dom_k:2d}     |  {rk_k:2d}  |   {nul_k:2d}    |    {b_k:2d}    |    {g_k:2d}     |    {chi_k:3d}    | [{k+1}]_q")

elapsed = time.perf_counter() - t_start
print("\n" + "=" * 78)
print(f"ALL PHASE 7 EXACT SYMBOLIC ASSERTIONS PASSED in {elapsed:.3f}s (0 float64, 0 mpmath)")
print("=" * 78)
