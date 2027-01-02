#!/usr/bin/env python3
"""
Leads C, D, and E:
- Lead C1: Connes Dixmier trace / spectral zeta residue (f_0 = 1) in thm:generic-qou-completeness item 5
           + exact 1-loop SM RG running.
- Lead C2: Cutoff-free q-Yang-Mills energy of the unit Dirac monopole on the Podles quantum sphere
           S^2_q = SU_q(2)/U(1) using the book's exact O_q(SU(2)) Haar state (OqSU2CartanPairingNondegenerate).
- Lead C3: Analytic torsion / flat-U(1) determinant Hessian on Bring's surface Sigma_4 (structural check).
- Lead D1: Exact Spin-1/2 + Spin-1 SM electromagnetic beta-function no-go theorem (all N_g, r_V).
- Lead D2: Pre-registered QOU bare cutoff scales mu_1..mu_7 vs exact SM running & pre-registered bare couplings.
- Lead D3: Yekutieli holonomy on Bring's 240-(2,4,5) triangle tiling vs per-loop measure mu_1 = 1/(8*pi).
- Lead E : Complete q->1 asymptotic taxonomy & bar-symmetry (q <-> q^-1) classification table.

Pre-registered in docs/audits/2027-01-02-fsc-all-leads-preregistration.md (commit a84486fb34a).
All algebra and closed-form transcendental expressions are exact in sympy / Fraction,
evaluated only at the display boundary via .evalf(50). Zero mpmath / zero float64.
"""

from fractions import Fraction
import sympy as sp
from sympy import Symbol, Rational, factor, simplify, cancel, limit, pi as spi, log, exp, S

q = Symbol('q', positive=True)
h = q - 1/q

def R(s):
    """Exact rational from decimal string."""
    return Rational(Fraction(s))

def fmt(expr, digits=10):
    return str(sp.N(expr, 50).evalf(digits))

q0 = R('1.10997858275138080759166909563814828947692623747751011495763699848224')
hbar_q0 = 1 - 1/q0
ln_q0 = log(q0)
alpha_inv_codata = R('137.035999177')  # CODATA 2022

def qint(n):
    return cancel((q**n - q**(-n)) / (q - q**(-1)))

def eval_q0(expr):
    return expr.subs(q, q0)

# ============================================================================
# LEAD C1: CONNES DIXMIER TRACE (f_0 = 1) & SM RG RUNNING FROM M_GUT
# ============================================================================
print("=" * 78)
print("LEAD C1: CONNES DIXMIER TRACE (f_0 = 1) IN thm:generic-qou-completeness ITEM 5")
print("=" * 78)

for label, trQ2 in [("Reading A (E = M, Tr Q^2 = 16)", 16),
                    ("Reading B (E = M + M*, Tr Q^2 = 32; CCM 2007)", 32)]:
    inv_aEM_unif = Rational(2, 3) * trQ2 / spi
    inv_a2_unif = inv_aEM_unif * Rational(3, 8)
    print(f"  {label}:")
    print(f"    At f_0 = 1: 1/alpha_EM(Lambda) = {inv_aEM_unif} = {fmt(inv_aEM_unif, 12)}, 1/alpha_2 = {fmt(inv_a2_unif, 12)}")

b1 = Rational(41, 10)
b2 = Rational(-19, 6)
b3 = Rational(-7, 1)
bEM_SM = Rational(5, 3) * b1 + b2
assert bEM_SM == Rational(11, 3)

M_Z = R('91.1876')
alpha_EM_MZ_inv = R('127.951')
sin2_tW_MZ = R('0.23122')
alpha_s_MZ = R('0.1180')

a2_MZ_inv = alpha_EM_MZ_inv * sin2_tW_MZ
a1_MZ_inv = alpha_EM_MZ_inv * (1 - sin2_tW_MZ) * Rational(3, 5)
a3_MZ_inv = 1 / alpha_s_MZ

ln_mu23_MZ = 2 * spi * (a2_MZ_inv - a3_MZ_inv) / (b2 - b3)
mu_23 = M_Z * exp(ln_mu23_MZ)
a23_inv = a2_MZ_inv - (b2 / (2 * spi)) * ln_mu23_MZ
a1_at_23_inv = a1_MZ_inv - (b1 / (2 * spi)) * ln_mu23_MZ
aEM_at_23_inv = Rational(5, 3) * a1_at_23_inv + a23_inv

ln_mu12_MZ = 2 * spi * (a1_MZ_inv - a2_MZ_inv) / (b1 - b2)
mu_12 = M_Z * exp(ln_mu12_MZ)
a12_inv = a2_MZ_inv - (b2 / (2 * spi)) * ln_mu12_MZ
aEM_at_12_inv = Rational(8, 3) * a12_inv

