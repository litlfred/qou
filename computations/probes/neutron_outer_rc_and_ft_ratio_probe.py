#!/usr/bin/env python3
"""Outer radiative correction to neutron decay, and the tau_n / Ft ratio (bean qou-j0m5 lead).

Companion of `QOU/Transcendental/StandardModel/NeutronOuterRadiativeCorrection.lean`.

1. Sirlin's outer function g(E, E_m) (Sirlin, Phys. Rev. 164 (1967) 1767), averaged over the
   neutron electron spectrum p E (E_m - E)^2 without a Fermi function, the convention of
   Czarnecki-Marciano-Sirlin, PRD 100 (2019) 073008, arXiv:1907.06737, eq. (17):
   (alpha/2pi) g-bar = 0.015035. LITERATURE CHECK: reproduced with CODATA alpha and the recoil
   endpoint. That check uses measured inputs on purpose; it validates the implementation only.
2. MODEL VALUE: the same average with the model's alpha (Form C, master atlas) and the
   calibration-side masses the neutron-lifetime producer already uses. Conditional on
   `OuterRadiativeDressingClass` (no instance): the identification of the model's photon dressing
   of the electron line with Sirlin's function is the open content.
3. tau_n with the outer correction: tau_n^{f_C} / (1 + delta_out), read from the
   weak-kms-passivity witness.
4. Attribution of the remaining tau_n miss into |V_ud|^2, (1 + 3 g^2), outer and inner factors.
   The inner factor (1 + Delta_R^V) and Ft are comparison-side literature numbers, used only to
   say where the miss sits; nothing here is wired as a prediction.
5. The tau_n / Ft ratio: by `rate_ratio_eq` it is free of |V_ud| and of the inner correction,
   so the data-side value of (1 + 3 lambda^2) it implies tests the axial coupling alone.

Comparison inputs (never upstream of a model number):
  tau_n = 878.4(5) s (PDG 2024); Ft = 3072.24(1.85) s (Hardy-Towner, PRC 102 (2020) 045501);
  Delta_R^V = 0.02467(27) (PDG 2024 review 67, used with eq. 67.4); f_n = 1.6887 (CMS 2018).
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
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from codata_constants import (  # noqa: E402
    M_E_MEV,
    M_N_MEV_VALIDATION,
    M_P_MEV_VALIDATION,
)

COMPUTE_DPS = 40
OUTPUT_DPS = 30


def fmt(x: mp.mpf, dps: int = OUTPUT_DPS) -> str:
    return mp.nstr(x, dps)


def sirlin_g(M: mp.mpf, Em: mp.mpf, E: mp.mpf) -> mp.mpf:
    """Sirlin's outer function, energies in units of m_e (matches `sirlinG` in the Lean file)."""
    one = mp.mpf(1)
    b = mp.sqrt(E * E - one) / E
    th = mp.log((one + b) / (one - b)) / 2
    spence = -mp.polylog(2, 2 * b / (one + b))  # L(x) = int_0^x log(1-t)/t dt = -Li2(x)
    return (
        3 * mp.log(M) - mp.mpf(3) / 4
        + 4 * (th / b - one) * ((Em - E) / (3 * E) - mp.mpf(3) / 2 + mp.log(2 * (Em - E)))
        + 4 / b * spence
        + th / b * (2 * (one + b * b) + (Em - E) ** 2 / (6 * E * E) - 4 * th)
    )


def gbar(M: mp.mpf, Em: mp.mpf) -> mp.mpf:
    """Spectrum average with weight p E (E_m - E)^2 (no Fermi function; CMS 2019 eq. 17)."""
    one = mp.mpf(1)
    w = lambda E: mp.sqrt(E * E - one) * E * (Em - E) ** 2  # noqa: E731
    num = mp.quad(lambda E: w(E) * sirlin_g(M, Em, E), [one, Em])
    # Exact Fermi phase-space integral: int_1^{Em} sqrt(E^2 - 1) E (Em - E)^2 dE
    # = ((2 Em^4 - 9 Em^2 - 8) sqrt(Em^2 - 1) + 15 Em log(Em + sqrt(Em^2 - 1))) / 60.
    p_m = mp.sqrt(Em * Em - one)
    den = (
        (2 * Em ** 4 - 9 * Em ** 2 - 8) * p_m
        + 15 * Em * mp.log(Em + p_m)
    ) / mp.mpf(60)
    return num / den


