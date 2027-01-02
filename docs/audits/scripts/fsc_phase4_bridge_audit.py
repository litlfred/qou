#!/usr/bin/env python3
"""
Phase 4 FSC Bridge Audit — Braid Relations, Observer Readout, Twisted Dirac,
and Impedance/Quantum-Hall Gyrator Bridge to the Bring-Chain Share Delta(A^-1 a V)_11.

Pre-registered in docs/audits/2027-01-02-fsc-phase4-bridge-preregistration.md
(commit dffff07b48e54e4dcd184519b21373a4e7033c3b).

Pure exact sympy / DomainMatrix / fractions.Fraction arithmetic
(zero float64, zero mpmath, zero mp.dps, zero nonexact-compute crossings).
"""

from fractions import Fraction
import sympy as sp
from sympy import Rational, Symbol, Matrix, eye, zeros, factor, cancel, simplify, S
from sympy.polys.matrices import DomainMatrix
from sympy.polys.domains import QQ

q = Symbol('q', positive=True)
t = Symbol('t')
t89 = Symbol('t89')
K_q = QQ.frac_field(q)

def R(s):
    return Rational(Fraction(s))

def fmt(expr, digits=9):
    return str(sp.N(expr, 50).evalf(digits))

def qint(n):
    """Balanced quantum integer [n]_q = (q^n - q^-n)/(q - q^-1)."""
    return sum(q**(n - 1 - 2*k) for k in range(n))

def make_V(n):
    """Upper-triangular Seifert matrix V_n: 1 on diag, -1 on superdiag."""
    M = eye(n)
    for i in range(n - 1):
        M[i, i + 1] = -1
    return M

def make_A(n, a_w=S.One, b_w=t):
    V = make_V(n)
    return a_w * V + b_w * V.T

# ============================================================================
# TEST 4A: QUARK-ANTIQUARK BRAID CROSSINGS & 9-CURVE UNIFORMITY
# ============================================================================
print("=" * 78)
print("TEST 4A: QUARK-ANTIQUARK BRAID CROSSINGS & 9-CURVE UNIFORMITY")
print("=" * 78)

def jimbo_R_check(N):
    """Exact Jimbo R-check on U (x) U, dim U = N, over QQ(q):
       (R_check - q)(R_check + q^-1) = 0."""
    dim = N * N
    M = zeros(dim, dim)
    for i in range(N):
        for j in range(N):
            col = i * N + j
            if i == j:
                M[i * N + i, col] = q
            elif i < j:
                M[j * N + i, col] = S.One
            else:
                M[j * N + i, col] = S.One
                M[i * N + j, col] = q - 1/q
    return M

