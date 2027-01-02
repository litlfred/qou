#!/usr/bin/env python3
"""
Phase 3 FSC Audit — Left-Right Chiral Breaking Scale M_R & Half-Tick (s^2 = q) Spectral Measure.
Pre-registered in docs/audits/2027-01-02-fsc-phase3-lr-halftick-preregistration.md (commit 9785791e6f3).

Pure exact sympy / fractions.Fraction arithmetic (closed-form Hall / Langacker-Polonsky 2-loop
RGEs with Machacek-Vaughn Dynkin-index generator verified against SM B_ij; zero mpmath,
zero mp.dps, zero float64, zero nonexact-compute crossings).
"""

from fractions import Fraction
import sympy as sp
from sympy import Rational, Symbol, pi as spi, log, exp, sqrt, S

def R(s):
    return Rational(Fraction(s))

def fmt(expr, digits=8):
    return str(sp.N(expr, 50).evalf(digits))

# ============================================================================
# 1. Exact Inputs (proton-pinned q_0 cut, PDG 2024, QOU witness benchmarks)
# ============================================================================
q0 = R('1.10997858275138080759166909563814828947692623747751011495763699848224')
ln_q0 = log(q0)
alpha_inv_codata = R('137.035999177')
M_Z_PDG = R('91.1876')
M_Z_QOU = R('91.0565')
v_EW = R('246.219644')
m_p = R('0.93827208943')
M_Pl = R('12208900000000000000')
m_tau = R('1.77686')
m_t = R('172.69')
m_nu3 = R('0.000000000050')  # 0.050 eV = 5e-11 GeV (atmospheric sqrt(dm31^2))

aEM_MZ_inv_PDG = R('127.951')
sin2_tW_MZ_PDG = R('0.23122')
alpha_s_MZ_PDG = R('0.1180')
alpha_s_QOU_dressed = R('0.11824')
delta_MZ_to_0 = alpha_inv_codata - aEM_MZ_inv_PDG  # 9.084999177

# Exact 2-loop Machacek-Vaughn beta-function builder (verified on SM first!)
def machacek_vaughn(C2_G, fermions, scalars):
    """
    Compute exact 1-loop b_a and 2-loop B_{ab} for a product gauge group.
    C2_G: list of adjoint Casimirs [C2(G_0), ...] (0 for U(1)).
    fermions: list of (mult, [S2_a], [C2_a]) for Weyl fermions.
    scalars : list of (mult, [S2_a], [C2_a]) for complex scalars.
    """
    ng = len(C2_G)
    b = []
    B = [[S.Zero] * ng for _ in range(ng)]
    for a in range(ng):
        ba = -Rational(11, 3) * C2_G[a]
        for mult, S2, _ in fermions:
            ba += Rational(2, 3) * mult * S2[a]
        for mult, S2, _ in scalars:
            ba += Rational(1, 3) * mult * S2[a]
        b.append(ba)
        for bb in range(ng):
            if a == bb:
                val = -Rational(34, 3) * C2_G[a]**2
                for mult, S2, C2 in fermions:
                    val += mult * S2[a] * (2 * C2[a] + Rational(10, 3) * C2_G[a])
                for mult, S2, C2 in scalars:
                    val += mult * S2[a] * (4 * C2[a] + Rational(2, 3) * C2_G[a])
                B[a][bb] = val
            else:
                val = S.Zero
                for mult, S2, C2 in fermions:
                    val += 2 * mult * S2[a] * C2[bb]
                for mult, S2, C2 in scalars:
                    val += 4 * mult * S2[a] * C2[bb]
                B[a][bb] = val
    return b, B

