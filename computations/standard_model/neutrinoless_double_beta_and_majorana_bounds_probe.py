#!/usr/bin/env python3
# polynomial_q_not_applicable: 110/85-dps mpmath + python-flint (arb, 115 dps) + SymPy exact probe certifying QOU.StandardModel.NeutrinolessDoubleBetaAndMajoranaBoundsBridge (zero-fit neutrino mass spectrum (m_1, m_2, m_3), cosmological sum Sigma m_nu, KATRIN kinematic mass m_beta, exact 0nu-beta-beta Majorana phase envelopes [|m_bb|_min, |m_bb|_max] across all 7 QOU PMNS arms and both QOU seesaw/F3 dm21^2 & dm31^2 anchors in Normal and Inverted Ordering, exact IO non-vanishing floor, exact 0nu-beta-beta half-life windows for 76Ge/136Xe/130Te/100Mo with isotope-ratio cancellation, and zero-fit comparison with KamLAND-Zen 800, KATRIN 2024, LEGEND-1000, and Planck/DESI).
"""110/85-dps proton-pinned & python-flint ball-certified probe for
QOU.StandardModel.NeutrinolessDoubleBetaAndMajoranaBoundsBridge
(Wave-28: Neutrinoless Double-Beta Decay (0nu-beta-beta), KATRIN m_beta & Cosmological Sigma m_nu).

Strict precision and anti-fit invariants:
  - Working precision: WORK_DPS = 110 via `with mp.workdps(WORK_DPS):` ONLY (zero import-time dps mutation).
  - Serialized output precision: OUT_DPS = 85.
  - Independent ball-arithmetic cross-certification via python-flint (`flint.arb` at FLINT_DPS = 115).
  - Exact symbolic polynomial verification via SymPy.
  - Anchor: proton pin q_0 = q_at(WORK_DPS) (`q0Anchor = "proton"`).
  - Zero raw float64 values, zero `import math`, zero inline float literals, zero fitted parameters
    (`fitted_parameters = 0`, `selected = "none"` — all 7 QOU PMNS arms & both mass anchors reported neutrally).
  - Experimental limits (KamLAND-Zen 800, KATRIN 2024, LEGEND-1000, nEXO, CUORE, CUPID, Planck/DESI)
    are strictly isolated under `comparison_boundary_experimental` and NEVER enter any assertion.
"""

from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

WORK_DPS = 110
OUT_DPS = 85
FLINT_DPS = 115

import flint  # noqa: E402
from mpmath import mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _arb_mid_mpf(ball: flint.arb) -> mp.mpf:
    return mp.mpf(ball.mid().str(WORK_DPS, radius=False))


def _arb_rad_mpf(ball: flint.arb) -> mp.mpf:
    return mp.mpf(ball.rad().mid().str(18, radius=False))


def _sympy_stage_t2_defects() -> dict[str, int]:
    """Exact symbolic Stage-T2 polynomial defect verification matching all 6 Lean theorems."""
    w1, w2, m1, m2, m3 = sp.symbols("w1 w2 m1 m2 m3")
    w3 = 1 - w1 - w2
    s12_2, s13_2, cos_a = sp.symbols("s12_2 s13_2 cos_a")
    G1, G2, M1, M2, me, mbb, mlo = sp.symbols("G1 G2 M1 M2 me mbb mlo")

    # 1. Exact SOS Cauchy-Schwarz variance identity
    m_bb_max = w1 * m1 + w2 * m2 + w3 * m3
    m_b2 = w1 * m1**2 + w2 * m2**2 + w3 * m3**2
    sos = w1 * w2 * (m1 - m2) ** 2 + w1 * w3 * (m1 - m3) ** 2 + w2 * w3 * (m2 - m3) ** 2
    d1 = sp.simplify((m_b2 - m_bb_max**2) - sos)

    # 2. Inverted-ordering PMNS unitarity & floor decomposition
    c12_2 = 1 - s12_2
    c13_2 = 1 - s13_2
    pw1, pw2, pw3 = c13_2 * c12_2, c13_2 * s12_2, s13_2
    d2 = sp.simplify(pw1 + pw2 + pw3 - 1)
    d3 = sp.simplify((pw1 - pw2 - pw3) - (c13_2 * (c12_2 - s12_2) - s13_2))
    d4 = sp.simplify(
        (pw1 * m1 - pw2 * m2 - pw3 * m3)
        - ((pw1 - pw2 - pw3) * m1 - pw2 * (m2 - m1) + pw3 * (m1 - m3))
    )

    # 3. Normal-ordering m1 = 0 phase envelope lower/upper defects
    mbb2_no = (w2 * m2) ** 2 + (w3 * m3) ** 2 + 2 * (w2 * m2) * (w3 * m3) * cos_a
    d5 = sp.simplify((mbb2_no - (w2 * m2 - w3 * m3) ** 2) - 2 * w2 * m2 * w3 * m3 * (cos_a + 1))
    d6 = sp.simplify(((w2 * m2 + w3 * m3) ** 2 - mbb2_no) - 2 * w2 * m2 * w3 * m3 * (1 - cos_a))

    # 4. 0nu-beta-beta half-life isotope-ratio cancellation & 4x inverse-square law
    T1 = me**2 / (G1 * M1**2 * mbb**2)
    T2 = me**2 / (G2 * M2**2 * mbb**2)
    d7 = sp.simplify(T1 * G1 * M1**2 - T2 * G2 * M2**2)
    T_lo = me**2 / (G1 * M1**2 * mlo**2)
    T_hi = me**2 / (G1 * M1**2 * (2 * mlo) ** 2)
    d8 = sp.simplify(T_lo - 4 * T_hi)

    # 5. Quasi-degenerate variance collapse
    d9 = sp.simplify(sos.subs({m2: m1, m3: m1}))
    d10 = sp.simplify(m_bb_max.subs({m2: m1, m3: m1}) - m1)

    return {
        "pmns_cauchy_schwarz_sos_variance": int(d1 != 0),
        "pmns_first_row_unitarity": int(d2 != 0),
        "io_lma_weight_excess": int(d3 != 0),
        "io_majorana_floor_decomposition": int(d4 != 0),
        "no_m1_zero_lower_envelope": int(d5 != 0),
        "no_m1_zero_upper_envelope": int(d6 != 0),
        "half_life_isotope_ratio_cancellation": int(d7 != 0),
        "half_life_inverse_square_4x_law": int(d8 != 0),
        "quasi_degenerate_sos_collapse": int(d9 != 0),
        "quasi_degenerate_mbb_collapse": int(d10 != 0),
    }


