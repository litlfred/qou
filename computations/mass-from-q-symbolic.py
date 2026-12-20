#!/usr/bin/env python3
"""
Symbolic Skein polynomial derivation from the substrate parameter q.

Keeps q symbolic as long as possible using sympy, then evaluates
at q₀ derived from CODATA.  The full chain:

    Vol(4_1), m_μ/m_e  →  ℏ_q  →  q  →  HA, E_×  →  transfer matrices
    →  V̂_i(q)  →  P_p(q), P_n(q)  →  Borromean mass scale 𝔪(𝔅₃)

Two computations:

  (A) Direct topological mass (per-knot formula):
        𝔪(K) = Vol(K) / ℏ_q²
      Applied to the Borromean link for the nucleon mass scale.

  (B) Transfer matrix Skein polynomials P_p(q), P_n(q):
      Encode the combinatorial crossing structure of proton/neutron.
      Used in Q-value spectral decomposition (log ratio of P).

Crossing coefficients for A=3 (proton/neutron):
    uu → (c=1, d=0)          σ          det(T) = −1  ✓  (group element)
    dd → (c=1, d=-HA)        σ⁻¹        det(T) = −1  ✓  (group element)
    ud → (c=1, d=-HA/2)      ½(σ+σ⁻¹)   (algebraic average, not group element)

    where HA = q − q⁻¹.  This matches hecke_division.py and
    the Lean formalization HeckeH3.lean.

Transfer matrix:
    T(c,d) = [[c·HA + d,  c],
              [c,          d]]     where HA = q - q⁻¹

Markov-traced volume at generator σ_i (second-row readout,
prop:skein-polynomial-transfer-matrix; owner ruling 2026-12-11):
    X_i = a_i σ_i + b_i with (a_i, b_i) = (M[1,0], M[1,1])
    V̂_i = z·M[1,0] + M[1,1]      where z = q³/(q²+1)  (convention D)
    Single crossing: V̂(pp) = z, V̂(nn) = z − HA = 1/(q(q²+1)),
    V̂(mix) = z − HA/2.  These are the Markov traces of σ, σ⁻¹, ½(σ+σ⁻¹).

Skein polynomial (used in Q-value spectral decomposition):
    P_N(q) = ∏_i V̂_i(q)

Usage:
    cd computations
    python3 mass-from-q-symbolic.py

References:
    [kock2004] https://doi.org/10.1017/CBO9780511615443
    [jones1985] https://doi.org/10.1090/S0273-0979-1985-15304-2
    [rosso-jones1993] https://doi.org/10.1016/0022-4049(93)90022-K
"""

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import math
import sys
import os
import json as _json
from pathlib import Path as _Path
from mpmath import mp, mpf
from qou_substrate.precision import set_compute_dps

# Working precision for the whole producer.  Without this mp.dps is the
# mpmath default (15), so every mpf below is a 53-bit value and serialises
# as its binary64 expansion (the float64-padding ratchet).
set_compute_dps()

import sympy as sp
from sympy import sqrt, Rational, simplify, expand, factor, Matrix, latex

# ── Import numerical values from canonical sources ───────────────
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from witness_polynomial import expose_polynomial  # noqa: E402

from q_parameter import (
    VOL_FIGURE_EIGHT, VOL_FIGURE_EIGHT_ERR,
    MASS_RATIO_MU_E, MASS_RATIO_MU_E_ERR,
    Q as Q0, Q_ERR,
    HBAR_Q as HBAR_Q0, HBAR_Q_SQ as HBAR_Q_SQ0,
    HA as HA0, HA_ERR,
    E_CROSS as E_CROSS0, E_CROSS_ERR,
    S_SKEIN as S_SKEIN0, S_SKEIN_ERR,
    TWO_Q as TWO_Q0, TWO_Q_ERR,
    Q_INV as Q_INV0, Q_INV_ERR,
    HBAR_Q_SQ_MP, VOL_4_1_MP, MASS_RATIO_MU_E_STR,
    HBAR_Q_MP, HA_MP, E_CROSS_MP, S_SKEIN_MP,
)
from closed_form_tau_M import markov_z  # noqa: E402 — canonical convention-D z
from q_parameter import Q_MP as Q0_MP  # noqa: E402 — mpf pin, not the f64 cast
from experimental_constants import (
    M_E_MEV, M_E_MEV_ERR,
    M_P_MEV_ERR,
    M_N_MEV_ERR,
    M_N_MINUS_P_MEV, M_N_MINUS_P_MEV_ERR,
    VOL_BORROMEAN, VOL_BORROMEAN_ERR,
    rel_err, prop_power, prop_power_rel,
)
from witness_base import WitnessBuilder
from qou_substrate.precision import f64_repr_strings  # noqa: E402
from codata_constants import M_P_MEV_VALIDATION, M_N_MEV_VALIDATION  # noqa: E402


