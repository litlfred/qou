#!/usr/bin/env python3
"""
Lead A: Canonical Photon Kinetic Term (v and k) from the Photon Jet W = span{s0, s1, V},
Frobenius-Markov & Star Gram Matrices, Braided Curvature 2-Form, and Two-Strand Koszul Bicomplex.

Pre-registered in docs/audits/2027-01-02-fsc-all-leads-preregistration.md (commit a84486fb34a).
All algebra is 100% exact over Q(q) (sympy); numerical evaluations at q_0 use mpmath at 70 dps.
No float64 arithmetic is used anywhere.
"""

import sympy as sp
from sympy import Rational, Matrix, factor, simplify, cancel, expand, limit, Symbol, Poly
import mpmath as mp

mp.mp.dps = 70

q = Symbol('q', positive=True)
h = q - 1/q
z_D = q**3 / (q**2 + 1)  # Convention D Markov parameter

# ============================================================================
# 1. Exact Left Regular Representation of H_3(q) on basis {1, s0, s1, L+, L-, e}
#    where L+ = s0 s1, L- = s1 s0, e = s0 s1 s0 = s1 s0 s1
# ============================================================================
BASIS = ['1', 's0', 's1', 'Lp', 'Lm', 'e']
IDX = {name: i for i, name in enumerate(BASIS)}

def mul_basis(i, j):
    """Multiply basis[i] * basis[j] in H_3(q), returning a 6-vector over Q(q)."""
    # Use exact left-multiplication action of s0 and s1
    pass

# Left multiplication matrices for s0 and s1 on {1, s0, s1, s0s1, s1s0, s0s1s0}:
# s0 * 1 = s0
# s0 * s0 = h*s0 + 1
# s0 * s1 = Lp
# s0 * Lp = s0^2 s1 = h*Lp + s1
# s0 * Lm = e
# s0 * e = s0^2 s1 s0 = h*e + Lm
L_s0 = Matrix([
    [0, 1, 0, 0, 0, 0],
    [1, h, 0, 0, 0, 0],
    [0, 0, 0, 1, 0, 0],
    [0, 0, 1, h, 0, 0],
    [0, 0, 0, 0, 0, 1],
    [0, 0, 0, 0, 1, h],
])

# s1 * 1 = s1
# s1 * s0 = Lm
# s1 * s1 = h*s1 + 1
# s1 * Lp = e
# s1 * Lm = s1^2 s0 = h*Lm + s0
# s1 * e = s1^2 s0 s1 = h*e + Lp
L_s1 = Matrix([
    [0, 0, 1, 0, 0, 0],
    [0, 0, 0, 0, 1, 0],
    [1, 0, h, 0, 0, 0],
    [0, 0, 0, 0, 0, 1],
    [0, 1, 0, 0, h, 0],
    [0, 0, 0, 1, 0, h],
])

I6 = sp.eye(6)
L_s0_inv = L_s0 - h * I6
L_s1_inv = L_s1 - h * I6

# Verify Hecke & braid relations
assert simplify(L_s0**2 - h*L_s0 - I6) == sp.zeros(6)
assert simplify(L_s1**2 - h*L_s1 - I6) == sp.zeros(6)
assert simplify(L_s0 * L_s1 * L_s0 - L_s1 * L_s0 * L_s1) == sp.zeros(6)
assert simplify(L_s0 * L_s0_inv - I6) == sp.zeros(6)
assert simplify(L_s1 * L_s1_inv - I6) == sp.zeros(6)

# Basis elements as 6x6 left-multiplication matrices
M_1 = I6
M_s0 = L_s0
M_s1 = L_s1
M_Lp = L_s0 * L_s1
M_Lm = L_s1 * L_s0
M_e = L_s0 * L_s1 * L_s0
M_V = L_s0 * L_s1_inv  # V = s0 s1^-1

BASIS_MATS = [M_1, M_s0, M_s1, M_Lp, M_Lm, M_e]

def coords(M):
    """Extract coordinates in {1, s0, s1, Lp, Lm, e} from left-mult matrix M (col 0)."""
    return M[:, 0]

def from_coords(v):
    res = sp.zeros(6)
    for c, B in zip(v, BASIS_MATS):
        res += c * B
    return res

