#!/usr/bin/env python3
"""
Phase 2 FSC Audit — Attacking Portals 1, 2, 3, and 4.
Pre-registered in docs/audits/2027-01-02-fsc-portals-preregistration.md (commit b99536abdca).

All algebra and closed-form expressions (including Hall / Langacker-Polonsky closed-form
2-loop SM RG equations, Poisson summation, Laurent expansions, Left-Right unification, and
exact polylogarithms) are represented symbolically in sympy / Fraction and evaluated only at
the display boundary via .evalf(50). Zero mpmath / zero mp.dps / zero float64.
"""

from fractions import Fraction
import sympy as sp
from sympy import Symbol, Rational, pi as spi, log, exp, sqrt, polylog, zeta, I, im, S

def R(s):
    """Exact rational from decimal string."""
    return Rational(Fraction(s))

def fmt(expr, digits=9):
    return str(sp.N(expr, 50).evalf(digits))

# Exact rational inputs (proton-pinned q_0 cut & PDG/QOU benchmarks)
q0 = R('1.10997858275138080759166909563814828947692623747751011495763699848224')
p0 = 1 / q0
ln_q0 = log(q0)
hbar_q0 = 1 - p0
delta_p = q0 - 1
h_q0 = q0 - p0

alpha_inv_codata = R('137.035999177')
M_Z_PDG = R('91.1876')
M_Z_QOU = R('91.0565')
M_W_QOU = R('80.2397')
M_Pl = R('12208900000000000000')

aEM_MZ_inv_PDG = R('127.951')
sin2_tW_MZ_PDG = R('0.23122')
alpha_s_MZ_PDG = R('0.1180')
delta_MZ_to_0 = alpha_inv_codata - aEM_MZ_inv_PDG

b_1L = [Rational(41, 10), Rational(-19, 6), Rational(-7, 1)]
B_2L = [
    [Rational(199, 50), Rational(27, 10), Rational(44, 5)],
    [Rational(9, 10),   Rational(35, 6),  Rational(12, 1)],
    [Rational(11, 10),  Rational(9, 2),   Rational(-26, 1)],
]

# ============================================================================
# PORTAL 1 (P1d): EXACT 1-LOOP & CLOSED-FORM 2-LOOP SM RG REQUIRED f_0 WINDOW
# ============================================================================
print("=" * 78)
print("PORTAL 1 (P1d): 1-LOOP & CLOSED-FORM 2-LOOP SM RG REQUIRED f_0 WINDOW")
print("=" * 78)

a2_MZ_inv = aEM_MZ_inv_PDG * sin2_tW_MZ_PDG
a1_MZ_inv = aEM_MZ_inv_PDG * (1 - sin2_tW_MZ_PDG) * Rational(3, 5)
a3_MZ_inv = 1 / alpha_s_MZ_PDG

# Exact 1-loop crossings:
t12_1L = 2 * spi * (a1_MZ_inv - a2_MZ_inv) / (b_1L[0] - b_1L[1])
t23_1L = 2 * spi * (a2_MZ_inv - a3_MZ_inv) / (b_1L[1] - b_1L[2])
a2_12_1L = a2_MZ_inv - (b_1L[1] / (2 * spi)) * t12_1L
a2_23_1L = a2_MZ_inv - (b_1L[1] / (2 * spi)) * t23_1L
a1_23_1L = a1_MZ_inv - (b_1L[0] / (2 * spi)) * t23_1L
aEM_12_1L = Rational(8, 3) * a2_12_1L
aEM_23_1L = Rational(5, 3) * a1_23_1L + a2_23_1L

print(f"  [1-loop SM exact closed form]")
print(f"    mu_12 = {fmt(M_Z_PDG*exp(t12_1L), 6)} GeV | 1/a_2={fmt(a2_12_1L,7)}, 1/a_EM={fmt(aEM_12_1L,7)} -> f_0(B)={fmt(3*spi/64*aEM_12_1L,7)}")
print(f"    mu_23 = {fmt(M_Z_PDG*exp(t23_1L), 6)} GeV | 1/a_2={fmt(a2_23_1L,7)}, 1/a_EM={fmt(aEM_23_1L,7)} -> f_0(B,EM)={fmt(3*spi/64*aEM_23_1L,7)}, f_0(B,g2=g3)={fmt(spi/8*a2_23_1L,7)}")