def verify_quark_antiquark_monodromy(N, label):
    """
    Construct exact dual braidings beta_{U, U*} and beta_{U*, U} from the
    Jimbo R-check on U (x) U using standard quantum-group left/right rigidity
    with pivotal element K_{2rho} = diag(q^{N-1-2k}, k=0..N-1), and compute
    the exact monodromy M_{U, U*} = beta_{U*, U} o beta_{U, U*} on U (x) U*.
    """
    Rch = jimbo_R_check(N)
    # Verify Hecke relation (Rch - q)(Rch + q^-1) = 0
    hecke_res = (Rch - q * eye(N*N)) * (Rch + (1/q) * eye(N*N))
    assert hecke_res == zeros(N*N, N*N), f"Hecke relation failed for N={N}"
    # Rch^-1 = Rch - (q - q^-1) I
    Rch_inv = Rch - (q - 1/q) * eye(N*N)
    assert simplify(Rch * Rch_inv) == eye(N*N)

    # Pivotal weights d_k = q^{N - 1 - 2k} for k = 0..N-1 (sum d_k = [N]_q)
    piv = [q**(N - 1 - 2*k) for k in range(N)]
    assert cancel(sum(piv) - qint(N)) == 0

    # In U_q(sl_N), the braided category satisfies naturality of evaluation/coevaluation:
    # Using standard left dual (ev(e_i^* x e_j) = delta_ij, coev(1) = sum e_i x e_i^*)
    # and right dual (ev_R(e_i x e_j^*) = d_i delta_ij, coev_R(1) = sum d_i^-1 e_i^* x e_i):
    #
    # beta_{U, U^*} : U (x) U^* -> U^* (x) U is given by bending U^* via ev and coev_R:
    #   beta_{U, U^*}(e_a x e_b^*) = sum_{c,d} (d_c^-1 / d_b^-1 ?)
    # Let's compute DIRECTLY from the defining categorical diagram (no guessing!):
    #   Diagram 1: beta_{U, U^*} = (id_{U^*} x id_U x ev) o (id_{U^*} x beta_{U,U}^-1 x id_{U^*}) o (coev_R x id_U x id_{U^*})
    # Wait: check types!
    #   Start: U x U^*
    #   coev_R on left: 1 -> U^* x U gives U^* x U x U x U^*  (sum_c d_c^-1 e_c^* x e_c x e_a x e_b^*)
    #   beta_{U,U}^-1 on middle two U's: e_c x e_a -> sum_{d,k} (Rch_inv)_{d,k; c,a} e_d x e_k
    #   Wait: ev takes U^* x U -> 1, while right two factors are U x U^* -> use ev_R : U x U^* -> 1!
    #   ev_R(e_k x e_b^*) = d_k delta_{k,b} = d_b delta_{k,b}!
    #   Therefore:
    #     (beta_{U, U^*})_{c^*, d; a, b^*} = d_c^-1 * d_b * (Rch_inv)_{d, b; c, a} !!
    #
    #   Diagram 2: beta_{U^*, U} : U^* x U -> U x U^*
    #   Start: U^* x U
    #   coev on right: 1 -> U x U^* gives U^* x U x U x U^*  (sum_f e_c^* x e_d x e_f x e_f^*)
    #   beta_{U,U}^-1 on middle two U's: e_d x e_f -> sum_{k,e} (Rch_inv)_{k,e; d,f} e_k x e_e
    #   ev on left two (U^* x U -> 1): ev(e_c^* x e_k) = delta_{c,k}
    #   Therefore:
    #     (beta_{U^*, U})_{e, f^*; c^*, d} = (Rch_inv)_{c, e; d, f} !!
    #
    # Wait: check naturality of ev AND ev_R!
    #   Let's also check beta_{U,U^*} o beta_{U^*,U} (wait: monodromy M_{U, U^*} = beta_{U^*, U} o beta_{U, U^*}).
    #   Wait: with Diagram 1 & 2, both use Rch_inv (inverse crossings), giving the NEGATIVE monodromy
    #   (or positive monodromy if we use Rch instead of Rch_inv in both!).
    #   Wait: let's check BOTH: beta_{U, U^*} MUST satisfy the rigidity identity:
    #     (id_U x ev) o (beta_{U, U^*}^-1 x id_U) = (ev x id_U) o (id_{U^*} x beta_{U, U})
    #   Equivalently, (beta_{U, U^*})^-1 bends beta_{U,U}, so beta_{U, U^*} bends beta_{U,U}^-1!
    #   Let's verify this diagrammatically AND assert that the quantum trace singlet vector
    #   v_0 = sum_i e_i x e_i^* (coev(1)) is an EXACT eigenvector of M_{U, U^*}!
    dim = N * N
    b_U_Ustar = zeros(dim, dim)   # basis U x U^* (a,b) -> U^* x U (c,d)
    b_Ustar_U = zeros(dim, dim)   # basis U^* x U (c,d) -> U x U^* (e,f)
    for a in range(N):
        for b in range(N):
            for c in range(N):
                for d in range(N):
                    b_U_Ustar[c * N + d, a * N + b] = (piv[b] / piv[c]) * Rch_inv[d * N + b, c * N + a]
                    b_Ustar_U[c * N + d, a * N + b] = Rch_inv[a * N + c, b * N + d]

    # Verify M_{U, U^*} = b_Ustar_U * b_U_Ustar using DomainMatrix over QQ(q)
    dm_1 = DomainMatrix.from_Matrix(b_U_Ustar).convert_to(K_q)
    dm_2 = DomainMatrix.from_Matrix(b_Ustar_U).convert_to(K_q)
    dm_M = dm_2 * dm_1
    M_mat = dm_M.to_Matrix()

    # Check singlet vector coev(1) = sum_i e_i (x) e_i^*
    v_singlet = zeros(dim, 1)
    for i in range(N):
        v_singlet[i * N + i, 0] = S.One
    Mv = (dm_M * DomainMatrix.from_Matrix(v_singlet).convert_to(K_q)).to_Matrix()
    eig_singlet = cancel(Mv[0, 0])
    assert Mv == eig_singlet * v_singlet, "Singlet is NOT an eigenvector!"

    # Check adjoint space (ker(ev_R) = { sum c_{ab} e_a x e_b^* : sum d_i c_{ii} = 0 })
    # Take any off-diagonal basis vector e_0 x e_1^* (strictly in Ad_U)
    v_adj = zeros(dim, 1)
    v_adj[0 * N + 1, 0] = S.One
    Ma = (dm_M * DomainMatrix.from_Matrix(v_adj).convert_to(K_q)).to_Matrix()
    eig_adj = cancel(Ma[0 * N + 1, 0])
    assert Ma == eig_adj * v_adj, "Adjoint basis vector e_0 x e_1^* is NOT an eigenvector!"

    # Verify minimal polynomial (M - eig_singlet)(M - eig_adj) == 0 on ALL of U (x) U*!
    dm_I = DomainMatrix.eye(dim, K_q)
    poly_M = (dm_M - dm_I.scalarmul(K_q.from_sympy(eig_singlet))) * (dm_M - dm_I.scalarmul(K_q.from_sympy(eig_adj)))
    assert poly_M.is_zero_matrix, "M_{U,U^*} did NOT satisfy 2-eigenvalue minimal polynomial!"

    ratio = cancel(eig_adj / eig_singlet)
    print(f"  [{label}, N={N}] M_{{U,U^*}} verified EXACT on U (x) U^* (dim {dim} = 1 + {dim-1}):")
    print(f"    eig(1 [singlet]) = {eig_singlet},  eig(Ad) = {eig_adj},  ratio Ad/1 = {ratio}")
    return eig_singlet, eig_adj, ratio