# Exact Markov trace on H_3(q) for arbitrary parameter z:
# tr_M(1) = 1, tr_M(s0) = tr_M(s1) = z, tr_M(Lp) = tr_M(Lm) = z^2, tr_M(e) = h*z^2 + z
def tr_M(M, z=z_D):
    v = coords(M)
    tvec = [sp.Integer(1), z, z, z**2, z**2, h*z**2 + z]
    return cancel(sum(v[i] * tvec[i] for i in range(6)))

# Self-check cyclicity of tr_M on all basis pairs and cross-check PhotonJet.lean
for A in BASIS_MATS:
    for B in BASIS_MATS:
        assert simplify(tr_M(A*B) - tr_M(B*A)) == 0

# Cross-check PhotonJet.lean: t(s0 V) - t(s1 V) = -(q^6 - 1)/(q(q^2+1)^2)
asym = factor(tr_M(M_s0 * M_V) - tr_M(M_s1 * M_V))
assert simplify(asym - (-(q**6 - 1) / (q * (q**2 + 1)**2))) == 0

# Cross-check 6x6 Gram determinant against frobenius-gram-matrix.md
G6 = Matrix([[tr_M(BASIS_MATS[i] * BASIS_MATS[j]) for j in range(6)] for i in range(6)])
assert simplify(G6.det()) == 0
G5 = G6[:5, :5]
assert simplify(G5.det() - (-(q**4 + 1)*(q**2 - q + 1)**4*(q**2 + q + 1)**4 / (q**2 + 1)**10)) == 0

# Two star involutions on H_3(q):
# (1) Braid-inverse star: (s_i)^* = s_i^{-1}, anti-automorphism
#     (s0 s1^-1)^* = s1 s0^-1
M_s0_star_inv = L_s0_inv
M_s1_star_inv = L_s1_inv
M_V_star_inv = L_s1 * L_s0_inv

def star_inv(M):
    """Bar-semilinear anti-automorphism sending q -> q^{-1} and s_i -> s_i^{-1}.
    Note: linear s_i -> s_i^{-1} with q fixed is NOT an algebra anti-homomorphism
    because (s_i^{-1})^2 = -h s_i^{-1} + 1 != h s_i^{-1} + 1 for h != 0."""
    v = coords(M)
    # 1 -> 1, s0 -> s0^-1, s1 -> s1^-1, Lp=s0s1 -> s1^-1 s0^-1, Lm=s1s0 -> s0^-1 s1^-1, e=s0s1s0 -> s0^-1 s1^-1 s0^-1
    images = [
        M_1,
        L_s0_inv,
        L_s1_inv,
        L_s1_inv * L_s0_inv,
        L_s0_inv * L_s1_inv,
        L_s0_inv * L_s1_inv * L_s0_inv,
    ]
    res = sp.zeros(6)
    for c, img in zip(v, images):
        res += c.subs(q, 1/q) * img
    return res

def star_rev(M):
    """Word-reversal anti-automorphism T_w -> T_{w^-1} (fixes 1, s0, s1, e; swaps Lp <-> Lm)."""
    v = coords(M)
    # Note: (s0 s1^-1) = s0(s1 - h) = Lp - h s0 -> Lm - h s0
    images = [M_1, M_s0, M_s1, M_Lm, M_Lp, M_e]
    res = sp.zeros(6)
    for c, img in zip(v, images):
        res += c * img
    return res

# Verify anti-homomorphism property of both stars
for A in [M_s0, M_s1, M_V]:
    for B in [M_s0, M_s1, M_V]:
        assert simplify(star_inv(A*B) - star_inv(B)*star_inv(A)) == sp.zeros(6)
        assert simplify(star_rev(A*B) - star_rev(B)*star_rev(A)) == sp.zeros(6)

print("=" * 78)
print("LEAD A1: FULL FROBENIUS-MARKOV, STAR-INV, STAR-REV, AND CONNECTED GRAM ON W")
print("=" * 78)

W_names = ['s0', 's1', 'V']
W_mats = [M_s0, M_s1, M_V]