# ═══════════════════════════════════════════════════════════════════
# §1  SYMBOLIC SETUP
# ═══════════════════════════════════════════════════════════════════

q = sp.Symbol('q', positive=True)
q_inv = 1 / q
q_half = sqrt(q)
q_half_inv = 1 / sqrt(q)

# Fundamental symbolic quantities
hbar_q = 1 - q_inv                          # ℏ_q = 1 - q⁻¹
HA = q - q_inv                              # Hecke amplitude
s = q_half - q_half_inv                     # Skein amplitude
z = q**3 / (q**2 + 1)                      # Markov parameter, convention D (= markov_z; C excised 2026-08-09)
E_cross = HA / 2                            # Crossing energy

# Symbolic Vol(4_1) and m_μ/m_e (kept as symbols for display)
V41 = sp.Symbol('V_{4_1}', positive=True)
R_mu_e = sp.Symbol('R_{\\mu/e}', positive=True)

# The defining relation: R_mu_e = V41 / hbar_q^2
# => hbar_q^2 = V41 / R_mu_e
# => hbar_q = sqrt(V41 / R_mu_e)
# => q = 1 / (1 - sqrt(V41 / R_mu_e))
hbar_q_from_data = sp.sqrt(V41 / R_mu_e)
q_from_data = 1 / (1 - hbar_q_from_data)


# ═══════════════════════════════════════════════════════════════════
# §2  TRANSFER MATRIX CONSTRUCTION (symbolic in q)
# ═══════════════════════════════════════════════════════════════════

def symbolic_transfer_matrix(c, d):
    """Build the 2x2 transfer matrix T(c,d) symbolically.

    T(c,d) = [[c·(q - q⁻¹) + d,  c],
              [c,                  d]]
    """
    return Matrix([
        [expand(c * HA + d), c],
        [c,                  d],
    ])


def markov_traced_volume(M):
    """Markov-traced volume, second-row readout: V̂ = z·M[1,0] + M[1,1].

    X_i = a_i σ_i + b_i with (a_i, b_i) the second row of M_i
    (prop:skein-polynomial-transfer-matrix, Lean SkeinTransfer.chain_readout).
    The first-column readout z·M[0,0] + M[1,0] used before 2026-12-11 counted
    one crossing too many (owner ruling 2026-12-11).
    """
    return expand(z * M[1, 0] + M[1, 1])


# Crossing coefficients for quark types (u = proton-like, d = neutron-like)
# These map directly to the nuclear crossing types:
#   uu ↔ pp:  c = 1,  d = 0        (σ)
#   dd ↔ nn:  c = 1,  d = -HA      (σ⁻¹ = σ − (q−q⁻¹))
#   ud ↔ mix: c = 1,  d = -HA/2    (½(σ + σ⁻¹))
#
# This matches hecke_division.py and the Lean formalization in HeckeH3.lean.
# The old form (q², −q·s) broke unimodularity (det ≠ −1).

CROSSING_COEFFS = {
    ('u', 'u'): (sp.Integer(1), sp.Integer(0)),
    ('d', 'd'): (sp.Integer(1), -(q - 1/q)),
    ('u', 'd'): (sp.Integer(1), -(q - 1/q) / 2),
    ('d', 'u'): (sp.Integer(1), -(q - 1/q) / 2),
}


def build_generator_volume(i, ordering):
    """Compute V̂_i(q) for generator σ_i in a baryon with given quark ordering.

    For A quarks, generator σ_i interacts quark i with quarks i+1, ..., A-1.
    The transfer matrix at σ_i is M_i = ∏_{j=i+1}^{A-1} T(c_{ij}, d_{ij}).
    The traced volume is V̂_i = z·M_i[1,0] + M_i[1,1] (second row).
    """
    A = len(ordering)
    M = sp.eye(2)
    for j in range(i + 1, A):
        c, d = CROSSING_COEFFS[(ordering[i], ordering[j])]
        T = symbolic_transfer_matrix(c, d)
        M = M * T
    return markov_traced_volume(M), M