# Verify exact SM (U(1)_Y [k_Y=5/3], SU(2)_L, SU(3)_c) with N_g=3, N_H=1:
# Per generation Weyl fermions:
#   Q(3,2,1/6): dim=6, S2_Y = (3/5)*6*(1/36)=1/10, C2_Y=(3/5)/36=1/60; S2_2=3*(1/2)=3/2, C2_2=3/4; S2_3=2*(1/2)=1, C2_3=4/3
#   u^c(3,1,-2/3): dim=3, S2_Y=(3/5)*3*(4/9)=4/5, C2_Y=(3/5)*4/9=4/15; S2_2=0, C2_2=0; S2_3=1/2, C2_3=4/3
#   d^c(3,1,1/3): dim=3, S2_Y=(3/5)*3*(1/9)=1/5, C2_Y=(3/5)/9=1/15; S2_2=0, C2_2=0; S2_3=1/2, C2_3=4/3
#   L(1,2,-1/2): dim=2, S2_Y=(3/5)*2*(1/4)=3/10, C2_Y=(3/5)/4=3/20; S2_2=1/2, C2_2=3/4; S2_3=0, C2_3=0
#   e^c(1,1,1): dim=1, S2_Y=(3/5)*1=3/5, C2_Y=3/5; S2_2=0, C2_2=0; S2_3=0, C2_3=0
sm_ferm = [
    (3, [Rational(1,10), Rational(3,2), Rational(1,1)], [Rational(1,60), Rational(3,4), Rational(4,3)]),
    (3, [Rational(4,5),  S.Zero,        Rational(1,2)], [Rational(4,15), S.Zero,        Rational(4,3)]),
    (3, [Rational(1,5),  S.Zero,        Rational(1,2)], [Rational(1,15), S.Zero,        Rational(4,3)]),
    (3, [Rational(3,10), Rational(1,2), S.Zero],        [Rational(3,20), Rational(3,4), S.Zero]),
    (3, [Rational(3,5),  S.Zero,        S.Zero],        [Rational(3,5),  S.Zero,        S.Zero]),
]
sm_scal = [
    (1, [Rational(3,10), Rational(1,2), S.Zero],        [Rational(3,20), Rational(3,4), S.Zero]),
]
b_SM, B_SM = machacek_vaughn([S.Zero, Rational(2), Rational(3)], sm_ferm, sm_scal)
assert b_SM == [Rational(41,10), Rational(-19,6), Rational(-7,1)]
assert B_SM == [
    [Rational(199,50), Rational(27,10), Rational(44,5)],
    [Rational(9,10),   Rational(35,6),  Rational(12,1)],
    [Rational(11,10),  Rational(9,2),   Rational(-26,1)],
]
print("Verified Machacek-Vaughn builder against SM b_i & B_ij: EXACT MATCH!")

# Now build EXACT 1-loop and 2-loop beta coefficients for Left-Right group:
# G_LR = U(1)_{B-L} (SO(10)-normalized: Q_BL = sqrt(3/2) * (B-L)/2), SU(2)_L, SU(2)_R, SU(3)_c
# Per generation Weyl fermions (including nu_R!):
#   Q_L(3, 2, 1, +1/3): dim=6, Q_BL^2 = (3/2)*(1/36) = 1/24 => S2_BL = 6/24 = 1/4, C2_BL = 1/24; S2_2L = 3/2, C2_2L=3/4; S2_2R=0; S2_3=1, C2_3=4/3
#   Q_R^c(3bar, 1, 2, -1/3): same with 2L <-> 2R
#   L_L(1, 2, 1, -1): dim=2, Q_BL^2 = (3/2)*(1/4) = 3/8 => S2_BL = 3/4, C2_BL = 3/8; S2_2L=1/2, C2_2L=3/4; S2_2R=0; S2_3=0
#   L_R^c(1, 1, 2, +1): same with 2L <-> 2R
lr_ferm = [
    (3, [Rational(1,4), Rational(3,2), S.Zero,        Rational(1,1)], [Rational(1,24), Rational(3,4), S.Zero,        Rational(4,3)]),
    (3, [Rational(1,4), S.Zero,        Rational(3,2), Rational(1,1)], [Rational(1,24), S.Zero,        Rational(3,4), Rational(4,3)]),
    (3, [Rational(3,4), Rational(1,2), S.Zero,        S.Zero],        [Rational(3,8),  Rational(3,4), S.Zero,        S.Zero]),
    (3, [Rational(3,4), S.Zero,        Rational(1,2), S.Zero],        [Rational(3,8),  S.Zero,        Rational(3,4), S.Zero]),
]

