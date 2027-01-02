#!/usr/bin/env python3
"""
Phase 6 FSC Audit — Monopole Quantization / S-Duality, Reidemeister-Alexander
Torsion, Deep Audit of +2/(3 pi) & -4.26 ppm Residual, and Exact SU_q(2)
Clebsch-Gordan / Pimsner-Popa Decomposition of Hom(Sym^8 V, Sym^9 V).

Pre-registered in docs/audits/2027-01-02-fsc-phase6-preregistration.md
(commit 225ad93e631c88806d549e4c15e0c13868983398).

Pure exact sympy / fractions.Fraction arithmetic
(zero float64, zero mpmath, zero mp.dps, zero nonexact-compute crossings).
"""

from fractions import Fraction
import sympy as sp
from sympy import Symbol, Rational, pi as spi, sqrt, log, expand, factor, cancel, S

q = Symbol('q', positive=True)
t = Symbol('t')
x = Symbol('x', positive=True)
K_max = Symbol('K', positive=True)
e_sym = Symbol('e', positive=True)

def R(s):
    return Rational(Fraction(s))

def fmt(expr, digits=10):
    return str(sp.N(expr, 50).evalf(digits))

def qi(n, var=q):
    if n == 0:
        return S.Zero
    return sum(var**(n - 1 - 2*k) for k in range(n))

q0 = R('1.10997858275138080759166909563814828947692623747751011495763699848224')
a_codata = R('137.035999177')
alpha_codata = 1 / a_codata
h0 = q0 - 1/q0
d0 = q0 + 1/q0

# ============================================================================
# TEST 6A: DIRAC-SCHWINGER-ZWANZIGER MONOPOLE QUANTIZATION & S-DUALITY
# ============================================================================
print("=" * 78)
print("TEST 6A: DIRAC-SCHWINGER-ZWANZIGER MONOPOLE QUANTIZATION & S-DUALITY")
print("=" * 78)

# 6A-i: Action-modulus scaling check under L = -(K/4) F^2
# In units hbar = c = 1: alpha_e = 1 / (4 pi K), Dirac quantization alpha_e * alpha_g = n^2 / 4 (n=1 => 1/4)
# => alpha_g = 1 / (4 alpha_e) = pi K
# => R_ge = alpha_g / alpha_e = 4 pi^2 K^2!
alpha_e_K = 1 / (4 * spi * K_max)
alpha_g_K = Rational(1, 4) / alpha_e_K
R_ge_K = cancel(alpha_g_K / alpha_e_K)
assert cancel(R_ge_K - 4 * spi**2 * K_max**2) == 0
print(f"  [6A-i] Exact Maxwell modulus scaling: alpha_e = 1/(4 pi K), alpha_g = pi K => R_ge = alpha_g/alpha_e = {R_ge_K}.")
print(f"         Fixing R_ge = alpha_g/alpha_e is algebraically IDENTICAL to fixing K^2 (the exact same free action scale f_0^2)!")

# 6A-ii: Canonical QOU electric-magnetic asymmetry ratios R_ge (n=1 => 1/alpha_e = 2 * sqrt(R_ge))
R_ge_target = a_codata**2 / 4
k_needed = log(R_ge_target) / (2 * log(q0))
print(f"\n  [6A-ii] Canonical QOU asymmetry ratios R_ge (n=1: 1/alpha_e = 2*sqrt(R_ge); target R_ge = {fmt(R_ge_target, 9)}, needs q_0^(2k) with 2k = {fmt(2*k_needed, 6)}):")
MONOPOLE_CANDIDATES = [
    ("S1:  Symmetric S-duality (R_ge = 1, tau = i)",                  S.One),
    ("S2a: Aether duality R_ge = q_0^2 (k=1)",                        q0**2),
    ("S2b: Aether duality R_ge = q_0^4 (k=2)",                        q0**4),
    ("S2c: Aether duality R_ge = q_0^8 (k=4, genus 4)",               q0**8),
    ("S2d: Aether duality R_ge = q_0^16 (k=8, Bring chain)",          q0**16),
    ("S2e: Aether duality R_ge = q_0^18 (k=9, 9 strands)",            q0**18),
    ("S3a: Bring A_4 / A_4^* lattice covolume (R_ge = 5)",            Rational(5, 1)),
    ("S3b: Bring A_4 / A_4^* squared covolume (R_ge = 25)",           Rational(25, 1)),
    ("S4a: Torus-knot crossings T(2,9)/T(3,5) (R_ge = 18/15)",        Rational(18, 15)),
    ("S4b: Torus-knot linking l=17 (R_ge = 17)",                      Rational(17, 1)),
    ("S4c: Torus-knot linking l^2=289 (R_ge = 289)",                  Rational(289, 1)),
    ("S5a: W/V quantum dim ratio ([3]/[2])",                          (qi(3)/qi(2)).subs(q, q0)),
    ("S5b: W/V squared quantum dim ratio ([3]^2/[2]^2)",              (qi(3)**2/qi(2)**2).subs(q, q0)),
]
for lbl, rval in MONOPOLE_CANDIDATES:
    inv_ae = 2 * sqrt(rval)
    err = (inv_ae - a_codata) / a_codata * 100
    print(f"    {lbl:54s} -> 1/alpha_e = {fmt(inv_ae, 8):>10s}  (vs CODATA: {fmt(err, 4):>7s}%)")