def build_skein_polynomial(ordering, name=""):
    """Build P_N(q) = ∏_i V̂_i(q) for a baryon with given quark ordering.

    Returns (volumes_list, P_N_symbolic, name).
    """
    A = len(ordering)
    volumes = []
    P = sp.Integer(1)
    for i in range(A - 1):
        V_i, _ = build_generator_volume(i, ordering)
        V_i = simplify(V_i)
        volumes.append(V_i)
        P = expand(P * V_i)
    return volumes, P, name


# ═══════════════════════════════════════════════════════════════════
# §3  PROTON AND NEUTRON
# ═══════════════════════════════════════════════════════════════════

# Proton: uud (Z=2 up quarks, N=1 down quark)
proton_ordering = ['u', 'u', 'd']
proton_vols, P_proton, _ = build_skein_polynomial(proton_ordering, "proton")

# Neutron: udd (Z=1 up quark, N=2 down quarks)
neutron_ordering = ['u', 'd', 'd']
neutron_vols, P_neutron, _ = build_skein_polynomial(neutron_ordering, "neutron")


# ═══════════════════════════════════════════════════════════════════
# §4  NUMERICAL EVALUATION WITH ERROR PROPAGATION
# ═══════════════════════════════════════════════════════════════════

def fmt_sym(expr):
    """Format a sympy expression for display, simplifying."""
    return simplify(expr)

# Evaluate at q₀ in mpmath (the sympy expressions are exact rational functions
# of q; lambdify to mpmath keeps the evaluation at the working precision rather
# than collapsing to a binary64 `float(...)`).
# δq is a 53-bit uncertainty: take its shortest decimal, not its binary expansion.
_Q_ERR_MP = mpf(repr(Q_ERR))


def _ev(expr, at):
    return sp.lambdify(q, expr, "mpmath")(at)


def _propagated_err(expr):
    """|d expr / dq| · δq at q₀, with the derivative taken exactly in sympy
    (was a finite difference of float64 evaluations)."""
    return abs(_ev(sp.diff(expr, q), Q0_MP)) * _Q_ERR_MP


# Evaluate Skein polynomials at q₀
P_p_num = _ev(P_proton, Q0_MP)
P_n_num = _ev(P_neutron, Q0_MP)

# Per-generator volumes at q₀
proton_vol_nums = [_ev(V, Q0_MP) for V in proton_vols]
neutron_vol_nums = [_ev(V, Q0_MP) for V in neutron_vols]

# ── Error propagation for Skein polynomials ──────────────────────
P_p_err = _propagated_err(P_proton)
P_n_err = _propagated_err(P_neutron)

# Per-generator volume errors
proton_vol_errs = [_propagated_err(V) for V in proton_vols]
neutron_vol_errs = [_propagated_err(V) for V in neutron_vols]

# ── Topological mass formula: 𝔪(K) = Vol(K) / ℏ_q² ─────────────
# Applied to the Borromean link for the nucleon mass scale.
borromean_mass_ratio = VOL_BORROMEAN / HBAR_Q_SQ_MP  # in electron mass units
borromean_mass_MeV = borromean_mass_ratio * M_E_MEV

# Error: δ(V/h²) = V/h² × sqrt((δV/V)² + (2δh/h)²)
# where h = ℏ_q, δh/h = ½ δ(ℏ_q²)/ℏ_q²
# δ(ℏ_q²)/ℏ_q² = sqrt((δV/V)² + (δR/R)²) from V/R
_MU_E_MP = mpf(MASS_RATIO_MU_E_STR)
_rel_hbar_sq = mp.sqrt(
    (mpf(VOL_FIGURE_EIGHT_ERR) / VOL_4_1_MP)**2
    + (mpf(MASS_RATIO_MU_E_ERR) / _MU_E_MP)**2
)
_rel_borromean = mp.sqrt(
    (VOL_BORROMEAN_ERR / VOL_BORROMEAN)**2
    + _rel_hbar_sq**2
)
borromean_mass_ratio_err = borromean_mass_ratio * _rel_borromean
borromean_mass_MeV_err = mp.sqrt(
    (borromean_mass_ratio_err * M_E_MEV)**2
    + (borromean_mass_ratio * M_E_MEV_ERR)**2
)