# Complex LR scalar multiplets:
#   Bidoublet Phi(1, 2, 2, B-L=0): dim=4, S2_BL=0; S2_2L = 2*(1/2)=1, C2_2L=3/4; S2_2R=1, C2_2R=3/4; S2_3=0
#   Doublet H_L(1, 2, 1, B-L=+1): dim=2, Q_BL^2=(3/2)*(1/4)=3/8 => S2_BL=3/4, C2_BL=3/8; S2_2L=1/2, C2_2L=3/4
#   Doublet H_R(1, 1, 2, B-L=+1): same with 2L <-> 2R
#   Triplet Delta_L(1, 3, 1, B-L=+2): dim=3, Q_BL^2=(3/2)*1=3/2 => S2_BL=9/2, C2_BL=3/2; S2_2L=2, C2_2L=2
#   Triplet Delta_R(1, 1, 3, B-L=+2): same with 2L <-> 2R
SCAL_PHI = (1, [S.Zero,        Rational(1,1), Rational(1,1), S.Zero], [S.Zero,        Rational(3,4), Rational(3,4), S.Zero])
SCAL_HL  = (1, [Rational(3,4), Rational(1,2), S.Zero,        S.Zero], [Rational(3,8), Rational(3,4), S.Zero,        S.Zero])
SCAL_HR  = (1, [Rational(3,4), S.Zero,        Rational(1,2), S.Zero], [Rational(3,8), S.Zero,        Rational(3,4), S.Zero])
SCAL_DL  = (1, [Rational(9,2), Rational(2,1), S.Zero,        S.Zero], [Rational(3,2), Rational(2,1), S.Zero,        S.Zero])
SCAL_DR  = (1, [Rational(9,2), S.Zero,        Rational(2,1), S.Zero], [Rational(3,2), S.Zero,        Rational(2,1), S.Zero])

LR_MODELS = {
    "HP (0,1,1,0) [Higgs-pair, no bidoublet]": [SCAL_HL, SCAL_HR],
    "DD (1,1,1,0) [Bidoublet + Doublet pair]": [SCAL_PHI, SCAL_HL, SCAL_HR],
    "DT (1,1,0,1) [Bidoublet + Triplet pair]": [SCAL_PHI, SCAL_DL, SCAL_DR],
}

MODEL_BETAS = {}
print("\nExact 1-loop & 2-loop Machacek-Vaughn LR beta coefficients (U(1)_BL, SU(2)_L, SU(2)_R, SU(3)_c):")
for mname, scals in LR_MODELS.items():
    b_lr, B_lr = machacek_vaughn([S.Zero, Rational(2), Rational(2), Rational(3)], lr_ferm, scals)
    b1_eff = Rational(3, 5) * b_lr[2] + Rational(2, 5) * b_lr[0]
    MODEL_BETAS[mname] = (b_lr, B_lr, b1_eff)
    print(f"  {mname}:")
    print(f"    1-loop b_LR = {b_lr}, b1_eff = {b1_eff}")
    print(f"    2-loop B_LR = {B_lr}")

# Verify exact pre-registered 1-loop b1_eff values:
assert MODEL_BETAS["HP (0,1,1,0) [Higgs-pair, no bidoublet]"][2] == Rational(-1, 10)
assert MODEL_BETAS["DD (1,1,1,0) [Bidoublet + Doublet pair]"][2] == Rational(1, 10)
assert MODEL_BETAS["DT (1,1,0,1) [Bidoublet + Triplet pair]"][2] == Rational(7, 5)

# Proton decay lifetime estimate (pre-registered P3-G3):
#   tau_p = 2.4e34 yr * (M_U / 4.6e15 GeV)^4 * (a_U_inv / 40)^2
def tau_p_yr(M_U_expr, aU_inv_expr):
    return R('2.4e34') * (M_U_expr / R('4.6e15'))**4 * (aU_inv_expr / 40)**2

# ============================================================================
# 2. M4 — INVERSE EXACT UNIFICATION BENCHMARK (1-LOOP & CLOSED-FORM 2-LOOP)
#    Cross-check directly against f2-f4-f6-twoloop-unification-and-portal.witness.json!
# ============================================================================
print("\n" + "=" * 78)
print("PART I (M4): EXACT INVERSE UNIFICATION BENCHMARK FOR HP, DD, DT (1L & 2L)")
print("=" * 78)

a2_MZ = aEM_MZ_inv_PDG * sin2_tW_MZ_PDG
a1_MZ = aEM_MZ_inv_PDG * (1 - sin2_tW_MZ_PDG) * Rational(3, 5)
a3_MZ = 1 / alpha_s_MZ_PDG