def print_matrix_analysis(label, M_mat):
    print(f"\n--- {label} ---")
    M_fac = M_mat.applyfunc(factor)
    for i, rname in enumerate(W_names[:M_mat.rows]):
        row_str = [str(M_fac[i, j]) for j in range(M_mat.cols)]
        print(f"  {rname:6s}: {row_str}")
    tr_val = factor(M_mat.trace())
    det_val = factor(M_mat.det())
    print(f"  Trace   = {tr_val}")
    print(f"  Det     = {det_val}")
    print(f"  Trace(q->1) = {limit(tr_val, q, 1)}")
    print(f"  Det(q->1)   = {limit(det_val, q, 1)}")
    # Evaluate at q = 1 and q = 111/100 (sanity) and check leading order in eps = q - 1
    eps = Symbol('eps', positive=True)
    tr_ser = sp.series(tr_val.subs(q, 1 + eps), eps, 0, 4).removeO()
    det_ser = sp.series(det_val.subs(q, 1 + eps), eps, 0, 4).removeO()
    print(f"  Trace(1+eps) = {tr_ser}")
    print(f"  Det(1+eps)   = {det_ser}")
    return tr_val, det_val

G_W = Matrix([[tr_M(W_mats[i] * W_mats[j]) for j in range(3)] for i in range(3)])
G_W_star_inv = Matrix([[tr_M(star_inv(W_mats[i]) * W_mats[j]) for j in range(3)] for i in range(3)])
G_W_star_rev = Matrix([[tr_M(star_rev(W_mats[i]) * W_mats[j]) for j in range(3)] for i in range(3)])
C_W = Matrix([[tr_M(W_mats[i] * W_mats[j]) - tr_M(W_mats[i]) * tr_M(W_mats[j]) for j in range(3)] for i in range(3)])
C_W_star_rev = Matrix([[tr_M(star_rev(W_mats[i]) * W_mats[j]) - tr_M(star_rev(W_mats[i])) * tr_M(W_mats[j]) for j in range(3)] for i in range(3)])

print_matrix_analysis("Bilinear Gram G_W(x,y) = tr_M(x y) on W={s0, s1, V}", G_W)
print_matrix_analysis("Star-inv Gram G_W^*(x,y) = tr_M(x^{-1} y) on W", G_W_star_inv)
print_matrix_analysis("Star-rev Gram G_W^rev(x,y) = tr_M(x^rev y) on W", G_W_star_rev)
print_matrix_analysis("Connected Bilinear Variance C_W(x,y) = tr_M(xy)-tr_M(x)tr_M(y) on W", C_W)
print_matrix_analysis("Connected Star-rev Variance C_W^rev(x,y) on W", C_W_star_rev)

# Also check on the centered (traceless) subspace W_0 = {w in W : tr_M(w) = 0}
# Basis of W_0: u1 = s0 - s1 (already traceless!), u2 = V - (z - h)*s0 (since tr_M(V) = z(z-h) and tr_M(s0) = z)
u1 = M_s0 - M_s1
u2 = M_V - (z_D - h) * M_s0
assert simplify(tr_M(u1)) == 0
assert simplify(tr_M(u2)) == 0

W0_names = ['s0-s1', 'V-(z-h)s0']
W0_mats = [u1, u2]

G_W0_bil = Matrix([[tr_M(W0_mats[i] * W0_mats[j]) for j in range(2)] for i in range(2)])
G_W0_rev = Matrix([[tr_M(star_rev(W0_mats[i]) * W0_mats[j]) for j in range(2)] for i in range(2)])
G_W0_inv = Matrix([[tr_M(star_inv(W0_mats[i]) * W0_mats[j]) for j in range(2)] for i in range(2)])

print("\n--- Centered (traceless) photon subspace W_0 = W cap ker(tr_M) ---")
for lbl, mat in [("Bilinear on W_0", G_W0_bil), ("Star-rev on W_0", G_W0_rev), ("Star-inv on W_0", G_W0_inv)]:
    print(f"  {lbl}:")
    print(f"    matrix = {mat.applyfunc(factor)}")
    print(f"    det    = {factor(mat.det())}")
    print(f"    trace  = {factor(mat.trace())}")
    print(f"    det(q->1) = {limit(mat.det(), q, 1)}")