# ── Skein polynomial ratio (for Q-value usage) ──────────────────
skein_ratio_n_p = abs(P_n_num) / abs(P_p_num)
# Error: δ(n/p) = (n/p) × sqrt((δn/n)² + (δp/p)²)
skein_ratio_err = skein_ratio_n_p * mp.sqrt(
    (P_n_err / abs(P_n_num))**2 + (P_p_err / abs(P_p_num))**2
)

# Log ratio (used in Q-value spectral decomposition)
log_q_ratio = mp.log(skein_ratio_n_p) / mp.log(Q0_MP)

# CODATA mass ratio
codata_ratio_n_p = M_N_MEV_VALIDATION / M_P_MEV_VALIDATION

# Muon/electron mass ratio from topological formula (definitional)
mu_e_from_vol = VOL_4_1_MP / HBAR_Q_SQ_MP  # should be ≡ MASS_RATIO_MU_E


# ═══════════════════════════════════════════════════════════════════
# §5  DISPLAY RESULTS
# ═══════════════════════════════════════════════════════════════════

print("=" * 72)
print("SYMBOLIC MASS DERIVATION FROM SUBSTRATE PARAMETER q")
print("=" * 72)

# ── Step 1: q from CODATA ─────────────────────────────────────────

print()
print("─── Step 1: Substrate parameter q from CODATA ───")
print()
print("  Defining relation:")
print(f"    m_μ/m_e = Vol(4_1) / ℏ_q²")
print(f"    ℏ_q = 1 - q⁻¹")
print(f"    ⟹  q = 1 / (1 - √(Vol(4_1) / (m_μ/m_e)))")
print()
print(f"  Inputs (with uncertainties):")
print(f"    Vol(4_1)  = {VOL_FIGURE_EIGHT} ± {VOL_FIGURE_EIGHT_ERR}")
print(f"    m_μ/m_e   = {MASS_RATIO_MU_E} ± {MASS_RATIO_MU_E_ERR} (CODATA 2022)")
print()
print(f"  Derived (with propagated uncertainties):")
print(f"    ℏ_q²      ≈ {HBAR_Q_SQ0:.15f}")
print(f"    ℏ_q       ≈ {HBAR_Q0:.15f}")
print(f"    q₀        ≈ {Q0:.15f} ± {Q_ERR:.2e}")

# ── Step 2: Fundamental quantities ────────────────────────────────

print()
print("─── Step 2: Fundamental quantities (with error bounds) ───")
print()
print(f"    HA(q₀)      ≈ {HA0:.15f} ± {HA_ERR:.2e}")
print(f"    s(q₀)       ≈ {S_SKEIN0:.15f} ± {S_SKEIN_ERR:.2e}")
print(f"    E_×(q₀)     ≈ {E_CROSS0:.15f} ± {E_CROSS_ERR:.2e}")
print(f"    z(q₀)       ≈ {mp.nstr(markov_z(Q0_MP), 15)}")

# ── Step 3: Per-generator volumes ─────────────────────────────────

print()
print("─── Step 3: Per-generator traced volumes V̂_i(q₀) ───")
print()

print("  PROTON (uud):  ordering = [u, u, d]")
for i, (V_num, V_err) in enumerate(zip(proton_vol_nums, proton_vol_errs)):
    print(f"    V̂_{i}(q₀) ≈ {mp.nstr(V_num, 13)} ± {mp.nstr(V_err, 4)}")

print()
print("  NEUTRON (udd):  ordering = [u, d, d]")
for i, (V_num, V_err) in enumerate(zip(neutron_vol_nums, neutron_vol_errs)):
    print(f"    V̂_{i}(q₀) ≈ {mp.nstr(V_num, 13)} ± {mp.nstr(V_err, 4)}")

# ── Step 4: Skein polynomials ─────────────────────────────────────

print()
print("─── Step 4: Skein polynomials P(q₀) = ∏ V̂_i(q₀) ───")
print()
print(f"  P_proton(q₀)  ≈ {mp.nstr(P_p_num, 13)} ± {mp.nstr(P_p_err, 4)}")
print(f"  P_neutron(q₀) ≈ {mp.nstr(P_n_num, 13)} ± {mp.nstr(P_n_err, 4)}")
print(f"  P_n/P_p       ≈ {mp.nstr(skein_ratio_n_p, 13)} ± {mp.nstr(skein_ratio_err, 4)}")
print(f"  log_q(P_n/P_p) ≈ {mp.nstr(log_q_ratio, 13)}")