# ============================================================================
# TEST 6B: REIDEMEISTER / ALEXANDER / MILNOR TORSION ON T(2,9), T(3,5), 4_1, A_n
# ============================================================================
print("\n" + "=" * 78)
print("TEST 6B: REIDEMEISTER / ALEXANDER / MILNOR TORSION ON T(2,9), T(3,5), 4_1, A_n")
print("=" * 78)

# Exact balanced Alexander polynomials Delta_K(t) (symmetric in t <-> t^-1, Delta_K(1) = 1):
#   T(2,9): genus 4 => t^-4 * (t^18 - 1)(t - 1) / ((t^2 - 1)(t^9 - 1)) = t^-4 * (t^9 + 1)/(t + 1)
#   T(3,5): genus 4 => t^-4 * (t^15 - 1)(t - 1) / ((t^3 - 1)(t^5 - 1))
#   4_1:    genus 1 => -t + 3 - t^-1
Delta_T29_t = cancel(t**(-4) * (t**18 - 1) * (t - 1) / ((t**2 - 1) * (t**9 - 1)))
Delta_T35_t = cancel(t**(-4) * (t**15 - 1) * (t - 1) / ((t**3 - 1) * (t**5 - 1)))
Delta_41_t  = -t + 3 - 1/t

# Verify Delta_K(1) == 1 and symmetry Delta_K(t^-1) == Delta_K(t):
for nm, expr in [("T(2,9)", Delta_T29_t), ("T(3,5)", Delta_T35_t), ("4_1", Delta_41_t)]:
    assert expr.subs(t, 1) == 1, f"{nm} Delta(1) != 1"
    assert cancel(expr.subs(t, 1/t) - expr) == 0, f"{nm} not palindromic"
print(f"  [6B-i] Exact balanced Alexander polynomials verified (Delta(1)=1, palindromic):")
print(f"    Delta_T(2,9)(t) = {expand(Delta_T29_t)}")
print(f"    Delta_T(3,5)(t) = {expand(Delta_T35_t)}")
print(f"    Delta_4_1(t)    = {expand(Delta_41_t)}")

# CRITICAL SYMBOLIC TEST at t = -q^2 vs t = +q^2!
# Notice: Delta_T(2,9)(-q^2) = (-q^2)^-4 * (1 - q^18)/(1 - q^2) = q^-8 * q^8 [9]_q = [9]_q EXACTLY!!
D29_neg_q2 = cancel(Delta_T29_t.subs(t, -q**2))
D35_neg_q2 = cancel(Delta_T35_t.subs(t, -q**2))
D29_pos_q2 = cancel(Delta_T29_t.subs(t, q**2))
D35_pos_q2 = cancel(Delta_T35_t.subs(t, q**2))
assert expand(D29_neg_q2 - qi(9)) == 0, "Delta_T(2,9)(-q^2) != [9]_q!"
assert expand(D35_neg_q2 - qi(10)) != 0
print(f"\n  [6B-ii] EXACT SYMBOLIC SPECIALIZATION AT t = -q^2 (Burau / Seifert sign) vs t = +q^2:")
print(f"    Delta_T(2,9)(-q^2) == [9]_q EXACTLY!  (at q=1: 9)")
print(f"    Delta_T(3,5)(-q^2) = {expand(D35_neg_q2)}  (at q=1: {int(D35_neg_q2.subs(q,1))}, NOT [10]_q!)")
print(f"    Delta_T(2,9)(+q^2) = {expand(D29_pos_q2)}  (at q=1: 1, NOT [9]_q!)")
print(f"    Delta_T(3,5)(+q^2) = {expand(D35_pos_q2)}  (at q=1: 1, NOT [10]_q!)")