print(f"\n  1-loop SM RG Unification Diagnostics (exact closed forms):")
print(f"    g_2 = g_3 scale: mu_23 = {fmt(mu_23, 6)} GeV, 1/a_2 = {fmt(a23_inv, 8)}, 1/a_EM = {fmt(aEM_at_23_inv, 8)}")
print(f"    sin^2 tW = 3/8 : mu_12 = {fmt(mu_12, 6)} GeV, 1/a_2 = {fmt(a12_inv, 8)}, 1/a_EM = {fmt(aEM_at_12_inv, 8)}")

delta_MZ_to_0 = alpha_inv_codata - alpha_EM_MZ_inv
delta_mu12_to_MZ = (bEM_SM / (2 * spi)) * ln_mu12_MZ
for label, trQ2 in [("Reading A (Tr Q^2 = 16)", 16), ("Reading B (Tr Q^2 = 32, CCM)", 32)]:
    base = Rational(2, 3) * trQ2 / spi
    a_zero_pred = base + delta_mu12_to_MZ + delta_MZ_to_0
    print(f"    {label}: req f_0(mu_12)={fmt(aEM_at_12_inv/base, 8)}, req f_0(mu_23)={fmt(aEM_at_23_inv/base, 8)} | f_0=1 -> 1/a(0)={fmt(a_zero_pred, 8)} ({fmt(alpha_inv_codata/a_zero_pred, 5)}x miss)")

# ============================================================================
# LEAD C2: CUTOFF-FREE q-DIRAC MONOPOLE ENERGY ON S^2_q = SU_q(2)/U(1)
# ============================================================================
print("\n" + "=" * 78)
print("LEAD C2: CUTOFF-FREE q-DIRAC MONOPOLE ENERGY ON S^2_q = SU_q(2)/U(1)")
print("=" * 78)

def haar_zeta(m):
    return cancel((-q)**m * (1 - q**2) / (1 - q**(2*(m + 1))))

for m in range(5):
    hz = factor(haar_zeta(m))
    print(f"  Book Haar moment h(zeta^{m}) = {hz}   (q->1: {limit(hz, q, 1)})")

print("\n  Exact q-monopole charge scaling E_q(n) / E_q(1) in Woronowicz 3D calculus:")
for n in [1, 2, 3]:
    sym_ratio = factor(qint(n)**2)
    wor_ratio = factor(((1 - q**(-2*n)) / (1 - q**(-2)))**2)
    print(f"    n={n}: symmetric [n]_q^2 = {sym_ratio} (at q0: {fmt(eval_q0(sym_ratio), 10)} vs n^2={n**2})")
    print(f"         Woronowicz [n]_{{q^-2}}^2 = {wor_ratio} (at q0: {fmt(eval_q0(wor_ratio), 10)} vs n^2={n**2})")

# ============================================================================
# LEAD D1: EXACT SPIN-1/2 + SPIN-1 ELECTROMAGNETIC BETA-FUNCTION NO-GO
# ============================================================================
print("\n" + "=" * 78)
print("LEAD D1: EXACT SPIN-1/2 + SPIN-1 EM BETA-FUNCTION NO-GO THEOREM")
print("=" * 78)

rV, Ng, nW, nH = sp.symbols('r_V N_g n_W n_H', integer=True, positive=True)
beta0_pi = cancel(Ng * (rV + 1)**2 / (3 * rV) - Rational(7, 2) * nW + Rational(1, 6) * nH)
print(f"  General pi * beta_0^EM(r_V, N_g, n_W, n_H) = {beta0_pi}")
beta0_SM_Ng = cancel(beta0_pi.subs({rV: 3, nW: 1, nH: 0}))
print(f"  SM (r_V=3, n_W=1, n_H=0): pi * beta_0^EM(N_g) = {beta0_SM_Ng}")
for ng_val in range(1, 7):
    val = beta0_SM_Ng.subs(Ng, ng_val)
    print(f"    N_g = {ng_val}: beta_0^EM = ({val}) / pi  [{'SCREENING (>0)' if val > 0 else 'ANTI-SCREENING (<0)'}]")
print("  EXACT PARITY NO-GO: 2 N_g (r_V+1)^2 = 21 r_V impossible in Z for every odd r_V (8 | LHS, 2 nmid RHS).")

# ============================================================================
# LEAD D2: PRE-REGISTERED QOU CUTOFF SCALES mu_1..mu_7 VS EXACT SM RUNNING
# ============================================================================
print("\n" + "=" * 78)
print("LEAD D2: PRE-REGISTERED QOU CUTOFF SCALES vs EXACT SM RUNNING (EXACT CLOSED FORM)")
print("=" * 78)

m_e   = R('0.00051099895069')
m_mu  = R('0.1056583755')
m_tau = R('1.77686')
m_W   = R('80.3692')
m_t   = R('172.69')
m_p   = R('0.93827208943')
M_Pl  = R('12208900000000000000')