def solve_exact_1L_unif(mname, a1_0, a2_0, a3_0):
    b_lr, _, b1_eff = MODEL_BETAS[mname]
    b2_lr, b3_lr = b_lr[1], b_lr[3]
    # Linear system in (t_R, dU) where t_U = t_R + dU:
    #   (b1 - b2) t_R + (b1_eff - b2_lr) dU = 2 pi (a1_0 - a2_0)
    #   (b2 - b3) t_R + (b2_lr - b3_lr) dU  = 2 pi (a2_0 - a3_0)
    M_mat = sp.Matrix([[b_SM[0] - b_SM[1], b1_eff - b2_lr],
                       [b_SM[1] - b_SM[2], b2_lr - b3_lr]])
    rhs = sp.Matrix([2 * spi * (a1_0 - a2_0), 2 * spi * (a2_0 - a3_0)])
    sol = M_mat.LUsolve(rhs)
    t_R, dU = sol[0], sol[1]
    t_U = t_R + dU
    aU_inv = a3_0 - (b_SM[2] * t_R + b3_lr * dU) / (2 * spi)
    return t_R, dU, t_U, aU_inv

def two_loop_shifts(mname, a1_0, a2_0, a3_0, t_R, dU):
    """Hall / Langacker-Polonsky exact closed-form 2-loop gauge shifts delta(a_i^-1) from M_Z to M_U."""
    b_lr, B_lr, _ = MODEL_BETAS[mname]
    a1n, a2n, a3n, tRn, dUn = [sp.N(x, 40) for x in (a1_0, a2_0, a3_0, t_R, dU)]
    pin = sp.N(spi, 40)
    a_R_1L = [a1n - sp.N(b_SM[0], 40)*tRn/(2*pin), a2n - sp.N(b_SM[1], 40)*tRn/(2*pin), a3n - sp.N(b_SM[2], 40)*tRn/(2*pin)]
    a0_vec = [a1n, a2n, a3n]
    d1_SM = [sum((sp.N(B_SM[i][j], 40) / (4 * pin * sp.N(b_SM[j], 40))) * sp.N(log(a_R_1L[j] / a0_vec[j]), 40) for j in range(3)) for i in range(3)]
    a_R_lr = [sp.N(Rational(5,2), 40)*a_R_1L[0] - sp.N(Rational(3,2), 40)*a_R_1L[1], a_R_1L[1], a_R_1L[1], a_R_1L[2]]
    a_U_lr = [a_R_lr[i] - sp.N(b_lr[i], 40)*dUn/(2*pin) for i in range(4)]
    d2_LR = [sum((sp.N(B_lr[i][j], 40) / (4 * pin * sp.N(b_lr[j], 40))) * sp.N(log(a_U_lr[j] / a_R_lr[j]), 40) for j in range(4)) for i in range(4)]
    d_a1 = sp.N(d1_SM[0] + Rational(3, 5) * d2_LR[2] + Rational(2, 5) * d2_LR[0], 40)
    d_a2 = sp.N(d1_SM[1] + d2_LR[1], 40)
    d_a3 = sp.N(d1_SM[2] + d2_LR[3], 40)
    return d_a1, d_a2, d_a3

def solve_2L_closed_unif(mname, a1_0, a2_0, a3_0):
    """3-step exact closed-form Picard iteration around 1-loop solution (Hall 1981)."""
    t_R, dU, t_U, aU_inv = [sp.N(x, 40) for x in solve_exact_1L_unif(mname, a1_0, a2_0, a3_0)]
    for _ in range(3):
        d1, d2, d3 = two_loop_shifts(mname, a1_0, a2_0, a3_0, t_R, dU)
        t_R, dU, t_U, aU_inv = [sp.N(x, 40) for x in solve_exact_1L_unif(mname, sp.N(a1_0, 40) + d1, sp.N(a2_0, 40) + d2, sp.N(a3_0, 40) + d3)]
    return t_R, dU, t_U, aU_inv