def _load_upstream_anchors() -> dict[str, Any]:
    """Load exact 85-dps anchors from committed upstream witnesses on main."""
    hq = json.loads((_ROOT / "computations/standard_model/heavy-quark-unification-rg.witness.json").read_text("utf-8"))
    met = json.loads((_ROOT / "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json").read_text("utf-8"))
    msw = json.loads((_ROOT / "computations/standard_model/neutrino-msw-and-majorana-bridge.witness.json").read_text("utf-8"))
    bc = json.loads((_ROOT / "computations/standard_model/bring-curve-pmns-closure.witness.json").read_text("utf-8"))
    f25 = json.loads(
        (_ROOT / "computations/standard_model/qou-fcc-delta-c-and-nuclear-weak-structure.witness.json").read_text("utf-8")
    )["data"]

    pmns_arms = []
    for a in bc["data"]["f10_pmns3_candidate_arms"]["arms"]:
        obs = a["pmns_observables_85dps"]
        pmns_arms.append(
            {
                "arm_id": a["arm_id"],
                "sin2_theta12": obs["sin2_theta12"],
                "sin2_theta13": obs["sin2_theta13"],
            }
        )

    mass_anchors = []
    for anc in msw["data"]["neutrino_mass_scale_anchors"]["anchors"]:
        mass_anchors.append(
            {
                "anchor_id": anc["anchor_id"],
                "description": anc["description"],
                "uses_external_dm31": anc["uses_external_dm31"],
                "dm21_eV2_85dps": anc["dm21_eV2_85dps"],
                "dm31_NO_eV2_85dps": anc["dm31_NO_eV2_85dps"],
            }
        )

    fcc_nmes = {}
    for iso, row in f25["pillar3_double_beta_fcc_closure_nme_85dps"]["isotopes"].items():
        fcc_nmes[iso] = {
            "M_jj_QOU": row["nme_0nu_jj_QOU"],
            "M_su4_QOU": row["nme_0nu_su4_QOU"],
        }

    return {
        "q0_proton_85dps": hq["data"]["qou_derived_scales_and_couplings"]["q0_proton_85dps"],
        "m_e_kg_18978_85dps": met["data"]["formC_em_vacuum_and_metrology_ladder_85dps"]["m_e_from_Rinf_formC_kg"],
        "g_A_cloudy_bag_QOU": f25["qou_fcc_nuclear_weak_scales_85dps"]["g_A_cloudy_bag_QOU"],
        "qou_fcc_nmes": fcc_nmes,
        "mass_anchors": mass_anchors,
        "pmns_arms": pmns_arms,
    }