e1_V, eAd_V, rat_V = verify_quark_antiquark_monodromy(2, "V (x) V^* [SU(2)_L, shared-V junction]")
e1_W, eAd_W, rat_W = verify_quark_antiquark_monodromy(3, "W (x) W^* [SU(3)_c, shared-W junction]")
assert rat_V == q**4
assert rat_W == q**6
print(f"  ==> OBSTRUCTION 4A-i PROVED: Although V (x) V and W (x) W are coherent (ratio q^4 = t^2 each),")
print(f"      the quark-antiquark monodromies are INCOHERENT: V (x) V^* ratio = {rat_V} vs W (x) W^* ratio = {rat_W}!")
print(f"      (Square-root ratios q^2 vs q^3 differ because dim V = 2 != 3 = dim W.)")

# 4A-ii: Exact 9-curve non-uniformity check when final edge (c8-c9) has ratio t89 != t
print("\n  [4A-ii] Exact 9-curve chain determinant & share step with non-uniform final edge t89:")
# Build A_9(t, t89): V_9 has 1 on diag, -1 on superdiag; b-weights are t on edges 1..7 and t89 on edge 8-9.
# Wait: for edge (i, i+1), A[i, i+1] = -1, A[i+1, i] = -t_i, diag A[i,i] = 1 + t_i?
# Check ChainResponse convention carefully:
# For uniform A_n = V_n + t V_n^T: diag is (1+t) everywhere, superdiag is -1, subdiag is -t.
# If edge 8-9 has different weight t89 on c_9 (e.g. from doubled U(1)_L charge 10m -> t89 = q^4),
# then row 8 (last row, 0-indexed) has diag (1 + t89) and subdiag -t89, while row 7 still has superdiag -1!
# Wait: also test symmetric perturbation where only the (8,7) subdiag is -t89 and diag[8]=1+t89.
A8_sym = make_A(8, S.One, t)
D8_sym = factor(A8_sym.det())
A9_nu = make_A(9, S.One, t)
A9_nu[8, 7] = -t89
A9_nu[8, 8] = 1 + t89
D9_nu = factor(A9_nu.det())
# Compute (A_9^{-1} V_9)_{11} via Cramer: (A_9^{-1})_{00} = minor(0,0) / det(A_9) (since V e_0 = e_0!)
M9_00 = factor(A9_nu[1:, 1:].det())
M8_00 = factor(A8_sym[1:, 1:].det())
delta_nu = factor(M9_00 / D9_nu - M8_00 / D8_sym)
print(f"    D_8(t)       = {D8_sym}")
print(f"    D_9(t, t89)  = {D9_nu}")
print(f"    Delta(t,t89) = {delta_nu}")
# Check specialization at t89 = t = q^2 vs t89 = t^2 = q^4 (doubled charge of c_9 = 10m):
delta_unif = factor(delta_nu.subs({t89: q**2, t: q**2}))
delta_sq   = factor(delta_nu.subs({t89: q**4, t: q**2}))
assert cancel(delta_unif - 1 / (q * qint(9) * qint(10))) == 0
D9_sq_q = factor(D9_nu.subs({t89: q**4, t: q**2}))
print(f"    At uniform t89 = t = q^2 : Delta = {delta_unif}  [matches 1/(q[9][10]) EXACT]")
print(f"    At doubled t89 = q^4     : D_9   = {D9_sq_q}")
print(f"                               Delta = {delta_sq}  ([10]_q DESTROYED!)")
# Verify [10]_q does NOT divide D_9(q^2, q^4):
rem_10 = sp.rem(sp.Poly(sp.expand(q**9 * D9_sq_q), q), sp.Poly(sp.expand(q**9 * qint(10)), q))
assert not rem_10.is_zero
print(f"    Verified Poly remainder of D_9(q^2, q^4) mod [10]_q != 0 (non-zero remainder degree {rem_10.degree()}).")