# Also check the symmetric + chiral orthogonal basis on W:
# e_sym = s0 + s1, e_anti = s0 - s1, V
print("\n--- Symmetric vs Chiral decomposition: {s0+s1, s0-s1, V} ---")
B_chiral = [M_s0 + M_s1, M_s0 - M_s1, M_V]
for lbl, sfn in [("Bilinear", lambda x: x), ("Star-rev", star_rev), ("Star-inv", star_inv)]:
    M_c = Matrix([[tr_M(sfn(B_chiral[i]) * B_chiral[j]) for j in range(3)] for i in range(3)])
    print(f"  {lbl} on {{s0+s1, s0-s1, V}}:")
    for r in range(3):
        print(f"    {[str(factor(M_c[r, c])) for c in range(3)]}")

# ============================================================================
# 2. LEAD A2: BRAIDED CURVATURE 2-FORM ON W /\ W -> [W, W] subset H_3(q)
# ============================================================================
print("\n" + "=" * 78)
print("LEAD A2: CURVATURE 2-FORM F(x,y) = [x,y] AND BRAIDED [x,y]_q ON W /\\ W")
print("=" * 78)

# Basis of Lambda^2 W: c01 = [s0, s1], c0V = [s0, V], c1V = [s1, V]
def comm(A, B):
    return A * B - B * A

def qcomm(A, B, power=1):
    return A * B - (q**power) * B * A

F_names = ['[s0,s1]', '[s0,V]', '[s1,V]']
F_mats = [comm(M_s0, M_s1), comm(M_s0, M_V), comm(M_s1, M_V)]

# Express each commutator in the basis {1, s0, s1, Lp, Lm, e}
print("\nCommutators in H_3(q) normal-form basis {1, s0, s1, Lp, Lm, e}:")
F_coord_mat = Matrix.hstack(*[coords(F) for F in F_mats])
for name, F in zip(F_names, F_mats):
    print(f"  {name:8s} = {[str(factor(c)) for c in coords(F)]}")
print(f"  Rank of [W, W] = {F_coord_mat.rank()}")

# Note: In H_3(q), [H_3, H_3] is the commutator subspace, which has dimension 3
# (all of the traceless part of the 2x2 reflection block sl_2!). Let's verify!
# Also verify tr_M(F) = 0 for all F in [W, W]
for F in F_mats:
    assert simplify(tr_M(F)) == 0

# Compute curvature Gram matrices:
# (a) Bilinear: tr_M(F_i F_j)
# (b) Star-rev: tr_M(F_i^rev F_j)  (positive definite on H_3 / rad! Check!)
# (c) Star-inv: tr_M(F_i^* F_j)
K_bil = Matrix([[tr_M(F_mats[i] * F_mats[j]) for j in range(3)] for i in range(3)])
K_rev = Matrix([[tr_M(star_rev(F_mats[i]) * F_mats[j]) for j in range(3)] for i in range(3)])
K_inv = Matrix([[tr_M(star_inv(F_mats[i]) * F_mats[j]) for j in range(3)] for i in range(3)])

for lbl, K in [("Curvature Bilinear tr_M(F_i F_j)", K_bil),
               ("Curvature Star-rev tr_M(F_i^rev F_j)", K_rev),
               ("Curvature Star-inv tr_M(F_i^* F_j)", K_inv)]:
    print(f"\n--- {lbl} ---")
    for i in range(3):
        print(f"  {F_names[i]:8s}: {[str(factor(K[i, j])) for j in range(3)]}")
    tr_k = factor(K.trace())
    det_k = factor(K.det())
    print(f"  Trace   = {tr_k}")
    print(f"  Det     = {det_k}")
    print(f"  Trace(q->1) = {limit(tr_k, q, 1)}")
    print(f"  Det(q->1)   = {limit(det_k, q, 1)}")
    # Check eigenvalues at q = 1 and at q_0 (70 dps)
    K_at_1 = K.applyfunc(lambda e: limit(e, q, 1))
    print(f"  K(q=1)  = {K_at_1.tolist()}")
    print(f"  eigs(q=1) = {K_at_1.eigenvals()}")

# Also check the braided q-commutator F_q(x, y) = xy - q yx (and xy - q^-1 yx)
for pwr in [1, -1]:
    Fq_mats = [qcomm(M_s0, M_s1, pwr), qcomm(M_s0, M_V, pwr), qcomm(M_s1, M_V, pwr)]
    Kq_rev = Matrix([[tr_M(star_rev(Fq_mats[i]) * Fq_mats[j]) for j in range(3)] for i in range(3)])
    print(f"\n--- Braided q^{pwr}-commutator Star-rev Gram tr_M(F_q^rev F_q) ---")
    print(f"  Trace = {factor(Kq_rev.trace())}")
    print(f"  Det   = {factor(Kq_rev.det())}")
    print(f"  Trace(q->1) = {limit(Kq_rev.trace(), q, 1)}")
    print(f"  Det(q->1)   = {limit(Kq_rev.det(), q, 1)}")

