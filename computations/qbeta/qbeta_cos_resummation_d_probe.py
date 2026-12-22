#!/usr/bin/env python3
"""qbeta_cos_resummation_d_probe.py — 85-dps proton-pinned Convention-D producer
for `prop:q-beta-cos-resummation` (bean `qou-zuva`, Lean companions
`folio/quantum-observable-universe/nuclear-interactions/q-beta-cos-resummation.lean`
and `QOU/Nuclear/QBetaCosResummationAndBoostD.lean`).

The block dresses a Q_beta base by the classical cosine of the half eigenphase,

    Q_beta^cos = Q_beta^base * cos(alpha_D),   alpha_D = (z_D - 1) h / 2,
    z_D = q^3 / (q^2 + 1),   h = q - 1 / q,

evaluated strictly at the active 85-dps proton pin q_at(85) (zero float64).

Bases and extensions evaluated side by side (NEITHER selected by residual):
1. RULED Delta base (owner ruling 2026-09-08, Markov trace at z_D):
       Q^{z_D} = |h^2 / 2 - h z_D| * E_0,   E_0 = m_e / (q (q - 1)).
2. SCORED V^3 = (sigma_0 sigma_1^{-1})^3 free-neutron base (q-beta-cos-resummation-comparison.md):
       Q^{V^3} = m_n^{pred} - m_p^{pred} - m_e  (~0.325434 MeV).
3. Retired Form A base (z = 1 coordinate sum, historical cross-check):
       Q^A = m_e |q^2 - 2 q - 1| (q + 1) / (2 q^3).
4. Symmetric q-deformed cosine cos_q(alpha_D) = sum_{k>=0} (-1)^k alpha_D^{2k} / [2k]_q!
   under Convention D (measuring the previously unmeasured q-cosine vs classical
   cosine gap noted in q-beta-cos-resummation.ts).
5. Full 3-irrep Convention-D Wedderburn extension on TL_3(q):
       F_{3-irrep}^D(q) = y_{(3)}^D * 1 + 2 y_{(2,1)}^D * cos(alpha_D) + y_{(1,1,1)}^D * c_{111},
   where y_{(1,1,1)}^D = 0 identically and F_{3-irrep}^D < 1 still moves both
   the ruled z_D base and scored V^3 base away from CODATA.
"""
from __future__ import annotations

import os
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
for _p in (ROOT, ROOT / "substrate", HERE):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402

from _precision import fmt, fmt_datum, set_compute_dps  # noqa: E402

WORK_DPS = 85
set_compute_dps(WORK_DPS)

from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV, Q_BETA_MEV  # noqa: E402
from q_parameter import q_at  # noqa: E402
import qbeta_e0 as _qbeta_e0  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

PUBLISHED = {
    "z_D": "0.6126880371",
    "h": "0.2090602988",
    "alpha_D": "-0.0404857773",
    "cos_alpha_D": "0.9991805629",
    "Q_ruled_MeV": "0.4447004085",
    "Q_ruled_cos_MeV": "0.4443360045",
    "Q_formA_MeV": "0.7836458274",
    "Q_formA_cos_D_MeV": "0.7830036789",
}
PUBLISHED_PPM = {
    "ruled": "-431571.9",
    "ruled_cos": "-432037.7",
    "formA": "1677.4",
    "formA_cos_D": "856.6",
}


def _configure_precision() -> int:
    set_compute_dps(WORK_DPS)
    return int(mp.mp.dps)


def _q_int_sym(k: int, q: mp.mpf) -> mp.mpf:
    """Symmetric quantum integer [k]_q = (q^k - q^{-k}) / (q - q^{-1})."""
    if k == 0:
        return mp.mpf(0)
    one = mp.mpf(1)
    qi = one / q
    return (q ** k - qi ** k) / (q - qi)


def _cos_q_sym(alpha: mp.mpf, q: mp.mpf, n_terms: int = 35) -> mp.mpf:
    """Symmetric q-cosine sum_{k=0}^{n_terms} (-1)^k alpha^{2k} / [2k]_q!."""
    one = mp.mpf(1)
    total = one
    qfact = one
    a2 = alpha * alpha
    num = one
    for k in range(1, n_terms + 1):
        num = -num * a2
        qfact = qfact * _q_int_sym(2 * k - 1, q) * _q_int_sym(2 * k, q)
        term = num / qfact
        total += term
    return total