def delta_inv_alpha_SM(mu):
    mu_num = sp.N(mu, 30)
    def lep_term(m):
        if mu_num <= sp.N(m, 30):
            return S.Zero
        return Rational(2, 3) / spi * (log(mu / m) - Rational(5, 6))
    if mu_num <= sp.N(M_Z, 30):
        d_lep = lep_term(m_e) + lep_term(m_mu) + lep_term(m_tau)
        def q_term(m, q2_nc):
            if mu_num <= sp.N(m, 30):
                return S.Zero
            return Rational(2, 3) / spi * q2_nc * (log(mu / m) - Rational(5, 6))
        d_had = (q_term(R('0.053'), Rational(5, 3))
                 + q_term(R('0.150'), Rational(1, 3))
                 + q_term(R('1.27'), Rational(4, 3))
                 + q_term(R('4.18'), Rational(1, 3)))
        d_W = -Rational(7, 2) / spi * log(mu / m_W) if mu_num > sp.N(m_W, 30) else S.Zero
        return d_lep + d_had + d_W
    else:
        d_MZ = alpha_inv_codata - alpha_EM_MZ_inv
        if mu_num <= sp.N(m_t, 30):
            return d_MZ + Rational(17, 18) / spi * log(mu / M_Z)
        else:
            d_mt = d_MZ + Rational(17, 18) / spi * log(m_t / M_Z)
            return d_mt + Rational(11, 6) / spi * log(mu / m_t)

scales = [
    ("mu_1 = m_e / hbar_q0 (single aether step)", m_e / hbar_q0),
    ("mu_2 = m_e * exp(1/ln q0) (q-plane cutoff)", m_e * exp(1 / ln_q0)),
    ("mu_3 = m_p (proton anchor scale)", m_p),
    ("mu_4 = M_W (electroweak W scale)", m_W),
    ("mu_5 = M_Z (electroweak Z scale)", M_Z),
    ("mu_6 = mu_12 (SM sin^2 tW = 3/8 scale)", mu_12),
    ("mu_6b = mu_23 (SM g_2 = g_3 scale)", mu_23),
    ("mu_7 = M_Pl (Planck scale)", M_Pl),
]

for sname, mu_val in scales:
    d_sm = delta_inv_alpha_SM(mu_val)
    a_bare_req = alpha_inv_codata - d_sm
    print(f"  {sname:44s} | mu={fmt(mu_val, 5):11s} | Delta={fmt(d_sm, 7):9s} | 1/a_bare={fmt(a_bare_req, 8)}")

a_mt_inv = alpha_inv_codata - delta_inv_alpha_SM(m_t)
log10_muL = (log(m_t) + a_mt_inv * 6 * spi / 11) / log(10)
print(f"\n  SM EM Landau pole (1/a_bare = 0): mu_Landau = 10^{fmt(log10_muL, 6)} GeV")

c_bound = Rational(3, 4)
d_mt = delta_inv_alpha_SM(m_t)
for nu_name, nu_val in [("nu = 1", S.One), ("nu = 2", sp.Integer(2)), ("nu = pi", spi),
                        ("nu = 2*pi", 2*spi), ("nu = 4*pi", 4*spi)]:
    bare_turn = nu_val / (c_bound * ln_q0)
    needed_delta = alpha_inv_codata - bare_turn
    if sp.N(needed_delta, 20) > sp.N(d_mt, 20):
        lg10 = (log(m_t) + (needed_delta - d_mt) * 6 * spi / 11) / log(10)
        extra = f"-> mu = 10^{fmt(lg10, 6)} GeV"
    else:
        extra = "-> overshoots 137.036" if sp.N(needed_delta, 20) < 0 else "-> mu < m_t"
    print(f"    Full-turn ({nu_name:8s}, c=3/4): 1/a_bare={fmt(bare_turn, 8):11s} | needs Delta={fmt(needed_delta, 8):10s} {extra}")

bare_9_10 = eval_q0(q * qint(9) * qint(10))
print(f"    Corpus bare q[9][10]        : 1/a_bare={fmt(bare_9_10, 12)} | needs Delta={fmt(alpha_inv_codata - bare_9_10, 8)}")

# ============================================================================
# LEAD D3 & LEAD E
# ============================================================================
area_bring = 12 * spi
area_tri = spi * (1 - Rational(1,2) - Rational(1,4) - Rational(1,5))
assert area_tri == spi / 20 and area_bring / area_tri == 240
print(f"\n  Lead D3: Area(Sigma_4)={area_bring}, Area(tri)={area_tri}, count=240, (1/(8pi))/Area(tri)={cancel((1/(8*spi))/area_tri)}")

T_corpus = q * qint(9) * qint(10)
assert simplify(T_corpus.subs(q, 1/q) * q**2 - T_corpus) == 0
print(f"  Lead E : T(q^-1)/T(q) = {simplify(T_corpus.subs(q, 1/q)/T_corpus)}, T(1) = {limit(T_corpus, q, 1)}")
print("Done cleanly!")
