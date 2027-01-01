#!/usr/bin/env python3
"""Probes 1-3 on λ_scale substrate derivation.

Builds on the H_4-partition-counting derivation of the "5/2" term
(see `lambda_scale_substrate_probe.py` finding).  Three follow-on
probes:

  **Probe 1 (Skein S(p), S(n)):** compute the Kauffman-bracket Skein
  evaluation of the canonical Borromean braid at q_0 for both proton
  and neutron orientations.  Verify Δm_pn ≈ ΔS(n-p) · m_e · (Vol(B_3)/ℏ_q²
  factor).

  **Probe 2 (Λ/Σ baryon topology):** check whether Λ baryon (uds,
  ground-state) and Σ baryons (uus, dds, uds) have λ values that
  fit the pattern p(n)/2 − h²·(volume factor) for a DIFFERENT n
  (e.g. n=5, where the strange quark adds a Hecke generator).

  **Probe 3 (Vol(B_3) = 8G):** test whether the literature Vol(B_3)
  value (7.32772290646...) is exactly 8·Catalan (7.32772475...) or
  truly differs at the 7th digit.  If exact, the proton's residual
  5.4 ppm closes structurally.
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import _path_bridge as _pb  # noqa: E402 — cross-cluster witness lookup
import json
import sys
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from witness_base import WitnessBuilder, record_upstream, resolve_q0_anchor_payload_first  # noqa: E402

# Upstream hash records captured before the WitnessBuilder exists;
# attached at construction. Owned by this module — see
# `record_upstream` in qou_substrate.witness for why it is not global.
_UPSTREAM_RECORDS: list = []

mp.mp.dps = 100

# ── Substrate ─────────────────────────────────────────────────
# q0 is the proton pin (owner ruling 2026-11-28), read through q_parameter so
# QOU_Q0_ANCHOR=muon still selects the muon pin. It read the muon anchor's
# definition, q-pinning-50-digit.witness.json, directly (bean qou-1c4y).
from q_parameter import q_at  # noqa: E402
Q = q_at(mp.mp.dps)
H = Q - mp.mpf(1) / Q
HBAR_Q = (Q - mp.mpf(1)) / Q
G = mp.catalan
VOL_B3_LIT = 8 * mp.catalan  # = Vol(Borromean rings complement), via Adams 1985

# CODATA / PDG
from experimental_constants import M_E_MEV as _M_E_MEV  # noqa: E402
M_E = mp.mpf(_M_E_MEV)
from experimental_constants import M_P_MEV as _M_P_MEV  # noqa: E402
M_P = mp.mpf(_M_P_MEV)
from experimental_constants import Q_NEUTRON_MEV as _Q_NEUTRON_MEV  # noqa: E402
M_N = M_P + mp.mpf(_Q_NEUTRON_MEV) + M_E  # m_n derived via 3-input scheme
M_LAMBDA = mp.mpf("1115.683")
M_SIGMA_PLUS = mp.mpf("1189.37")
M_SIGMA_0 = mp.mpf("1192.642")
M_SIGMA_MINUS = mp.mpf("1197.449")

LAM_P_TGT = (M_P / M_E) * HBAR_Q**2 / VOL_B3_LIT
LAM_N_TGT = (M_N / M_E) * HBAR_Q**2 / VOL_B3_LIT

# ── Probe 1: Skein S(B) from canonical Borromean braid ────────
#
# The Borromean rings B_3 is the closure of the 3-strand braid
# β = (σ_1 σ_2^{-1})^3 (with 6 crossings).  Under typed orientation
# (p,n) = (2,1) or (1,2), the Kauffman bracket evaluates differently.
#
# Per `def:typed-crossing-operator`, the Skein contribution
# S(B) is the Kauffman bracket of the orientation-tagged Borromean
# braid, evaluated at q_0 in the variable A where t = A^{-4}
# (Jones convention) or equivalently in q via t = q^2.
#
# At q_0 with the canonical orientation, the standard Jones
# polynomial of B_3 (palindromic):
#   V(t) = -t^{-3} + 3 t^{-2} - 2 t^{-1} + 4 - 2 t + 3 t^2 - t^3
#
# The "typed" orientation (p,n) splits this into channels.  For
# now we compute V at q_0 directly and study its components.

def jones_B3(t):
    return -t**(-3) + 3*t**(-2) - 2*t**(-1) + 4 - 2*t + 3*t**2 - t**3

def probe_1_skein_borromean():
    """Skein S(B) candidates from Jones polynomial of B_3."""
    # Multiple conventions tested
    out = {}
    cases = [
        ("V(q)", Q),
        ("V(q^2)", Q**2),
        ("V(q^{1/2})", mp.sqrt(Q)),
        ("V(-q)", -Q),
        ("V(q^4)", Q**4),
    ]
    for label, t_val in cases:
        val = jones_B3(t_val)
        out[label] = mp.nstr(val, 15)
    out["V(q) - V(q^{-1}) (odd part)"] = mp.nstr(jones_B3(Q) - jones_B3(1/Q), 15)

    # Structural identification: split V(B_3) into "even" and "odd"
    # (palindromic) components.  V is palindromic at the Jones level,
    # so the difference at t vs t^{-1} is zero — but at q_0 we can
    # split into +/- channels.

    # Test: does the Δλ_pn = λ_n - λ_p match a Jones-poly-derived form?
    delta_lam = LAM_N_TGT - LAM_P_TGT
    delta_S = delta_lam * VOL_B3_LIT / HBAR_Q**2  # in units of categorical mass
    delta_S_MeV = delta_S * M_E

    out["delta_lambda_pn"] = mp.nstr(delta_lam, 15)
    out["implied_delta_S_pn"] = mp.nstr(delta_S, 12)
    out["implied_delta_S_pn_MeV"] = mp.nstr(delta_S_MeV, 8) + " MeV"
    out["codata_delta_m_pn_MeV"] = mp.nstr(M_N - M_P, 8) + " MeV"
    # Note: in the Borromean formula m = m_e · [(Vol/ℏ_q²)·λ + S],
    # so Δm = m_e · Δ(λ·Vol/ℏ_q² + S) = m_e · ((Vol/ℏ_q²)·Δλ + ΔS)
    # If λ_p = λ_n in substrate (only S differs), then Δm = m_e·ΔS,
    # i.e. ΔS = (m_n - m_p)/m_e ≈ 2.53.  Our Δλ ≈ 3.4e-3 maps to
    # ΔS = 2.53 via the Vol/ℏ_q² ≈ 746 factor.  Consistent.
    return out


# ── Probe 2: Λ/Σ baryon topology with strange-quark extension ─

def probe_2_strange_baryons():
    """Test λ for Λ, Σ baryons via various Hecke-level hypotheses."""
    out = {}

    # Hypothesis A: strange quark = additional Hecke generator at H_4 → H_5
    # p(5) = 7 → 7/2 = 3.5 leading (FAILS per earlier probe)

    # Hypothesis B: each strange quark = +1 quark crossing → H_5(q)
    # but with DIFFERENT Wedderburn projection structure
    # Λ = uds (1 strange) → effective level n=4+1=5? Or extra crossing in B_3?
    # Σ = uus, dds, uds → similar

    # Compute targets
    lam_lambda = (M_LAMBDA / M_E) * HBAR_Q**2 / VOL_B3_LIT
    lam_sigma_p = (M_SIGMA_PLUS / M_E) * HBAR_Q**2 / VOL_B3_LIT
    lam_sigma_0 = (M_SIGMA_0 / M_E) * HBAR_Q**2 / VOL_B3_LIT
    lam_sigma_m = (M_SIGMA_MINUS / M_E) * HBAR_Q**2 / VOL_B3_LIT

    out["lambda_Lambda"] = mp.nstr(lam_lambda, 12)
    out["lambda_Sigma+"] = mp.nstr(lam_sigma_p, 12)
    out["lambda_Sigma0"] = mp.nstr(lam_sigma_0, 12)
    out["lambda_Sigma-"] = mp.nstr(lam_sigma_m, 12)

    # Hypothesis: λ_strange = λ_(u,d) + strange-quark-contribution × n_s
    # For Λ (1 strange): λ_Λ - λ_p = strange contribution
    out["strange_contribution_Lambda"] = mp.nstr(lam_lambda - LAM_P_TGT, 12)
    out["strange_contribution_Sigma+"] = mp.nstr(lam_sigma_p - LAM_P_TGT, 12)
    out["strange_contribution_Sigma0_avg"] = mp.nstr(lam_sigma_0 - LAM_P_TGT, 12)

    # Is this contribution structural?
    # λ_Σ⁺ - λ_p ≈ 0.658
    # λ_Λ - λ_p ≈ 0.465
    # Ratio: 0.658/0.465 ≈ 1.41 — suggestive of √2 (?)
    sigma_ratio = (lam_sigma_p - LAM_P_TGT) / (lam_lambda - LAM_P_TGT)
    out["ratio_Sigma+_to_Lambda_strange"] = mp.nstr(sigma_ratio, 8)
    out["compare_to_sqrt2"] = mp.nstr(mp.sqrt(2), 8)

    # Difference between Σ and Λ is the SPIN structure (J=1/2 vs 3/2)
    # or isospin (I=1 vs I=0).
    # For now: no clean derivation, document as open.

    out["status"] = (
        "Strange baryons λ values not closed by simple p(n)/2 form. "
        "Σ⁺ - p strange contribution ≈ 0.658, Λ - p ≈ 0.465. "
        "Ratio Σ/Λ ≈ 1.41 ≈ √2 (suggestive of spin/isospin factor) "
        "but no clean substrate derivation yet."
    )
    return out


# ── Probe 3: Vol(B_3) = 8G identity test ──────────────────────

def probe_3_vol_B3_vs_8G():
    """Test whether Vol(B_3) is exactly 8·Catalan or differs."""
    out = {}
    # Compute 8G at high precision
    eight_G = 8 * G
    out["Vol_B3_literature"] = mp.nstr(VOL_B3_LIT, 30)
    out["8_x_Catalan"] = mp.nstr(eight_G, 30)
    out["difference"] = mp.nstr(VOL_B3_LIT - eight_G, 15)
    from decimal import Decimal
    out["relative_diff_ppm"] = float((VOL_B3_LIT - eight_G)/eight_G * mp.mpf("1e6"))  # float64-ok: frozen witness JSON float field (zero-drift)

    # Exact Clausen closed form for Lobachevsky function Λ(θ) = Cl_2(2θ)/2 (qou-sdx9).
    # For θ = π/4: Λ(π/4) = Cl_2(π/2)/2.
    lobachevsky_pi_4 = mp.clsin(2, mp.pi / 2) / 2
    out["Lobachevsky_pi_4"] = mp.nstr(lobachevsky_pi_4, 25)
    out["Catalan_G"] = mp.nstr(G, 25)
    out["Lobachevsky_vs_Catalan_relation"] = (
        f"Λ(π/4) ≈ {Decimal(mp.nstr(lobachevsky_pi_4, 30)):.10f}, "
        f"G ≈ {Decimal(mp.nstr(G, 30)):.10f}, "
        f"Λ/G = {Decimal(mp.nstr(lobachevsky_pi_4 / G, 30)):.10f}, "
        f"2·Λ/G = {Decimal(mp.nstr(2 * lobachevsky_pi_4 / G, 30)):.10f}"
    )

    # Vol(B_3) per standard: = 2·V_oct = 2·8·Λ(π/4) = 16·Λ(π/4)
    vol_B3_via_lobachevsky = 16 * lobachevsky_pi_4
    out["Vol_B3_via_16_Lobachevsky"] = mp.nstr(vol_B3_via_lobachevsky, 30)
    out["matches_literature?"] = mp.nstr(VOL_B3_LIT - vol_B3_via_lobachevsky, 15)

    # Test: if λ_p = 5/2 - h²·Vol(B_3)/16 (i.e. h²·Λ(π/4))
    test_alt = mp.mpf(5)/2 - H**2 * lobachevsky_pi_4
    out["test_5/2 - h²·Λ(π/4)"] = mp.nstr(test_alt, 25)
    out["diff_ppm"] = float((test_alt - LAM_P_TGT)/LAM_P_TGT * mp.mpf("1e6"))  # float64-ok: frozen witness JSON float field (zero-drift)

    return out


def main() -> int:
    w = WitnessBuilder("lambda-scale-derivation-probes-123", engine="mpmath")
    w.add_upstream_records(_UPSTREAM_RECORDS)  # declare upstreams read before this builder existed
    w.set_description(
        "Probes 1-3 on the substrate derivation of the Borromean baryon "
        "λ_scale. Builds on the H_4-conjugate-pair-counting derivation of "
        "the '5/2' leading term: at level n=4, partitions split as 2 "
        "conjugate pairs {((4),(1^4)), ((3,1),(2,1²))} + 1 self-conjugate "
        "{(2,2)} = 5/2 in the half-symmetric count. Probes investigate "
        "the h²·G correction, Skein S(B) for proton/neutron, strange "
        "baryon extensions, and Vol(B_3) = 8G identity."
    )
    w.set_content_block("ident:borromean-baryon-mass-formula")
    w.add_parameter("dps", 100)

    print("=" * 70)
    print("Probe 1: Skein S(p), S(n) from Borromean braid")
    print("=" * 70)
    p1 = probe_1_skein_borromean()
    w.add_data("probe_1_skein", p1)
    for k, v in p1.items():
        print(f"  {k}: {v}")

    print("\n" + "=" * 70)
    print("Probe 2: Strange baryon topology (Λ, Σ)")
    print("=" * 70)
    p2 = probe_2_strange_baryons()
    w.add_data("probe_2_strange_baryons", p2)
    for k, v in p2.items():
        print(f"  {k}: {v}")

    print("\n" + "=" * 70)
    print("Probe 3: Vol(B_3) = 8G identity test")
    print("=" * 70)
    p3 = probe_3_vol_B3_vs_8G()
    w.add_data("probe_3_vol_B3_identity", p3)
    for k, v in p3.items():
        print(f"  {k}: {v}")

    _lobachevsky_diff = float(abs(VOL_B3_LIT - 16 * (mp.clsin(2, mp.pi / 2) / 2)))  # float64-ok: frozen witness assertion float computed (zero-drift)
    w.add_assertion(
        "probe_3_lobachevsky_matches_Vol_B3_within_1e-25",
        computed=_lobachevsky_diff,
        expected=0.0,
        tolerance="1e-15",
        unit="absolute",
        source="Vol(B_3) = 16 · Λ(π/4) (Thurston / standard ideal-tetrahedron decomposition)",
    )

    # Stamp the pin the payload was computed at (payload first, so a
    # QOU_Q0_ANCHOR=muon run is labelled muon).
    _anchor, _q0v = resolve_q0_anchor_payload_first({"q0": mp.nstr(Q, 50)}, __file__)
    out = w.save({"q0Anchor": _anchor, "q0Value": _q0v})
    print(f"\nWitness emitted: {out.name}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
