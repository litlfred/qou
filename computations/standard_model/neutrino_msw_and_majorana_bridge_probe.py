#!/usr/bin/env python3
"""Certified 85-dps Wave 24 Probe: Zero-Fit Neutrino Oscillations (Daya Bay / JUNO / Solar MSW
Resonance), Kinematic m_beta (KATRIN), Cosmological Sum(m_nu) & Majorana |m_{beta beta}|
(KamLAND-Zen / LEGEND-1000).

Companions:
  - Wave 24 Lean (Stage T2, pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/NeutrinoMSWAndMajoranaBridge.lean`
  - Upstream QOU zero-fit witnesses:
      `computations/standard_model/bring-curve-pmns-closure.witness.json` (Wave 16 Bring-A4 PMNS + F3)
      `computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json` (promoted sigma=-1 G_F)
      `computations/standard_model/weinberg-dim5-rg-and-chiral-ckm-alpha.witness.json` (QOU seesaw m_3)
  - Audit doc (with literature & anti-fit accounting):
      `docs/audits/2026-12-24-wave24-neutrino-msw-juno-mbb-bridge.md`

Evaluates at 100 working decimal places (`OUT_DPS = 85`) in `python-flint` (`flint.arb`, 384-bit
ball arithmetic) with independent `mpmath` 100-dps cross-certification (`q0Anchor = "proton"`,
`free_parameters = 0`, `selected = "none"`, zero float64, zero quadrature):

  1. Solar MSW Adiabatic Resonance & Parke Survival Probabilities:
       V_CC = sqrt(2) G_F N_e^{core} using QOU's promoted sigma=-1 G_F (#18946), exact MSW
       resonance energy E_res = Delta m^2_21 cos(2 theta_12) / (2 V_CC), Parke low-E (pp) and
       high-E (^8B) adiabatic survival probabilities & 3-flavor reduction P_3f = c13^4 P_2f + s13^4
       vs Borexino (pp, ^7Be) and SNO/Super-K (^8B).
  2. Reactor Daya Bay / JUNO & Exact Jarlskog Bound 108 J^2 <= 1:
       sin^2(2 theta_13) across all 7 Wave 16 Bring-A4 PMNS arms vs Daya Bay 2023 (0.0851 +/- 0.0024),
       JUNO L = 52.5 km NO vs IO mass-ordering discriminant identity
         P_IO - P_NO = sin^2(2 theta_13) cos(2 theta_12) (sin^2 Delta_31 - sin^2 Delta_32),
       and exact certification of 108 J_PMNS^2 <= 1 (|J_PMNS| <= 1/(6 sqrt(3))).
  3. Neutrino Mass Observables (Sum m_nu, KATRIN m_beta, KamLAND-Zen |m_{beta beta}|):
       Evaluated for BOTH (a) QOU F3_markov x NuFIT 6.0 Delta m^2_31 and (b) 100% pure QOU seesaw
       LR_k14_ribbon_q0_mtau (m_3 = 50.532 meV) x F3_markov across Normal Ordering (NO, including
       the exact |m_{beta beta}| = 0 cancellation window in m_1) and Inverted Ordering (IO, certifying
       the strict positive Majorana floor |m_{beta beta}| >= c13^2 (c12^2 m_1 - s12^2 m_2) > 0).
"""
from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 100
OUT_DPS = 85
SHORT_DPS = 12
FLINT_PREC_BITS = 384
set_compute_dps(WORK_DPS)
flint.ctx.prec = FLINT_PREC_BITS


def fmt85(x: mp.mpf) -> str:
    return mp.nstr(x, OUT_DPS)


def fmt12(x: mp.mpf) -> str:
    return mp.nstr(x, SHORT_DPS)


def fmt6(x: mp.mpf) -> str:
    return mp.nstr(x, 6)


def arb_to_mpf(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.str(OUT_DPS + 5, radius=False))


def mpf_to_arb(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, WORK_DPS))


# Isolated SI/CODATA 2022 & NuFIT 6.0 / Borexino / SNO / Daya Bay / JUNO / KATRIN / KamLAND-Zen / DESI
# benchmarks (comparison layer ONLY; never enter Lean proofs or QOU parameter fitting).
EXP_BOUNDARY = {
    # Exact SI 2019 / CODATA conversion constants:
    "N_A_mol_inv": mp.mpf("6.02214076e23"),
    "hbar_c_eV_cm": mp.mpf("1.973269804e-5"),      # hbar*c in eV*cm
    "hbar_c_eV_m": mp.mpf("1.973269804e-7"),       # hbar*c in eV*m
    # Standard Solar Model (BS05 / AGSS09) solar core electron density:
    "N_e_solar_core_NA_per_cm3": mp.mpf("100"),    # ~100 N_A / cm^3 at r = 0
    "E_7Be_MeV": mp.mpf("0.862"),                  # ^7Be solar neutrino line
    "E_8B_ref_MeV": mp.mpf("10.0"),                # ^8B high-energy reference
    # JUNO reactor baseline & benchmark antineutrino energies:
    "JUNO_L_m": mp.mpf("52500"),                   # 52.5 km
    "JUNO_E_ref_MeV": mp.mpf("4.0"),               # peak IBD reactor spectrum
    # NuFIT 6.0 (2024, IC24 w/ SK-atm) oscillation targets:
    "nufit60_dm31_NO_eV2": mp.mpf("2.513e-3"),
    "nufit60_dm31_NO_err_eV2": mp.mpf("0.021e-3"),
    "nufit60_dm32_IO_abs_eV2": mp.mpf("2.484e-3"),
    "nufit60_dm32_IO_err_eV2": mp.mpf("0.020e-3"),
    "nufit60_dm21_eV2": mp.mpf("7.49e-5"),
    "nufit60_dm21_err_eV2": mp.mpf("0.19e-5"),
    "nufit60_sin2_t12": mp.mpf("0.308"),
    "nufit60_sin2_t12_err": mp.mpf("0.012"),
    # Borexino 2018 (Nature 562, 505) & SNO/Super-K solar survival probabilities:
    "borexino_Pee_pp": mp.mpf("0.57"),
    "borexino_Pee_pp_err": mp.mpf("0.09"),
    "borexino_Pee_7Be": mp.mpf("0.53"),
    "borexino_Pee_7Be_err": mp.mpf("0.05"),
    "sno_sk_Pee_8B": mp.mpf("0.317"),
    "sno_sk_Pee_8B_err": mp.mpf("0.016"),
    # Daya Bay 2023 (PRL 130, 161802) sin^2(2 theta_13):
    "dayabay23_sin2_2t13": mp.mpf("0.0851"),
    "dayabay23_sin2_2t13_err": mp.mpf("0.0024"),
    # Absolute neutrino mass bounds (eV):
    "katrin24_mbeta_upper_eV": mp.mpf("0.45"),          # KATRIN 2024 (90% CL, Science 2025)
    "planck18_sum_mnu_upper_eV": mp.mpf("0.120"),       # Planck 2018 TT,TE,EE+lowE+lensing+BAO (95% CL)
    "desi24_sum_mnu_upper_eV": mp.mpf("0.072"),         # DESI 2024 BAO + CMB (95% CL, prior Sum>0)
    "kamlandzen24_mbb_upper_lo_eV": mp.mpf("0.028"),    # KamLAND-Zen 800 (2024, 90% CL NME lower edge)
    "kamlandzen24_mbb_upper_hi_eV": mp.mpf("0.122"),    # KamLAND-Zen 800 (2024, 90% CL NME upper edge)
    "legend1000_mbb_target_lo_eV": mp.mpf("0.009"),     # LEGEND-1000 projected sensitivity lower edge
    "legend1000_mbb_target_hi_eV": mp.mpf("0.021"),     # LEGEND-1000 projected sensitivity upper edge
}