# Check the quotient gr_2 H_3 = span{Lm, e} modulo F_1 = span{1, s0, s1, V}
# Note: projection of H_3 onto the G_5-orthogonal complement of F_1 under star-rev!
# Wait: what is the orthogonal complement of F_1 in H_3 / rad(G_rev)?
# Let's compute the Schur complement of F_1 inside the 5x5 positive-definite star-rev Gram on H_3/rad!
print("\n--- Quotient gr_2 H_3 (Schur complement of F_1 = {1, s0, s1, V} in H_3/rad) ---")
F1_plus_gr2 = [M_1, M_s0, M_s1, M_V, M_Lm, M_e]
S6_rev = Matrix([[tr_M(star_rev(F1_plus_gr2[i]) * F1_plus_gr2[j]) for j in range(6)] for i in range(6)])
print(f"  Rank of 6x6 star-rev Gram = {S6_rev.rank()} (expected 5, rad = antisymmetriser)")
# Take 5x5 non-degenerate block {1, s0, s1, V, Lm}:
S5_rev = S6_rev[:5, :5]
S4_F1 = S6_rev[:4, :4]
det_S5 = factor(S5_rev.det())
det_S4 = factor(S4_F1.det())
schur_Lm = factor(det_S5 / det_S4)
print(f"  det(S4 on F_1)       = {det_S4}")
print(f"  det(S5 on F_1+Lm)    = {det_S5}")
print(f"  Schur norm(Lm | F_1) = {schur_Lm}")
print(f"  Schur norm(Lm | F_1) at q->1 = {limit(schur_Lm, q, 1)}")

# Also check the Schur norm of e^- modulo F_1:
S5_e = S6_rev.extract([0, 1, 2, 3, 5], [0, 1, 2, 3, 5])
schur_e = factor(S5_e.det() / det_S4)
print(f"  Schur norm(e^- | F_1) = {schur_e}")
print(f"  Schur norm(e^- | F_1) at q->1 = {limit(schur_e, q, 1)}")
print(f"  Ratio schur_e / schur_Lm = {factor(schur_e / schur_Lm)}")

# Check numerical values at proton-pinned q_0 (70 dps) for all canonical Lead A invariants
# Exact proton pin from qou_substrate / 2026-11-20-alpha-em-two-term-q0-pull.md:
q0 = mp.mpf('1.10997858275138080759166909563814828947692623747751011495763699848224')
def eval_q0(expr):
    f = sp.lambdify(q, expr, modules='mpmath')
    return f(q0)

print("\n--- Numerical Evaluation of Lead A Canonical Kinetic Norms at q_0 (70 dps) ---")
hD = 1 - 1/q
for name, k_expr in [
    ("tr(G_W) [bilinear]", G_W.trace()),
    ("tr(G_W^rev) [star-rev]", G_W_star_rev.trace()),
    ("tr(C_W^rev) [connected star-rev]", C_W_star_rev.trace()),
    ("tr(K_rev) [curvature star-rev]", K_rev.trace()),
    ("tr(K_rev)/3 [mean curv eigenvalue]", K_rev.trace()/3),
    ("Schur(Lm | F_1)", schur_Lm),
    ("Schur(e^- | F_1)", schur_e),
]:
    k_val = eval_q0(k_expr)
    k_1 = limit(k_expr, q, 1)
    # Two Dirac coupling laws from #22858:
    # Law 1: v = 1/k => 1/alpha = k / (q - 1)
    # Law 2: v = h_D / k => 1/alpha = k / (q * h_D^2) = q * k / (q - 1)^2
    inv_a1 = eval_q0(k_expr / (q - 1))
    inv_a2 = eval_q0(k_expr / (q * hD**2))
    print(f"  {name:36s}: k(1)={str(k_1):8s}, k(q0)={mp.nstr(k_val, 10):14s} | k/(q-1)={mp.nstr(inv_a1, 10):14s} | k/(q h_D^2)={mp.nstr(inv_a2, 10):14s}")

