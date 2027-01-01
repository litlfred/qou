#!/usr/bin/env python3
"""
meson_habiro_expansion.py — compute the Habiro expansion of the
meson braid M₊ = (σ₁σ₂)²σ₂σ₁ and use duality to derive the
meson tower correction.

TWO APPROACHES:
1. Direct Habiro expansion of tr_M(M₊) in the q-Pochhammer basis
2. Duality: M₋ = bar(M₊) maps near-antiparallel to near-identity,
   then apply the baryon spectral ladder to the dual

The meson mass ratio correction R = m_K/m_π / base should emerge
from the Habiro coefficients if it has algebraic origin.
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import sys
from pathlib import Path

from mpmath import mp, mpf, fabs, sqrt, matrix, acos, pi as mppi

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from _precision import set_compute_dps  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
from q_parameter import Q_50_DIGIT_STR, Q_MP  # noqa: E402
from codata_constants import M_PI_PM_MEV_VALIDATION, M_K_PM_MEV_VALIDATION  # noqa: E402


def hoefsmit_V21(q_val):
    """Build σ₁, σ₂ on V_{(2,1)} at generic q."""
    qi = 1 / q_val
    h = q_val - qi
    sigma1 = matrix([[q_val, 0], [0, -qi]])
    a2 = -qi / (1 + q_val ** 2)
    d2 = q_val ** 3 / (1 + q_val ** 2)
    b2 = sqrt((h ** 2 + 3) / (h ** 2 + 4))
    sigma2 = matrix([[a2, b2], [b2, d2]])
    return sigma1, sigma2


def meson_braid_trace(q_val):
    """tr(M₊) on V_{(2,1)} where M₊ = (σ₁σ₂)²σ₂σ₁."""
    s1, s2 = hoefsmit_V21(q_val)
    s12 = s1 * s2
    M = s12 * s12 * s2 * s1
    return M[0, 0] + M[1, 1]


def meson_dual_trace(q_val):
    """tr(M₊^{bar}) = tr(M₊(q⁻¹)) — bar involution sends q→q⁻¹."""
    return meson_braid_trace(1 / q_val)


def full_markov_trace_H3(n, q_val):
    """Full H₃ Markov trace of σ₁ⁿ."""
    qi = 1 / q_val
    h = q_val - qi
    qf3 = (q_val ** 3 - qi ** 3) / h * (q_val ** 2 - qi ** 2) / h
    y3 = q_val ** 3 / qf3
    y21 = 1 / qf3
    y111 = qi ** 3 / qf3
    return y3 * q_val ** n + y21 * (q_val ** n + (-qi) ** n) / 2 + y111 * (-qi) ** n


def main():
    set_compute_dps()
    wb = WitnessBuilder("meson-habiro-expansion", engine="mpmath")

    q0 = Q_MP
    h = q0 - 1 / q0
    hbar = (q0 - 1) / q0
    b = sqrt((h ** 2 + 3) / (h ** 2 + 4))
    u = b * hbar ** 2

    target = M_K_PM_MEV_VALIDATION / M_PI_PM_MEV_VALIDATION
    chi5 = q0 ** 5 - q0 ** (-5)
    seifert_sq = (mpf(9) / 5) ** 2
    base = chi5 * seifert_sq
    R_exact = target / base

    print("=" * 70)
    print("MESON HABIRO EXPANSION + DUALITY PROOF ATTEMPT")
    print("=" * 70)
    print()

    # === 1. Meson braid trace at q₀ and q₀⁻¹ (duality) ===
    tr_M_q0 = meson_braid_trace(q0)
    tr_M_qi = meson_braid_trace(1 / q0)  # bar-dual

    print(f"Meson braid M₊ = (σ₁σ₂)²σ₂σ₁ on V_(2,1):")
    print(f"  tr(M₊; q₀) = {mp.nstr(tr_M_q0, 12)}  (near-antiparallel)")
    print(f"  tr(M₊; q₀⁻¹) = {mp.nstr(tr_M_qi, 12)}  (bar-dual)")
    print()

    # === 2. Duality spectral approach ===
    # The PRODUCT M₊(q₀) · M₊(q₀⁻¹) should give a near-identity
    # operator (bar × original ≈ identity for real q)
    s1, s2 = hoefsmit_V21(q0)
    I2 = matrix([[1, 0], [0, 1]])
    s12 = s1 * s2
    M_plus = s12 * s12 * s2 * s1

    # Hecke inverse: σ⁻¹ = σ - h·I
    s1_inv = s1 - h * I2
    s2_inv = s2 - h * I2
    # M₋ = σ₁⁻¹σ₂⁻¹(σ₂σ₁)⁻² = inverse meson braid
    s2_inv_s1_inv = s2_inv * s1_inv
    M_minus = s1_inv * s2_inv * s2_inv_s1_inv * s2_inv_s1_inv

    tr_M_minus = M_minus[0, 0] + M_minus[1, 1]
    det_M_minus = M_minus[0, 0] * M_minus[1, 1] - M_minus[0, 1] * M_minus[1, 0]

    # Product M₊·M₋ should = I (if M₋ is the true inverse)
    product = M_plus * M_minus
    tr_product = product[0, 0] + product[1, 1]

    print(f"Inverse meson M₋ on V_(2,1):")
    print(f"  tr(M₋) = {mp.nstr(tr_M_minus, 12)}")
    print(f"  det(M₋) = {mp.nstr(det_M_minus, 12)}")
    print(f"  tr(M₊·M₋) = {mp.nstr(tr_product, 12)} (should be 2 if M₋=M₊⁻¹)")
    print()

    # === 3. Spectral ladder on the DUAL ===
    # The dual meson braid: negate and check if near-identity
    # Or: use M₊² (square of meson braid) — eigenvalues squared
    M_sq = M_plus * M_plus
    tr_sq = M_sq[0, 0] + M_sq[1, 1]
    det_sq = M_sq[0, 0] * M_sq[1, 1] - M_sq[0, 1] * M_sq[1, 0]
    print(f"Meson squared M₊²:")
    print(f"  tr(M₊²) = {mp.nstr(tr_sq, 12)}")
    print(f"  det(M₊²) = {mp.nstr(det_sq, 12)}")

    # M₊² has eigenvalues λ², where λ are eigenvalues of M₊
    # If M₊ eigenvalues are e^{±iθ}, then M₊² has e^{±2iθ}
    # tr(M₊) = 2cos(θ) = -1.044 → cos(θ) = -0.522 → θ ≈ 2.12
    # tr(M₊²) = 2cos(2θ) = 2(2cos²θ-1) = 2(2×0.272-1) = 2(-0.455) = -0.910
    # That matches!
    print(f"  Expected: 2(2cos²θ-1) = {mp.nstr(2*(2*(tr_M_q0/2)**2-1), 12)}")
    print()

    # === 4. KEY IDEA: The mass ratio involves σ₁ⁿ (quark braids), ===
    # not the meson braid. Compute the H₃ FULL trace ratio with     ===
    # the Habiro q-Pochhammer expansion of the TRACE RATIO.          ===

    print("=== QUARK TRACE RATIO HABIRO EXPANSION ===")
    print()

    # Define f(q) = tr_M^{H₃}(σ₁⁵; q) / tr_M^{H₃}(σ₁³; q)
    # and expand f(q₀)/f_base in the eigenvalue parameter u
    tr5 = full_markov_trace_H3(5, q0)
    tr3 = full_markov_trace_H3(3, q0)
    markov_ratio = fabs(tr5) / fabs(tr3)  # 1.461

    # The base formula uses chi_21 only. What's the ratio of
    # FULL trace to (2,1)-character-only?
    # R_block = full_ratio × (9/5)² / base
    R_block = markov_ratio * seifert_sq / base
    print(f"Full Markov ratio |tr₅/tr₃| = {mp.nstr(markov_ratio, 17)}")
    print(f"Full × (9/5)² = {mp.nstr(markov_ratio * seifert_sq, 12)}")
    print(f"R_block = full×(9/5)²/base = {mp.nstr(R_block, 17)}")
    print()

    # The actual mass ratio uses a DIFFERENT decomposition:
    # m_K/m_π = χ₂₁(σ₁⁵) × (Seifert ratio)^n_q
    # where n_q = 2 for meson.
    # The correction is: what Seifert exponent gives the exact PDG value?

    from mpmath import log
    # If m_K/m_π = χ₂₁(σ₁⁵) × (9/5)^x, what is x?
    x_exact = log(target / chi5) / log(mpf(9) / 5)
    print(f"Exact Seifert exponent: (9/5)^x with x = {mp.nstr(x_exact, 12)}")
    print(f"x - 2 = {mp.nstr(x_exact - 2, 12)}")
    print(f"x = 2 + {mp.nstr(x_exact - 2, 8)}")
    print()

    # The deviation δx = x - 2 from the integer exponent:
    delta_x = x_exact - 2
    # Can δx be expressed in terms of u?
    print(f"δx / u = {mp.nstr(delta_x / u, 8)}")
    print(f"δx / u² = {mp.nstr(delta_x / (u ** 2), 8)}")
    print(f"δx / h² = {mp.nstr(delta_x / (h ** 2), 8)}")
    print(f"δx / ℏ² = {mp.nstr(delta_x / (hbar ** 2), 8)}")
    print()

    # Check: does δx = c × h² for some rational c?
    c_h2 = delta_x / (h ** 2)
    print(f"If δx = c·h²: c = {mp.nstr(c_h2, 12)}")
    print(f"  c ≈ 1/600 = {mp.nstr(mpf(1) / 600, 12)}")
    print(f"  c ≈ 1/(4·[3]_q!) = {mp.nstr(1 / (4 * ((q0**3-q0**(-3))/h * (q0**2-q0**(-2))/h)), 12)}")
    print()

    # === 5. ALTERNATIVE: R as a function of the full Wedderburn sum ===
    # R_exact = 1.000290. Is this the ratio of two different Wedderburn sums?
    # Sum_full(5)/Sum_full(3) vs chi_21(5)/chi_21(3)

    # Define correction C = (R_exact - 1)
    C = R_exact - 1
    print(f"=== CORRECTION C = R-1 = {mp.nstr(C, 17)} ===")
    print()

    # Test: C = (sym+antisym contribution to tr₅) / base
    qi_val = 1 / q0
    qf3 = (q0 ** 3 - qi_val ** 3) / h * (q0 ** 2 - qi_val ** 2) / h
    y3 = q0 ** 3 / qf3
    y111 = qi_val ** 3 / qf3

    sym5 = y3 * q0 ** 5
    antisym5 = y111 * (-qi_val) ** 5
    sym3 = y3 * q0 ** 3
    antisym3 = y111 * (-qi_val) ** 3

    # The (3)+(1,1,1) block ratio minus the (2,1)-only ratio
    # full_ratio = (std + sym + antisym)/(std3 + sym3 + antisym3)
    # base_ratio = chi5/chi3 (normalized differently)
    # This comparison is hard because normalizations differ.

    # Instead: is C proportional to the ANTISYMMETRIC block contribution?
    print(f"Antisymmetric block at n=5: y₁₁₁·(-q⁻⁵) = {mp.nstr(antisym5, 12)}")
    print(f"Antisymmetric block at n=3: y₁₁₁·(-q⁻³) = {mp.nstr(antisym3, 12)}")
    print(f"C / |antisym5| = {mp.nstr(C / fabs(antisym5), 12)}")
    print(f"C / (sym5 + antisym5) = {mp.nstr(C / (sym5 + antisym5), 12)}")
    print()

    # Test: C = y₃ × h² × something?
    print(f"y₃ = {mp.nstr(y3, 12)}")
    print(f"y₁₁₁ = {mp.nstr(y111, 12)}")
    print(f"C / y₃ = {mp.nstr(C / y3, 12)}")
    print(f"C / y₁₁₁ = {mp.nstr(C / y111, 12)}")
    print(f"C / (y₃·h²) = {mp.nstr(C / (y3 * h ** 2), 12)}")
    print(f"C / (y₁₁₁·h²) = {mp.nstr(C / (y111 * h ** 2), 12)}")

    wb.set_description(
        "Meson Habiro expansion + duality analysis. "
        f"Seifert exponent x = {mp.nstr(x_exact, 8)} (deviation δx = {mp.nstr(delta_x, 7)} from 2). "
        "Correction C = R-1 analyzed via Wedderburn block decomposition."
    )
    wb.add_data("seifert_exponent", {"x": mp.nstr(x_exact, 25), "delta_x": mp.nstr(delta_x, 25)})
    wb.add_data("correction", {"C": mp.nstr(C, 25), "four_u_sq": mp.nstr(4 * u ** 2, 25)})
    wb.add_assertion("R_near_1", computed=fabs(R_exact - 1), expected=0,
                     tolerance="0.001", source="R = target/base ≈ 1")
    wb.save(extra={
        "q0Anchor": "proton",
        "q0AnchorReason": "evaluates meson braid Habiro expansion and Wedderburn block decomposition at canonical proton anchor q_parameter.Q_MP",
    })


if __name__ == "__main__":
    main()