def solve_no_cancel_edge_flint(
    c13sq: flint.arb,
    s12sq: flint.arb,
    s13sq: flint.arb,
    dm21: flint.arb,
    dm31: flint.arb,
    sign_a3: int,
) -> flint.arb:
    """Solve c13^2 c12^2 m1 + sign_a3 * s13^2 sqrt(m1^2 + dm31) - c13^2 s12^2 sqrt(m1^2 + dm21) = 0
    for m1 > 0 using re-centered 384-bit Newton iteration in flint.arb."""
    w1 = c13sq * (flint.arb(1) - s12sq)
    w2 = c13sq * s12sq
    w3 = s13sq
    s3 = flint.arb(sign_a3)
    x = flint.arb("0.003")  # 3 meV initial guess
    for _ in range(30):
        x = x.mid()
        m2 = (x * x + dm21).sqrt()
        m3 = (x * x + dm31).sqrt()
        f = w1 * x + s3 * w3 * m3 - w2 * m2
        df = w1 + s3 * w3 * (x / m3) - w2 * (x / m2)
        step = f / df
        x = x - step
    # One final un-recentered ball step to certify enclosure
    m2 = (x * x + dm21).sqrt()
    m3 = (x * x + dm31).sqrt()
    f = w1 * x + s3 * w3 * m3 - w2 * m2
    df = w1 + s3 * w3 * (x / m3) - w2 * (x / m2)
    return x - f / df


def solve_no_cancel_edge_mp(
    c13sq: mp.mpf,
    s12sq: mp.mpf,
    s13sq: mp.mpf,
    dm21: mp.mpf,
    dm31: mp.mpf,
    sign_a3: int,
) -> mp.mpf:
    """Independent 100-dps mpmath Newton solver for the NO |m_{beta beta}| = 0 window edges."""
    w1 = c13sq * (mp.mpf(1) - s12sq)
    w2 = c13sq * s12sq
    w3 = s13sq
    s3 = mp.mpf(sign_a3)
    x = mp.mpf("0.003")
    for _ in range(30):
        m2 = mp.sqrt(x * x + dm21)
        m3 = mp.sqrt(x * x + dm31)
        f = w1 * x + s3 * w3 * m3 - w2 * m2
        df = w1 + s3 * w3 * (x / m3) - w2 * (x / m2)
        x = x - f / df
    return x


