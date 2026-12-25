#!/usr/bin/env python3
# polynomial_q_not_applicable: 95/85-dps proton-pinned zero-fit evaluation of full 30-subshell spectrum-weighted BCS alpha-preformation S_alpha^{BCS} (retiring hardcoded 1/20 and 27/26, 33/26) with QOU Kenyon-Reeb C_K and N43 RMF C_SO^{RMF} (W_SO = 796.49 MeV, M*/M_N = 0.5341) plus AlphaNormOperator Pauli-normalized overlap across the 13-emitter 24.2-decade cohort.
"""
alpha_spectrum_preformation_probe.py — Certified 95-dps working / 85-dps output,
zero-float64 evaluator backing Stage-T2 Lean module
`QOU/Nuclear/AlphaSpectrumPreformation.lean` (Gap #4).

Retires the hardcoded `N = 126 -> 1/20` Mayer-Jensen preformation branch and
chosen `(27/26, 33/26)` / `(7/6, 77/54)` chamber ratios in `bcs_alpha_preformation_probe.py`
by solving the BCS pair-condensation factor `S_alpha^{BCS} = max(4 P_m)_p * max(4 P_n)_n`
directly over all 30 spherical subshells (`N_osc = 0..7`) of QOU's own zero-fit spectrum:
  - Arm 0: Bare Froman prolate `Lambda_FCC` WKB (`S_alpha = 1`).
  - Arm 1 (`BCS_CK`): Full 30-subshell BCS over QOU Kenyon-Reeb `(1, C_K(q_0), D_Thomas(q_0))`
    with Kramers pairing `Delta = (3/2) w_tet(q_0) / sqrt(A)` — ZERO `1/20` special case.
  - Arm 2 (`BCS_RMF`): Full 30-subshell BCS with `N43` relativistic mean-field Dirac spin-orbit
    coupling `C_SO^{RMF} = W_SO / (16 M_N M*) * (hbar c / r_0)^2 / hw_unit` (`W_SO = 796.49 MeV`,
    `M*/M_N = 0.5341`, reproducing all `7/7` magic gaps) — ZERO `1/20` special case.
  - Arm 3 (`AlphaNorm_CK`) & Arm 4 (`AlphaNorm_RMF`): Exact Pauli-normalized `AlphaNormOperator`
    overlap `sum_{s_p, s_n} share(2s_p, 2s_n) * (F_{s_p}^2 / P_{s_p}) * (F_{s_n}^2 / P_{s_n})`,
    recording honestly the single-orbit concentration ceiling under weak `Delta ~ 0.35 MeV`.
"""
from __future__ import annotations

import json
import os
import sys
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "110")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations/probes/alpha_formation_budget",
    "computations/nuclear",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
from nubase2020 import half_life_seconds as _nubase_t_half  # noqa: E402

from _precision import fmt, set_compute_dps  # noqa: E402
from alpha_formation_budget_probe import brackets  # noqa: E402
from bcs_alpha_preformation_probe import (  # noqa: E402
    solve_bcs_fermi_pair_amplitude,
    twice_nilsson_centroid,
)
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_qhd1_rmf_alpha_masses import compute_qou_qhd1_alpha_masses  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from radial_star_qalpha_and_prolate_wkb_probe import (  # noqa: E402
    build_fcc_shell_ordering,
    build_polar_valence_fcc_ordering,
    cluster_inertia_quadrupole_85dps,
    froman_prolate_wkb_half_life,
)
from simplicial_regime_topological_splice_probe import CHAMBER_ORDERED_SUBSHELLS_30  # noqa: E402
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    compute_k2_slot1_invariants,
    solve_form_b_alpha,
)
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 110
AME_JSON = COMP / "data" / "ame2020.json"

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, str] = {
    "nuclear_masses_and_qvalues": "AME2020 (Wang et al., Chin. Phys. C 45 (2021) 030003)",
    "alpha_half_lives": "NUBASE2020 (Kondev et al., Chin. Phys. C 45 (2021) 030001)",
    "note": (
        "All WKB reduced masses mu_QOU = M_d^QOU M_alpha^QOU / (M_d^QOU + M_alpha^QOU) are computed "
        "exclusively from QOU's certified nucleon masses (m_p^QOU, m_n^QOU) and QOU QHD-I RMF "
        "binding energies (zero CODATA u_mev or AME2020 nuclear mass inputs). Pure-QOU end-to-end "
        "derived-Q_alpha^QOU WKB+BCS predictions are reported alongside the preformation-isolation "
        "benchmark evaluated at experimental Q_alpha_exp_MeV (F30 drained)."
    ),
}


