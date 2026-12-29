#!/usr/bin/env python3
"""Neutron phase-space factor f, computed term by term (bean qou-g0jn).

Companion of `QOU/Transcendental/StandardModel/NeutronPhaseSpaceIntegral.lean`.

The free-neutron rate law is
    1/tau_n = (G_F^2 m_e^5 / 2 pi^3) |V_ud|^2 (1 + 3 g_A^2) f (1 + RC).
The tau_n producer (`weak_kms_passivity_couplings_and_tau_n_probe.py`) reads f as the literature
number 1.6887 (Wilkinson, Nucl. Phys. A377 (1982) 474, recomputed in Czarnecki-Marciano-Sirlin,
PRD 98 (2018) 073008, arXiv:1802.01804) and also reports a point-Dirac integral 1.6925 with the
mass-difference endpoint. This probe computes f from the standard allowed-spectrum formula:

    f = int_1^{W0} p W (W0 - W)^2 F0(W) L0(W) (1 + zeta_NLO(W)) dW,

1. W0: the exact recoil endpoint (m_n^2 - m_p^2 + m_e^2) / (2 m_n m_e), Lean `QOU.Core.BetaRecoilEndpoint.recoilEndpoint_spec`;
   the mass-difference endpoint is too large by ((m_n - m_p)^2 - m_e^2) / (2 m_n), Lean
   `massDiff_sub_recoilEndpoint`.
2. f0 = bare integral, closed form proved in Lean `integral_eq_f0`; checked here by quadrature.
3. F0: relativistic Fermi function, Z = 1 (Behrens-Buhring form).
4. L0: finite-size factor to order alpha R (Hayen et al., Rev. Mod. Phys. 90 (2018) 015008, eq. 16).
5. zeta_NLO: order E/M recoil shape plus weak magnetism (Ivanov et al., arXiv:2104.11080,
   Appendix B, eq. B-2), with g_A and kappa = mu_p - mu_n - 1.

Pre-registration: /mnt/project-files/beta-rate-law/preregistration.md (written before computing).

Input labels. Comparison-side (measured, labelled, never a model output): the nucleon masses
(W0; the corpus has no derived m_n - m_p at this precision), the proton charge radius (arm A),
kappa. Model side: alpha (Form C, master atlas), g_A^(0) (weak-KMS witness), R = hbar/(m_p c) (arm B).
Nothing is fitted and nothing is wired to the scorecard.
"""

from __future__ import annotations

import json
import sys
import time
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[2]
for _p in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
    "computations/probes",
):
    sys.path.insert(0, str(_ROOT / _p))

import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from codata_constants import (  # noqa: E402
    M_E_MEV,
    M_N_MEV_VALIDATION,
    M_P_MEV_VALIDATION,
)

COMPUTE_DPS = 40
OUTPUT_DPS = 25


def fmt(x: mp.mpf, dps: int = OUTPUT_DPS) -> str:
    return mp.nstr(x, dps)


def f0_closed(w0: mp.mpf) -> mp.mpf:
    """Lean `NeutronPhaseSpaceIntegral.f0`."""
    p0 = mp.sqrt(w0 ** 2 - 1)
    return p0 / 60 * (2 * w0 ** 4 - 9 * w0 ** 2 - 8) + w0 / 4 * mp.log(w0 + p0)


def fermi_f0(w: mp.mpf, r: mp.mpf, al: mp.mpf) -> mp.mpf:
    """Relativistic Fermi function, Z = 1; energies in m_e, radius in hbar/(m_e c)."""
    p = mp.sqrt(w ** 2 - 1)
    g = mp.sqrt(1 - al ** 2)
    eta = al * w / p
    return (
        2 * (g + 1) * (2 * p * r) ** (2 * (g - 1)) * mp.exp(mp.pi * eta)
        * abs(mp.gamma(mp.mpc(g, eta))) ** 2 / mp.gamma(2 * g + 1) ** 2
    )


def finite_size_l0(w: mp.mpf, r: mp.mpf, al: mp.mpf) -> mp.mpf:
    """Hayen et al. 2018 eq. (16), Z = 1, beta-minus."""
    g = mp.sqrt(1 - al ** 2)
    return (
        1 + mp.mpf(13) / 60 * al ** 2
        - al * w * r * (41 - 26 * g) / (15 * (2 * g - 1))
        - al * r * g * (17 - 2 * g) / (30 * w * (2 * g - 1))
    )


def zeta_nlo(w: mp.mpf, w0: mp.mpf, m_n_over_me: mp.mpf, g: mp.mpf, kap: mp.mpf) -> mp.mpf:
    """Recoil shape + weak magnetism, order W/M (Ivanov et al. 2021, eq. B-2), units of m_e."""
    a = -2 * g * (g + kap + 1)
    b = 10 * g ** 2 + 4 * (kap + 1) * g + 2
    return (w0 / m_n_over_me) / (1 + 3 * g ** 2) * (a + b * w / w0 + a / (w0 * w))


def spectrum_integral(w0: mp.mpf, shape) -> mp.mpf:
    return mp.quad(lambda w: mp.sqrt(w ** 2 - 1) * w * (w0 - w) ** 2 * shape(w), [1, w0])