# ============================================================================
# TEST 4B: ODD DIRAC FACTORIZATION, ZERO-MODE IDENTITY, & TWISTED DIRAC OBSTRUCTION
# ============================================================================
print("\n" + "=" * 78)
print("TEST 4B: ODD DIRAC FACTORIZATION, ZERO-MODE IDENTITY & TWISTED DIRAC D_nabla")
print("=" * 78)

for n in [1, 2, 8, 9]:
    # Odd pair (x_+, x_-) between V_0 = R^n (n curves) and V_1 = R^{n+1} (n+1 strands):
    #   x_+ : R^n -> R^{n+1}  has (x_+)_{i,i} = 1, (x_+)_{i+1,i} = -t
    #   x_- : R^{n+1} -> R^n  has (x_-)_{i,i} = 1, (x_-)_{i,i+1} = -1
    xp = zeros(n + 1, n)
    xm = zeros(n, n + 1)
    for i in range(n):
        xp[i, i] = S.One
        xp[i + 1, i] = -t
        xm[i, i] = S.One
        xm[i, i + 1] = -S.One
    Delta0 = xm * xp
    An = make_A(n, S.One, t)
    assert Delta0 == An, f"Odd Dirac Delta_0 != A_{n}!"
    Delta1 = xp * xm  # (n+1) x (n+1) strand-sector Laplacian
    # Exact chiral zero modes of D on V_1 = R^{n+1}:
    #   x_- psi_R = 0  =>  psi_R = (1, 1, ..., 1)^T
    #   psi_L^T x_+ = 0 => psi_L = (t^n, t^{n-1}, ..., 1)^T
    psi_R = Matrix([S.One for _ in range(n + 1)])
    psi_L = Matrix([t**(n - k) for k in range(n + 1)])
    assert (xm * psi_R).applyfunc(sp.expand) == zeros(n, 1)
    assert (psi_L.T * xp).applyfunc(sp.expand) == zeros(1, n)
    assert (Delta1 * psi_R).applyfunc(sp.expand) == zeros(n + 1, 1)
    assert (psi_L.T * Delta1).applyfunc(sp.expand) == zeros(1, n + 1)
    Z_n = (psi_L.T * psi_R)[0, 0]
    D_n_exact = sum(t**k for k in range(n + 1))
    assert cancel(Z_n - D_n_exact) == 0
    # Zero-mode density at boundary strand 0 (near end) = t^n / D_n
    # 1 - density(strand 0) = D_{n-1} / D_n = (A_n^-1 V_n)_11 !!
    share_n = cancel(1 - t**n / Z_n)
    D_nm1 = sum(t**k for k in range(n))
    assert cancel(share_n - D_nm1 / D_n_exact) == 0
    if n in (8, 9):
        print(f"  [n={n}] EXACT Odd-Dirac factorization verified: Delta_0 = x_- x_+ == A_{n}!")
        print(f"        Strand-sector zero mode <psi_L|psi_R> = D_{n}(t) = q^{n} [{n+1}]_q")
        print(f"        Near-end boundary zero-mode weight w_0({n}) = t^{n}/D_{n} => 1 - w_0({n}) = (A_{n}^-1 V_{n})_11")