# ── Step 5: Topological mass formula ──────────────────────────────

print()
print("=" * 72)
print("TOPOLOGICAL MASS: 𝔪(K) = Vol(K) / ℏ_q²")
print("=" * 72)
print()
print(f"  Borromean link (nucleon confinement):")
print(f"    Vol(𝔅₃) = {VOL_BORROMEAN} ± {VOL_BORROMEAN_ERR}")
print(f"    ℏ_q²    ≈ {HBAR_Q_SQ0:.15f}")
print(f"    𝔪(𝔅₃)  ≈ {borromean_mass_ratio:.6f} m_e ± {borromean_mass_ratio_err:.2e}")
# float() for DISPLAY only: mpf has no __format__ for ".3f", and mp.nstr
# cannot carry the width/alignment these columns need. The VALUES above are
# untouched mpf. (qou-9q4h)
print(f"             ≈ {float(borromean_mass_MeV):.3f} MeV "
      f"± {float(borromean_mass_MeV_err):.3f}")
print()
print(f"  Figure-eight knot (Higgs field / muon mass mechanism):")
print(f"    𝔪(4_1)  = Vol(4_1)/ℏ_q² = m_μ/m_e = {mp.nstr(mu_e_from_vol, 12)} (definitional)")

# ── Step 6: Mass ratio comparison ─────────────────────────────────

print()
print("=" * 72)
print("MASS RATIOS AND Q-VALUE INPUTS")
print("=" * 72)
print()
print(f"  Skein ratio P_n/P_p:")
print(f"    P_n/P_p        ≈ {mp.nstr(skein_ratio_n_p, 13)} ± {mp.nstr(skein_ratio_err, 4)}")
# `mp.nstr`, not a `:.10f` format spec: both CODATA masses are mpmath.mpf,
# so the ratio is mpf and `mpf.__format__` rejects a float format spec.
# This raised TypeError and aborted the producer BEFORE it wrote its
# witness — a pre-existing crash on main, not introduced here, and the
# reason this witness has been stale.
print(f"    m_n/m_p CODATA ≈ {mp.nstr(codata_ratio_n_p, 11)}")
print(f"    Note: P_n/P_p is a combinatorial ratio from the transfer matrix,")
print(f"    not a mass ratio. The two agree qualitatively (neutron is heavier)")
print(f"    but differ quantitatively.")
print()
print(f"  log_q(P_n/P_p) = {mp.nstr(log_q_ratio, 13)}")
print(f"  (This enters the Q-value spectral decomposition directly)")

# ── Step 7: LaTeX-ready symbolic expressions ──────────────────────

P_p_simplified = fmt_sym(P_proton)
P_n_simplified = fmt_sym(P_neutron)

print()
print("=" * 72)
print("LaTeX EXPRESSIONS (for paper)")
print("=" * 72)
print()
print("  Proton Skein polynomial:")
print(f"    $P_{{\\mathfrak{{p}}}}(q) = {latex(P_p_simplified)}$")
print()
print("  Neutron Skein polynomial:")
print(f"    $P_{{\\mathfrak{{n}}}}(q) = {latex(P_n_simplified)}$")
print()
print("  Per-generator volumes (proton):")
for i, V in enumerate(proton_vols):
    print(f"    $\\hat{{V}}_{i}^{{\\mathfrak{{p}}}}(q) = {latex(fmt_sym(V))}$")
print()
print("  Per-generator volumes (neutron):")
for i, V in enumerate(neutron_vols):
    print(f"    $\\hat{{V}}_{i}^{{\\mathfrak{{n}}}}(q) = {latex(fmt_sym(V))}$")


# ═══════════════════════════════════════════════════════════════════
# §6  WITNESS GENERATION
# ═══════════════════════════════════════════════════════════════════

w = WitnessBuilder("mass-from-q-symbolic", engine="sympy")
w.set_description(
    "Symbolic hadron mass derivation from the substrate parameter q. "
    "Computes Skein polynomials P_p(q), P_n(q) via transfer matrix "
    "chain construction and topological mass formula 𝔪(K) = Vol(K)/ℏ_q². "
    "Crossing convention: σ⁻¹ = σ − (q−q⁻¹), matching hecke_division.py "
    "and HeckeH3.lean. All error bounds propagated from CODATA 2022 "
    "uncertainties via q_parameter.py."
)
w.set_content_block("thm:topological-mass")