def main() -> int:
    t0 = time.time()
    mp.mp.dps = COMPUTE_DPS
    one = mp.mpf(1)
    hundred = mp.mpf(100)
    two_pi = 2 * mp.pi

    q0 = q_at(COMPUTE_DPS)
    me = mp.mpf(M_E_MEV)
    mpr = mp.mpf(M_P_MEV_VALIDATION)
    mn = mp.mpf(M_N_MEV_VALIDATION)
    M = mpr / me
    # Recoil endpoint total electron energy, in units of m_e.
    Em = (mn ** 2 - mpr ** 2 + me ** 2) / (2 * mn) / me

    wb = WitnessBuilder("neutron-outer-rc-and-ft-ratio-probe", engine="mpmath").set_description(
        "Sirlin outer radiative correction to neutron decay (literature reproduction, then the model "
        "value conditional on OuterRadiativeDressingClass), tau_n with the outer factor, attribution "
        "of the tau_n miss, and the V_ud- and inner-free tau_n/Ft ratio (rate_ratio_eq)."
    )
    wb.add_parameter("compute_dps", COMPUTE_DPS)
    wb.add_parameter("q0_anchor", "proton")
    wb.add_parameter("zero_fitting", True)

    # 1. Literature reproduction (measured alpha; implementation check only).
    alpha_codata = codata("fine-structure constant").value
    gb_lit = gbar(M, Em)
    d_out_lit = alpha_codata / two_pi * gb_lit
    cms_eq17 = mp.mpf("0.015035")
    wb.add_assertion(
        name="outer_correction_reproduces_cms2019_eq17",
        computed=fmt(d_out_lit, 12),
        expected=fmt(cms_eq17),
        tolerance="5e-7",
        source="Czarnecki-Marciano-Sirlin PRD 100 (2019) 073008, eq. (17)",
    )

    # 2. Model value (model alpha from the master atlas, Form C since 2026-12-26).
    atlas = json.loads((_ROOT / "computations/master-atlas-80dps.witness.json").read_text())
    alpha_inv_model = mp.mpf(atlas["data"]["observables"]["alpha_em_inv_form_c_bloch_b3"]["pred"])
    alpha_model = one / alpha_inv_model
    d_out_model = alpha_model / two_pi * gb_lit
    wb.add_assertion(
        name="outer_correction_linear_in_alpha",
        computed=fmt(d_out_model / d_out_lit, 25),
        expected=fmt(alpha_model / alpha_codata, 25),
        tolerance="1e-30",
        source="NeutronOuterRadiativeCorrection.dressing_ratio (fixed kinematics, linear in alpha)",
    )

    # 3. tau_n with the outer correction.
    wk = json.loads(
        (_ROOT / "computations/probes/weak-kms-passivity-couplings-and-tau-n-probe.witness.json").read_text()
    )["data"]
    wk_n = wk["neutron_lifetime_and_electroweak_bridge"]
    wk_c = wk["axial_and_cabibbo_couplings"]
    tau_fc = mp.mpf(wk_n["tau_n_behrens_buhring_s"])
    tau_exp = mp.mpf("878.4")
    tau_exp_unc = mp.mpf("0.5")
    tau_out = tau_fc / (one + d_out_model)
    wb.add_assertion(
        name="lifetime_with_outer_divides_by_one_plus_delta",
        computed=fmt(tau_out * (one + d_out_model), 25),
        expected=fmt(tau_fc, 25),
        tolerance="1e-30",
        source="NeutronOuterRadiativeCorrection.lifetime_with_outer",
    )

    # 4. Attribution of the tau_n miss (comparison side).
    g_model = mp.mpf(wk_c["g_A_zero_pred"])
    lam = mp.mpf(wk_c["g_A_pdg2024"])
    vud_model = mp.mpf(wk_c["V_ud_pred"])
    vud_exp = mp.mpf(wk_c["V_ud_pdg2024"])
    delta_rv = mp.mpf("0.02467")
    fac_vud = (vud_exp / vud_model) ** 2
    fac_axial = (1 + 3 * lam ** 2) / (1 + 3 * g_model ** 2)
    fac_outer = one + d_out_model
    fac_inner = one + delta_rv
    product = fac_vud * fac_axial * fac_outer * fac_inner
    actual = tau_fc / tau_exp
    residual = actual / product

    # 5. tau_n / Ft ratio: implied (1 + 3 lambda^2) with V_ud and the inner correction cancelled.
    ft = mp.mpf("3072.24")
    ft_unc = mp.mpf("1.85")
    f_n = mp.mpf("1.6887")
    ln2 = mp.log(2)
    one_plus_3l2_data = 2 * ft / (ln2 * f_n * (one + d_out_model) * tau_exp)
    lam_eff = mp.sqrt((one_plus_3l2_data - one) / 3)
    one_plus_3g2_model = one + 3 * g_model ** 2
    ratio_rel = one_plus_3g2_model / one_plus_3l2_data - one
    rel_unc = mp.sqrt((ft_unc / ft) ** 2 + (tau_exp_unc / tau_exp) ** 2)

    wb.add_data(
        "outer_correction",
        {
            "M_nucleon_over_me": fmt(M),
            "Em_over_me": fmt(Em),
            "gbar": fmt(gb_lit),
            "delta_out_codata_alpha": fmt(d_out_lit),
            "delta_out_cms2019_eq17": "0.015035",
            "alpha_inv_model_form_c": fmt(alpha_inv_model),
            "delta_out_model": fmt(d_out_model),
            "status": "Conditional on OuterRadiativeDressingClass (no instance)",
        },
    )
    wb.add_data(
        "tau_n_with_outer",
        {
            "tau_n_fC_s": fmt(tau_fc),
            "tau_n_fC_outer_s": fmt(tau_out),
            "tau_n_pdg2024_s": "878.4",
            "rel_err_before": fmt(tau_fc / tau_exp - one, 12),
            "rel_err_after": fmt(tau_out / tau_exp - one, 12),
            "z_pull_after": fmt((tau_out - tau_exp) / tau_exp_unc, 12),
        },
    )
    wb.add_data(
        "tau_n_miss_attribution",
        {
            "factor_Vud_sq_exp_over_model": fmt(fac_vud, 15),
            "factor_axial_lambda_over_model": fmt(fac_axial, 15),
            "factor_outer": fmt(fac_outer, 15),
            "factor_inner_DeltaRV_literature": fmt(fac_inner, 15),
            "product_of_factors": fmt(product, 15),
            "tau_fC_over_tau_exp": fmt(actual, 15),
            "unattributed_residual": fmt(residual, 15),
            "note": "Inner Delta_R^V = 0.02467 is a literature number on the comparison side; it is not "
                    "derived in the corpus (research bean for the B3(C) gamma-W box).",
        },
    )
    wb.add_data(
        "tau_n_over_Ft_ratio",
        {
            "Ft_hardy_towner_2020_s": "3072.24",
            "f_n": "1.6887",
            "one_plus_3lambda2_data": fmt(one_plus_3l2_data, 15),
            "lambda_eff_data": fmt(lam_eff, 15),
            "one_plus_3g2_model": fmt(one_plus_3g2_model, 15),
            "rel_err_model_vs_data": fmt(ratio_rel, 12),
            "data_rel_unc": fmt(rel_unc, 6),
            "z_pull": fmt(ratio_rel / rel_unc, 8),
            "note": "Free of |V_ud| and Delta_R^V by rate_ratio_eq; delta_RC^lambda is not removed, so this "
                    "compares to the physical lambda, not to lattice g_A.",
        },
    )

    out = wb.save({"q0Anchor": "proton", "q0Value": mp.nstr(q0, 50)})
    print(
        f"delta_out: CODATA alpha {fmt(d_out_lit, 8)} (CMS 0.015035), model {fmt(d_out_model, 8)}; "
        f"tau_n {fmt(tau_fc, 8)} -> {fmt(tau_out, 8)} s ({fmt((tau_out / tau_exp - one) * hundred, 5)}%); "
        f"attribution residual {fmt(residual, 8)}; "
        f"(1+3g^2) model/data {fmt(ratio_rel * hundred, 5)}% , lambda_eff {fmt(lam_eff, 7)}",
        flush=True,
    )
    print(f"Saved witness -> {out} (elapsed {time.time() - t0:.2f}s)", flush=True)
    return 0


if __name__ == "__main__":
    sys.exit(main())