# Closed-form 2-loop gauge correction (Hall 1981 / Langacker-Polonsky 1993):
#   alpha_i^{-1}(t) = alpha_i^{-1}(0) - (b_i/(2pi)) t + (1/(4pi)) sum_j (B_{ij}/b_j) ln(alpha_j^{-1}(t) / alpha_j^{-1}(0))
# Note sign: d(a_i^-1)/dt = -b_i/(2pi) - sum_j B_{ij} a_j / (8pi^2), and a_j dt = -(2pi/b_j) d(ln a_j^-1),
# so -B_{ij}/(8pi^2) * (-2pi/b_j) = +B_{ij}/(4pi b_j) * ln(a_j^-1(t)/a_j^-1(0))!
def two_loop_closed(a_inv_0, t_val):
    a_1L = [a_inv_0[i] - (b_1L[i] / (2 * spi)) * t_val for i in range(3)]
    out = []
    for i in range(3):
        corr = sum((B_2L[i][j] / (4 * spi * b_1L[j])) * log(a_1L[j] / a_inv_0[j]) for j in range(3))
        out.append(a_1L[i] + corr)
    return out

y12_2L = two_loop_closed([a1_MZ_inv, a2_MZ_inv, a3_MZ_inv], t12_1L)
y23_2L = two_loop_closed([a1_MZ_inv, a2_MZ_inv, a3_MZ_inv], t23_1L)
aEM_12_2L = Rational(5, 3) * y12_2L[0] + y12_2L[1]
aEM_23_2L = Rational(5, 3) * y23_2L[0] + y23_2L[1]
print(f"  [2-loop closed-form perturbative check (at 1L crossing scales)]")
print(f"    at mu_12: 1/a_EM={fmt(aEM_12_2L,7)} -> f_0(B)={fmt(3*spi/64*aEM_12_2L,7)}")
print(f"    at mu_23: 1/a_2={fmt(y23_2L[1],7)}, 1/a_EM={fmt(aEM_23_2L,7)} -> f_0(B,EM)={fmt(3*spi/64*aEM_23_2L,7)}")

# ============================================================================
# PORTAL 1 (P1a-P1c): CONTINUUM FILTERS, DISCRETE CLOCK POISSON, ZETA RESIDUES
# ============================================================================
print("\n" + "=" * 78)
print("PORTAL 1 (P1a-P1c): CONTINUUM FILTERS, POISSON CLOCK, & ZETA RESIDUES")
print("=" * 78)
print(f"  Jackson integral asymptotic hbar_q / ln q = {fmt(hbar_q0 / ln_q0, 12)}")
for bname, bval in [("ln q", ln_q0), ("2 ln q", 2*ln_q0), ("hbar_q", hbar_q0), ("h = q-q^-1", h_q0)]:
    print(f"  KMS beta={bname:10s}: 1/beta={fmt(1/bval, 8):10s}, 1/(e^beta-1)={fmt(1/(exp(bval)-1), 8)}")

print("\n  Exact Poisson discrete clock values f_0^disc = 1/(alpha ln q) and 1-loop SM predictions:")
for name, f0_val in [
    ("alpha=1 (1/ln q_0)", 1 / ln_q0),
    ("alpha=2 (1/(2 ln q_0))", 1 / (2 * ln_q0)),
    ("alpha=1/2 (2/ln q_0)", 2 / ln_q0),
    ("1/hbar_q_0", 1 / hbar_q0),
    ("2/hbar_q_0", 2 / hbar_q0),
    ("1/(sqrt(q_0)-1)", 1 / (sqrt(q0) - 1)),
]:
    aU = Rational(8, 1) / spi * f0_val
    a1_dn = aU + (b_1L[0] / (2 * spi)) * t12_1L
    a2_dn = aU + (b_1L[1] / (2 * spi)) * t12_1L
    a3_dn = aU + (b_1L[2] / (2 * spi)) * t12_1L
    aEM_0_pred = Rational(5, 3) * a1_dn + a2_dn + delta_MZ_to_0
    print(f"    {name:24s}: f_0={fmt(f0_val,8):10s} -> 1/a(0)[B,mu12]={fmt(aEM_0_pred,7):9s}, 1/a_s(M_Z)={fmt(a3_dn,7)}")