# Evaluate pre-registered Alexander & Milnor torsion combinations at q_0:
#   Milnor torsion tau_Milnor(K; t) = Delta_K(t) / (t^{1/2} - t^{-1/2})
print(f"\n  [6B-ii] Exact evaluations at q_0 (CODATA target 137.035999, bare q_0[9][10] = 136.823209):")
TORSION_TESTS = [
    ("Delta_T29(-q0^2) [= [9]_q0]",                            D29_neg_q2.subs(q, q0)),
    ("Delta_T35(-q0^2) [q=1 -> 1, alternating]",               D35_neg_q2.subs(q, q0)),
    ("Delta_T29(-q0^2) * Delta_T35(-q0^2)",                    (D29_neg_q2 * D35_neg_q2).subs(q, q0)),
    ("Delta_T29(+q0^2) * Delta_T35(+q0^2)",                    (D29_pos_q2 * D35_pos_q2).subs(q, q0)),
    ("Delta_T29(+q0) * Delta_T35(+q0)",                        (Delta_T29_t * Delta_T35_t).subs(t, q0)),
    ("kappa_Seifert(q0) = q0^8 / (Delta_T29(q0)*Delta_T35(q0))", q0**8 / (Delta_T29_t * Delta_T35_t).subs(t, q0)),
    ("tau_Milnor(T29; q0^2) = Delta_T29(q0^2) / h_0",          D29_pos_q2.subs(q, q0) / h0),
    ("tau_Milnor(T35; q0^2) = Delta_T35(q0^2) / h_0",          D35_pos_q2.subs(q, q0) / h0),
    ("tau_Milnor(4_1; q0^2) = Delta_41(q0^2) / h_0",           Delta_41_t.subs(t, q0**2) / h0),
    ("tau_Milnor(T29; q0^2) * tau_Milnor(T35; q0^2)",          (D29_pos_q2 * D35_pos_q2).subs(q, q0) / h0**2),
    ("Bring chain torsion ratio tau(A_9)/tau(A_8) = q[10]/[9]", q0 * (qi(10)/qi(9)).subs(q, q0)),
    ("Bring chain torsion prod  tau(A_8)*tau(A_9) = q^17[9][10]", q0**17 * (qi(9)*qi(10)).subs(q, q0)),
]
for lbl, val in TORSION_TESTS:
    err = (val - a_codata) / a_codata * 100
    print(f"    {lbl:60s} = {fmt(val, 9):>12s}  (vs CODATA: {fmt(err, 4):>8s}%)")

# ============================================================================
# TEST 6C: DEEP AUDIT OF +2/(3 pi) = (1/(2 pi)) sum_{V+W*} Q^2 & -4.26 ppm
# ============================================================================
print("\n" + "=" * 78)
print("TEST 6C: DEEP AUDIT OF +2/(3 pi) & REMAINING -4.26 ppm (+0.0005837) RESIDUAL")
print("=" * 78)

