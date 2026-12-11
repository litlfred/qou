#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical verification of an algebraic
# bridge identity; no symbolic-q output.
"""Numerical witness for `conj:q-beta-spectral-bridge` (refuted as stated 2026-12-11).

Computes, at 50-dps mpmath precision, both sides of the conjectured
bridge between Form A (NF-counit basis) and Form B (transfer-matrix
eigenfunction basis) for the free-neutron Q-value, with the
second-row skein readout V̂ = z·M₂₁ + M₂₂
(prop:skein-polynomial-transfer-matrix; owner ruling 2026-12-11):

    V̂(pp) = z,  V̂(nn) = z − h = 1/(q(q²+1)),  V̂(mix) = z − h/2
    Form A:  |Δ(net)| = |h (2 - h) / 2|        where h = q − q⁻¹
    Form B:  ln(V̂(pp)/V̂(nn)) = ln q⁴ = 4 ln q  where z = q³/(q²+1)
    Ratio:   Form A / (Form B / z) = z h (2 − h) / (8 ln q) → 1/4 as q → 1

The conjectured ratio 1 + (z−1)h/2 + O(h²) tends to 1, so the bridge
fails at leading order.  The witness records both and asserts:
  1. the exact identity V̂(pp)/V̂(nn) = q⁴ (to working precision);
  2. that the actual ratio lies OUTSIDE the conjectured O(h²) band
     (a refutation check, not an agreement check).
The retired first-column values (ln(1 + z h)) are kept as data, labelled.

This script is **diagnostic-only**: it does not feed any predictor.

Output: `q-beta-spectral-bridge.witness.json`.
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import _path_bridge as _pb  # noqa: E402 — cross-cluster witness lookup
import json
import sys
from pathlib import Path

import mpmath as mp

# Set 50 dps BEFORE importing modules that build mp.mpf constants at
# import time (codata_constants does this). Otherwise constants are
# parsed at the default 15 dps and the witness JSON shows
# binary-rounding artifacts at high precision (per Copilot review on
# PR #639).
from _precision import set_compute_dps, fmt  # noqa: E402
set_compute_dps()

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from codata_constants import M_E_MEV  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

Q_PINNING = _pb.witness_path("q-pinning-50-digit.witness.json", HERE)


def _load_q_0() -> mp.mpf:
    """CAL-2 q_0 from the canonical pinning witness."""
    with Q_PINNING.open() as fh:
        # 🛑 PROTON PIN (migrated 2026-08-29, bean `qou-cds3`). AGENTS.md
        # §"q₀ anchor convention": the experimental (proton) anchor is the default
        # for all production compute, and the owner authorisation recorded there
        # covers this sweep ("we want proton unless for an explicit reason ... fix
        # all, even if not visible").
        #
        # This read `q-pinning-50-digit.witness.json` -> `derived_50_digit.q`, the
        # MUON value, which NO manifest entry and NO `QOU_Q0_ANCHOR` could reach: a
        # direct read of the anchor-defining witness computes at muon whatever the
        # configuration says. The two pins differ by 11.54 ppb, the μ–p substrate
        # tension itself.
        #
        # The upstream record is KEPT — that witness remains the canonical 3-CAL
        # (muon) pin document, it is simply no longer the source of this
        # computation's q₀. Idiom copied from `alpha/alpha_k_jones_markov_h12.py`.
        from q_parameter import Q_50_DIGIT_STR as _Q50_PROTON
        return mp.mpf(_Q50_PROTON)


def main() -> int:
    # dps already set at module import (see top of file).
    w = WitnessBuilder("q-beta-spectral-bridge", engine="mpmath")

    q = _load_q_0()
    h = q - 1 / q
    z = q**3 / (q**2 + 1)

    # Second-row readout (owner ruling 2026-12-11): V̂ = z·M₂₁ + M₂₂ = z + d
    v_pp = z
    v_nn = z - h
    v_mix = z - h / 2
    pp_over_nn = v_pp / v_nn
    pp_over_nn_identity_residual = abs(pp_over_nn - q**4)

    # Form A: NF-counit factor |Δ(net)| = |h(2-h)/2|
    form_a = abs(h * (2 - h) / 2)

    # Form B: ln(V_pp/V_nn) = 4 ln q
    form_b = mp.log(pp_over_nn)

    # Conjectured ratio and actual ratio (Form B carries 1/z)
    conjectured = 1 + (z - 1) * h / 2
    actual = form_a / (form_b / z)
    closed_form = z * h * (2 - h) / (8 * mp.log(q))
    bridge_gap = abs(conjectured - actual)
    h_squared = h * h

    # Retired first-column readout, kept as labelled data only
    form_b_retired = mp.log(1 + z * h)
    actual_retired = form_a / (form_b_retired / z)

    m_e = M_E_MEV
    import sys as _s0, pathlib as _p0; _s0.path.insert(0, str(next(p for p in _p0.Path(__file__).resolve().parents if p.name == "computations") / "qbeta")); import qbeta_e0 as _qbeta_e0  # noqa: E401,E402,E702 (#8590)
    e_0 = _qbeta_e0.order_zero_scaled(m_e, q)  # order-zero E_0, routed (owner ruling 2026-11-20, #8590)
    q_beta_form_a_mev = form_a * e_0
    q_beta_form_b_mev = form_b * e_0 / z  # 1/z normalization as stated
    q_beta_gap_mev = abs(q_beta_form_a_mev - q_beta_form_b_mev)

    print("=" * 78)
    print("Q_β SPECTRAL BRIDGE — 50 dps witness (second-row readout)")
    print("=" * 78)
    print(f"  q_0           = {mp.nstr(q, 16)}")
    print(f"  h = q - q⁻¹   = {mp.nstr(h, 16)}")
    print(f"  z (Markov)    = {mp.nstr(z, 16)}")
    print(f"  V̂ pp, nn, mix = {mp.nstr(v_pp, 16)}, {mp.nstr(v_nn, 16)}, {mp.nstr(v_mix, 16)}")
    print(f"  V_pp/V_nn     = {mp.nstr(pp_over_nn, 16)}  (q⁴ = {mp.nstr(q**4, 16)})")
    print(f"  Form A   |Δ(net)|             = {mp.nstr(form_a, 16)}")
    print(f"  Form B   4 ln q               = {mp.nstr(form_b, 16)}")
    print(f"  conjectured 1 + (z-1)h/2      = {mp.nstr(conjectured, 16)}")
    print(f"  actual  A / (B/z)             = {mp.nstr(actual, 16)}")
    print(f"  closed form z h(2-h)/(8 ln q) = {mp.nstr(closed_form, 16)}")
    print(f"  |conjectured − actual|        = {mp.nstr(bridge_gap, 6)}  (h² = {mp.nstr(h_squared, 6)})")
    print(f"  Q_β^A (MeV)                   = {mp.nstr(q_beta_form_a_mev, 12)}")
    print(f"  Q_β^B (MeV)                   = {mp.nstr(q_beta_form_b_mev, 12)}")
    print(f"  retired first-column A/(B/z)  = {mp.nstr(actual_retired, 16)}")

    w.set_content_block("conj:q-beta-spectral-bridge")
    w.set_description(
        "Refutation witness for conj:q-beta-spectral-bridge under the "
        "second-row skein readout (owner ruling 2026-12-11). V̂(pp)=z, "
        "V̂(nn)=z−h, V̂(mix)=z−h/2, so V_pp/V_nn = q⁴ and Form B = 4 ln q. "
        "Form A / (Form B / z) = z h(2−h)/(8 ln q), which tends to 1/4 as "
        "q → 1; the conjectured 1 + (z−1)h/2 tends to 1. Assertions check the "
        "q⁴ identity and that the actual ratio lies outside the conjectured "
        "O(h²) band. First-column (retired) values are kept as labelled data."
    )
    w.add_parameter("q_0_50dps", str(q))
    w.add_parameter("m_e_MeV", str(m_e))
    w.add_data("h", str(h))
    w.add_data("z_markov_jones", str(z))
    w.add_data("V_hat_pp", str(v_pp))
    w.add_data("V_hat_nn", str(v_nn))
    w.add_data("V_hat_mix", str(v_mix))
    w.add_data("V_pp_over_V_nn", str(pp_over_nn))
    w.add_data("h_squared_tolerance", str(h_squared))
    w.add_data("form_a_delta_net", str(form_a))
    w.add_data("form_b_four_log_q", str(form_b))
    w.add_data("conjectured_bridge_ratio", str(conjectured))
    w.add_data("actual_bridge_ratio", str(actual))
    w.add_data("closed_form_bridge_ratio", str(closed_form))
    w.add_data("bridge_gap", str(bridge_gap))
    w.add_data("E_0_MeV", str(e_0))
    w.add_data("Q_beta_form_a_MeV", str(q_beta_form_a_mev))
    w.add_data("Q_beta_form_b_MeV", str(q_beta_form_b_mev))
    w.add_data("Q_beta_gap_MeV", str(q_beta_gap_mev))
    w.add_data("retired_first_column_form_b_log_one_plus_zh", str(form_b_retired))
    w.add_data("retired_first_column_actual_ratio", str(actual_retired))
    w.add_assertion(
        "V_pp_over_V_nn_equals_q_to_the_four",
        computed=pp_over_nn_identity_residual,
        expected=mp.mpf(0),
        tolerance=mp.mpf(10) ** (-40),
    )
    w.add_assertion(
        "closed_form_ratio_matches_actual",
        computed=abs(closed_form - actual),
        expected=mp.mpf(0),
        tolerance=mp.mpf(10) ** (-40),
    )
    w.add_assertion(
        "bridge_refuted_gap_exceeds_O_h_squared",
        computed=mp.mpf(1) if bridge_gap > h_squared else mp.mpf(0),
        expected=mp.mpf(1),
        tolerance=mp.mpf(0),
    )
    out = w.save()
    print(f"\nWrote {out.name}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