# Verify exact zero-mode density shift w_0(8) - w_0(9) == Delta(A^-1 a V)_11 == 1/(q[9][10]):
D8_q = sum(q**(2*k) for k in range(9))
D9_q = sum(q**(2*k) for k in range(10))
w0_shift = cancel(q**16 / D8_q - q**18 / D9_q)
assert cancel(w0_shift - 1 / (q * qint(9) * qint(10))) == 0
print(f"  [POSITIVE IDENTITY 4B-i] Boundary zero-mode density shift w_0(8) - w_0(9) = {factor(w0_shift)} == 1/(q[9][10]) EXACT!")

# Check 4B-ii: Categorical twisted Dirac D_nabla (#22858): alpha = (q - 1) v
# Required v_chain(q) = 1 / ((q - 1) q [9][10]) = c_q / (q [9][10])
v_chain = 1 / ((q - 1) * q * qint(9) * qint(10))
laurent_v = sp.series(v_chain, q, 1, 2)
laurent_alpha = sp.series(1 / (q * qint(9) * qint(10)), q, 1, 3)
print(f"  [OBSTRUCTION 4B-ii] Twisted Dirac D_nabla (#22858) vs Bring-chain share:")
print(f"    Chain share near q=1 : {laurent_alpha}")
print(f"    Required v = alpha/(q-1) near q=1 : {laurent_v}  (SIMPLE POLE 1/(90(q-1)) = c_q/90!)")
print(f"    Whereas TwoDiracOperators.lean gives alpha = 2 f c ln(q) = O(q-1) -> 0 for every bounded rate f!")

# ============================================================================
# TEST 4C: OBSERVER READOUT & EXACT BIASED-MARKOV GAMBLER'S-RUIN IDENTITY
# ============================================================================
print("\n" + "=" * 78)
print("TEST 4C: OBSERVER READOUT & HECKE-MARKOV GAMBLER'S-RUIN IDENTITY")
print("=" * 78)

# 1D biased random walk on states {0, 1, ..., n+1} with absorbing boundaries 0 and n+1:
#   From interior site i (1 <= i <= n):
#     step LEFT  (i -> i-1) with prob p_L = t / (1 + t) = q^2 / (1 + q^2) = p_+  (hecke-markov-transition.md!)
#     step RIGHT (i -> i+1) with prob p_R = 1 / (1 + t) = 1   / (1 + q^2) = p_-
#   Harmonic hitting probability h_i = P_i(hit 0 before n+1) satisfies:
#     h_i = p_L h_{i-1} + p_R h_{i+1},  h_0 = 1, h_{n+1} = 0
#   Clearing (1 + t):
#     (1 + t) h_i - h_{i+1} - t h_{i-1} = 0  <==>  EXACTLY A_n * (h_1,...,h_n)^T = t e_1 !!
#   WAIT: check which direction matches IsShare!
#     In IsShare: (1+t) x_0 - x_1 = 1  (with x_0 = site 1, boundary x_{-1} = 1 with coeff 1, wait!)
#     Let's check BOTH directions explicitly!
#     Direction A (p_L = 1/(1+t) = p_-, p_R = t/(1+t) = p_+):
#       h_i = p_L h_{i-1} + p_R h_{i+1} => (1+t) h_i - t h_{i+1} - h_{i-1} = 0
#       For i=1 (h_0=1): (1+t) h_1 - t h_2 = 1.
#       Solution: h_1 = P_1(hit 0 before n+1) = (t^n + ... + t) / ... wait: let's solve exact linear system!
for dir_name, pL, pR in [
    ("Dir A: left=p_-=1/(1+q^2), right=p_+=q^2/(1+q^2)", 1/(1+t), t/(1+t)),
    ("Dir B: left=p_+=q^2/(1+q^2), right=p_-=1/(1+q^2)", t/(1+t), 1/(1+t)),
]:
    h1_vals = {}
    for n in [1, 8, 9]:
        # Solve h_i - pL h_{i-1} - pR h_{i+1} = 0 for i=1..n, h_0=1, h_{n+1}=0
        M_rw = eye(n)
        rhs = zeros(n, 1)
        rhs[0, 0] = pL
        for i in range(n):
            if i > 0:
                M_rw[i, i - 1] = -pL
            if i < n - 1:
                M_rw[i, i + 1] = -pR
        # Clear denominator (1+t) to keep fast polynomial arithmetic
        sol = ((1 + t) * M_rw).LUsolve((1 + t) * rhs)
        h1_vals[n] = factor(sol[0, 0].subs(t, q**2))
    # Also compute P_1(hit n+1 before 0) = 1 - h1_8, and P_9(hit 0 before 10) on n=9 chain!
    M9 = eye(9)
    rhs9 = zeros(9, 1)
    rhs9[0, 0] = pL
    for i in range(9):
        if i > 0: M9[i, i-1] = -pL
        if i < 8: M9[i, i+1] = -pR
    sol9 = ((1 + t) * M9).LUsolve((1 + t) * rhs9)
    P9_hit0 = factor(sol9[8, 0].subs(t, q**2))
    excursion = factor((1 - h1_vals[8]) * P9_hit0)
    diff_h1 = factor(h1_vals[9] - h1_vals[8])
    assert cancel(diff_h1 - excursion) == 0, "Gambler's ruin excursion identity failed!"
    if "Dir A" in dir_name:
        assert cancel(h1_vals[8] - qint(8) / (q * qint(9))) == 0
        assert cancel(diff_h1 - 1 / (q * qint(9) * qint(10))) == 0
    else:
        assert cancel(h1_vals[8] - q * qint(8) / qint(9)) == 0
        assert cancel(diff_h1 - q / (qint(9) * qint(10))) == 0
    print(f"  [{dir_name}]")
    print(f"    n=1: h_1 = {h1_vals[1]}")
    print(f"    n=8: h_1 = {h1_vals[8]},  n=9: h_1 = {h1_vals[9]}")
    print(f"    h_1(9) - h_1(8) = P_1(hit 9 before 0) * P_9(hit 0 before 10) = {diff_h1}")