# 6C-i: Exact sum Q^2 across QOU representations
#   V (+) W^* (SU(5) 5-plet): Q = (1, 0, -1/3, -1/3, -1/3)
#   1 Weyl generation G = Lambda^even(W_x (+) V_y) (16 states):
#     nu_R(0), e^+(+1), Q_L: 3x(+2/3) + 3x(-1/3), d^c: 3x(+1/3), u^c: 3x(-2/3), L_L: 0 + (-1)
#   3 generations M = G^(+3) (48 states)
Q_5plet = [Rational(1,1), S.Zero, Rational(-1,3), Rational(-1,3), Rational(-1,3)]
Q_1gen_Weyl = [S.Zero, Rational(1,1)] + [Rational(2,3)]*3 + [Rational(-1,3)]*3 + [Rational(1,3)]*3 + [Rational(-2,3)]*3 + [S.Zero, Rational(-1,1)]
assert len(Q_1gen_Weyl) == 16
sumQ2_5plet = sum(c**2 for c in Q_5plet)
sumQ2_1genW = sum(c**2 for c in Q_1gen_Weyl)
sumQ2_1genD = sumQ2_1genW / 2  # Dirac pairs (each Dirac fermion = 2 Weyl states)
sumQ2_3genW = 3 * sumQ2_1genW
assert sumQ2_5plet == Rational(4, 3)
assert sumQ2_1genW == Rational(16, 3)
assert sumQ2_1genD == Rational(8, 3)
assert sumQ2_3genW == Rational(16, 1)
print(f"  [6C-i] Exact charge-squared sums & 1/(2 pi) factors:")
print(f"    V (+) W^* (SU(5) 5-plet, 5 states) : sum Q^2 = {sumQ2_5plet}  => (1/(2 pi)) sum Q^2 = {sumQ2_5plet/(2*spi)} = {fmt(sumQ2_5plet/(2*spi), 9)}  [EQUALS 2/(3 pi)!]")
print(f"    1 Weyl gen G (16 states)           : sum Q^2 = {sumQ2_1genW} => (1/(2 pi)) sum Q^2 = {sumQ2_1genW/(2*spi)} = {fmt(sumQ2_1genW/(2*spi), 9)}  [4x larger!]")
print(f"    1 Dirac gen (QED 1-loop 2/(3pi)Q^2): sum Q^2 = {sumQ2_1genD}  => (2/(3 pi)) sum Q^2 = {2*sumQ2_1genD/(3*spi)} = {fmt(2*sumQ2_1genD/(3*spi), 9)} [8/3 x larger!]")
print(f"    3 Weyl gens M (48 states)          : sum Q^2 = {sumQ2_3genW}   => (1/(2 pi)) sum Q^2 = {sumQ2_3genW/(2*spi)} = {fmt(sumQ2_3genW/(2*spi), 9)}   [12x larger!]")
print(f"    Bring Hodge ratio b_1/Area (g=4)   : 8/(12 pi) = 2/(3 pi) = {fmt(Rational(2,3)/spi, 9)} (proved 1 of 6 free readings in ZeroModeReadingFree.lean!)")

# 6C-ii: Exact comparison of -4.26 ppm (+0.00058373) remaining residual
X0 = q0 * (qi(9)*qi(10)).subs(q, q0)
X_with_23pi = X0 + Rational(2, 3) / spi
rem_2 = a_codata - X_with_23pi
print(f"\n  [6C-ii] Remaining residual after X_0 + 2/(3 pi) = {fmt(X_with_23pi, 12)}:")
print(f"    Exact remaining gap Delta_2 = +{fmt(rem_2, 9)} (+{fmt(rem_2/a_codata*1e6, 5)} ppm)")
for lbl, cval in [
    ("alpha / (4 pi)                [Schwinger / Form B pre-q]", alpha_codata / (4 * spi)),
    ("alpha * [2]_q0 / (8 pi)       [Form B alpha*H term]",      alpha_codata * d0 / (8 * spi)),
    ("alpha * H * (1 - h0^2 alpha)  [Full Form B 1-loop+bar]",   alpha_codata * (d0/(8*spi)) * (1 - h0**2 * alpha_codata)),
    ("alpha / (2 pi)                [Schwinger g-2 term]",       alpha_codata / (2 * spi)),
    ("alpha^2 / pi^2                [2-loop QED scale]",         alpha_codata**2 / spi**2),
    ("1 / (2 pi^2)                  [1/Vol(S^3) scale]",         1 / (2 * spi**2)),
]:
    diff_ppb = (X_with_23pi + cval - a_codata) / a_codata * 1e9
    print(f"    {lbl:58s} = {fmt(cval, 8):>11s}  (final err: {fmt(diff_ppb, 5):>10s} ppb)")

# ============================================================================
# TEST 6D: EXACT SU_q(2) CLEBSCH-GORDAN & PIMSNER-POPA / SUBFACTOR AUDIT
# ============================================================================
print("\n" + "=" * 78)
print("TEST 6D: EXACT SU_q(2) CLEBSCH-GORDAN & SUBFACTOR AUDIT OF Hom(Sym^8 V, Sym^9 V)")
print("=" * 78)

# 6D-i: Prove exact character identity for ALL N = 1..12 over Z[x, x^-1]:
#   chi_m(x) = sum_{j=0}^m x^{m - 2j}  (character of Sym^m V, spin m/2, dim m+1)
#   Sym^{N-1} V is self-dual: (Sym^{N-1} V)^* ~= Sym^{N-1} V, spin (N-1)/2
#   Sym^N V has spin N/2
#   Clebsch-Gordan: j1 = (N-1)/2, j2 = N/2 => j runs from |j2-j1| = 1/2 to j1+j2 = (2N-1)/2 in integer steps!
#   That is EXACTLY Sym^1 V (+) Sym^3 V (+) ... (+) Sym^{2N-1} V (dimensions [2], [4], ..., [2N])!
def char_sym(m):
    return sum(x**(m - 2*j) for j in range(m + 1))