# Check positivity of K_rev at q_0 (are all 3 eigenvalues strictly positive?)
K_rev_q0 = mp.matrix([[eval_q0(K_rev[i, j]) for j in range(3)] for i in range(3)])
eigs_K_rev = mp.eigsy(K_rev_q0, eigvals_only=True)
print(f"\n  Eigenvalues of K_rev(q_0) = {[mp.nstr(ev, 12) for ev in eigs_K_rev]}")

# Check eigenvalues of G_W_star_rev(q_0) and C_W_star_rev(q_0):
G_rev_q0 = mp.matrix([[eval_q0(G_W_star_rev[i, j]) for j in range(3)] for i in range(3)])
C_rev_q0 = mp.matrix([[eval_q0(C_W_star_rev[i, j]) for j in range(3)] for i in range(3)])
print(f"  Eigenvalues of G_W^rev(q_0) = {[mp.nstr(ev, 12) for ev in mp.eigsy(G_rev_q0, eigvals_only=True)]}")
print(f"  Eigenvalues of C_W^rev(q_0) = {[mp.nstr(ev, 12) for ev in mp.eigsy(C_rev_q0, eigvals_only=True)]}")

# ============================================================================
# 3. LEAD A3: TWO-STRAND KOSZUL DIRAC BICOMPLEX K(V) x K(W) FOR (d, e) = (2, 3)
# ============================================================================
print("\n" + "=" * 78)
print("LEAD A3: TWO-STRAND KOSZUL DIRAC BICOMPLEX K_M(V) x K_N(W) FOR (d, e) = (2, 3)")
print("=" * 78)

def qint(n):
    if n == 0:
        return sp.Integer(0)
    return cancel((q**n - q**(-n)) / (q - q**(-1)))

def qbinom(n, k):
    if k < 0 or k > n:
        return sp.Integer(0)
    num = sp.Integer(1)
    den = sp.Integer(1)
    for i in range(k):
        num *= qint(n - i)
        den *= qint(i + 1)
    return cancel(num / den)

# On a single strand X of rank d (dim V = d):
# K_N(X) = bigoplus_{j=0}^{min(d, N)} S^{N-j}(X) otimes Lambda^j(X)
# Classical dimension of S^p(X) is C(p+d-1, d-1); dim Lambda^j(X) is C(d, j).
# Quantum dimension of S^p(X) is qbinom(p+d-1, d-1); dim_q Lambda^j(X) is qbinom(d, j).
# By koszul-dirac.md: (d + partial)^2 = <N> = r^{N-1} [N]_q on K_N(X) (uniform eigenvalue!).
# For the two-strand Koszul bicomplex K_M(V) otimes K_N(W) with grading sign Gamma_V = (-1)^{j_V}:
# Total Dirac operator: D_tot = D_V otimes 1 + Gamma_V otimes D_W.
# Since D_V anti-commutes with Gamma_V, D_tot^2 = D_V^2 otimes 1 + 1 otimes D_W^2
# = (r_V^{M-1} [M]_q + r_W^{N-1} [N]_q) * id  on K_M(V) otimes K_N(W)!
# Wait: what is the analytic / Reidemeister torsion of the exact complex K_M(V) otimes K_N(W)?
# In degree (M, N) with M + N >= 1, the complex is EXACT whenever <M>_V + <N>_W is a unit!
# The alternating super-determinant (torsion) of a single exact Koszul complex K_N(X) with
# Hodge Laplacian L = <N> * id on every K^{N-j, j}:
#   ln T(K_N) = (1/2) sum_{j=0}^d (-1)^j * j * dim(K^{N-j, j}) * ln(<N>)
# Let's compute the exact integer exponent E(d, N) = sum_{j=0}^{min(d,N)} (-1)^j * j * dim(K^{N-j, j})
# AND its q-dimension version E_q(d, N) = sum_{j=0}^{min(d,N)} (-1)^j * j * dim_q(K^{N-j, j})!