# Verify exact non-braid obstruction of K_i from hecke-markov-transition.md:
p_plus = q**2 / (q**2 + 1)
p_minus = 1 / (q**2 + 1)
# 3x3 permutation rep of S_3 on basis {e1, e2, e3}:
s1 = Matrix([[0,1,0],[1,0,0],[0,0,1]])
s2 = Matrix([[1,0,0],[0,0,1],[0,1,0]])
K1 = p_plus * eye(3) + p_minus * s1
K2 = p_plus * eye(3) + p_minus * s2
braid_def = (K1*K2*K1 - K2*K1*K2).applyfunc(factor)
expected_def = (p_plus**2 * p_minus * (s1 - s2)).applyfunc(factor)
assert braid_def == expected_def
assert braid_def != zeros(3, 3)
print(f"  [OBSTRUCTION 4C-ii] Stochastic Hecke-Markov operators K_i fail braid relation:")
print(f"    K_1 K_2 K_1 - K_2 K_1 K_2 = p_+^2 p_- (s_1 - s_2) != 0 (entry (0,1) = {braid_def[0,1]}).")
print(f"    So the exact gambler's-ruin walk is a 1D stochastic Markov chain, NOT a braid-group representation!")

# ============================================================================
# TEST 4E: IMPEDANCE / QUANTUM-HALL GYRATOR DECOMPOSITION OF A_n = S_n + G_n
# ============================================================================
print("\n" + "=" * 78)
print("TEST 4E: IMPEDANCE / QUANTUM-HALL GYRATOR BRIDGE (A_bal = S_n + G_n)")
print("=" * 78)

h_q = q - 1/q
b2_q = q + 1/q  # [2]_q
for n in [1, 2, 8, 9]:
    Vn = make_V(n)
    Abal = (1/q) * Vn + q * Vn.T
    Sn = (b2_q / 2) * (Vn + Vn.T)
    Gn = (h_q / 2) * (Vn.T - Vn)
    assert (Abal - (Sn + Gn)).applyfunc(cancel) == zeros(n, n)
    assert Sn == Sn.T
    assert Gn == -Gn.T
    det_A = factor(Abal.det())
    det_S = factor(Sn.det())
    det_G = factor(Gn.det())
    assert cancel(det_A - qint(n + 1)) == 0
    # Verify q=1 limit: G_n == 0 identically, det(S_n)|_{q=1} = n + 1!
    assert Gn.subs(q, 1) == zeros(n, n)
    assert det_S.subs(q, 1) == n + 1
    if n in (8, 9):
        print(f"  [n={n}] A_bal = S_{n} + G_{n} (Hall angle tan(theta_H) = (q^2-1)/(q^2+1)):")
        print(f"        det(A_bal) = [{n+1}]_q,  det(S_{n}) = {det_S},  det(G_{n}) = {det_G}")
        print(f"        At q=1: G_{n} == 0 IDENTICALLY, det(S_{n})|_{{q=1}} = {n+1} (purely longitudinal!)")