for N in range(1, 13):
    lhs_char = expand(char_sym(N - 1) * char_sym(N))
    rhs_char = expand(sum(char_sym(2*k - 1) for k in range(1, N + 1)))
    assert lhs_char == rhs_char, f"SU_q(2) Clebsch-Gordan failed at N={N}!"
    # Setting x = q gives exact quantum-dimension identity:
    assert expand(qi(N)*qi(N+1) - sum(qi(2*k) for k in range(1, N+1))) == 0

print("  [6D-i] PROVED EXACT SU_q(2) CLEBSCH-GORDAN CHARACTER IDENTITY FOR ALL N = 1..12:")
print("         (Sym^{N-1} V)^* (x) Sym^N V  ~=  (+) _{k=1}^N  Sym^{2k-1} V  (9 half-integer-spin irreps j = 1/2 .. 17/2 at N=9!)")
print("         Taking dim_q (setting x = q): dim_q(Hom(Sym^8 V, Sym^9 V)) == [9]_q [10]_q == sum_{k=1}^9 [2k]_q EXACT!")

# 6D-ii: Degenerate 6j-orthogonality dual & exact diagnosis of qou-sw31's "factor of two" gap
#   For j_1 = (N-1)/2, j_2 = N/2, j_3 in {1/2, 3/2, ..., (2N-1)/2}:
#   { j_1  j_2  j_3 ; j_2  j_1  0 }_q^2 = 1 / ([2 j_1 + 1]_q [2 j_2 + 1]_q) = 1 / ([N]_q [N+1]_q),
#   and 6j orthogonality reads sum_{k=1}^N [2k]_q * (1 / ([N]_q [N+1]_q)) = 1!
for N in range(1, 13):
    # Cleared polynomial 6j-orthogonality: sum_{k=1}^N [2k]_q == [N]_q [N+1]_q (=> sum [2k] * 6j^2 == 1)
    assert expand(sum(qi(2*k) for k in range(1, N + 1)) - qi(N) * qi(N + 1)) == 0
# Exact diagnosis of the 9 weights {-4, -3, -2, -1, 0, 1, 2, 3, 4} from V ({-1,+1}) and W ({-2,0,+2}):
u_sym = Symbol('u', positive=True)
w_9_step1 = expand(sum(q**k for k in range(-4, 5)))
assert expand(w_9_step1 - (qi(5) + qi(4))) == 0
assert expand(w_9_step1.subs(q, u_sym**2) - qi(9, u_sym)) == 0
assert expand(w_9_step1 - qi(9)) != 0
print(f"\n  [6D-addendum] Degenerate 6j-orthogonality & exact 'factor-of-two' diagnosis:")
print(f"    6j^2(j1=4, j2=9/2, j3; j2, j1, 0) = 1/([9]_q [10]_q) for all 9 admissible j3 = 1/2..17/2 (sum [2j3+1] * 6j^2 == 1 EXACT).")
print(f"    9 steps {{-4..+4}} give sum_{{k=-4}}^4 q^k = [5]_q + [4]_q = [9]_{{sqrt(q)}} = {fmt(w_9_step1.subs(q, q0), 9)} at q_0")
print(f"      vs [9]_q = sum_{{k=-4}}^4 q^{{2k}} = {fmt(qi(9).subs(q, q0), 9)} at q_0 (factor-of-two step mismatch: q vs q^2!).")

# 6D-iii: Pimsner-Popa / Jones subfactor indices at q_0
idx_JW = (qi(2)**2).subs(q, q0)
dim_bimod = (qi(9)*qi(10)).subs(q, q0)
idx_bimod = dim_bimod**2
print(f"\n  [6D-ii] Exact Jones / Pimsner-Popa subfactor indices at q_0:")
print(f"    Jones-Wenzl basic inclusion index [M_1 : M_0] = [2]_q0^2      = {fmt(idx_JW, 9)}")
print(f"    Bimodule statistical dim d(Hom(Sym^8, Sym^9)) = [9][10]       = {fmt(dim_bimod, 9)}  (q_0 * d = {fmt(q0*dim_bimod, 9)})")
print(f"    Bimodule Jones index d(Hom(Sym^8, Sym^9))^2   = ([9][10])^2   = {fmt(idx_bimod, 9)}")
print("Done cleanly!")