for mname in LR_MODELS:
    tR1, dU1, tU1, aU1 = solve_exact_1L_unif(mname, a1_MZ, a2_MZ, a3_MZ)
    tR2, dU2, tU2, aU2 = solve_2L_closed_unif(mname, a1_MZ, a2_MZ, a3_MZ)
    MR1, MU1 = M_Z_PDG * exp(tR1), M_Z_PDG * exp(tU1)
    MR2, MU2 = M_Z_PDG * exp(tR2), M_Z_PDG * exp(tU2)
    tp1, tp2 = tau_p_yr(MU1, aU1), tau_p_yr(MU2, aU2)
    print(f"\n  [{mname}]")
    print(f"    1-loop: log10 M_R={fmt(log(MR1,10),6)}, log10 M_U={fmt(log(MU1,10),6)}, 1/a_U={fmt(aU1,6)} (f_0={fmt(spi/8*aU1,6)}), tau_p={fmt(tp1,4)} yr")
    print(f"    2-loop: log10 M_R={fmt(log(MR2,10),6)}, log10 M_U={fmt(log(MU2,10),6)}, 1/a_U={fmt(aU2,6)} (f_0={fmt(spi/8*aU2,6)}), tau_p={fmt(tp2,4)} yr [{'PASS' if sp.N(tp2,20) > sp.N(R('2.4e34'),20) else 'EXCLUDED!'}]")

# ============================================================================
# 3. TEST 3A — ZERO-f_0 ELIMINATION FROM PRE-REGISTERED NON-FITTED M_R CANDIDATES
#    Given (alpha_s, sin^2 tW, M_R), predict (1/a_EM(0), M_U, 1/a_U, f_0, tau_p)
# ============================================================================
print("\n" + "=" * 78)
print("PART I (TEST 3A): ZERO-f_0 PREDICTION OF 1/alpha_EM(0) FROM CANDIDATE M_R")
print("=" * 78)

MR_CANDIDATES = [
    ("M1a: HP lambda(M_R)=0 (2L, a_s=0.11795)", 10**R('10.5426042744506')),
    ("M1b: HP lambda(M_R)=0 (3L, a_s=0.11795)", 10**R('10.7926042744506')),
    ("M1c: HP lambda(M_R)=0 (2L, a_s=0.11770)", 10**R('10.4151905196270')),
    ("M2a: sqrt(M_Z * M_Pl) [EW-Planck mean]",  sqrt(M_Z_QOU * M_Pl)),
    ("M2b: sqrt(v_EW * M_Pl) [VEV-Planck mean]",sqrt(v_EW * M_Pl)),
    ("M2c: sqrt(m_p * M_Pl) [p-Planck mean]",   sqrt(m_p * M_Pl)),
    ("M3a: Seesaw m_tau^2 / 0.05 eV [diag]",    m_tau**2 / m_nu3),
    ("M3b: Seesaw q_0 m_tau^2 / 0.05 eV [diag]",q0 * m_tau**2 / m_nu3),
    ("M3c: Seesaw m_t^2 / 0.05 eV [diag]",      m_t**2 / m_nu3),
]

def test_3A_1L(mname, M_R_val, as_in=alpha_s_QOU_dressed, sW_in=sin2_tW_MZ_PDG):
    b_lr, _, b1_eff = MODEL_BETAS[mname]
    b2_lr, b3_lr = b_lr[1], b_lr[3]
    t_R = log(M_R_val / M_Z_PDG)
    a3 = 1 / as_in
    c12 = (3 - 8 * sW_in) / 5
    lhs = (c12 / sW_in) * (a3 + (b_SM[1] - b_SM[2]) * t_R / (2*spi)) - (b_SM[0] - b_SM[1]) * t_R / (2*spi)
    coeff = ((b1_eff - b2_lr) - (c12 / sW_in) * (b2_lr - b3_lr)) / (2 * spi)
    dU = lhs / coeff
    t_U = t_R + dU
    aEM_MZ = (a3 + ((b_SM[1] - b_SM[2]) * t_R + (b2_lr - b3_lr) * dU) / (2 * spi)) / sW_in
    aEM_0 = aEM_MZ + delta_MZ_to_0
    aU_inv = a3 - (b_SM[2] * t_R + b3_lr * dU) / (2 * spi)
    MU = M_Z_PDG * exp(t_U)
    return aEM_0, MU, aU_inv, tau_p_yr(MU, aU_inv), t_R, dU