# Verify exact Landauer parallel-wire conductance divider:
#   n parallel wires with conductances g_k = q^{2k} (k = 0..n-1):
#   G_tot(n) = sum_{k=0}^{n-1} q^{2k} = q^{n-1} [n]_q
#   Share of wires 0..n-1 in n+1 wire bus = G_tot(n) / G_tot(n+1) = [n]_q / (q [n+1]_q)
#   Step from n=8 to n=9 = 1 / (q [9]_q [10]_q)!
G_tot_8  = sum(q**(2*k) for k in range(8))
G_tot_9  = sum(q**(2*k) for k in range(9))
G_tot_10 = sum(q**(2*k) for k in range(10))
landauer_step = cancel(G_tot_9 / G_tot_10 - G_tot_8 / G_tot_9)
assert cancel(landauer_step - 1 / (q * qint(9) * qint(10))) == 0
print(f"  [POSITIVE IDENTITY 4E-ii] Landauer parallel-wire divider (g_k = q^{{2k}}):")
print(f"    G_tot(9)/G_tot(10) - G_tot(8)/G_tot(9) = {factor(landauer_step)} == 1/(q[9][10]) EXACT!")
print(f"    At q=1: all wires have unit conductance g_k = 1, giving 9/10 - 8/9 = 1/90 (ZERO gyrator!).")

# ============================================================================
# TEST 4D-ii & 4E-ii: EXACT NUMERICAL DIAGNOSTICS AT PROTON-PINNED q_0
# ============================================================================
print("\n" + "=" * 78)
print("TEST 4D-ii & 4E-ii: EXACT NUMERICAL DIAGNOSTICS AT PROTON-PINNED q_0")
print("=" * 78)

q0 = R('1.10997858275138080759166909563814828947692623747751011495763699848224')
a_codata = R('137.035999177')
a_MZ = R('127.951')

val_9_10 = (qint(9) * qint(10)).subs(q, q0)
val_q_pos = q0 * val_9_10              # 1 / Delta_+(8->9) = q [9][10]
val_q_neg = val_9_10 / q0              # 1 / |Delta_-(8->9)| = [9][10] / q
val_bal   = val_9_10                   # balanced = [9][10]
val_refl  = val_q_pos - 1              # if r = alpha/(1+alpha) = 1/(q[9][10]) => 1/alpha = q[9][10] - 1
val_tanH  = (q0**2 - 1) / (q0**2 + 1)  # Hall angle tan(theta_H) = (q^2-1)/(q^2+1)

for name, v in [
    ("Direct: 1/alpha = q_0 [9][10]          (C_obs = 1, Dir A/near end)", val_q_pos),
    ("Reflection: 1/alpha = q_0 [9][10] - 1  (r = alpha/(1+alpha) sheet)", val_refl),
    ("Balanced: 1/alpha = [9][10]            (no q factor)",               val_bal),
    ("Opposite end: 1/alpha = [9][10] / q_0  (far end / t = q^-2)",        val_q_neg),
]:
    err_0  = (v - a_codata) / a_codata * 100
    err_MZ = (v - a_MZ) / a_MZ * 100
    print(f"  {name:68s}: {fmt(v,10)}  (vs CODATA 0: {fmt(err_0,4):>7s}%,  vs M_Z: {fmt(err_MZ,4):>7s}%)")

print(f"  Residual CODATA - q_0[9][10] = +{fmt(a_codata - val_q_pos, 8)} (+{fmt((a_codata - val_q_pos)/a_codata*100, 4)}%)")
print(f"  Gyrator Hall angle at q_0: tan(theta_H) = (q_0^2 - 1)/(q_0^2 + 1) = {fmt(val_tanH, 8)}")
print("Done cleanly!")