# ── Parameters ───────────────────────────────────────────────────
w.add_parameter("q₀", Q0_MP)
w.add_parameter("q₀_err", _Q_ERR_MP)
w.add_parameter("ℏ_q", HBAR_Q_MP)
w.add_parameter("ℏ_q²", HBAR_Q_SQ_MP)
w.add_parameter("Vol(4_1)", VOL_4_1_MP)
w.add_parameter("m_μ/m_e", _MU_E_MP)
w.add_parameter("HA", HA_MP)
w.add_parameter("E_×", E_CROSS_MP)
w.add_parameter("s_skein", S_SKEIN_MP)
# Convention D via the canonical helper, carried as mpmath.mpf.
# Was `1.0 / (Q0**0.5 + Q_INV0**0.5)` — convention C AND float64, written
# straight into the witness.  Calling `markov_z` rather than re-spelling z
# inline is deliberate: every convention detector in this repo keys on how z
# is WRITTEN, so a private inline spelling is how a site goes blind.
w.add_parameter("z_markov", f64_repr_strings(float(markov_z(Q0_MP))))  # float64 by construction: Q0 enters via float

# ── Assertions: Fundamental constants ────────────────────────────
# `q₀ = 1/(1 - ℏ_q)` below IS definitional and stays at 1e-15.
#
# The Vol(4_1) / (m_μ/m_e) relation is NOT, and had been asserted as though
# it were. Until the 2026-05-28 proton re-pin it was: q₀ was pinned by
# inverting Vol(4_1)/ℏ_q² = m_μ/m_e, so the identity held by construction.
# Since the re-pin q₀ comes from m_p/m_e, and this relation is a PREDICTION —
# the 9.5σ μ–p substrate tension. The assertion was never updated, so it had
# been reporting a documented prediction gap as a failed identity at 1e-15.
# That is the q0-repin staleness class named in AGENTS.md.
#
# Measured decomposition of the gap, exactly:
#     209.806 ppb   the genuine substrate tension (proton pin vs muon pin)
#       1.399 ppb   an artifact — the muon pin was solved against CODATA
#                   206.768283, while this check compares to 206.7682827
#     -----------
#     211.206 ppb   total
#
# Re-stating it does NOT make m_μ met. Per AGENTS.md §"q₀ anchor convention"
# rule 1 it misses its 100× target by 963.6× and must be reported as a FAIL
# in every accuracy artifact. What changes here is only that this witness now
# tests a band on a known prediction instead of asserting a false identity.
_mu_p_tension_ppb = (mu_e_from_vol - _MU_E_MP) / _MU_E_MP * mpf(10) ** 9

w.add_assertion(
    "μ–p substrate tension in band (PREDICTION at the proton pin, not an identity)",
    computed=abs(_mu_p_tension_ppb),
    expected=mpf("211.2"),
    tolerance=mpf(5),
    unit="ppb",
    source=(
        "Vol(4_1)/ℏ_q²(proton) vs CODATA m_μ/m_e. Falsifiable: a drift outside "
        "206–216 ppb means the anchor or Vol(4_1) moved. NOT a claim that m_μ "
        "meets its target — it misses by 963.6×."
    ),
)

w.add_assertion(
    "q₀ = 1 / (1 - ℏ_q)",
    computed=Q0_MP,
    expected=1 / (1 - HBAR_Q_MP),
    tolerance=1e-15,
    source="Definitional (q_parameter.py)",
)

# The relation IS definitional at the ideal/muon pin — that is what makes the
# tension above a statement about the ANCHOR rather than about the framework.
# Checked here against the committed 50-digit muon pin so the two layers stay
# separable instead of being averaged into one number.
# DELIBERATE MUON READ — do NOT reroute through q_parameter. This producer
# computes at the proton pin throughout; the muon pin is read here, and only
# here, so the ideal-layer identity above can be checked in its own layer.
# Rerouting it would collapse the two layers being compared. Declared
# `ambiguous` in q0_anchor_manifest.json for the same reason.
_qm = _json.loads(
    (_Path(__file__).resolve().parent / "q-pinning-50-digit.witness.json")
    .read_text(encoding="utf-8")
)["q0Value"]
_hbar_mu_sq = (1 - 1 / mpf(_qm)) ** 2