s_sym, q_sym = sp.symbols('s q', positive=True)
L_sym = log(q_sym)
z1 = 1 / (exp(s_sym * L_sym) - 1)
z2 = exp(-s_sym * L_sym) * (2 - exp(-s_sym * L_sym)) / (1 - exp(-s_sym * L_sym))**2
z3_c = exp(-s_sym * L_sym) / (exp(2 * s_sym * L_sym) - 1)
z3_s = (3 * exp(-2*s_sym*L_sym) - exp(-4*s_sym*L_sym)) / (1 - exp(-2*s_sym*L_sym))**2 * exp(-s_sym*L_sym)
print("\n  Exact symbolic Laurent expansions of discrete q-spectral zeta functions at s=0:")
print(f"    Clock q^n (mult=1)       : {sp.series(z1, s_sym, 0, 2).removeO()}")
print(f"    Q-plane q^n (mult=n+1)   : {sp.series(z2, s_sym, 0, 2).removeO()}")
print(f"    S^2_q Cartan (mult=1)    : {sp.series(z3_c, s_sym, 0, 2).removeO()}")
print(f"    S^2_q Full (mult=2n+1)   : {sp.series(z3_s, s_sym, 0, 2).removeO()}")

# ============================================================================
# PORTAL 2: KINEMATIC TICKS, A_4* LATTICE, & BRING / 4_1 RATIOS
# ============================================================================
print("\n" + "=" * 78)
print("PORTAL 2 (P2a-P2c): KINEMATIC TICKS & DIAGNOSTIC GEOMETRIC RATIOS")
print("=" * 78)
c_bound = Rational(3, 4)
vol_41 = 2 * im(polylog(2, exp(I * spi / 3)))
for name, nu_val in [
    ("P2a(1) nu = 1/2", Rational(1, 2)),
    ("P2a(2) nu = q/(2(q-1)^2)", q0 / (2 * delta_p**2)),
    ("P2a(3) nu = pi q/(q-1)^2", spi * q0 / (delta_p**2)),
    ("P2a(4) nu = 1/(2 hbar_q)", 1 / (2 * hbar_q0)),
    ("P2a(5) nu = pi / hbar_q", spi / hbar_q0),
    ("P2c    Area(Bring)/g = 3 pi [NO DERIV]", 3 * spi),
    ("P2c    4 pi / Vol(4_1) [NO DERIV]", 4 * spi / vol_41),
]:
    bare_a = nu_val / (c_bound * ln_q0)
    print(f"  {name:40s}: nu={fmt(nu_val,7):10s} | 1/a_bare={fmt(bare_a,8)}")

# ============================================================================
# PORTAL 3: ZERO-f_0 ELIMINATION VIA QOU GAUGE UNIFICATION (1L & LR)
# ============================================================================
print("\n" + "=" * 78)
print("PORTAL 3 (P3a-P3b): ZERO-f_0 ELIMINATION FROM thm:generic-qou-completeness #5")
print("=" * 78)
sW_QOU_OS = 1 - (M_W_QOU / M_Z_QOU)**2
for lbl, as_in, sW_in in [
    ("PDG (a_s=0.1180, sW^2=0.23122)", alpha_s_MZ_PDG, sin2_tW_MZ_PDG),
    ("QOU dressed a_s=0.11824 + PDG sW^2", R('0.11824'), sin2_tW_MZ_PDG),
    ("QOU bare-cell a_s=0.11687 + PDG sW^2", R('0.11687'), sin2_tW_MZ_PDG),
    ("QOU dressed a_s + QOU OS 1-M_W^2/M_Z^2", R('0.11824'), sW_QOU_OS),
]:
    aEM_MZ = (Rational(218, 1) / (402 * sW_in - 69)) / as_in
    aEM_0 = aEM_MZ + delta_MZ_to_0
    print(f"  P3a-1 {lbl:42s}: 1/a_EM(0)={fmt(aEM_0,7)} (err={fmt((aEM_0-alpha_inv_codata)/alpha_inv_codata*100,4)}%)")