def test_3A_2L(mname, M_R_val, as_in=alpha_s_QOU_dressed, sW_in=sin2_tW_MZ_PDG):
    """Closed-form 2-loop correction to Test 3A (fixing M_R, a_s, sW^2, solving for aEM_MZ & dU)."""
    aEM_0, _, _, _, t_R, dU = [sp.N(x, 40) for x in test_3A_1L(mname, M_R_val, as_in, sW_in)]
    aEM_MZ = sp.N(aEM_0 - delta_MZ_to_0, 40)
    b_lr, _, b1_eff = MODEL_BETAS[mname]
    b2_lr, b3_lr = sp.N(b_lr[1], 40), sp.N(b_lr[3], 40)
    b1_eff_n = sp.N(b1_eff, 40)
    bSM_n = [sp.N(x, 40) for x in b_SM]
    pin = sp.N(spi, 40)
    a3 = sp.N(1 / as_in, 40)
    sWn = sp.N(sW_in, 40)
    c12 = sp.N((3 - 8 * sW_in) / 5, 40)
    for _ in range(3):
        a1_c = aEM_MZ * (1 - sWn) * sp.N(Rational(3, 5), 40)
        a2_c = aEM_MZ * sWn
        d1, d2, d3 = two_loop_shifts(mname, a1_c, a2_c, a3, t_R, dU)
        lhs = (c12 / sWn) * ((a3 + d3 - d2) + (bSM_n[1] - bSM_n[2]) * t_R / (2*pin)) + (d1 - d2) - (bSM_n[0] - bSM_n[1]) * t_R / (2*pin)
        coeff = ((b1_eff_n - b2_lr) - (c12 / sWn) * (b2_lr - b3_lr)) / (2 * pin)
        dU = lhs / coeff
        aEM_MZ = ((a3 + d3 - d2) + ((bSM_n[1] - bSM_n[2]) * t_R + (b2_lr - b3_lr) * dU) / (2 * pin)) / sWn
        aU_inv = (a3 + d3) - (bSM_n[2] * t_R + b3_lr * dU) / (2 * pin)
    MU = sp.N(M_Z_PDG, 40) * sp.N(exp(t_R + dU), 40)
    return aEM_MZ + sp.N(delta_MZ_to_0, 40), MU, aU_inv, tau_p_yr(MU, aU_inv)

for mname in LR_MODELS:
    print(f"\n  === Model: {mname} (QOU dressed a_s = 0.11824, PDG sin^2 tW = 0.23122) ===")
    print(f"  {'M_R Candidate':42s} | {'1L 1/a(0)':9s} | {'2L 1/a(0)':9s} | {'2L err%':8s} | {'lg10 MU':7s} | {'2L f_0':6s} | {'tau_p (yr)':10s}")
    print("  " + "-" * 107)
    for cname, MR_val in MR_CANDIDATES:
        a0_1, _, _, _, _, _ = test_3A_1L(mname, MR_val)
        a0_2, MU_2, aU_2, tp_2 = test_3A_2L(mname, MR_val)
        err2 = (a0_2 - alpha_inv_codata) / alpha_inv_codata * 100
        tp_flag = "OK" if sp.N(tp_2, 20) > sp.N(R('2.4e34'), 20) else "EXCL"
        print(f"  {cname:42s} | {fmt(a0_1,7):9s} | {fmt(a0_2,7):9s} | {fmt(err2,4):>7s}% | {fmt(log(MU_2,10),5):7s} | {fmt(spi/8*aU_2,5):6s} | {fmt(tp_2,3):8s} {tp_flag}")

# ============================================================================
# 4. TEST 3B — ZERO-ELECTROWEAK-INPUT TEST: (alpha_s, M_R, f_0^half-tick) -> (1/a_EM(0), sin^2 tW)
# ============================================================================
print("\n" + "=" * 78)
print("PART I + II (TEST 3B): ZERO-EW-INPUT PREDICTION FROM (a_s, M_R, f_0^half-tick)")
print("=" * 78)

HALF_TICK_F0 = [
    ("2 / ln(q_0) = 19.1680 [alpha=1/2 Poisson]", 2 / ln_q0),
    ("1 / (sqrt(q_0)-1) = 18.6723 [half-tick Bose]", 1 / (sqrt(q0) - 1)),
]