w.add_assertion(
    "Vol(4_1)/ℏ_q² is definitional AT THE MUON PIN (the ideal CAL-2 layer)",
    computed=VOL_4_1_MP / _hbar_mu_sq,
    expected=_MU_E_MP,
    tolerance=mpf("1e-5"),
    unit="dimensionless",
    source=(
        "Ideal-layer check. Tolerance 1e-5 absolute (~48 ppb) because the muon "
        "pin was solved against CODATA 206.768283 while MASS_RATIO_MU_E here is "
        "206.7682827 — a 1.4 ppb difference that is a CODATA precision artifact, "
        "not physics."
    ),
)

# ── Skein polynomials: RECORDED, not asserted ────────────────────
#
# These were `add_assertion` calls with `computed=P_p_num, expected=P_p_num`
# and the comment "self-consistent (no independent measurement)". The comment
# was right and the call was the wrong instrument: there is one route to the
# value, so no assertion over it can fail, and carrying it as an assertion made
# it count toward `allPassed` and hence toward this block's
# `computation.status: "verified"` (bean `qou-26f2`).
#
# A value with no independent check is DATA. Recorded as data, with its
# propagated uncertainty, so nothing is lost but nothing is claimed either.
# The genuinely checked results in this witness — notably the Borromean mass
# against `borromean_mass_ratio * M_E_MEV` below — still back the block.
w.add_data("P_proton_q0", {
    "value": P_p_num,
    "uncertainty": P_p_err,
    "unit": "dimensionless",
    "source": "Transfer matrix chain (sympy symbolic → numerical)",
    "note": "single route; no independent measurement to assert against",
})
w.add_data("P_neutron_q0", {
    "value": P_n_num,
    "uncertainty": P_n_err,
    "unit": "dimensionless",
    "source": "Transfer matrix chain (sympy symbolic → numerical)",
    "note": "single route; no independent measurement to assert against",
})

_UNASSERTED_SKEIN = (
    "P_proton, P_neutron and their ratio are recorded as data rather than "
    "asserted: each has one derivation route, so any assertion over them "
    "would compare a value to itself."
)



w.add_assertion(
    "P_proton = ∏ V̂_i (product consistency)",
    computed=P_p_num,
    expected=proton_vol_nums[0] * proton_vol_nums[1],
    tolerance=1e-12,
    source="Internal consistency check",
)

w.add_assertion(
    "P_neutron = ∏ V̂_i (product consistency)",
    computed=P_n_num,
    expected=neutron_vol_nums[0] * neutron_vol_nums[1],
    tolerance=1e-12,
    source="Internal consistency check",
)

# ── Assertions: Topological mass formula ─────────────────────────

# Both assertions below used to restate their own left-hand side: `expected`
# was `VOL_BORROMEAN / HBAR_Q_SQ0`, which is line 246's definition of
# `borromean_mass_ratio`, and `borromean_mass_ratio * M_E_MEV`, which is line
# 247's definition of `borromean_mass_MeV`. The residuals were identically
# zero — the second recorded 0.0 exactly in the witness — so neither
# tolerance gated anything and no value of either constant could have failed.
# Bean `qou-t0wm`; detector
# `computations/audits/tolerance_from_residual_audit.py`.
#
# The independent route is through `Q` rather than through the precomputed
# `HBAR_Q_SQ0`: `ℏ_q = 1 - 1/q` is an exact algebraic identity, so
# recomputing the denominator from `Q` tests that the imported constant still
# agrees with its own definition. Verified equal to the bit at the proton pin
# before being wired in.
#
# BE CLEAR WHAT THIS DOES NOT TEST. It does not test the mass formula's
# physics, and it is not evidence for `𝔪(K) = Vol(K)/ℏ_q²`. It tests that
# `HBAR_Q_SQ0` is `(1 - 1/Q)²` and that `M_E_MEV` is applied once — a
# regression guard on the constants, which is strictly more than the previous
# zero and strictly less than what the `source` field claims.
_hbar_q_sq_from_q = (1 - 1 / Q0_MP) ** 2

w.add_assertion(
    "𝔪(𝔅₃) ratio vs Vol/(1−1/q)² recomputed from q",
    computed=borromean_mass_ratio,
    expected=VOL_BORROMEAN / _hbar_q_sq_from_q,
    tolerance=1e-6,
    unit="m_e",
    source="regression guard: HBAR_Q_SQ0 == (1 − 1/q)², not a test of 𝔪(K) = Vol(K)/ℏ_q²",
)