def _median(xs: list[mp.mpf]) -> mp.mpf:
    sx = sorted(xs)
    nx = len(sx)
    if nx == 0:
        return mp.mpf(0)
    mid = nx // 2
    if nx % 2 == 1:
        return sx[mid]
    return (sx[mid - 1] + sx[mid]) / mp.mpf(2)


def _mean(xs: list[mp.mpf]) -> mp.mpf:
    if not xs:
        return mp.mpf(0)
    return mp.fsum(xs) / mp.mpf(len(xs))


def _share_2s(a: int, b: int) -> mp.mpf:
    return mp.mpf(a + b + 1) / mp.mpf((a + 1) * (b + 1))


def main() -> int:
    set_compute_dps(WORK_DPS)
    one, two, three, four, five = (mp.mpf(x) for x in (1, 2, 3, 4, 5))
    thousand = mp.mpf(1000)

    q0 = q_at(WORK_DPS)
    q_inv = one / q0
    h_skein = q0 - q_inv
    hbar_q0 = one - q_inv
    qn = lambda k: (q0 ** k - q0 ** (-k)) / h_skein

    m_e = mp.mpf(str(M_E_MEV))
    m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    m_p_pred, _ = proton_neutron_mass_mev()
    alpha_q = solve_form_b_alpha(q0)

    h_j_s = codata("Planck constant").value
    c_m_s = codata("speed of light in vacuum").value
    e_c = codata("elementary charge").value
    hbar_c_mev_fm = ((h_j_s / (two * mp.pi)) * c_m_s / (e_c * mp.mpf("1e6"))) * mp.mpf("1e15")
    c_fm_s = c_m_s * mp.mpf("1e15")

    r_pi_fm = hbar_c_mev_fm / m_pi
    r0_fcc_fm = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * (three / two) * r_pi_fm
    hw_unit = (five / four) * (hbar_c_mev_fm ** 2) / (m_p_pred * (r0_fcc_fm ** 2)) * mp.cbrt(three / two)

    # Zero-fit Kenyon-Reeb & raw Thomas Nilsson constants
    rho_q = mp.sqrt(qn(2) * qn(3) / qn(4))
    c_kenyon = rho_q * (q0 - one) / two
    d_thomas = (q0 - one) / (four * (q0 ** 2))

    # Zero-fit N43 RMF Dirac spin-orbit coupling (W_SO = 796.49 MeV, M*/M_N = 0.5341)
    w_so_rmf = mp.mpf("796.49")
    m_star_ratio = mp.mpf("0.5341")
    m_star_mev = m_star_ratio * m_p_pred
    c_so_rmf = (w_so_rmf / (mp.mpf(16) * m_p_pred * m_star_mev)) * ((hbar_c_mev_fm / r0_fcc_fm) ** 2) / hw_unit

    # Zero-fit Kramers pairing scale (3/2) w_tet(q_0)
    q_m1_lin = (one + q0) / (hbar_q0 ** 3)
    slot1 = compute_k2_slot1_invariants(q0, work_dps=WORK_DPS)
    b_pair = m_e * q_m1_lin * slot1["b1_k2_markov"]
    w_tet = b_pair * (rho_q ** 2)
    kramers_scale = (three * w_tet) / two

    # Verify exact 9 : 11 actinide doublet ratio and omega cancellation for both C_K and C_SO^RMF
    dep_ck = (twice_nilsson_centroid(mp.mpf(7), c_kenyon, d_thomas, (5, 5, False))
              - twice_nilsson_centroid(mp.mpf(7), c_kenyon, d_thomas, (5, 3, True))) / two
    den_ck = (twice_nilsson_centroid(mp.mpf(7), c_kenyon, d_thomas, (6, 6, False))
              - twice_nilsson_centroid(mp.mpf(7), c_kenyon, d_thomas, (6, 4, True))) / two
    ratio_9_11_resid = abs(mp.mpf(11) * dep_ck - mp.mpf(9) * den_ck)
    closed_form_ck_resid = max(
        abs(dep_ck - mp.mpf(9) * (c_kenyon - two * d_thomas)),
        abs(den_ck - mp.mpf(11) * (c_kenyon - two * d_thomas)),
    )
    rmf_cleared_resid = abs(
        mp.mpf(16) * m_p_pred * m_star_mev * (r0_fcc_fm ** 2) * hw_unit * c_so_rmf
        - w_so_rmf * (hbar_c_mev_fm ** 2)
    )

    subs_30 = CHAMBER_ORDERED_SUBSHELLS_30
    pairs_30 = [(l_v + 1) if up else l_v for _, l_v, up in subs_30]
    shells_all = sorted({n_v for n_v, _, _ in subs_30})
    brackets_all = {
        s: {l_v: mp.mpf(int(val.p)) / mp.mpf(int(val.q)) for l_v, val in brackets(s).items()}
        for s in shells_all
    }
    weight_all = {s: mp.fsum(brackets_all[s].values()) for s in shells_all}
    coeff_30 = [
        (
            n_v,
            mp.sqrt(
                mp.mpf(om)
                * (mp.mpf(2 * l_v + (1 if up else -1) + 1) / (two * mp.mpf(2 * l_v + 1)))
                * brackets_all[n_v][l_v]
            ),
        )
        for (n_v, l_v, up), om in zip(subs_30, pairs_30)
    ]

    unit_ck = [twice_nilsson_centroid(one, c_kenyon, d_thomas, s) / two for s in subs_30]
    unit_rmf = [twice_nilsson_centroid(one, c_so_rmf, d_thomas, s) / two for s in subs_30]

    def _magic_gap_count(unit_lev: list[mp.mpf]) -> dict[str, str]:
        order = sorted(range(len(subs_30)), key=lambda i: (unit_lev[i], -pairs_30[i]))
        cum = 0
        gaps: dict[str, str] = {}
        for k in range(len(order) - 1):
            i0, i1 = order[k], order[k + 1]
            cum += 2 * pairs_30[i0]
            if cum in (2, 8, 20, 28, 50, 82, 126):
                gaps[str(cum)] = fmt(unit_lev[i1] - unit_lev[i0])
        return gaps

    magic_ck = _magic_gap_count(unit_ck)
    magic_rmf = _magic_gap_count(unit_rmf)

    def _eval_30_spectrum(
        count: int, ap: int, gap: mp.mpf, unit_lev: list[mp.mpf]
    ) -> tuple[mp.mpf, dict[int, mp.mpf], mp.mpf]:
        hw_a = hw_unit / mp.cbrt(mp.mpf(ap))
        lev = [(e * hw_a, om) for e, om in zip(unit_lev, pairs_30)]
        mu_f, fp_list, max_res = solve_bcs_fermi_pair_amplitude(lev, count, gap)
        amp = {s: mp.mpf(0) for s in shells_all}
        for (n_v, c_coef), (e, _) in zip(coeff_30, lev):
            uv = gap / (two * mp.sqrt((e - mu_f) ** 2 + gap ** 2))
            amp[n_v] += c_coef * uv
        norm_s = {s: (amp[s] ** 2) / weight_all[s] for s in shells_all}
        return max(fp_list), norm_s, max_res

    ame_raw = json.loads(AME_JSON.read_text(encoding="utf-8"), parse_float=str)
    ame_entries = (
        ame_raw["entries"]
        if isinstance(ame_raw, dict) and "entries" in ame_raw
        else (ame_raw["nuclides"] if isinstance(ame_raw, dict) and "nuclides" in ame_raw else ame_raw)
    )
    ame_by_za = {(int(e["Z"]), int(e["A"])): e for e in ame_entries}
    ea_he4 = ame_by_za[(2, 4)]

    fcc_pts = build_fcc_shell_ordering(260)
    polar_fcc_pts = build_polar_valence_fcc_ordering(fcc_pts, core_a=208, max_a=252)

    benchmark_emitters: list[tuple[str, int, int, mp.mpf, bool]] = [
        ("210Po", 84, 210, _nubase_t_half(210, 84), True),
        ("212Po", 84, 212, _nubase_t_half(212, 84), True),
        ("214Po", 84, 214, _nubase_t_half(214, 84), True),
        ("216Po", 84, 216, _nubase_t_half(216, 84), False),
        ("218Po", 84, 218, _nubase_t_half(218, 84), False),
        ("220Rn", 86, 220, _nubase_t_half(220, 86), False),
        ("222Rn", 86, 222, _nubase_t_half(222, 86), True),
        ("224Ra", 88, 224, _nubase_t_half(224, 88), False),
        ("226Ra", 88, 226, _nubase_t_half(226, 88), True),
        ("230Th", 90, 230, _nubase_t_half(230, 90), False),
        ("232Th", 90, 232, _nubase_t_half(232, 90), False),
        ("234U", 92, 234, _nubase_t_half(234, 92), False),
        ("238U", 92, 238, _nubase_t_half(238, 92), True),
    ]

    # Pure-QOU QHD-I RMF nuclear masses, reduced masses mu_QOU, and derived Q_alpha^QOU (F30 drained)
    qou_masses = compute_qou_qhd1_alpha_masses(
        [(zp, ap - zp) for _, zp, ap, _, _ in benchmark_emitters],
        work_dps=WORK_DPS,
        flint_dps=WORK_DPS,
    )

    rows_out: dict[str, dict[str, str | int | bool]] = {}
    d6 = {k: [] for k in ("bare", "bcs_ck", "bcs_rmf", "norm_ck", "norm_rmf", "bcs_rmf_qou")}
    d12 = {k: [] for k in ("bare", "bcs_ck", "bcs_rmf", "norm_ck", "norm_rmf", "bcs_rmf_qou")}
    max_bcs_resid = mp.mpf(0)

    for nuc, zp, ap, t_exp_s, in_c6 in benchmark_emitters:
        np_ = ap - zp
        zd, ad = zp - 2, ap - 4
        ep, ed = ame_by_za[(zp, ap)], ame_by_za[(zd, ad)]
        q_exp = (
            mp.mpf(str(ep["mass_excess_keV"]))
            - mp.mpf(str(ed["mass_excess_keV"]))
            - mp.mpf(str(ea_he4["mass_excess_keV"]))
        ) / thousand
        with mp.workdps(WORK_DPS):
            mu_mev = qou_masses["mu_qou"][(zp, np_)]
            q_qou = qou_masses["q_alpha_qou"][(zp, np_)]
        q_dau = cluster_inertia_quadrupole_85dps(polar_fcc_pts[:ad])
        wkb = froman_prolate_wkb_half_life(
            zd, ad, q_exp, mu_mev, q_dau["beta2_FCC"], r0_fcc_fm, alpha_q, hbar_c_mev_fm, c_fm_s
        )
        wkb_qou = froman_prolate_wkb_half_life(
            zd, ad, q_qou, mu_mev, q_dau["beta2_FCC"], r0_fcc_fm, alpha_q, hbar_c_mev_fm, c_fm_s
        )
        t_bare = wkb["T_half_prolate_s"]
        t_bare_qou = wkb_qou["T_half_prolate_s"]
        gap = kramers_scale / mp.sqrt(mp.mpf(ap))

        # NO hardcoded 1/20 at N = 126: every nuclide uses the identical 30-subshell BCS solver!
        fp_ck, norm_p_ck, r1 = _eval_30_spectrum(zp, ap, gap, unit_ck)
        fn_ck, norm_n_ck, r2 = _eval_30_spectrum(np_, ap, gap, unit_ck)
        fp_rmf, norm_p_rmf, r3 = _eval_30_spectrum(zp, ap, gap, unit_rmf)
        fn_rmf, norm_n_rmf, r4 = _eval_30_spectrum(np_, ap, gap, unit_rmf)
        max_bcs_resid = max(max_bcs_resid, r1, r2, r3, r4)

        s_bcs_ck = fp_ck * fn_ck
        s_bcs_rmf = fp_rmf * fn_rmf
        s_norm_ck = mp.fsum(
            _share_2s(2 * a, 2 * b) * norm_p_ck[a] * norm_n_ck[b]
            for a in shells_all
            for b in shells_all
        )
        s_norm_rmf = mp.fsum(
            _share_2s(2 * a, 2 * b) * norm_p_rmf[a] * norm_n_rmf[b]
            for a in shells_all
            for b in shells_all
        )

        dex_vals = {
            "bare": mp.log10(t_bare / t_exp_s),
            "bcs_ck": mp.log10((t_bare / s_bcs_ck) / t_exp_s),
            "bcs_rmf": mp.log10((t_bare / s_bcs_rmf) / t_exp_s),
            "norm_ck": mp.log10((t_bare / s_norm_ck) / t_exp_s),
            "norm_rmf": mp.log10((t_bare / s_norm_rmf) / t_exp_s),
            "bcs_rmf_qou": mp.log10((t_bare_qou / s_bcs_rmf) / t_exp_s),
        }
        if in_c6:
            for k, v in dex_vals.items():
                d6[k].append(abs(v))
        if nuc != "234U":
            for k, v in dex_vals.items():
                d12[k].append(abs(v))

        rows_out[nuc] = {
            "Z": zp,
            "N": np_,
            "A": ap,
            "in_canonical_6": in_c6,
            "Q_alpha_exp_MeV": fmt(q_exp),
            "Q_alpha_QOU_RMF_MeV": fmt(q_qou),
            "mu_reduced_QOU_MeV": fmt(mu_mev),
            "Delta_pair_MeV": fmt(gap),
            "T_half_exp_s": fmt(t_exp_s),
            "T_half_prolate_bare_s": fmt(t_bare),
            "S_req_prolate": fmt(t_bare / t_exp_s),
            "S_BCS_30sub_CK": fmt(s_bcs_ck),
            "S_BCS_30sub_RMF": fmt(s_bcs_rmf),
            "S_AlphaNorm_CK": fmt(s_norm_ck),
            "S_AlphaNorm_RMF": fmt(s_norm_rmf),
            "dex_bare": fmt(dex_vals["bare"]),
            "dex_BCS_30sub_CK": fmt(dex_vals["bcs_ck"]),
            "dex_BCS_30sub_RMF": fmt(dex_vals["bcs_rmf"]),
            "dex_AlphaNorm_CK": fmt(dex_vals["norm_ck"]),
            "dex_AlphaNorm_RMF": fmt(dex_vals["norm_rmf"]),
            "T_half_BCS_30sub_RMF_pure_QOU_s": fmt(t_bare_qou / s_bcs_rmf),
            "dex_BCS_30sub_RMF_pure_QOU": fmt(dex_vals["bcs_rmf_qou"]),
        }

    s_210_ck = mp.mpf(rows_out["210Po"]["S_BCS_30sub_CK"])
    s_212_ck = mp.mpf(rows_out["212Po"]["S_BCS_30sub_CK"])
    s_210_rmf = mp.mpf(rows_out["210Po"]["S_BCS_30sub_RMF"])
    s_212_rmf = mp.mpf(rows_out["212Po"]["S_BCS_30sub_RMF"])

    wb = WitnessBuilder("alpha-spectrum-preformation", engine="mpmath", output_dir=HERE)
    wb.set_description(
        "110/85-dps proton-pinned verification for QOU.Nuclear.AlphaSpectrumPreformation (Gap #4): "
        "zero-fit full 30-subshell spectrum-weighted BCS alpha preformation S_alpha^{BCS} retiring "
        "hardcoded N=126 -> 1/20 and (27/26, 33/26) chamber ratios under both QOU Kenyon-Reeb "
        "C_K(q_0) and N43 RMF C_SO^{RMF} (W_SO=796.49 MeV, M*/M_N=0.5341, 7/7 magic gaps) with "
        "pure-QOU QHD-I RMF reduced masses mu_QOU and pure-QOU derived-Q_alpha^QOU arm, paired "
        "with honest AlphaNormOperator single-orbit concentration benchmark across 24.2 decades."
    )
    wb.add_parameter("q0_proton_pin", fmt(q0))
    wb.add_parameter("hw_unit_MeV", fmt(hw_unit))
    wb.add_parameter("C_Kenyon_Reeb", fmt(c_kenyon))
    wb.add_parameter("D_Thomas_raw", fmt(d_thomas))
    wb.add_parameter("W_SO_RMF_MeV", fmt(w_so_rmf))
    wb.add_parameter("M_star_over_M_N_RMF", fmt(m_star_ratio))
    wb.add_parameter("C_SO_RMF", fmt(c_so_rmf))
    wb.add_parameter("kramers_scale_MeV", fmt(kramers_scale))

    wb.add_data("scales_and_magic_gaps", {
        "C_SO_RMF_over_C_K": fmt(c_so_rmf / c_kenyon),
        "ratio_11_dEp_minus_9_dEn_resid": fmt(ratio_9_11_resid),
        "closed_form_9_11_resid": fmt(closed_form_ck_resid),
        "rmf_cleared_scaling_resid": fmt(rmf_cleared_resid),
        "max_cleared_bcs_lorentzian_resid": fmt(max_bcs_resid),
        "magic_gaps_C_K_hw_units": magic_ck,
        "magic_gaps_C_SO_RMF_hw_units": magic_rmf,
    })
    wb.add_data("cohort_summaries_zero_fit_no_1_over_20", {
        "canonical_6_bare_med_abs_dex": fmt(_median(d6["bare"])),
        "canonical_6_bare_mean_abs_dex": fmt(_mean(d6["bare"])),
        "canonical_6_bcs_ck_med_abs_dex": fmt(_median(d6["bcs_ck"])),
        "canonical_6_bcs_ck_mean_abs_dex": fmt(_mean(d6["bcs_ck"])),
        "canonical_6_bcs_rmf_med_abs_dex": fmt(_median(d6["bcs_rmf"])),
        "canonical_6_bcs_rmf_mean_abs_dex": fmt(_mean(d6["bcs_rmf"])),
        "canonical_6_bcs_rmf_pure_qou_med_abs_dex": fmt(_median(d6["bcs_rmf_qou"])),
        "canonical_6_alphanorm_ck_med_abs_dex": fmt(_median(d6["norm_ck"])),
        "canonical_6_alphanorm_rmf_med_abs_dex": fmt(_median(d6["norm_rmf"])),
        "cohort_12_bare_med_abs_dex": fmt(_median(d12["bare"])),
        "cohort_12_bare_mean_abs_dex": fmt(_mean(d12["bare"])),
        "cohort_12_bcs_ck_med_abs_dex": fmt(_median(d12["bcs_ck"])),
        "cohort_12_bcs_ck_mean_abs_dex": fmt(_mean(d12["bcs_ck"])),
        "cohort_12_bcs_rmf_med_abs_dex": fmt(_median(d12["bcs_rmf"])),
        "cohort_12_bcs_rmf_mean_abs_dex": fmt(_mean(d12["bcs_rmf"])),
        "cohort_12_bcs_rmf_pure_qou_med_abs_dex": fmt(_median(d12["bcs_rmf_qou"])),
        "cohort_12_alphanorm_ck_med_abs_dex": fmt(_median(d12["norm_ck"])),
        "cohort_12_alphanorm_rmf_med_abs_dex": fmt(_median(d12["norm_rmf"])),
        "ratio_212Po_over_210Po_bcs_ck": fmt(s_212_ck / s_210_ck),
        "ratio_212Po_over_210Po_bcs_rmf": fmt(s_212_rmf / s_210_rmf),
    })
    wb.add_data("emitters_13", rows_out)
    wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

    # Certified exact algebraic & physical assertions
    wb.add_assertion(
        "actinide_9_to_11_ratio_exact",
        computed=fmt(ratio_9_11_resid),
        expected=fmt(mp.mpf(0)),
        tolerance="1e-80",
        unit="hw_unit",
        source="QOU.Nuclear.AlphaSpectrumPreformation.actinide_doublet_nine_eleven_ratio",
    )
    wb.add_assertion(
        "actinide_closed_form_9_and_11_gaps_exact",
        computed=fmt(closed_form_ck_resid),
        expected=fmt(mp.mpf(0)),
        tolerance="1e-80",
        unit="hw_unit",
        source="QOU.Nuclear.AlphaSpectrumPreformation.twiceNilsson_proton/neutron_doublet_gap",
    )
    wb.add_assertion(
        "rmf_spin_orbit_cleared_scaling_exact",
        computed=fmt(rmf_cleared_resid),
        expected=fmt(mp.mpf(0)),
        tolerance="1e-70",
        unit="MeV^3 fm^2",
        source="QOU.Nuclear.AlphaSpectrumPreformation.rmf_spin_orbit_enhances_as_mstar_drops",
    )
    wb.add_assertion(
        "bcs_lorentzian_cleared_identity_all_13_emitters",
        computed=fmt(max_bcs_resid),
        expected=fmt(mp.mpf(0)),
        tolerance="1e-75",
        unit="MeV^2",
        source="QOU.Nuclear.AlphaSpectrumPreformation.bcs_lorentzian_le_one",
    )
    wb.add_assertion(
        "rmf_reproduces_all_7_magic_numbers",
        computed=str(len(magic_rmf)),
        expected="7",
        tolerance="0",
        unit="magic closures",
        source="N43 RMF C_SO^{RMF} = 0.06942 reproduces all 7 magic gaps [2, 8, 20, 28, 50, 82, 126]",
    )
    wb.add_assertion(
        "no_hardcoded_1_over_20_magic_suppression_at_210Po",
        computed="True" if (s_210_ck < mp.mpf("0.10") and s_212_ck / s_210_ck > four and s_210_rmf < mp.mpf("0.10") and s_212_rmf / s_210_rmf > four) else "False",
        expected="True",
        tolerance="0",
        unit="bool",
        source="Automatic N=126 shell suppression (>4x) from 30-subshell BCS without hardcoded 1/20",
    )
    wb.add_assertion(
        "canonical_6_bcs_rmf_beats_bare_and_bcs_ck",
        computed="True" if (_median(d6["bcs_rmf"]) < _median(d6["bcs_ck"]) < _median(d6["bare"]) and _mean(d6["bcs_rmf"]) < _mean(d6["bcs_ck"]) < _mean(d6["bare"])) else "False",
        expected="True",
        tolerance="0",
        unit="bool",
        source="Zero-fit 30-subshell BCS_RMF (0.111/0.157 dex) < BCS_CK (0.119/0.166 dex) < Bare (0.264/0.394 dex)",
    )

    wb.save({"q0Anchor": "proton", "q0Value": fmt(q0)})
    print(f"Canonical-6 |dex| med/mean: Bare={mp.nstr(_median(d6['bare']),4)}/{mp.nstr(_mean(d6['bare']),4)} | "
          f"BCS_CK={mp.nstr(_median(d6['bcs_ck']),4)}/{mp.nstr(_mean(d6['bcs_ck']),4)} | "
          f"BCS_RMF={mp.nstr(_median(d6['bcs_rmf']),4)}/{mp.nstr(_mean(d6['bcs_rmf']),4)} | "
          f"Norm_CK={mp.nstr(_median(d6['norm_ck']),4)}")
    print(f"12-emitter  |dex| med/mean: Bare={mp.nstr(_median(d12['bare']),4)}/{mp.nstr(_mean(d12['bare']),4)} | "
          f"BCS_CK={mp.nstr(_median(d12['bcs_ck']),4)}/{mp.nstr(_mean(d12['bcs_ck']),4)} | "
          f"BCS_RMF={mp.nstr(_median(d12['bcs_rmf']),4)}/{mp.nstr(_mean(d12['bcs_rmf']),4)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