def main() -> int:
    os.environ["QOU_Q0_ANCHOR"] = "proton"
    dps = _configure_precision()

    one = mp.mpf(1)
    two = mp.mpf(2)
    ppm = mp.mpf(10) ** 6

    q = q_at(dps)
    m_e = mp.mpf(str(M_E_MEV))
    Q_ref = mp.mpf(str(Q_BETA_MEV))
    m_p_pred, m_n_pred = proton_neutron_mass_mev()
    Q_scored_v3 = mp.mpf(str(m_n_pred)) - mp.mpf(str(m_p_pred)) - m_e

    h = q - one / q
    z_D = (q ** 3) / (q ** 2 + one)
    alpha_D = (z_D - one) * h / two
    cos_D = mp.cos(alpha_D)
    cos_q_D = _cos_q_sym(alpha_D, q)

    # Convention-D TL_3 Wedderburn 3-irrep factor (y_(1,1,1)^D = 0 identically)
    y3_D = (q ** 4 + one) / ((q ** 2 + one) ** 2)
    two_y21_D = (two * (q ** 2)) / ((q ** 2 + one) ** 2)
    y111_D = mp.mpf(0)
    factor_3irrep_D = y3_D * one + two_y21_D * cos_D + y111_D

    E0 = _qbeta_e0.order_zero_scaled(m_e, q)
    Q_ruled = abs((h ** 2) / two - h * z_D) * E0
    Q_formA = m_e * abs(q ** 2 - two * q - one) * (q + one) / (two * (q ** 3))

    # Convention C — HISTORICAL comparison only (excised; never canonical).
    z_C_historical = one / (mp.sqrt(q) + one / mp.sqrt(q))
    alpha_C_historical = (z_C_historical - one) * h / two
    cos_C_historical = mp.cos(alpha_C_historical)

    cells = {
        "ruled": Q_ruled,
        "ruled_cos": Q_ruled * cos_D,
        "ruled_cos_q_D": Q_ruled * cos_q_D,
        "ruled_3irrep_D": Q_ruled * factor_3irrep_D,
        "scored_V3": Q_scored_v3,
        "scored_V3_cos_D": Q_scored_v3 * cos_D,
        "scored_V3_3irrep_D": Q_scored_v3 * factor_3irrep_D,
        "formA": Q_formA,
        "formA_cos_D": Q_formA * cos_D,
        "formA_cos_q_D": Q_formA * cos_q_D,
        "formA_3irrep_D": Q_formA * factor_3irrep_D,
        "formA_cos_C_historical": Q_formA * cos_C_historical,
    }

    def eps_Q(Qp: mp.mpf) -> mp.mpf:
        return (Qp - Q_ref) / Q_ref

    def eps_DS(Qp: mp.mpf) -> mp.mpf:
        return (Qp - Q_ref) / (Q_ref + m_e)

    rows = []
    print("=" * 76)
    print(" prop:q-beta-cos-resummation — convention D at the 85-dps proton pin")
    print("=" * 76)
    for nm, Qp in cells.items():
        eq, eds = eps_Q(Qp) * ppm, eps_DS(Qp) * ppm
        rows.append(
            {
                "cell": nm,
                "Q_MeV": fmt(Qp),
                "eps_Q_ppm": fmt(eq),
                "eps_DeltaS_ppm": fmt(eds),
            }
        )
        print(
            f"  {nm:26s} {mp.nstr(Qp, 11):>16s} {mp.nstr(eq, 8):>14s} "
            f"{mp.nstr(eds, 8):>17s}"
        )

    damping = Q_ref / (Q_ref + m_e)
    cos_q_minus_cos_D_ppm = (cos_q_D - cos_D) * ppm
    formA_cos_q_minus_cos_D_ppm = (
        eps_Q(cells["formA_cos_q_D"]) - eps_Q(cells["formA_cos_D"])
    ) * ppm

    worst_val = mp.mpf(0)
    vals = {
        "z_D": z_D,
        "h": h,
        "alpha_D": alpha_D,
        "cos_alpha_D": cos_D,
        "Q_ruled_MeV": Q_ruled,
        "Q_ruled_cos_MeV": Q_ruled * cos_D,
        "Q_formA_MeV": Q_formA,
        "Q_formA_cos_D_MeV": Q_formA * cos_D,
    }
    for k, v in vals.items():
        worst_val = max(worst_val, abs(v - mp.mpf(PUBLISHED[k])))
    worst_ppm = mp.mpf(0)
    for k, s in PUBLISHED_PPM.items():
        worst_ppm = max(worst_ppm, abs(eps_Q(cells[k]) * ppm - mp.mpf(s)))

    cos_le_one = cos_D <= one
    ruled_moves_away = abs(eps_Q(cells["ruled_cos"])) > abs(eps_Q(cells["ruled"]))
    three_irrep_contracts = (
        factor_3irrep_D < one
        and abs(eps_Q(cells["ruled_3irrep_D"])) > abs(eps_Q(cells["ruled"]))
        and abs(eps_Q(cells["scored_V3_3irrep_D"])) > abs(eps_Q(cells["scored_V3"]))
    )
    qcos_gt_cos_and_lt_one = cos_D < cos_q_D < one

    bar_defect_z = abs((q ** 3) / (q ** 2 + one) - (one / (q ** 3)) / (one / (q ** 2) + one))
    alpha_inv = (((one / q) ** 3) / (((one / q) ** 2) + one) - one) * (one / q - q) / two
    bar_even = alpha_inv + alpha_D
    bar_even_closed = ((q ** 2 - one) ** 2) / (two * (q ** 2))
    chain_identity = abs(eps_DS(cells["formA"]) - damping * eps_Q(cells["formA"]))

    wb = WitnessBuilder("qbeta-cos-resummation-d", engine="mpmath")
    wb._output_dir = HERE
    wb.set_description(
        "85-dps proton-pinned Convention-D numbers for prop:q-beta-cos-resummation "
        "(bean qou-zuva; Lean companions q-beta-cos-resummation.lean and "
        "QOU/Nuclear/QBetaCosResummationAndBoostD.lean): z_D, h, alpha_D = (z_D-1)h/2, "
        "cos(alpha_D), symmetric q-cosine cos_q(alpha_D), and 3-irrep Convention-D "
        "Wedderburn factor F_{3-irrep}^D = y_(3)^D + 2 y_(2,1)^D cos(alpha_D) "
        "(with y_(1,1,1)^D = 0) across the ruled z_D base, scored V^3 base, and "
        "retired Form A base. Neither base is selected by residual."
    )
    wb.add_parameter("compute_dps", dps)
    wb.add_parameter("q0_anchor", "proton")
    wb.add_parameter("q0", fmt(q))
    wb.add_parameter("m_e_MeV", fmt_datum(m_e, 11))
    wb.add_parameter("Q_beta_ref_MeV", fmt_datum(Q_ref, 11))
    wb.add_parameter("convention", "D (z = q^3/(q^2+1)); C rows historical only")
    wb.add_data("z_D", fmt(z_D))
    wb.add_data("h", fmt(h))
    wb.add_data("alpha_D", fmt(alpha_D))
    wb.add_data("cos_alpha_D", fmt(cos_D))
    wb.add_data("cos_q_alpha_D", fmt(cos_q_D))
    wb.add_data("cos_q_minus_cos_D_ppm", fmt(cos_q_minus_cos_D_ppm))
    wb.add_data("formA_cos_q_minus_cos_D_ppm", fmt(formA_cos_q_minus_cos_D_ppm))
    wb.add_data("factor_3irrep_D", fmt(factor_3irrep_D))
    wb.add_data("y_111_D", "0")
    wb.add_data("E0_MeV", fmt(E0))
    wb.add_data("Q_scored_V3_MeV", fmt(Q_scored_v3))
    wb.add_data("damping_Qref_over_Qref_plus_me", fmt(damping))
    wb.add_data("cells", rows)
    wb.add_data("z_C_historical", fmt(z_C_historical))
    wb.add_data("cos_alpha_C_historical", fmt(cos_C_historical))
    wb.add_data("bar_defect_abs_zD_q_minus_zD_inv_q", fmt(bar_defect_z))
    wb.add_data("alpha_D_bar_even_sum", fmt(bar_even))

    wb.add_assertion(
        name="reproduces_block_published_values",
        computed=fmt(worst_val),
        expected="0",
        tolerance="1e-10",
        source="q-beta-cos-resummation.md / -table-data.md, 10 significant figures",
    )
    wb.add_assertion(
        name="reproduces_block_published_ppm",
        computed=fmt(worst_ppm),
        expected="0",
        tolerance="0.051",
        source="residuals quoted to 0.1 ppm in the block",
    )
    wb.add_assertion(
        name="ruled_base_cos_moves_residual_away_from_zero",
        computed="1" if (cos_le_one and ruled_moves_away) else "0",
        expected="1",
        tolerance="0",
        source="cos(alpha_D) <= 1 while the ruled base lies below Q_ref",
    )
    wb.add_assertion(
        name="alpha_D_bar_even_part_matches_closed_form",
        computed=fmt(abs(bar_even - bar_even_closed)),
        expected="0",
        tolerance="1e-70",
        source="Lean QOU.Interactions.eigenphase_bar_even_sum & conventionD_tracedVolume_and_bar_even_sum",
    )
    wb.add_assertion(
        name="eps_DeltaS_chain_identity",
        computed=fmt(chain_identity),
        expected="0",
        tolerance="1e-70",
        source="computations/audit_delta_S_chain.py chain identity",
    )
    wb.add_assertion(
        name="q_cos_d_exceeds_classical_cos_d_and_contracts",
        computed="1" if qcos_gt_cos_and_lt_one else "0",
        expected="1",
        tolerance="0",
        source=f"cos(alpha_D) < cos_q(alpha_D) < 1 under D (delta = +{mp.nstr(cos_q_minus_cos_D_ppm, 6)} ppm; Lean quad_qcos_gt_classical_and_lt_one)",
    )
    wb.add_assertion(
        name="three_irrep_convention_d_still_contracts_ruled_and_v3_bases",
        computed="1" if three_irrep_contracts else "0",
        expected="1",
        tolerance="0",
        source="y_(1,1,1)^D = 0 and F_{3-irrep}^D < 1 moves both ruled z_D and scored V^3 bases away from CODATA (Lean tl3_three_irrep_contraction_worsens_below_ref_base)",
    )

    out = wb.save({"q0Anchor": "proton"})
    print(f"\n  witness: {out}")
    ok = (
        worst_val < mp.mpf("1e-10")
        and worst_ppm < mp.mpf("0.051")
        and cos_le_one
        and ruled_moves_away
        and three_irrep_contracts
        and qcos_gt_cos_and_lt_one
        and abs(bar_even - bar_even_closed) < mp.mpf("1e-70")
        and chain_identity < mp.mpf("1e-70")
        and bar_defect_z > 0
    )
    return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