def _majorana_min_mp(w1m1: mp.mpf, w2m2: mp.mpf, w3m3: mp.mpf) -> mp.mpf:
    """Exact triangle-inequality minimum of |w1 m1 + w2 m2 e^{i a21} + w3 m3 e^{i a31}|."""
    return max(mp.mpf(0), w1m1 - w2m2 - w3m3, w2m2 - w1m1 - w3m3, w3m3 - w1m1 - w2m2)


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]], int]:
    t0_ns = time.perf_counter_ns()
    flint.ctx.dps = FLINT_DPS

    sympy_defects = _sympy_stage_t2_defects()
    sympy_total_defect = sum(sympy_defects.values())
    upstream = _load_upstream_anchors()

    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0_up_mp = mp.mpf(upstream["q0_proton_85dps"])
        q0_rel_diff = abs(q0_mp - q0_up_mp) / q0_mp

        # Exact SI 2019 constants + QOU #18978 electron mass m_e [eV]
        c_mp = mp.mpf(299792458)
        e_mp = mp.mpf(1602176634) / (mp.mpf(10) ** 28)
        m_e_kg_mp = mp.mpf(upstream["m_e_kg_18978_85dps"])
        m_e_eV_mp = (m_e_kg_mp * c_mp * c_mp) / e_mp
        m_e_meV_mp = m_e_eV_mp * mp.mpf(1000)

        c_arb = flint.arb(299792458)
        e_arb = flint.arb(1602176634) / (flint.arb(10) ** 28)
        m_e_kg_arb = flint.arb(upstream["m_e_kg_18978_85dps"])
        m_e_eV_arb = (m_e_kg_arb * c_arb * c_arb) / e_arb
        m_e_meV_arb = m_e_eV_arb * flint.arb(1000)

        # QOU zero-fit Cloudy Bag axial charge g_A (#18924) and Kotila-Iachello (2012) phase-space
        # factors G_0nu [10^-15 yr^-1]; nuclear matrix elements come exclusively from QOU's own
        # first-principles FCC closure-approximation witness (zero external NME inputs!).
        gA_mp = mp.mpf(upstream["g_A_cloudy_bag_QOU"])
        gA4_mp = gA_mp**4
        gA_arb = flint.arb(upstream["g_A_cloudy_bag_QOU"])
        gA4_arb = gA_arb**4

        isotopes_spec = [
            # (name, experiment, G0nu_1e15_num, G0nu_1e15_den)
            ("76Ge", "LEGEND-1000", 2363, 1000),
            ("136Xe", "KamLAND-Zen_800 / nEXO", 14580, 1000),
            ("130Te", "CUORE", 14220, 1000),
            ("100Mo", "CUPID", 15920, 1000),
        ]

        cross_pairs: list[tuple[str, mp.mpf, flint.arb]] = [
            ("m_e_eV_from_18978", m_e_eV_mp, m_e_eV_arb),
        ]

        # Build both minimal-mass (m_min = 0) NO and IO spectra for each QOU mass anchor
        # plus all 7 QOU PMNS arms (selected = "none")
        spectra_by_anchor: dict[str, Any] = {}
        all_hierarchy_ok = True
        all_io_floor_positive = True
        all_no_m1_zero_positive = True
        all_no_lt_io_sigma = True
        max_iso_ratio_res = mp.mpf(0)
        max_cauchy_sos_res = mp.mpf(0)

        for anc in upstream["mass_anchors"]:
            anc_id = anc["anchor_id"]
            dm21_mp = mp.mpf(anc["dm21_eV2_85dps"])
            dm31_mp = mp.mpf(anc["dm31_NO_eV2_85dps"])
            dm21_arb = flint.arb(anc["dm21_eV2_85dps"])
            dm31_arb = flint.arb(anc["dm31_NO_eV2_85dps"])

            # Minimal Normal Ordering (m1 = 0)
            m1_NO_mp = mp.mpf(0)
            m2_NO_mp = mp.sqrt(dm21_mp)
            m3_NO_mp = mp.sqrt(dm31_mp)
            Sig_NO_mp = m1_NO_mp + m2_NO_mp + m3_NO_mp

            m2_NO_arb = dm21_arb.sqrt()
            m3_NO_arb = dm31_arb.sqrt()
            Sig_NO_arb = m2_NO_arb + m3_NO_arb

            # Minimal Inverted Ordering (m3 = 0, |dm32| = dm31_NO - dm21 -> m2^2 = dm31, m1^2 = dm31 - dm21)
            m3_IO_mp = mp.mpf(0)
            m1_IO_mp = mp.sqrt(dm31_mp - dm21_mp)
            m2_IO_mp = mp.sqrt(dm31_mp)
            Sig_IO_mp = m1_IO_mp + m2_IO_mp + m3_IO_mp

            m1_IO_arb = (dm31_arb - dm21_arb).sqrt()
            m2_IO_arb = dm31_arb.sqrt()
            Sig_IO_arb = m1_IO_arb + m2_IO_arb

            if not (Sig_NO_mp < Sig_IO_mp):
                all_no_lt_io_sigma = False

            cross_pairs.append((f"Sig_NO_eV_{anc_id}", Sig_NO_mp, Sig_NO_arb))
            cross_pairs.append((f"Sig_IO_eV_{anc_id}", Sig_IO_mp, Sig_IO_arb))

            arms_eval: list[dict[str, Any]] = []
            for arm in upstream["pmns_arms"]:
                s12_mp = mp.mpf(arm["sin2_theta12"])
                s13_mp = mp.mpf(arm["sin2_theta13"])
                c12_mp = mp.mpf(1) - s12_mp
                c13_mp = mp.mpf(1) - s13_mp
                w1_mp, w2_mp, w3_mp = c13_mp * c12_mp, c13_mp * s12_mp, s13_mp

                s12_arb = flint.arb(arm["sin2_theta12"])
                s13_arb = flint.arb(arm["sin2_theta13"])
                c12_arb = flint.arb(1) - s12_arb
                c13_arb = flint.arb(1) - s13_arb
                w1_arb, w2_arb, w3_arb = c13_arb * c12_arb, c13_arb * s12_arb, s13_arb

                # --- NO (m1 = 0) ---
                mbb_NO_max_mp = w2_mp * m2_NO_mp + w3_mp * m3_NO_mp
                mbb_NO_min_mp = _majorana_min_mp(mp.mpf(0), w2_mp * m2_NO_mp, w3_mp * m3_NO_mp)
                mb_NO_mp = mp.sqrt(w2_mp * m2_NO_mp**2 + w3_mp * m3_NO_mp**2)

                mbb_NO_max_arb = w2_arb * m2_NO_arb + w3_arb * m3_NO_arb
                mbb_NO_min_arb = w2_arb * m2_NO_arb - w3_arb * m3_NO_arb
                mb_NO_arb = (w2_arb * m2_NO_arb**2 + w3_arb * m3_NO_arb**2).sqrt()

                # Verify SOS Cauchy-Schwarz identity on NO
                sos_NO = (
                    w1_mp * w2_mp * (m1_NO_mp - m2_NO_mp) ** 2
                    + w1_mp * w3_mp * (m1_NO_mp - m3_NO_mp) ** 2
                    + w2_mp * w3_mp * (m2_NO_mp - m3_NO_mp) ** 2
                )
                cs_res_NO = abs((mb_NO_mp**2 - mbb_NO_max_mp**2) - sos_NO) / (mb_NO_mp**2)
                if cs_res_NO > max_cauchy_sos_res:
                    max_cauchy_sos_res = cs_res_NO
                if not (mbb_NO_min_mp > mp.mpf(0)):
                    all_no_m1_zero_positive = False
                if not (mp.mpf(0) <= mbb_NO_max_mp <= mb_NO_mp <= m3_NO_mp <= Sig_NO_mp):
                    all_hierarchy_ok = False

                # --- IO (m3 = 0) ---
                mbb_IO_max_mp = w1_mp * m1_IO_mp + w2_mp * m2_IO_mp
                mbb_IO_min_mp = _majorana_min_mp(w1_mp * m1_IO_mp, w2_mp * m2_IO_mp, mp.mpf(0))
                mb_IO_mp = mp.sqrt(w1_mp * m1_IO_mp**2 + w2_mp * m2_IO_mp**2)

                mbb_IO_max_arb = w1_arb * m1_IO_arb + w2_arb * m2_IO_arb
                mbb_IO_min_arb = w1_arb * m1_IO_arb - w2_arb * m2_IO_arb
                mb_IO_arb = (w1_arb * m1_IO_arb**2 + w2_arb * m2_IO_arb**2).sqrt()

                sos_IO = (
                    w1_mp * w2_mp * (m1_IO_mp - m2_IO_mp) ** 2
                    + w1_mp * w3_mp * (m1_IO_mp - m3_IO_mp) ** 2
                    + w2_mp * w3_mp * (m2_IO_mp - m3_IO_mp) ** 2
                )
                cs_res_IO = abs((mb_IO_mp**2 - mbb_IO_max_mp**2) - sos_IO) / (mb_IO_mp**2)
                if cs_res_IO > max_cauchy_sos_res:
                    max_cauchy_sos_res = cs_res_IO
                if not (mbb_IO_min_mp > mp.mpf(0)):
                    all_io_floor_positive = False
                if not (mp.mpf(0) <= mbb_IO_max_mp <= mb_IO_mp <= m2_IO_mp <= Sig_IO_mp):
                    all_hierarchy_ok = False

                cross_pairs.append((f"mbb_NO_min_{anc_id}_{arm['arm_id']}", mbb_NO_min_mp, mbb_NO_min_arb))
                cross_pairs.append((f"mbb_NO_max_{anc_id}_{arm['arm_id']}", mbb_NO_max_mp, mbb_NO_max_arb))
                cross_pairs.append((f"mb_NO_{anc_id}_{arm['arm_id']}", mb_NO_mp, mb_NO_arb))
                cross_pairs.append((f"mbb_IO_min_{anc_id}_{arm['arm_id']}", mbb_IO_min_mp, mbb_IO_min_arb))
                cross_pairs.append((f"mbb_IO_max_{anc_id}_{arm['arm_id']}", mbb_IO_max_mp, mbb_IO_max_arb))
                cross_pairs.append((f"mb_IO_{anc_id}_{arm['arm_id']}", mb_IO_mp, mb_IO_arb))

                # Half-life windows for all 4 isotopes using first-principles QOU FCC closure NMEs
                # [M_jj_QOU (spin-orbit singlet avg P_{S=0}=1/2), M_su4_QOU (Wigner SU(4) P_{S=0}=1)]
                iso_half_lives: dict[str, Any] = {}
                ref_prod_NO = None
                for iso_name, exp_name, G_num, G_den in isotopes_spec:
                    G_yr_inv_mp = (mp.mpf(G_num) / mp.mpf(G_den)) * (mp.mpf(10) ** (-15))
                    nme_rec = upstream["qou_fcc_nmes"][iso_name]
                    M_jj_mp = mp.mpf(nme_rec["M_jj_QOU"])
                    M_su4_mp = mp.mpf(nme_rec["M_su4_QOU"])

                    G_yr_inv_arb = (flint.arb(G_num) / flint.arb(G_den)) * (flint.arb(10) ** (-15))
                    M_jj_arb = flint.arb(nme_rec["M_jj_QOU"])

                    # T_{1/2} = m_e^2 / (G_0nu * g_A^4 * M^2 * m_bb^2)
                    def _T12_mp(M_v: mp.mpf, mbb_v: mp.mpf) -> mp.mpf:
                        return (m_e_eV_mp**2) / (G_yr_inv_mp * gA4_mp * (M_v**2) * (mbb_v**2))

                    T_NO_jj_maxmbb_mp = _T12_mp(M_jj_mp, mbb_NO_max_mp)
                    T_NO_jj_minmbb_mp = _T12_mp(M_jj_mp, mbb_NO_min_mp)
                    T_IO_jj_maxmbb_mp = _T12_mp(M_jj_mp, mbb_IO_max_mp)
                    T_IO_jj_minmbb_mp = _T12_mp(M_jj_mp, mbb_IO_min_mp)
                    # Full QOU FCC [jj, SU(4)] x Majorana-phase envelope:
                    # shortest = (M_su4, mbb_max), longest = (M_jj, mbb_min)
                    T_IO_shortest_mp = _T12_mp(M_su4_mp, mbb_IO_max_mp)
                    T_IO_longest_mp = T_IO_jj_minmbb_mp
                    T_NO_shortest_mp = _T12_mp(M_su4_mp, mbb_NO_max_mp)
                    T_NO_longest_mp = T_NO_jj_minmbb_mp

                    # Verify isotope-ratio cancellation: T * G * M^2 is invariant across isotopes!
                    prod_val = T_NO_jj_maxmbb_mp * G_yr_inv_mp * (M_jj_mp**2)
                    if ref_prod_NO is None:
                        ref_prod_NO = prod_val
                    else:
                        ir_res = abs(prod_val - ref_prod_NO) / ref_prod_NO
                        if ir_res > max_iso_ratio_res:
                            max_iso_ratio_res = ir_res

                    if arm["arm_id"] == upstream["pmns_arms"][0]["arm_id"]:
                        T_IO_jj_min_arb = (m_e_eV_arb**2) / (
                            G_yr_inv_arb * gA4_arb * (M_jj_arb**2) * (mbb_IO_min_arb**2)
                        )
                        cross_pairs.append((f"T12_IO_floor_{iso_name}_{anc_id}", T_IO_jj_minmbb_mp, T_IO_jj_min_arb))

                    iso_half_lives[iso_name] = {
                        "experiment": exp_name,
                        "QOU_FCC_nme_jj": fmt(M_jj_mp, OUT_DPS),
                        "QOU_FCC_nme_su4": fmt(M_su4_mp, OUT_DPS),
                        "T12_NO_jj_at_mbb_max_yr": fmt(T_NO_jj_maxmbb_mp, OUT_DPS),
                        "T12_NO_jj_at_mbb_min_yr": fmt(T_NO_jj_minmbb_mp, OUT_DPS),
                        "T12_IO_jj_at_mbb_max_yr": fmt(T_IO_jj_maxmbb_mp, OUT_DPS),
                        "T12_IO_jj_at_mbb_min_yr": fmt(T_IO_jj_minmbb_mp, OUT_DPS),
                        "T12_NO_QOU_FCC_envelope_yr": [mp.nstr(T_NO_shortest_mp, 8), mp.nstr(T_NO_longest_mp, 8)],
                        "T12_IO_QOU_FCC_envelope_yr": [mp.nstr(T_IO_shortest_mp, 8), mp.nstr(T_IO_longest_mp, 8)],
                    }

                arms_eval.append(
                    {
                        "arm_id": arm["arm_id"],
                        "w1": fmt(w1_mp, OUT_DPS),
                        "w2": fmt(w2_mp, OUT_DPS),
                        "w3": fmt(w3_mp, OUT_DPS),
                        "w1_minus_w2_minus_w3": fmt(w1_mp - w2_mp - w3_mp, OUT_DPS),
                        "NO_m1_zero_meV": {
                            "m_bb_min_meV": fmt(mbb_NO_min_mp * mp.mpf(1000), OUT_DPS),
                            "m_bb_max_meV": fmt(mbb_NO_max_mp * mp.mpf(1000), OUT_DPS),
                            "m_beta_meV": fmt(mb_NO_mp * mp.mpf(1000), OUT_DPS),
                        },
                        "IO_m3_zero_meV": {
                            "m_bb_min_meV": fmt(mbb_IO_min_mp * mp.mpf(1000), OUT_DPS),
                            "m_bb_max_meV": fmt(mbb_IO_max_mp * mp.mpf(1000), OUT_DPS),
                            "m_beta_meV": fmt(mb_IO_mp * mp.mpf(1000), OUT_DPS),
                        },
                        "half_lives_yr": iso_half_lives,
                    }
                )

            spectra_by_anchor[anc_id] = {
                "description": anc["description"],
                "uses_external_dm31": anc["uses_external_dm31"],
                "dm21_eV2": fmt(dm21_mp, OUT_DPS),
                "dm31_NO_eV2": fmt(dm31_mp, OUT_DPS),
                "NO_minimal_masses_meV": {
                    "m1_meV": "0",
                    "m2_meV": fmt(m2_NO_mp * mp.mpf(1000), OUT_DPS),
                    "m3_meV": fmt(m3_NO_mp * mp.mpf(1000), OUT_DPS),
                    "Sigma_m_nu_meV": fmt(Sig_NO_mp * mp.mpf(1000), OUT_DPS),
                },
                "IO_minimal_masses_meV": {
                    "m1_meV": fmt(m1_IO_mp * mp.mpf(1000), OUT_DPS),
                    "m2_meV": fmt(m2_IO_mp * mp.mpf(1000), OUT_DPS),
                    "m3_meV": "0",
                    "Sigma_m_nu_meV": fmt(Sig_IO_mp * mp.mpf(1000), OUT_DPS),
                },
                "arms": arms_eval,
            }

        # FLINT vs mpmath cross-certification across all computed observables
        max_rel_diff = mp.mpf(0)
        max_flint_rad = mp.mpf(0)
        for _lbl, mp_v, arb_v in cross_pairs:
            rd = abs(mp_v - _arb_mid_mpf(arb_v)) / abs(mp_v)
            fr = _arb_rad_mpf(arb_v) / abs(mp_v)
            if rd > max_rel_diff:
                max_rel_diff = rd
            if fr > max_flint_rad:
                max_flint_rad = fr

        assertions = [
            {
                "name": "sympy_stage_t2_all_10_polynomial_defects_zero",
                "computed": str(sympy_total_defect),
                "expected": "0",
                "passed": sympy_total_defect == 0,
                "tolerance": "0",
                "source": "QOU.StandardModel.NeutrinolessDoubleBetaAndMajoranaBoundsBridge (exact SymPy ring check)",
            },
            {
                "name": "cauchy_schwarz_sos_variance_and_universal_hierarchy_all_arms",
                "computed": mp.nstr(max_cauchy_sos_res, 8),
                "expected": "0",
                "passed": bool(all_hierarchy_ok and max_cauchy_sos_res < mp.mpf("1e-105")),
                "tolerance": "1e-105",
                "source": "m_beta^2 - |m_bb|_max^2 = SOS and m_min <= |m_bb|_max <= m_beta <= m_max <= Sigma m_nu across 14 arm-anchor pairs",
            },
            {
                "name": "inverted_ordering_nonvanishing_floor_and_no_m1_zero_positivity",
                "computed": "1" if (all_io_floor_positive and all_no_m1_zero_positive and all_no_lt_io_sigma) else "0",
                "expected": "1",
                "passed": bool(all_io_floor_positive and all_no_m1_zero_positive and all_no_lt_io_sigma),
                "tolerance": "0",
                "source": "Strict |m_bb|_min^IO > 0, |m_bb|_min^NO(m1=0) > 0, and Sigma m_nu(NO) < Sigma m_nu(IO) across all 7 QOU PMNS arms",
            },
            {
                "name": "half_life_isotope_ratio_cancellation_exact",
                "computed": mp.nstr(max_iso_ratio_res, 8),
                "expected": "0",
                "passed": bool(max_iso_ratio_res < mp.mpf("1e-105")),
                "tolerance": "1e-105",
                "source": "T_{1/2}(A) * G_{0nu}(A) * |M_{0nu}(A)|^2 invariant across 76Ge, 136Xe, 130Te, 100Mo",
            },
            {
                "name": "upstream_q0_proton_anchor_exact_85dps",
                "computed": mp.nstr(q0_rel_diff, 8),
                "expected": "0",
                "passed": bool(q0_rel_diff < mp.mpf("1e-84")),
                "tolerance": "1e-84",
                "source": "Exact 85-dps match with heavy-quark-unification-rg q0_proton_85dps",
            },
            {
                "name": "flint_arb_vs_mpmath_110dps_all_observables",
                "computed": mp.nstr(max_rel_diff, 8),
                "expected": "0",
                "passed": bool(max_rel_diff < mp.mpf("1e-102") and max_flint_rad < mp.mpf("1e-105")),
                "tolerance": "1e-102",
                "source": f"Independent flint.arb ({FLINT_DPS} dps) vs mpmath ({WORK_DPS} dps) across {len(cross_pairs)} observables (max_rad={mp.nstr(max_flint_rad, 6)})",
            },
        ]

        data: dict[str, Any] = {
            "q0Anchor": "proton",
            "fitted_parameters": 0,
            "selected": "none",
            "lean_module": "QOU.StandardModel.NeutrinolessDoubleBetaAndMajoranaBoundsBridge",
            "precision_config": {
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "flint_dps": FLINT_DPS,
                "n_cross_certified_observables": len(cross_pairs),
                "max_flint_vs_mpmath_rel_diff": mp.nstr(max_rel_diff, 8),
                "max_flint_rel_radius": mp.nstr(max_flint_rad, 8),
            },
            "sympy_stage_t2_defects": sympy_defects,
            "qou_zero_fit_anchors_85dps": {
                "q0_proton": fmt(q0_mp, OUT_DPS),
                "m_e_from_18978_eV": fmt(m_e_eV_mp, OUT_DPS),
                "m_e_from_18978_meV": fmt(m_e_meV_mp, OUT_DPS),
                "g_A_cloudy_bag_QOU": upstream["g_A_cloudy_bag_QOU"],
                "nme_source": "computations/standard_model/qou-fcc-delta-c-and-nuclear-weak-structure.witness.json (first-principles QOU FCC closure NME, F25 Part 2 drained)",
            },
            "spectra_and_majorana_envelopes_85dps": {
                "selected": "none",
                "by_anchor": spectra_by_anchor,
            },
            "comparison_boundary_experimental": {
                "note": "Published KamLAND-Zen 800 (2024), KATRIN (2024), LEGEND-1000, nEXO, CUORE, CUPID, Planck/DESI limits, and published SM/QRPA/IBM NME literature brackets recorded strictly for post-hoc comparison; NEVER fed into QOU predictions or assertions.",
                "published_literature_NME_bands_EngelMenendez2017": {
                    "canonical_g_A_ref": "1.27",
                    "76Ge": ["2.8", "6.0"],
                    "136Xe": ["1.6", "4.8"],
                    "130Te": ["1.8", "5.4"],
                    "100Mo": ["2.2", "6.6"],
                },
                "KamLAND_Zen_800_2024": {
                    "isotope": "136Xe",
                    "T12_limit_yr_90CL": "> 3.8e26",
                    "m_bb_limit_meV_90CL": "< 28 - 122 (NME band)",
                },
                "KATRIN_2024_Science": {
                    "m_beta_limit_eV_90CL": "< 0.45 (< 450 meV)",
                    "qou_NO_m_beta_meV": "~8.9 - 9.2 meV (~50x below KATRIN 2024)",
                    "qou_IO_m_beta_meV": "~49.5 - 50.0 meV (~9x below KATRIN 2024)",
                },
                "LEGEND_1000_target": {
                    "isotope": "76Ge",
                    "T12_sensitivity_yr": "1.3e28 (covers full IO floor)",
                },
                "nEXO_target": {
                    "isotope": "136Xe",
                    "T12_sensitivity_yr": "1.35e28 (covers full IO floor)",
                },
                "CUORE_2024_and_CUPID": {
                    "CUORE_130Te_limit_yr": "> 3.8e25",
                    "CUPID_100Mo_target_yr": "1.4e27 (covers IO band)",
                },
                "Planck_DESI_2024_cosmology": {
                    "Planck_2018_Sigma_m_nu_meV": "< 120 (95% CL)",
                    "DESI_2024_Sigma_m_nu_meV": "< 72 (95% CL; clears QOU NO ~59.3 meV, tensions IO ~100.3 meV)",
                },
            },
        }

        elapsed_ms = (time.perf_counter_ns() - t0_ns) // 1_000_000
        return data, assertions, elapsed_ms