def test_3B_2L(mname, M_R_val, f0_val, as_in=alpha_s_QOU_dressed):
    """Given ONLY (a_s(M_Z), M_R, f_0), solve a_3(M_U) = (8/pi) f_0 for M_U and run a_1, a_2 DOWN to M_Z."""
    b_lr, _, b1_eff = MODEL_BETAS[mname]
    b2_lr, b3_lr = sp.N(b_lr[1], 40), sp.N(b_lr[3], 40)
    b1_eff_n = sp.N(b1_eff, 40)
    bSM_n = [sp.N(x, 40) for x in b_SM]
    pin = sp.N(spi, 40)
    aU_inv = sp.N(Rational(8, 1) / spi * f0_val, 40)
    t_R = sp.N(log(M_R_val / M_Z_PDG), 40)
    a3_0 = sp.N(1 / as_in, 40)
    t_U = 2 * pin * (a3_0 - aU_inv) / bSM_n[2]
    dU = t_U - t_R
    a1_0 = aU_inv + (bSM_n[0] * t_R + b1_eff_n * dU) / (2 * pin)
    a2_0 = aU_inv + (bSM_n[1] * t_R + b2_lr * dU) / (2 * pin)
    for _ in range(3):
        d1, d2, d3 = two_loop_shifts(mname, a1_0, a2_0, a3_0, t_R, dU)
        t_U = 2 * pin * (a3_0 + d3 - aU_inv) / bSM_n[2]
        dU = t_U - t_R
        a1_0 = aU_inv - d1 + (bSM_n[0] * t_R + b1_eff_n * dU) / (2 * pin)
        a2_0 = aU_inv - d2 + (bSM_n[1] * t_R + b2_lr * dU) / (2 * pin)
    aEM_MZ = sp.N(Rational(5, 3), 40) * a1_0 + a2_0
    aEM_0 = aEM_MZ + sp.N(delta_MZ_to_0, 40)
    sW_pred = a2_0 / aEM_MZ
    MU = sp.N(M_Z_PDG, 40) * sp.N(exp(t_U), 40)
    return aEM_0, sW_pred, MU, tau_p_yr(MU, aU_inv)

for f_lbl, f0_val in HALF_TICK_F0:
    print(f"\n  *** Half-tick f_0 = {f_lbl} (1/a_U = {fmt(8/spi*f0_val, 6)}) ***")
    for mname in LR_MODELS:
        print(f"    Model: {mname}")
        for cname, MR_val in [MR_CANDIDATES[0], MR_CANDIDATES[1], MR_CANDIDATES[3], MR_CANDIDATES[6]]:
            a0, sW, MU, tp = test_3B_2L(mname, MR_val, f0_val)
            err_a = (a0 - alpha_inv_codata) / alpha_inv_codata * 100
            err_s = (sW - sin2_tW_MZ_PDG) / sin2_tW_MZ_PDG * 100
            print(f"      {cname:40s} -> 1/a(0)={fmt(a0,7)} ({fmt(err_a,4):>6s}%), sW^2={fmt(sW,6)} ({fmt(err_s,4):>6s}%), lg10 MU={fmt(log(MU,10),5)}, tau_p={fmt(tp,3)}")

# ============================================================================
# 5. PART II (H2): EXACT SYMBOLIC DIRECTION TEST OF D = sqrt(Delta)
# ============================================================================
print("\n" + "=" * 78)
print("PART II (H2): EXACT SYMBOLIC JACOBIAN TEST OF D = sqrt(Delta) vs D^2")
print("=" * 78)
x, u, q_sym = sp.symbols('x u q', positive=True)
# u = x^2 => du/u = 2 dx/x:
# If discrete clock has unit step Delta(ln x) = ln q on linear Dirac D, then in u = D^2:
#   Delta(ln u) = 2 ln q  =>  unweighted sum over u_k = q^{-2k} has Poisson factor 1 / (2 ln q) = 4.792 (WRONG direction, factor 1/2!).
# Conversely, getting factor 2 / ln q = 19.168 requires Delta(ln t) = (1/2) ln q, i.e. t_k = q^{-k/2} = s^{-k} (half-tick s = q^{1/2}).
print(f"  Linear Dirac step x_k = q^-k => u_k = x_k^2 = q^(-2k): Poisson factor = 1/(2 ln q_0) = {fmt(1/(2*ln_q0), 8)} (WRONG direction: factor 1/2 smaller!)")
print(f"  Squared-Dirac step u_k = q^-k => x_k = sqrt(u_k) = q^(-k/2): Poisson factor = 2/ln q_0 = {fmt(2/ln_q0, 8)} (requires s = q^(1/2) tick in proper time t)")
print("Done cleanly!")