w.add_assertion(
    "𝔪(𝔅₃) in MeV vs the same ratio recomputed from q",
    computed=borromean_mass_MeV,
    expected=(VOL_BORROMEAN / _hbar_q_sq_from_q) * M_E_MEV,
    tolerance=borromean_mass_MeV_err,
    unit="MeV",
    source="regression guard: same, times m_e once",
)

# ── Assertions: Skein ratio (for Q-value usage) ─────────────────
# The Skein ratio P_n/P_p encodes the combinatorial crossing
# structure via the transfer matrix, not the mass ratio.

# Same treatment as the two polynomials above: `skein_ratio_n_p` is
# `abs(P_n_num) / abs(P_p_num)`, so asserting it against itself — or against
# that quotient — compares the definition to itself.
w.add_data("skein_ratio_n_p", {
    "value": skein_ratio_n_p,
    "uncertainty": skein_ratio_err,
    "unit": "dimensionless",
    "source": "Transfer matrix chain with σ⁻¹ = σ − HA crossing convention",
    "note": _UNASSERTED_SKEIN,
})

# ── Computation data ─────────────────────────────────────────────
w.add_data("proton", {
    "ordering": proton_ordering,
    "volumes": [
        {"V̂_i": v, "error": e}
        for v, e in zip(proton_vol_nums, proton_vol_errs)
    ],
    "P(q₀)": P_p_num,
    "P_error": P_p_err,
    "P_polynomial": expose_polynomial(P_proton, q, simplify=False),
})

w.add_data("neutron", {
    "ordering": neutron_ordering,
    "volumes": [
        {"V̂_i": v, "error": e}
        for v, e in zip(neutron_vol_nums, neutron_vol_errs)
    ],
    "P(q₀)": P_n_num,
    "P_error": P_n_err,
    "P_polynomial": expose_polynomial(P_neutron, q, simplify=False),
})

w.add_data("topological_mass", {
    "borromean_mass_ratio_me": borromean_mass_ratio,
    "borromean_mass_ratio_err": borromean_mass_ratio_err,
    "borromean_mass_MeV": borromean_mass_MeV,
    "borromean_mass_MeV_err": borromean_mass_MeV_err,
    "muon_electron_ratio": mu_e_from_vol,
})

w.add_data("skein_ratio", {
    "P_n_over_P_p": skein_ratio_n_p,
    "P_n_over_P_p_err": skein_ratio_err,
    "log_q_ratio": log_q_ratio,
    "codata_m_n_over_m_p": codata_ratio_n_p,
})

w.add_data("error_budget", {
    "q_relative_error": _Q_ERR_MP / Q0_MP,
    "CODATA_mass_ratio_rel_err": mpf(MASS_RATIO_MU_E_ERR) / _MU_E_MP,
    "SnapPy_vol_rel_err": mpf(VOL_FIGURE_EIGHT_ERR) / VOL_4_1_MP,
    "dominant_uncertainty": "CODATA m_μ/m_e (2.2e-8 relative)",
    "P_p_rel_err": P_p_err / abs(P_p_num),
    "P_n_rel_err": P_n_err / abs(P_n_num),
    "borromean_mass_rel_err": borromean_mass_ratio_err / borromean_mass_ratio,
})

w.add_caveat(
    "The Skein polynomial P(q) encodes the combinatorial crossing "
    "structure via the transfer matrix T(c,d), not the absolute mass. "
    "P_n/P_p ≠ m_n/m_p. P(q) enters the Q-value spectral decomposition."
)
w.add_caveat(
    "Crossing convention: σ⁻¹ = σ − (q−q⁻¹). This matches "
    "hecke_division.py and the Lean formalization HeckeH3.lean. "
    "All transfer matrices are unimodular (det = −1)."
)
w.add_caveat(
    "Parametric uncertainty from δq ≈ 1.3e-8 is negligible. "
    "Structural model uncertainties (ordering, crossing types) "
    "dominate at the 2–10% level for Q-values."
)

witness_path = w.save({"q0Anchor": "proton"})  # q0 is q_parameter.Q_MP, the proton pin (qou-6irj)
print()
print(f"  Witness saved: {witness_path}")
print()
print("  NOTE: All derived values use ≈, never =.")
print("  Exact algebraic identities (ℏ_q = 1 - 1/q, etc.) use =.")