t_Pl = log(M_Pl / M_Z_PDG)
for lbl, as_in in [("PDG a_s=0.1180", alpha_s_MZ_PDG), ("QOU dressed 0.11824", R('0.11824')), ("QOU bare-cell 0.11687", R('0.11687'))]:
    aU_Pl = 1 / as_in - (b_1L[2] / (2 * spi)) * t_Pl
    a1_MZ = aU_Pl + (b_1L[0] / (2 * spi)) * t_Pl
    a2_MZ = aU_Pl + (b_1L[1] / (2 * spi)) * t_Pl
    aEM_0 = Rational(5, 3) * a1_MZ + a2_MZ + delta_MZ_to_0
    sW_pred = a2_MZ / (Rational(5, 3) * a1_MZ + a2_MZ)
    print(f"  P3a-3 {lbl:22s} at M_Pl: 1/a_U={fmt(aU_Pl,7)} -> 1/a_EM(0)={fmt(aEM_0,7)} ({fmt((aEM_0-alpha_inv_codata)/alpha_inv_codata*100,4)}%), sW^2={fmt(sW_pred,6)}")

b1_LR, b2_LR, b3_LR = Rational(1, 10), Rational(-17, 6), Rational(-7, 1)
for k_exp in [12, 14]:
    M_R = M_Z_QOU * (q0**2 - 1)**(-k_exp)
    t_R = log(M_R / M_Z_PDG)
    sW = sin2_tW_MZ_PDG
    a3 = 1 / alpha_s_MZ_PDG
    c12 = (3 - 8 * sW) / 5
    lhs_const = (c12 / sW) * (a3 + (b_1L[1] - b_1L[2]) * t_R / (2 * spi)) - (b_1L[0] - b_1L[1]) * t_R / (2 * spi)
    coeff_dU = ((b1_LR - b2_LR) - (c12 / sW) * (b2_LR - b3_LR)) / (2 * spi)
    dU = lhs_const / coeff_dU
    t_U = t_R + dU
    aEM_0_LR = (a3 + ((b_1L[1] - b_1L[2]) * t_R + (b2_LR - b3_LR) * dU) / (2 * spi)) / sW + delta_MZ_to_0
    aU_LR = a3 - (b_1L[2] * t_R + b3_LR * dU) / (2 * spi)
    print(f"  P3b LR k={k_exp}: M_R={fmt(M_R,4)} GeV -> mu_U={fmt(M_Z_PDG*exp(t_U),4)} GeV, 1/a_U={fmt(aU_LR,6)} (f_0={fmt(spi/8*aU_LR,6)}), 1/a_EM(0)={fmt(aEM_0_LR,7)}")

# ============================================================================
# PORTAL 4: WRT CS OBSTRUCTION & PARAMETER-FREE POLYLOGARITHMS
# ============================================================================
print("\n" + "=" * 78)
print("PORTAL 4 (P4a-P4b): WRT CS REAL-q_0 OBSTRUCTION & POLYLOGARITHMS")
print("=" * 78)
print(f"  P4a: q_0 = exp(i pi / (k+2)) => k + 2 = i * {fmt(spi / ln_q0, 10)} (purely imaginary, NOT in Z)")
li2_q = polylog(2, q0**(-2))
li3_q = polylog(3, q0**(-2))
rogers_L = li2_q + Rational(1, 2) * log(q0**(-2)) * log(1 - q0**(-2))
print(f"  P4b: Vol(4_1)={fmt(vol_41, 12)}, Li_2(q0^-2)={fmt(li2_q, 12)}, Rogers L={fmt(rogers_L, 12)}, Li_3={fmt(li3_q, 12)}, zeta(3)-Li_3={fmt(zeta(3)-li3_q, 12)}")
print("Done cleanly!")