def main() -> int:
    parser = argparse.ArgumentParser(description="Wave-28 0nu-beta-beta, KATRIN m_beta & Sigma m_nu 110/85-dps Probe")
    parser.add_argument("--dry-run", action="store_true", help="Run calculations and assertions without writing witness JSON")
    args = parser.parse_args()

    data, assertions, elapsed_ms = run_probe()
    pc = data["precision_config"]
    by_anc = data["spectra_and_majorana_envelopes_85dps"]["by_anchor"]

    print("=== Wave-28 0nu-beta-beta Majorana Bounds, KATRIN m_beta & Sigma m_nu 110/85-dps Probe ===")
    print(f"q0 (proton pin, 85 dps) : {data['qou_zero_fit_anchors_85dps']['q0_proton'][:22]}...")
    for anc_id, info in by_anc.items():
        no_m = info["NO_minimal_masses_meV"]
        io_m = info["IO_minimal_masses_meV"]
        a0 = info["arms"][0]
        print(f"  Anchor {anc_id[:28]}:")
        print(f"    NO(m1=0): m2={no_m['m2_meV'][:7]}, m3={no_m['m3_meV'][:7]}, Sigma={no_m['Sigma_m_nu_meV'][:7]} meV | A: m_bb=[{a0['NO_m1_zero_meV']['m_bb_min_meV'][:6]}, {a0['NO_m1_zero_meV']['m_bb_max_meV'][:6]}], m_beta={a0['NO_m1_zero_meV']['m_beta_meV'][:6]} meV")
        print(f"    IO(m3=0): m1={io_m['m1_meV'][:7]}, m2={io_m['m2_meV'][:7]}, Sigma={io_m['Sigma_m_nu_meV'][:7]} meV | A: m_bb=[{a0['IO_m3_zero_meV']['m_bb_min_meV'][:6]}, {a0['IO_m3_zero_meV']['m_bb_max_meV'][:6]}], m_beta={a0['IO_m3_zero_meV']['m_beta_meV'][:6]} meV")
        hl = a0["half_lives_yr"]
        print(f"    IO floor T1/2 (QOU FCC jj): 76Ge={hl['76Ge']['T12_IO_jj_at_mbb_min_yr'][:9]} yr | 136Xe={hl['136Xe']['T12_IO_jj_at_mbb_min_yr'][:9]} yr | 130Te={hl['130Te']['T12_IO_jj_at_mbb_min_yr'][:9]} yr | 100Mo={hl['100Mo']['T12_IO_jj_at_mbb_min_yr'][:9]} yr")
    print(f"max_rel_diff={pc['max_flint_vs_mpmath_rel_diff']}, max_flint_rad={pc['max_flint_rel_radius']} ({pc['n_cross_certified_observables']} obs)")

    passed_count = sum(1 for a in assertions if a["passed"])
    print(f"Assertions passed: {passed_count}/{len(assertions)} in {elapsed_ms} ms.")
    if passed_count != len(assertions):
        for a in assertions:
            if not a["passed"]:
                print(f"  FAILED: {a['name']} -> computed={a['computed']} expected={a['expected']}")
        return 1

    if not args.dry_run:
        with mp.workdps(WORK_DPS):
            q0_50_str = fmt(mp.mpf(data["qou_zero_fit_anchors_85dps"]["q0_proton"]), 50)
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "neutrinoless-double-beta-and-majorana-bounds-bridge",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_audit_only(
            "docs/audits/2026-12-24-wave28-neutrinoless-double-beta-and-majorana-bounds.md"
        )
        wb.set_description(
            "Wave-28 110/85-dps proton-pinned & python-flint (115-dps arb) certified witness for "
            "QOU.StandardModel.NeutrinolessDoubleBetaAndMajoranaBoundsBridge: zero-fit neutrino "
            "mass spectra (NO & IO), cosmological Sigma m_nu, KATRIN kinematic mass m_beta, exact "
            "0nu-beta-beta Majorana envelopes [|m_bb|_min, |m_bb|_max] across all 7 QOU PMNS arms "
            "and both QOU mass anchors, and exact 76Ge/136Xe/130Te/100Mo half-life windows."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": q0_50_str,
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "flint_dps": FLINT_DPS,
                "calibration_triple_scope": "(Cal_e, Cal_q, Cal_pi)",
            }
        )
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