def koszul_euler_and_torsion_exp(d, N):
    euler_cl = sum((-1)**j * sp.binomial(N - j + d - 1, d - 1) * sp.binomial(d, j)
                   for j in range(min(d, N) + 1))
    tors_cl = sum((-1)**j * j * sp.binomial(N - j + d - 1, d - 1) * sp.binomial(d, j)
                  for j in range(min(d, N) + 1))
    euler_q = simplify(sum((-1)**j * qbinom(N - j + d - 1, d - 1) * qbinom(d, j)
                           for j in range(min(d, N) + 1)))
    tors_q = factor(sum((-1)**j * j * qbinom(N - j + d - 1, d - 1) * qbinom(d, j)
                        for j in range(min(d, N) + 1)))
    return euler_cl, tors_cl, euler_q, tors_q

print("\nSingle-strand Koszul complex K_N(X) Euler characteristic & Ray-Singer torsion exponent:")
print("  (Ray-Singer torsion tau(K_N) = (<N>)^(tors_exp / 2) since D^2 = <N> * id on all of K_N)")
for d_val, sname in [(2, "V (weak, d=2)"), (3, "W (colour, d=3)")]:
    print(f"\n  Strand {sname}:")
    for N in range(0, 7):
        ecl, tcl, eq, tq = koszul_euler_and_torsion_exp(d_val, N)
        print(f"    N={N}: chi_cl={ecl}, chi_q={eq} | tors_exp_cl={tcl}, tors_exp_q={tq}")

# Now for the TWO-STRAND bicomplex K_M(V) x K_N(W):
# Total exterior degree is j = j_V + j_W.
# Wait: for M >= 1 AND N >= 1, K_M(V) has chi = 0 AND K_N(W) has chi = 0!
# What is the torsion exponent sum_{j_V, j_W} (-1)^{j_V + j_W} (j_V + j_W) dim(K^{M-j_V, j_V}) dim(K^{N-j_W, j_W})?
# Algebraically:
#   sum (-1)^{j_V+j_W} (j_V + j_W) a_{j_V} b_{j_W}
#   = (sum (-1)^{j_V} j_V a_{j_V}) * chi(K_N(W)) + chi(K_M(V)) * (sum (-1)^{j_W} j_W b_{j_W})!
# For M >= 1 AND N >= 1, BOTH chi(K_M(V)) = 0 AND chi(K_N(W)) = 0, so the torsion exponent is IDENTICALLY ZERO!
print("\nTwo-strand Koszul bicomplex K_M(V) x K_N(W) Ray-Singer torsion exponent:")
for M in range(0, 4):
    for N in range(0, 4):
        tot_cl = sum((-1)**(jv + jw) * (jv + jw)
                     * sp.binomial(M - jv + 2 - 1, 1) * sp.binomial(2, jv)
                     * sp.binomial(N - jw + 3 - 1, 2) * sp.binomial(3, jw)
                     for jv in range(min(2, M) + 1)
                     for jw in range(min(3, N) + 1))
        tot_q = factor(sum((-1)**(jv + jw) * (jv + jw)
                           * qbinom(M - jv + 1, 1) * qbinom(2, jv)
                           * qbinom(N - jw + 2, 2) * qbinom(3, jw)
                           for jv in range(min(2, M) + 1)
                           for jw in range(min(3, N) + 1)))
        if tot_cl != 0 or tot_q != 0 or (M <= 2 and N <= 2):
            print(f"  (M={M}, N={N}): tors_exp_cl = {int(tot_cl):4d}, tors_exp_q = {tot_q}")

# Verify exact algebraic vanishing for all M >= 1, N >= 1 up to (6, 6):
for M in range(1, 7):
    for N in range(1, 7):
        tot_q = simplify(sum((-1)**(jv + jw) * (jv + jw)
                             * qbinom(M - jv + 1, 1) * qbinom(2, jv)
                             * qbinom(N - jw + 2, 2) * qbinom(3, jw)
                             for jv in range(min(2, M) + 1)
                             for jw in range(min(3, N) + 1)))
        assert tot_q == 0, f"Nonzero at ({M},{N}): {tot_q}"
print("  VERIFIED EXACTLY: For ALL 1 <= M, N <= 6, the two-strand Koszul bicomplex torsion exponent is IDENTICALLY 0!")
print("  Reason: sum (-1)^{jV+jW}(jV+jW) d_V d_W = tors(K_M(V))*chi(K_N(W)) + chi(K_M(V))*tors(K_N(W)) = 0 + 0 = 0!")
print("  Only the boundary axes (M=0, N>=1) or (M>=1, N=0) have nonzero torsion, reducing to a single strand.")