def main() -> int:
    t0 = time.time()
    set_compute_dps(COMPUTE_DPS)
    one = mp.mpf(1)
    hundred = mp.mpf(100)
    q0 = q_at(COMPUTE_DPS)

    me = mp.mpf(M_E_MEV)
    mpr = mp.mpf(M_P_MEV_VALIDATION)
    mn = mp.mpf(M_N_MEV_VALIDATION)
    m_nuc = (mn + mpr) / 2 / me

    w0_dm = (mn - mpr) / me
    w0 = (mn ** 2 - mpr ** 2 + me ** 2) / (2 * mn) / me
    endpoint_gap_lean = ((mn - mpr) ** 2 - me ** 2) / (2 * mn) / me

    alpha_codata = codata("fine-structure constant").value
    atlas = json.loads((_ROOT / "computations" / "master-atlas-80dps.witness.json").read_text())
    alpha_model = one / mp.mpf(atlas["data"]["observables"]["alpha_em_inv_form_c_bloch_b3"]["pred"])

    lam_e = codata("reduced Compton wavelength").value
    r_charge = codata("proton rms charge radius").value / lam_e  # arm A (measured)
    r_compton = me / mpr  # arm B (hbar / m_p c)

    kap = (
        codata("proton mag. mom. to nuclear magneton ratio").value
        - codata("neutron mag. mom. to nuclear magneton ratio").value
        - 1
    )
    wk = json.loads(
        (_ROOT / "computations" / "probes" / "weak-kms-passivity-couplings-and-tau-n-probe.witness.json").read_text()
    )
    wk_c = wk["data"]["axial_and_cabibbo_couplings"]
    wk_t = wk["data"]["neutron_lifetime_and_electroweak_bridge"]
    g_model = mp.mpf(wk_c["g_A_zero_pred"])
    lam_pdg = mp.mpf(wk_c["g_A_pdg2024"])
    f_lit = mp.mpf("1.6887")

    wb = WitnessBuilder("neutron-phase-space-factor-probe", engine="mpmath").set_description(
        "Neutron phase-space factor f computed term by term (recoil endpoint, Fermi function, finite "
        "size, recoil shape and weak magnetism) against the literature value 1.6887 used by the "
        "tau_n producer; closed form of the bare integral proved in Lean."
    )
    wb.add_parameter("compute_dps", COMPUTE_DPS)
    wb.add_parameter("q0_anchor", "proton")
    wb.add_parameter("zero_fitting", True)

    # Step 1 and 2: endpoint and bare integral.
    f0_dm = f0_closed(w0_dm)
    f0_rec = f0_closed(w0)
    f0_quad = spectrum_integral(w0, lambda w: one)
    wb.add_assertion(
        name="closed_form_matches_quadrature",
        computed=fmt(f0_quad, 35),
        expected=fmt(f0_rec, 35),
        tolerance="1e-30",
        source="NeutronPhaseSpaceIntegral.integral_eq_f0",
    )
    wb.add_assertion(
        name="endpoint_gap_matches_lean_identity",
        computed=fmt(w0_dm - w0, 35),
        expected=fmt(endpoint_gap_lean, 35),
        tolerance="1e-30",
        source="QOU.Core.BetaRecoilEndpoint.massDiff_sub_recoilEndpoint",
    )
    f0_dm_stored = mp.mpf(wk_t["f0_bare_phase_space"])
    wb.add_assertion(
        name="mass_difference_f0_matches_tau_n_producer",
        computed=fmt(f0_dm, 30),
        expected=fmt(f0_dm_stored, 30),
        tolerance="1e-30",
        source="weak_kms_passivity_couplings_and_tau_n_probe.f0_phase_space",
    )

    def full_f(al, r, g, w_end=w0, with_l0=True, with_nlo=True):
        def shape(w):
            s = fermi_f0(w, r, al)
            if with_l0:
                s *= finite_size_l0(w, r, al)
            if with_nlo:
                s *= 1 + zeta_nlo(w, w_end, m_nuc, g, kap)
            return s
        return spectrum_integral(w_end, shape)

    # Step 3-5, literature check (CODATA alpha, measured radius, PDG lambda).
    f_F_dm = full_f(alpha_codata, r_charge, lam_pdg, w_end=w0_dm, with_l0=False, with_nlo=False)
    f_F = full_f(alpha_codata, r_charge, lam_pdg, with_l0=False, with_nlo=False)
    f_FL = full_f(alpha_codata, r_charge, lam_pdg, with_nlo=False)
    f_full_lit = full_f(alpha_codata, r_charge, lam_pdg)
    rel_lit = f_full_lit / f_lit - one

    # Model arm (model alpha, model g_A^(0), R = hbar / m_p c).
    f_full_model = full_f(alpha_model, r_compton, g_model)
    f_full_model_rp = full_f(alpha_model, r_charge, g_model)
    sens_radius = f_full_model / f_full_model_rp - one
    sens_alpha = full_f(alpha_model, r_charge, lam_pdg) / f_full_lit - one
    sens_gA = f_full_model_rp / full_f(alpha_model, r_charge, lam_pdg) - one

    # Pre-registered predictions.
    gap_total = mp.mpf(wk_t["fC_point_dirac_bare_alpha"]) - f_lit
    endpoint_share = (f_F_dm - f_F) / (f_F_dm - f_lit)
    p1 = endpoint_share >= mp.mpf("0.7")
    p2 = abs(rel_lit) <= mp.mpf("2e-4")
    p3 = abs(sens_radius) <= mp.mpf("1e-3")
    p4 = abs(sens_alpha) <= mp.mpf("1e-5")

    # Effect on tau_n of replacing the literal 1.6887 with the computed model f.
    tau_bb = mp.mpf(wk_t["tau_n_behrens_buhring_s"])
    tau_new = tau_bb * f_lit / f_full_model
    tau_exp = mp.mpf("878.4")

    wb.add_data(
        "inputs",
        {
            "W0_mass_difference": fmt(w0_dm),
            "W0_recoil": fmt(w0),
            "alpha_codata": fmt(alpha_codata),
            "alpha_model_form_c": fmt(alpha_model),
            "R_charge_radius_over_lambda_e": fmt(r_charge),
            "R_compton_proton_over_lambda_e": fmt(r_compton),
            "kappa_p_minus_kappa_n": fmt(kap),
            "g_A_zero_model": fmt(g_model),
            "lambda_pdg": fmt(lam_pdg),
            "labels": "masses, charge radius, kappa: measured (comparison side); alpha_model, g_A_zero, "
                      "hbar/m_p c: model side.",
        },
    )
    wb.add_data(
        "f_term_by_term_literature_check",
        {
            "f0_mass_difference_endpoint": fmt(f0_dm),
            "f0_recoil_endpoint": fmt(f0_rec),
            "times_F0_mass_difference_endpoint": fmt(f_F_dm),
            "times_F0": fmt(f_F),
            "times_F0_L0": fmt(f_FL),
            "times_F0_L0_NLO": fmt(f_full_lit),
            "literature_f": "1.6887",
            "rel_vs_literature": fmt(rel_lit, 12),
            "step_endpoint_rel": fmt(f0_rec / f0_dm - one, 12),
            "step_fermi_rel": fmt(f_F / f0_rec - one, 12),
            "step_finite_size_rel": fmt(f_FL / f_F - one, 12),
            "step_recoil_shape_weak_magnetism_rel": fmt(f_full_lit / f_FL - one, 12),
        },
    )
    wb.add_data(
        "f_model",
        {
            "f_model": fmt(f_full_model),
            "rel_vs_literature": fmt(f_full_model / f_lit - one, 12),
            "sensitivity_radius_hbar_mpc_vs_charge_radius": fmt(sens_radius, 12),
            "sensitivity_alpha_model_vs_codata": fmt(sens_alpha, 12),
            "sensitivity_gA_model_vs_lambda": fmt(sens_gA, 12),
        },
    )
    wb.add_data(
        "preregistered_predictions",
        {
            "P1_endpoint_share_of_point_dirac_gap": fmt(endpoint_share, 10),
            "P1_holds": bool(p1),
            "P2_literature_within_2e-4": bool(p2),
            "P3_radius_sensitivity_below_1e-3": bool(p3),
            "P4_alpha_sensitivity_below_1e-5": bool(p4),
            "point_dirac_gap_to_literature": fmt(gap_total, 12),
            "note": "P1 overshoots: the endpoint alone takes f below 1.6887; recoil shape and weak "
                    "magnetism add it back.",
        },
    )
    wb.add_data(
        "tau_n_effect",
        {
            "tau_n_with_literal_f_s": fmt(tau_bb, 15),
            "tau_n_with_computed_model_f_s": fmt(tau_new, 15),
            "rel_vs_pdg_before_pct": fmt((tau_bb / tau_exp - one) * hundred, 8),
            "rel_vs_pdg_after_pct": fmt((tau_new / tau_exp - one) * hundred, 8),
            "note": "Same G_F, V_ud, g_A^(0) and no radiative factor as the producer's f_C row.",
        },
    )

    out = wb.save({"q0Anchor": "proton", "q0Value": mp.nstr(q0, 50)})
    print(
        f"f0 {fmt(f0_dm, 10)} -> recoil endpoint {fmt(f0_rec, 10)} -> x F0 {fmt(f_F, 10)} -> x L0 "
        f"{fmt(f_FL, 10)} -> x (1+NLO) {fmt(f_full_lit, 10)}  (lit 1.6887, rel {fmt(rel_lit, 4)}); "
        f"model f {fmt(f_full_model, 10)}; sens R {fmt(sens_radius, 3)}, alpha {fmt(sens_alpha, 3)}, "
        f"gA {fmt(sens_gA, 3)}; P1 {p1} ({fmt(endpoint_share, 4)}) P2 {p2} P3 {p3} P4 {p4}; "
        f"tau_n {fmt(tau_bb, 8)} -> {fmt(tau_new, 8)} s",
        flush=True,
    )
    print(f"Saved witness -> {out} (elapsed {time.time() - t0:.2f}s)", flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