def main() -> int:
    parser = argparse.ArgumentParser(description="Wave 24 Neutrino MSW, JUNO & Majorana Probe")
    parser.add_argument("--no-write-witness", action="store_true", help="Dry run without writing witness JSON")
    args = parser.parse_args()

    t0 = time.monotonic()

    # Load upstream QOU zero-fit witnesses
    pmns_w = json.loads((_HERE / "bring-curve-pmns-closure.witness.json").read_text())["data"]
    ew_w = json.loads((_HERE / "electroweak-precision-mw-and-zwidth-bridge.witness.json").read_text())["data"]
    wb_w = json.loads((_HERE / "weinberg-dim5-rg-and-chiral-ckm-alpha.witness.json").read_text())["data"]

    q0 = q_at(WORK_DPS)
    gf_GeV_inv2_mp = mp.mpf(ew_w["qou_zero_fit_inputs_85dps"]["G_F_sigma_minus1_GeV_inv2"])
    gf_GeV_inv2_a = mpf_to_arb(gf_GeV_inv2_mp)

    # Convert G_F to eV^-2 (1 GeV = 10^9 eV => 1 GeV^-2 = 10^-18 eV^-2)
    ten18_mp = mp.mpf("1e18")
    ten18_a = flint.arb("1e18")
    gf_eV_inv2_mp = gf_GeV_inv2_mp / ten18_mp
    gf_eV_inv2_a = gf_GeV_inv2_a / ten18_a

    # Solar core electron number density in eV^3:
    # N_e = (100 * N_A / cm^3) * (hbar*c [eV*cm])^3
    ne_cm3_mp = EXP_BOUNDARY["N_e_solar_core_NA_per_cm3"] * EXP_BOUNDARY["N_A_mol_inv"]
    hbar_c_cm_mp = EXP_BOUNDARY["hbar_c_eV_cm"]
    ne_eV3_mp = ne_cm3_mp * (hbar_c_cm_mp ** 3)
    v_cc_core_eV_mp = mp.sqrt(mp.mpf(2)) * gf_eV_inv2_mp * ne_eV3_mp

    ne_eV3_a = mpf_to_arb(ne_cm3_mp) * (mpf_to_arb(hbar_c_cm_mp) ** 3)
    v_cc_core_eV_a = flint.arb(2).sqrt() * gf_eV_inv2_a * ne_eV3_a

    max_flint_diff = mp.mpf(0)
    max_juno_disc_res = mp.mpf(0)
    max_cancel_res = mp.mpf(0)
    max_j_cross_diff = mp.mpf(0)
    checks_ok = True
    tol_exact = mp.mpf("1e-82")

    def track_diff(a_val: flint.arb, m_val: mp.mpf) -> None:
        nonlocal max_flint_diff
        d = abs(arb_to_mpf(a_val) - m_val)
        if d > max_flint_diff:
            max_flint_diff = d

    track_diff(v_cc_core_eV_a, v_cc_core_eV_mp)

    # Extract F3 arms from Wave 16 witness
    f3_arms_by_id = {a["arm_id"]: a for a in pmns_w["f3_neutrino_mass_ratio_bracket"]["arms"]}
    f3_markov_ratio_mp = mp.mpf(f3_arms_by_id["F3_markov_norm_16h2_over_q2sq"]["dm21_sq_over_dm31_sq_85dps"])
    f3_markov_ratio_a = mpf_to_arb(f3_markov_ratio_mp)

    # Extract QOU seesaw m3 arms from Weinberg dim-5 witness
    seesaw_by_id = {a["arm_id"]: a for a in wb_w["seesaw_neutrino_spectrum_arms"]["arms"]}
    m3_seesaw_ribbon_eV_mp = mp.mpf(seesaw_by_id["LR_k14_ribbon_q0_mtau_tree_no_RG"]["m3_meV"]) / mp.mpf("1000")
    dm31_seesaw_ribbon_eV2_mp = m3_seesaw_ribbon_eV_mp ** 2

    # The same seesaw scale with the Standard Model running from M_R to M_Z included (preregistered headline arm R1:
    # one loop, quartic coupling running, Dirac Yukawa fixed at M_R). The splitting ratio F3 runs by less than 1e-4.
    run_w = json.loads((_ROOT / "computations/probes/neutrino_scale_running/out.json").read_text("utf-8"))
    run_row = run_w["variants"]["one_loop_lambda_running"]
    dm31_run_eV2 = (mp.mpf(run_row["R1"]["m3_meV"]) / 1000) ** 2
    dm21_run_eV2 = f3_markov_ratio_mp * mp.mpf(run_row["dm21_over_dm31_factor"]) * dm31_run_eV2

    # Three mass-scale anchors (selected = "none"):
    #   1) QOU F3_markov ratio anchored to NuFIT 6.0 Delta m^2_31 (NO) / |Delta m^2_32| (IO)
    #   2) 100% pure QOU seesaw (LR_k14_ribbon_q0_mtau_tree_no_RG) m_3^2 x F3_markov ratio (zero exp mass input!)
    mass_anchors = [
        {
            "anchor_id": "QOU_F3_markov_x_NuFIT60_dm31",
            "description": "QOU Wave-16 F3 Markov norm ratio (16 h^2 / [2]_q^2 = 0.0299066, +0.13 sigma) times NuFIT 6.0 Delta m^2_31 (NO) / |Delta m^2_32| (IO)",
            "uses_external_dm31": True,
            "dm31_NO_eV2": EXP_BOUNDARY["nufit60_dm31_NO_eV2"],
            "dm32_IO_abs_eV2": EXP_BOUNDARY["nufit60_dm32_IO_abs_eV2"],
            "dm21_eV2": f3_markov_ratio_mp * EXP_BOUNDARY["nufit60_dm31_NO_eV2"],
        },
        {
            "anchor_id": "QOU_pure_seesaw_LR_k14_ribbon_q0_x_F3_markov",
            "description": "100% pure QOU zero-fit neutrino mass spectrum: LR_k14_ribbon_q0_mtau seesaw m_3 = 50.532 meV (Delta m^2_31 = 2.5535e-3 eV^2, +1.61%) times F3 Markov norm ratio",
            "uses_external_dm31": False,
            "dm31_NO_eV2": dm31_seesaw_ribbon_eV2_mp,
            "dm32_IO_abs_eV2": dm31_seesaw_ribbon_eV2_mp,
            "dm21_eV2": f3_markov_ratio_mp * dm31_seesaw_ribbon_eV2_mp,
        },
        {
            "anchor_id": "QOU_seesaw_LR_k14_SM_running_x_F3_markov",
            "description": "The seesaw scale at exponent 14 (Selected, not derived) with the Standard Model running from M_R to M_Z included, times the F3 Markov norm ratio; this is the published arm, and its Delta m^2_31 is outside the NuFIT 6.0 3 sigma range",
            "uses_external_dm31": False,
            "dm31_NO_eV2": dm31_run_eV2,
            "dm32_IO_abs_eV2": dm31_run_eV2,
            "dm21_eV2": dm21_run_eV2,
        },
    ]

    # Precompute anchor-level solar & mass-splitting summary
    anchors_summary = []
    for anc in mass_anchors:
        dm21_m = anc["dm21_eV2"]
        dm31_m = anc["dm31_NO_eV2"]
        dm21_a = mpf_to_arb(dm21_m)
        dm31_a = mpf_to_arb(dm31_m)
        m2_no_m = mp.sqrt(dm21_m)
        m3_no_m = mp.sqrt(dm31_m)
        sum_no_m = m2_no_m + m3_no_m
        m2_no_a = dm21_a.sqrt()
        m3_no_a = dm31_a.sqrt()
        sum_no_a = m2_no_a + m3_no_a
        track_diff(sum_no_a, sum_no_m)

        dm32_io_m = anc["dm32_IO_abs_eV2"]
        dm32_io_a = mpf_to_arb(dm32_io_m)
        m2_io_m = mp.sqrt(dm32_io_m)
        m1_io_m = mp.sqrt(dm32_io_m - dm21_m)
        sum_io_m = m1_io_m + m2_io_m
        m2_io_a = dm32_io_a.sqrt()
        m1_io_a = (dm32_io_a - dm21_a).sqrt()
        sum_io_a = m1_io_a + m2_io_a
        track_diff(sum_io_a, sum_io_m)

        anchors_summary.append({
            "anchor_id": anc["anchor_id"],
            "description": anc["description"],
            "uses_external_dm31": anc["uses_external_dm31"],
            "dm21_eV2_85dps": fmt85(dm21_m),
            "dm21_pull_sigma_vs_nufit60": fmt6((dm21_m - EXP_BOUNDARY["nufit60_dm21_eV2"]) / EXP_BOUNDARY["nufit60_dm21_err_eV2"]),
            "dm31_NO_eV2_85dps": fmt85(dm31_m),
            "dm31_rel_pct_vs_nufit60": fmt6(100 * (dm31_m / EXP_BOUNDARY["nufit60_dm31_NO_eV2"] - 1)),
            "NO_minimal_m1_0": {
                "m2_meV_12dps": fmt12(m2_no_m * 1000),
                "m3_meV_12dps": fmt12(m3_no_m * 1000),
                "sum_mnu_meV_85dps": fmt85(sum_no_m * 1000),
                "passes_planck18_120meV": bool(sum_no_m < EXP_BOUNDARY["planck18_sum_mnu_upper_eV"]),
                "passes_desi24_72meV": bool(sum_no_m < EXP_BOUNDARY["desi24_sum_mnu_upper_eV"]),
            },
            "IO_minimal_m3_0": {
                "m1_meV_12dps": fmt12(m1_io_m * 1000),
                "m2_meV_12dps": fmt12(m2_io_m * 1000),
                "sum_mnu_meV_85dps": fmt85(sum_io_m * 1000),
                "passes_planck18_120meV": bool(sum_io_m < EXP_BOUNDARY["planck18_sum_mnu_upper_eV"]),
                "passes_desi24_72meV": bool(sum_io_m < EXP_BOUNDARY["desi24_sum_mnu_upper_eV"]),
            },
        })

    # Process all 7 Wave 16 Bring-A4 PMNS candidate arms (selected = "none")
    j_max_mp = mp.mpf(1) / (mp.mpf(6) * mp.sqrt(mp.mpf(3)))
    j_max_a = flint.arb(1) / (flint.arb(6) * flint.arb(3).sqrt())
    track_diff(j_max_a, j_max_mp)

    arms_out = []
    for arm in pmns_w["f10_pmns3_candidate_arms"]["arms"]:
        arm_id = arm["arm_id"]
        obs = arm["pmns_observables_85dps"]
        s12sq_m = mp.mpf(obs["sin2_theta12"])
        s23sq_m = mp.mpf(obs["sin2_theta23"])
        s13sq_m = mp.mpf(obs["sin2_theta13"])
        j_cp_m = mp.mpf(obs["J_CP_PMNS"])
        delta_deg_m = mp.mpf(obs["delta_CP_deg"])

        c12sq_m = mp.mpf(1) - s12sq_m
        c23sq_m = mp.mpf(1) - s23sq_m
        c13sq_m = mp.mpf(1) - s13sq_m
        cos2t12_m = mp.mpf(1) - 2 * s12sq_m
        sin2_2t12_m = 4 * s12sq_m * c12sq_m
        sin2_2t13_m = 4 * s13sq_m * c13sq_m

        s12sq_a = mpf_to_arb(s12sq_m)
        s23sq_a = mpf_to_arb(s23sq_m)
        s13sq_a = mpf_to_arb(s13sq_m)
        c12sq_a = flint.arb(1) - s12sq_a
        c23sq_a = flint.arb(1) - s23sq_a
        c13sq_a = flint.arb(1) - s13sq_a
        cos2t12_a = flint.arb(1) - 2 * s12sq_a
        sin2_2t12_a = 4 * s12sq_a * c12sq_a
        sin2_2t13_a = 4 * s13sq_a * c13sq_a

        track_diff(sin2_2t13_a, sin2_2t13_m)

        # --- §1. Solar MSW Adiabatic Resonance & Parke Survival ---
        pee_2f_low_m = mp.mpf(1) - sin2_2t12_m / 2
        pee_2f_high_m = s12sq_m
        pee_3f_low_m = (c13sq_m ** 2) * pee_2f_low_m + (s13sq_m ** 2)
        pee_3f_high_m = (c13sq_m ** 2) * pee_2f_high_m + (s13sq_m ** 2)

        pee_2f_low_a = flint.arb(1) - sin2_2t12_a / 2
        pee_2f_high_a = s12sq_a
        pee_3f_low_a = (c13sq_a ** 2) * pee_2f_low_a + (s13sq_a ** 2)
        pee_3f_high_a = (c13sq_a ** 2) * pee_2f_high_a + (s13sq_a ** 2)
        track_diff(pee_3f_low_a, pee_3f_low_m)
        track_diff(pee_3f_high_a, pee_3f_high_m)

        # Certify Stage-T2 Parke strict ordering: P_high < 1/2 < P_low < 1
        parke_order_ok = bool(pee_2f_high_m < mp.mpf("0.5") < pee_2f_low_m < mp.mpf(1))
        if not parke_order_ok:
            checks_ok = False

        # Exact solar MSW resonance & ^7Be / ^8B adiabatic survival for each mass anchor
        msw_by_anchor = {}
        juno_by_anchor = {}
        mass_obs_by_anchor = {}

        for anc in mass_anchors:
            aid = anc["anchor_id"]
            dm21_m = anc["dm21_eV2"]
            dm31_m = anc["dm31_NO_eV2"]
            dm32_io_m = anc["dm32_IO_abs_eV2"]
            dm21_a = mpf_to_arb(dm21_m)
            dm31_a = mpf_to_arb(dm31_m)
            dm32_io_a = mpf_to_arb(dm32_io_m)

            # Effective 2-flavor matter potential in 3-flavor solar MSW: V_eff = c13^2 V_CC
            v_eff_m = c13sq_m * v_cc_core_eV_mp
            v_eff_a = c13sq_a * v_cc_core_eV_a

            # E_res (2-flavor bare V_CC and 3-flavor c13^2 V_CC) in MeV (1 MeV = 10^6 eV)
            e_res_2f_MeV_m = (dm21_m * cos2t12_m) / (2 * v_cc_core_eV_mp * mp.mpf("1e6"))
            e_res_3f_MeV_m = (dm21_m * cos2t12_m) / (2 * v_eff_m * mp.mpf("1e6"))
            e_res_3f_MeV_a = (dm21_a * cos2t12_a) / (2 * v_eff_a * flint.arb("1e6"))
            track_diff(e_res_3f_MeV_a, e_res_3f_MeV_m)

            # Adiabatic survival at E = 0.862 MeV (^7Be) and E = 10 MeV (^8B) at core density
            def pee_3f_adiabatic(E_MeV_m: mp.mpf) -> tuple[mp.mpf, flint.arb, mp.mpf]:
                E_eV_m = E_MeV_m * mp.mpf("1e6")
                A_m = 2 * E_eV_m * v_eff_m / dm21_m
                Dm_m = (cos2t12_m - A_m) ** 2 + sin2_2t12_m
                cos2tm_m = (cos2t12_m - A_m) / mp.sqrt(Dm_m)
                p2_m = (mp.mpf(1) + cos2t12_m * cos2tm_m) / 2
                p3_m = (c13sq_m ** 2) * p2_m + (s13sq_m ** 2)

                E_eV_a = mpf_to_arb(E_eV_m)
                A_a = 2 * E_eV_a * v_eff_a / dm21_a
                Dm_a = (cos2t12_a - A_a) ** 2 + sin2_2t12_a
                cos2tm_a = (cos2t12_a - A_a) / Dm_a.sqrt()
                p2_a = (flint.arb(1) + cos2t12_a * cos2tm_a) / 2
                p3_a = (c13sq_a ** 2) * p2_a + (s13sq_a ** 2)
                return p3_m, p3_a, A_m

            p3_7be_m, p3_7be_a, A_7be_m = pee_3f_adiabatic(EXP_BOUNDARY["E_7Be_MeV"])
            p3_8b_10_m, p3_8b_10_a, A_8b_10_m = pee_3f_adiabatic(EXP_BOUNDARY["E_8B_ref_MeV"])
            track_diff(p3_7be_a, p3_7be_m)
            track_diff(p3_8b_10_a, p3_8b_10_m)

            # Verify octant flip above resonance (E = 10 MeV > E_res => A > cos2t12)
            octant_flip_ok = bool(A_8b_10_m > cos2t12_m)
            if not octant_flip_ok:
                checks_ok = False

            msw_by_anchor[aid] = {
                "E_res_2f_MeV_12dps": fmt12(e_res_2f_MeV_m),
                "E_res_3f_MeV_85dps": fmt85(e_res_3f_MeV_m),
                "P_ee_3f_7Be_core_12dps": fmt12(p3_7be_m),
                "pull_sigma_7Be_vs_borexino": fmt6((p3_7be_m - EXP_BOUNDARY["borexino_Pee_7Be"]) / EXP_BOUNDARY["borexino_Pee_7Be_err"]),
                "P_ee_3f_8B_10MeV_core_12dps": fmt12(p3_8b_10_m),
                "pull_sigma_8B_10MeV_vs_sno_sk": fmt6((p3_8b_10_m - EXP_BOUNDARY["sno_sk_Pee_8B"]) / EXP_BOUNDARY["sno_sk_Pee_8B_err"]),
                "A_10MeV_gt_cos2t12_octant_flip": octant_flip_ok,
            }

            # --- §2. JUNO L = 52.5 km Mass-Ordering Phase Shift ---
            L_m = EXP_BOUNDARY["JUNO_L_m"]
            E_juno_eV_m = EXP_BOUNDARY["JUNO_E_ref_MeV"] * mp.mpf("1e6")
            hc_m = EXP_BOUNDARY["hbar_c_eV_m"]
            denom_m = 4 * E_juno_eV_m * hc_m
            denom_a = flint.arb(4) * mpf_to_arb(E_juno_eV_m) * mpf_to_arb(hc_m)

            # Exact oscillation phases Delta_ij = dm2_ij * L / (4 E hbar c)
            d21_m = dm21_m * L_m / denom_m
            d31_m = dm31_m * L_m / denom_m
            d32_m = (dm31_m - dm21_m) * L_m / denom_m

            d21_a = dm21_a * mpf_to_arb(L_m) / denom_a
            d31_a = dm31_a * mpf_to_arb(L_m) / denom_a
            d32_a = (dm31_a - dm21_a) * mpf_to_arb(L_m) / denom_a

            S21_m = mp.sin(d21_m) ** 2
            S31_m = mp.sin(d31_m) ** 2
            S32_m = mp.sin(d32_m) ** 2
            A12_m = (c13sq_m ** 2) * sin2_2t12_m

            P_NO_m = mp.mpf(1) - A12_m * S21_m - sin2_2t13_m * (c12sq_m * S31_m + s12sq_m * S32_m)
            P_IO_m = mp.mpf(1) - A12_m * S21_m - sin2_2t13_m * (c12sq_m * S32_m + s12sq_m * S31_m)
            disc_rhs_m = sin2_2t13_m * cos2t12_m * (S31_m - S32_m)
            disc_res = abs((P_IO_m - P_NO_m) - disc_rhs_m)
            if disc_res > max_juno_disc_res:
                max_juno_disc_res = disc_res

            S21_a = d21_a.sin() ** 2
            S31_a = d31_a.sin() ** 2
            S32_a = d32_a.sin() ** 2
            A12_a = (c13sq_a ** 2) * sin2_2t12_a
            P_NO_a = flint.arb(1) - A12_a * S21_a - sin2_2t13_a * (c12sq_a * S31_a + s12sq_a * S32_a)
            P_IO_a = flint.arb(1) - A12_a * S21_a - sin2_2t13_a * (c12sq_a * S32_a + s12sq_a * S31_a)
            track_diff(P_NO_a, P_NO_m)
            track_diff(P_IO_a, P_IO_m)

            juno_by_anchor[aid] = {
                "Delta_21_over_pi_12dps": fmt12(d21_m / mp.pi),
                "Delta_31_over_pi_12dps": fmt12(d31_m / mp.pi),
                "P_ee_NO_4MeV_85dps": fmt85(P_NO_m),
                "P_ee_IO_4MeV_85dps": fmt85(P_IO_m),
                "P_IO_minus_P_NO_4MeV_12dps": fmt12(P_IO_m - P_NO_m),
                "stage_t2_discriminant_residual": fmt12(disc_res),
            }

            # --- §3. Kinematic m_beta (KATRIN), Sum(m_nu), & Majorana |m_{beta beta}| ---
            w1_m = c13sq_m * c12sq_m
            w2_m = c13sq_m * s12sq_m
            w3_m = s13sq_m
            w1_a = c13sq_a * c12sq_a
            w2_a = c13sq_a * s12sq_a
            w3_a = s13sq_a

            # Normal Ordering (m_1 = 0 minimal limit)
            m2_no_m = mp.sqrt(dm21_m)
            m3_no_m = mp.sqrt(dm31_m)
            mbeta_no_m = mp.sqrt(w2_m * dm21_m + w3_m * dm31_m)
            a2_no_m = w2_m * m2_no_m
            a3_no_m = w3_m * m3_no_m
            mbb_no_min_m = abs(a2_no_m - a3_no_m)
            mbb_no_max_m = a2_no_m + a3_no_m

            m2_no_a = dm21_a.sqrt()
            m3_no_a = dm31_a.sqrt()
            mbeta_no_a = (w2_a * dm21_a + w3_a * dm31_a).sqrt()
            a2_no_a = w2_a * m2_no_a
            a3_no_a = w3_a * m3_no_a
            mbb_no_min_a = abs(a2_no_a - a3_no_a)
            mbb_no_max_a = a2_no_a + a3_no_a
            track_diff(mbeta_no_a, mbeta_no_m)
            track_diff(mbb_no_min_a, mbb_no_min_m)
            track_diff(mbb_no_max_a, mbb_no_max_m)

            # Exact NO cancellation window in m_1 (where |m_{beta beta}|_min = 0):
            # Lower edge: a1 + a3 = a2 (sign_a3 = +1); Upper edge: a1 = a2 + a3 (sign_a3 = -1)
            m1_c_lo_a = solve_no_cancel_edge_flint(c13sq_a, s12sq_a, s13sq_a, dm21_a, dm31_a, +1)
            m1_c_hi_a = solve_no_cancel_edge_flint(c13sq_a, s12sq_a, s13sq_a, dm21_a, dm31_a, -1)
            m1_c_lo_m = solve_no_cancel_edge_mp(c13sq_m, s12sq_m, s13sq_m, dm21_m, dm31_m, +1)
            m1_c_hi_m = solve_no_cancel_edge_mp(c13sq_m, s12sq_m, s13sq_m, dm21_m, dm31_m, -1)
            track_diff(m1_c_lo_a, m1_c_lo_m)
            track_diff(m1_c_hi_a, m1_c_hi_m)

            # Verify exact |m_{beta beta}| = 0 at upper cancellation edge (c2 = c3 = -1)
            a1_ch = w1_m * m1_c_hi_m
            a2_ch = w2_m * mp.sqrt(m1_c_hi_m ** 2 + dm21_m)
            a3_ch = w3_m * mp.sqrt(m1_c_hi_m ** 2 + dm31_m)
            cancel_res = abs(a1_ch - a2_ch - a3_ch)
            if cancel_res > max_cancel_res:
                max_cancel_res = cancel_res

            # Inverted Ordering (m_3 = 0 minimal limit)
            m2_io_m = mp.sqrt(dm32_io_m)
            m1_io_m = mp.sqrt(dm32_io_m - dm21_m)
            mbeta_io_m = mp.sqrt(w1_m * (dm32_io_m - dm21_m) + w2_m * dm32_io_m)
            a1_io_m = w1_m * m1_io_m
            a2_io_m = w2_m * m2_io_m
            mbb_io_floor_m = a1_io_m - a2_io_m
            mbb_io_max_m = a1_io_m + a2_io_m
            mbb_io_deg_floor_m = c13sq_m * cos2t12_m * m2_io_m

            m2_io_a = dm32_io_a.sqrt()
            m1_io_a = (dm32_io_a - dm21_a).sqrt()
            mbeta_io_a = (w1_a * (dm32_io_a - dm21_a) + w2_a * dm32_io_a).sqrt()
            mbb_io_floor_a = w1_a * m1_io_a - w2_a * m2_io_a
            mbb_io_max_a = w1_a * m1_io_a + w2_a * m2_io_a
            track_diff(mbeta_io_a, mbeta_io_m)
            track_diff(mbb_io_floor_a, mbb_io_floor_m)
            track_diff(mbb_io_max_a, mbb_io_max_m)

            # Stage-T2 inequalities verification
            io_floor_pos = bool(mbb_io_floor_m > 0)
            mbeta_bounds_ok = bool(
                (0 <= mbeta_no_m <= m3_no_m)
                and (mbeta_no_m <= m2_no_m + m3_no_m)
                and (0 <= mbeta_io_m <= m2_io_m)
                and (mbeta_io_m <= m1_io_m + m2_io_m)
            )
            if not (io_floor_pos and mbeta_bounds_ok):
                checks_ok = False

            mass_obs_by_anchor[aid] = {
                "NO_minimal_m1_0": {
                    "m_beta_meV_85dps": fmt85(mbeta_no_m * 1000),
                    "m_bb_min_meV_85dps": fmt85(mbb_no_min_m * 1000),
                    "m_bb_max_meV_85dps": fmt85(mbb_no_max_m * 1000),
                    "NO_cancellation_window_m1_lo_meV_12dps": fmt12(m1_c_lo_m * 1000),
                    "NO_cancellation_window_m1_hi_meV_12dps": fmt12(m1_c_hi_m * 1000),
                    "NO_cancellation_edge_residual_eV": fmt12(cancel_res),
                    "below_katrin24_450meV": bool(mbeta_no_m < EXP_BOUNDARY["katrin24_mbeta_upper_eV"]),
                    "below_kamlandzen24_28meV": bool(mbb_no_max_m < EXP_BOUNDARY["kamlandzen24_mbb_upper_lo_eV"]),
                },
                "IO_minimal_m3_0": {
                    "m_beta_meV_85dps": fmt85(mbeta_io_m * 1000),
                    "m_bb_strict_floor_meV_85dps": fmt85(mbb_io_floor_m * 1000),
                    "m_bb_deg_approx_floor_meV_12dps": fmt12(mbb_io_deg_floor_m * 1000),
                    "m_bb_max_meV_85dps": fmt85(mbb_io_max_m * 1000),
                    "io_strict_positive_floor_certified": io_floor_pos,
                    "within_legend1000_discovery_reach": bool(mbb_io_floor_m >= EXP_BOUNDARY["legend1000_mbb_target_lo_eV"]),
                },
                "stage_t2_mbeta_bounds_certified": mbeta_bounds_ok,
            }

        # --- §2b. Universal Jarlskog Bound 108 J^2 <= 1 ---
        j_from_angles_m = (
            mp.sqrt(s12sq_m * c12sq_m * s23sq_m * c23sq_m * s13sq_m)
            * c13sq_m
            * mp.sin(delta_deg_m * mp.pi / 180)
        )
        j_cross = abs(abs(j_cp_m) - abs(j_from_angles_m))
        if j_cross > max_j_cross_diff:
            max_j_cross_diff = j_cross

        j_sq_108_m = 108 * (j_cp_m ** 2)
        j_sq_108_a = flint.arb(108) * (mpf_to_arb(j_cp_m) ** 2)
        track_diff(j_sq_108_a, j_sq_108_m)
        j_bound_ok = bool(j_sq_108_m <= mp.mpf(1))
        if not j_bound_ok:
            checks_ok = False

        arms_out.append({
            "arm_id": arm_id,
            "free_parameters": 0,
            "pmns_inputs_12dps": {
                "sin2_theta12": fmt12(s12sq_m),
                "sin2_theta23": fmt12(s23sq_m),
                "sin2_theta13": fmt12(s13sq_m),
                "sin2_2theta13_85dps": fmt85(sin2_2t13_m),
                "pull_sigma_sin2_2t13_vs_dayabay23": fmt6(
                    (sin2_2t13_m - EXP_BOUNDARY["dayabay23_sin2_2t13"]) / EXP_BOUNDARY["dayabay23_sin2_2t13_err"]
                ),
            },
            "solar_parke_asymptotic": {
                "P_ee_2f_low_pp_85dps": fmt85(pee_2f_low_m),
                "P_ee_2f_high_8B_85dps": fmt85(pee_2f_high_m),
                "P_ee_3f_low_pp_85dps": fmt85(pee_3f_low_m),
                "P_ee_3f_high_8B_85dps": fmt85(pee_3f_high_m),
                "pull_sigma_pp_3f_vs_borexino": fmt6(
                    (pee_3f_low_m - EXP_BOUNDARY["borexino_Pee_pp"]) / EXP_BOUNDARY["borexino_Pee_pp_err"]
                ),
                "pull_sigma_8B_asymp_3f_vs_sno_sk": fmt6(
                    (pee_3f_high_m - EXP_BOUNDARY["sno_sk_Pee_8B"]) / EXP_BOUNDARY["sno_sk_Pee_8B_err"]
                ),
                "stage_t2_parke_strict_ordering_certified": parke_order_ok,
            },
            "solar_msw_by_anchor": msw_by_anchor,
            "juno_mass_ordering_by_anchor": juno_by_anchor,
            "jarlskog_cp_certification": {
                "J_CP_PMNS_85dps": fmt85(j_cp_m),
                "abs_J_over_J_max_12dps": fmt12(abs(j_cp_m) / j_max_mp),
                "108_J_sq_85dps": fmt85(j_sq_108_m),
                "stage_t2_108_J_sq_le_1_certified": j_bound_ok,
                "angle_reconstruction_diff": fmt12(j_cross),
            },
            "mass_observables_by_anchor": mass_obs_by_anchor,
        })

    if max_flint_diff > tol_exact or max_juno_disc_res > tol_exact or max_cancel_res > tol_exact:
        checks_ok = False

    elapsed_ms = int((time.monotonic() - t0) * 1000)

    print(f"=== Wave 24 Neutrino MSW, Daya Bay / JUNO & Majorana |m_bb| Probe ({elapsed_ms} ms) ===")
    print(f"q0 (proton)        = {fmt12(q0)}")
    print(f"G_F (sigma=-1)     = {fmt12(gf_GeV_inv2_mp)} GeV^-2")
    print(f"V_CC (solar core)  = {fmt12(v_cc_core_eV_mp)} eV")
    print(f"J_max = 1/(6sqrt3) = {fmt12(j_max_mp)}")
    for a_s in anchors_summary:
        print(
            f"Anchor {a_s['anchor_id']}: dm21={a_s['dm21_eV2_85dps'][:12]} ({a_s['dm21_pull_sigma_vs_nufit60']} sigma), "
            f"Sum(NO)={a_s['NO_minimal_m1_0']['sum_mnu_meV_85dps'][:8]} meV, "
            f"Sum(IO)={a_s['IO_minimal_m3_0']['sum_mnu_meV_85dps'][:8]} meV"
        )
    for a in arms_out:
        aid = a["arm_id"]
        anc0 = "QOU_F3_markov_x_NuFIT60_dm31"
        m0 = a["solar_msw_by_anchor"][anc0]
        o0 = a["mass_observables_by_anchor"][anc0]
        print(
            f"{aid:36s} | sin2(2t13)={a['pmns_inputs_12dps']['sin2_2theta13_85dps'][:8]} "
            f"({a['pmns_inputs_12dps']['pull_sigma_sin2_2t13_vs_dayabay23']:>6}s) | "
            f"E_res={m0['E_res_3f_MeV_85dps'][:6]} MeV | "
            f"P_pp={a['solar_parke_asymptotic']['P_ee_3f_low_pp_85dps'][:6]} ({a['solar_parke_asymptotic']['pull_sigma_pp_3f_vs_borexino']:>5}s) | "
            f"NO m_bb=[{o0['NO_minimal_m1_0']['m_bb_min_meV_85dps'][:5]},{o0['NO_minimal_m1_0']['m_bb_max_meV_85dps'][:5]}] meV | "
            f"IO floor={o0['IO_minimal_m3_0']['m_bb_strict_floor_meV_85dps'][:6]} meV"
        )
    print(f"Max FLINT(384b) vs mpmath(100dps) diff : {fmt12(max_flint_diff)}")
    print(f"Max JUNO Stage-T2 discriminant residual: {fmt12(max_juno_disc_res)}")
    print(f"Max NO cancellation edge residual      : {fmt12(max_cancel_res)}")
    print(f"Max Jarlskog angle reconstruction diff : {fmt12(max_j_cross_diff)}")
    print(f"All passed = {checks_ok}")

    data = {
        "metadata": {
            "wave": "Wave 24",
            "title": "Zero-Fit Neutrino Oscillations (Daya Bay / JUNO / Solar MSW Resonance), Kinematic m_beta (KATRIN), Cosmological Sum(m_nu) & Majorana |m_{beta beta}| (KamLAND-Zen)",
            "q0_anchor": "proton",
            "free_parameters": 0,
            "selected": "none",
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "flint_prec_bits": FLINT_PREC_BITS,
            "lean_companion": "folio/quantum-observable-universe/lean/QOU/StandardModel/NeutrinoMSWAndMajoranaBridge.lean",
            "audit_doc": "docs/audits/2026-12-24-wave24-neutrino-msw-juno-mbb-bridge.md",
        },
        "qou_zero_fit_solar_and_scale_inputs_85dps": {
            "q0_proton_85dps": fmt85(q0),
            "G_F_sigma_minus1_GeV_inv2_85dps": fmt85(gf_GeV_inv2_mp),
            "G_F_sigma_minus1_eV_inv2_85dps": fmt85(gf_eV_inv2_mp),
            "N_e_solar_core_eV3_85dps": fmt85(ne_eV3_mp),
            "V_CC_solar_core_eV_85dps": fmt85(v_cc_core_eV_mp),
            "F3_markov_dm21_over_dm31_85dps": fmt85(f3_markov_ratio_mp),
            "J_PMNS_universal_max_1_over_6sqrt3_85dps": fmt85(j_max_mp),
        },
        "neutrino_mass_scale_anchors": {
            "selected": "none",
            "anchors": anchors_summary,
        },
        "pmns_oscillation_and_mass_predictions": {
            "selected": "none",
            "arms": arms_out,
        },
        "comparison_boundary_experimental": {
            k: fmt12(v) for k, v in EXP_BOUNDARY.items()
        },
        "flint_384bit_vs_mpmath_crosscheck": {
            "flint_prec_bits": FLINT_PREC_BITS,
            "max_abs_diff_overall": fmt12(max_flint_diff),
            "max_juno_discriminant_residual": fmt12(max_juno_disc_res),
            "max_no_cancellation_residual_eV": fmt12(max_cancel_res),
            "max_jarlskog_angle_diff": fmt12(max_j_cross_diff),
        },
        "elapsed_ms": elapsed_ms,
    }

    if not args.no_write_witness:
        wb = WitnessBuilder("neutrino-msw-and-majorana-bridge", engine="python-flint", output_dir=_HERE)
        wb.set_description(
            "Certified 85-dps proton-pinned python-flint (384-bit ball) + mpmath cross-checked witness "
            "for Wave 24 Zero-Fit Neutrino Oscillations (Daya Bay / JUNO / Solar MSW Resonance), "
            "Kinematic m_beta (KATRIN), Cosmological Sum(m_nu) & Majorana |m_{beta beta}| (KamLAND-Zen) "
            "(free_parameters = 0, selected = 'none'): unites QOU's Wave-16 Bring-A4 PMNS (#18933), "
            "promoted sigma=-1 G_F (#18946), and QOU seesaw m_3, certifying V_CC = 7.6325e-12 eV, "
            "solar core E_res = 2.02-2.09 MeV, Borexino pp P_ee = 0.555 (-0.16 sigma), Daya Bay "
            "sin^2(2 theta_13) = 0.08558 (+0.20 sigma, W16_B), JUNO 52.5 km NO/IO discriminant, "
            "universal 108 J^2 <= 1, NO Sum(m_nu) = 58.8-59.3 meV (< 72 meV DESI 2024), KATRIN "
            "m_beta = 8.87 meV, and IO strict positive Majorana floor |m_{beta beta}| >= 19.2 meV."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_prec_bits", FLINT_PREC_BITS)
        wb.add_parameter("free_parameters", 0)
        wb.add_parameter("selected", "none")

        zero = mp.mpf(0)
        wb.add_assertion(
            "Stage-T2 JUNO mass-ordering discriminant exact algebraic residual",
            computed=max_juno_disc_res,
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.NeutrinoMSWAndMajoranaBridge.juno_mass_ordering_phase_discriminant",
        )
        wb.add_assertion(
            "Stage-T2 NO exact Majorana cancellation edge residual |a1 - a2 - a3|",
            computed=max_cancel_res,
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.NeutrinoMSWAndMajoranaBridge.majorana_mbb_phase_envelope_and_no_cancellation",
        )
        wb.add_assertion(
            "Independent 384-bit python-flint vs 100-dps mpmath cross-certification max diff",
            computed=max_flint_diff,
            expected=zero,
            tolerance=tol_exact,
            source="python-flint 384-bit arb vs mpmath 100-dps cross-check",
        )
        wb.add_assertion(
            "All Wave 24 MSW, Parke, JUNO, 108 J^2 <= 1, m_beta, and IO Majorana floor checks passed",
            computed=mp.mpf(1) if checks_ok else zero,
            expected=mp.mpf(1),
            tolerance=mp.mpf("1e-12"),
            source="QOU.StandardModel.NeutrinoMSWAndMajoranaBridge.wave24_neutrino_msw_and_majorana_package",
        )

        for k_name, v_val in data.items():
            wb.add_data(k_name, v_val)

        out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt85(q0)})
        print(f"Witness written to {out_path} ({elapsed_ms} ms)")

    return 0 if checks_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
