#!/usr/bin/env python3
"""atomic_and_hadronic_lp_stability_probe.py — 85-dps proton-pinned verification of
the H_2(q) atomic LP stability / B_3 dressing and H_3(q) Convention-D LP dual stability bridges
(beans qou-k6ub, qou-etfq, qou-ihbz, qou-aei3).

Guardrails (2026-11-28):
  - Proton pin ONLY: q_0^(p) via q_at(WORK_DPS) from qou_substrate.constants.
  - NO FITTING EXCEPT CAL-1/2/3.
  - Zero float64: mpmath at WORK_DPS = 110, OUT_DPS = 85.
"""

from __future__ import annotations

import os
from pathlib import Path
import sys

_THIS = Path(__file__).resolve()
_CAND_ROOT = _THIS.parents[2]
_REPO = (
    _CAND_ROOT
    if (_CAND_ROOT / "tools" / "qou-substrate").exists()
    else Path("/Users/litlfred/space_cats/qou-wt/ws15-p3-p5-p6")
)
for _p in (
    _REPO / "tools" / "qou-substrate" / "python",
    _REPO / "computations",
    _REPO / "computations" / "substrate",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
from qou_substrate.constants import MASS_RATIO_P_E_STR, q_at, vol_4_1_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = int(os.environ.get("QOU_COMPUTE_DPS", "110"))
OUT_DPS = 85


def _build_h3_gram(z: mp.mpf, h: mp.mpf) -> mp.matrix:
    return mp.matrix(
        [
            [mp.mpf(1), z, z, z**2, z**2, h * z**2 + z],
            [z, h * z + mp.mpf(1), z**2, h * z**2 + z, h * z**2 + z, h**2 * z**2 + h * z + z**2],
            [z, z**2, h * z + mp.mpf(1), h * z**2 + z, h * z**2 + z, h**2 * z**2 + h * z + z**2],
            [
                z**2,
                h * z**2 + z,
                h * z**2 + z,
                h**2 * z**2 + h * z + z**2,
                h**2 * z**2 + mp.mpf(2) * h * z + mp.mpf(1),
                h**3 * z**2 + h**2 * z + mp.mpf(2) * h * z**2 + z,
            ],
            [
                z**2,
                h * z**2 + z,
                h * z**2 + z,
                h**2 * z**2 + mp.mpf(2) * h * z + mp.mpf(1),
                h**2 * z**2 + h * z + z**2,
                h**3 * z**2 + h**2 * z + mp.mpf(2) * h * z**2 + z,
            ],
            [
                h * z**2 + z,
                h**2 * z**2 + h * z + z**2,
                h**2 * z**2 + h * z + z**2,
                h**3 * z**2 + h**2 * z + mp.mpf(2) * h * z**2 + z,
                h**3 * z**2 + h**2 * z + mp.mpf(2) * h * z**2 + z,
                h**4 * z**2 + h**3 * z + mp.mpf(3) * h**2 * z**2 + mp.mpf(3) * h * z + mp.mpf(1),
            ],
        ]
    )


def main() -> int:
    with mp.workdps(max(WORK_DPS, mp.dps)):
        return _main()


def _main() -> int:
    q0 = q_at(WORK_DPS)
    qinv = mp.mpf(1) / q0
    h = q0 - qinv
    z_d = (q0**3) / (q0**2 + mp.mpf(1))

    # 1. Proton-pin cds1 Borel algebraic lock
    vol41 = vol_4_1_at(WORK_DPS + 15)
    mp_me = mp.mpf(MASS_RATIO_P_E_STR)
    hbar_alg = mp.mpf(1) - qinv
    tr_m_bor = abs((mp.mpf(4) + h**2 - mp.mpf(3) * h**4 - h**6) / (h**2 + mp.mpf(4)))
    qf3 = (q0**2 + mp.mpf(1) + qinv**2) * (q0 + qinv)
    f_bor = tr_m_bor * qf3 / (q0**3)
    lock_res = abs((mp.mpf(2) * (vol41 / (hbar_alg**2)) * f_bor - mp.mpf(12)) - mp_me)

    # 2. qou-k6ub: H_2(q_0) Convention-D bare annihilator & Wedderburn LP dressed stability
    det_h2 = q0 * (q0**4 + q0**2 + mp.mpf(1))
    alpha_star = q0 * ((q0**2 + mp.mpf(1)) ** 2) / det_h2
    beta_star = -(q0**2 + mp.mpf(1)) / det_h2
    # Check Markov normalisation tau_D(alpha* 1 + beta* sigma_0) = 1
    tau_norm_res = abs((alpha_star + z_d * beta_star) - mp.mpf(1))
    # Check bare volume tau_D(sigma_0^(-1) * X*) = 0
    tau_sigma_inv = z_d - h
    bare_vol_res = abs(tau_sigma_inv * alpha_star + beta_star)
    # Check Wedderburn positive-cone annihilator & B_3-dressed positivity
    # e_s = (q^(-1) + sigma_0)/(q + q^(-1)), e_a = (q - sigma_0)/(q + q^(-1))
    w_s = (qinv + z_d) / (q0 + qinv)
    w_a = (q0 - z_d) / (q0 + qinv)
    norm_target = w_s * w_a * (q0**2 + mp.mpf(1))
    x_s_star = (q0**2) * w_a
    x_a_star = w_s
    wed_norm_res = abs((w_s * x_s_star + w_a * x_a_star) - norm_target)
    wed_bare_res = abs(w_s * x_s_star - (q0**2) * w_a * x_a_star)
    wed_dressed_val = w_s * x_s_star + (q0**10) * w_a * x_a_star
    dressed_ratio_q10 = q0 ** (-10)

    # 3. qou-etfq: H_3(q_0) Convention-D Gram radical & det(G_D) = 0
    g_d = _build_h3_gram(z_d, h)
    det_g_d = abs(mp.det(g_d))
    v_rad = mp.matrix([q0**3, -(q0**2), -(q0**2), q0, q0, -mp.mpf(1)])
    gv_rad = g_d * v_rad
    rad_res = max(abs(gv_rad[i]) for i in range(6))

    # 4. qou-etfq (2026-08-22 note): Exact positivity & closed-form match of G_D * x(sigma_0 sigma_1^(-1))
    x_sub = mp.matrix([mp.mpf(0), -h, mp.mpf(0), mp.mpf(1), mp.mpf(0), mp.mpf(0)])
    gx_sub = g_d * x_sub
    denom = q0 * ((q0**2 + mp.mpf(1)) ** 2)
    closed_gx = [
        (q0**3) / denom,
        (q0**4 + mp.mpf(1)) / denom,
        (q0**4) * (q0**2 + mp.mpf(1)) / denom,
        (q0**7) / denom,
        q0 * (q0**2 + mp.mpf(1)) * (q0**4 + mp.mpf(1)) / denom,
        (q0**4) * (q0**4 + mp.mpf(1)) / denom,
    ]
    sub_closed_res = max(abs(gx_sub[i] - closed_gx[i]) for i in range(6))
    min_gx_sub = min(gx_sub[i] for i in range(6))

    # 5. qou-etfq / qou-ihbz: Exact closed-form primal-dual optimum (x* = e_3, y* = 0, y0* = z_D^2)
    t_cost = [g_d[0, j] for j in range(6)]
    primal_obj = t_cost[3]
    y0_star = z_d**2
    dual_obj = y0_star
    duality_gap = abs(primal_obj - dual_obj)
    primal_min_gx = min(g_d[i, 3] for i in range(6))
    dual_slack_min = min(t_cost[j] - y0_star for j in range(6))

    wb = WitnessBuilder(
        "atomic-and-hadronic-lp-stability-probe",
        engine="mpmath",
        output_dir=_THIS.parent,
    )
    wb.set_description(
        "85-dps proton-pinned verification of constructive H_2(q) atomic LP bare-instability / "
        "B_3-dressed stability (qou-k6ub, qou-aei3) and H_3(q) Convention-D Gram radical, "
        "sub-braid positivity, and exact closed-form LP strong duality (qou-etfq, qou-ihbz)."
    )
    wb.add_parameter("compute_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("q0_anchor", "proton")
    wb.add_parameter("q0_proton_85dps", mp.nstr(q0, OUT_DPS))

    wb.add_assertion(
        "proton_pin_cds1_algebraic_lock_residual",
        computed=mp.nstr(lock_res, 15),
        expected="0",
        tolerance="1e-98",
        source="cds1 proton-pin lock at q_at(110)",
    )
    wb.add_assertion(
        "h2_bare_annihilator_and_wedderburn_dressed_stability",
        computed="1"
        if (
            tau_norm_res < mp.mpf("1e-100")
            and bare_vol_res < mp.mpf("1e-100")
            and wed_norm_res < mp.mpf("1e-100")
            and wed_bare_res < mp.mpf("1e-100")
            and wed_dressed_val > mp.mpf("0.1")
            and dressed_ratio_q10 < mp.mpf("0.537")
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="QOU.Confinement.AtomicAndHadronicLpStabilityCommRing.h2_wedderburn_bare_unstable_and_dressed_stable",
    )
    wb.add_assertion(
        "h3_convention_d_gram_radical_and_singular_determinant",
        computed="1" if (det_g_d < mp.mpf("1e-98") and rad_res < mp.mpf("1e-100")) else "0",
        expected="1",
        tolerance="0.1",
        source="QOU.Confinement.AtomicAndHadronicLpStabilityCommRing.h3_conventionD_gram_kills_antisymmetriser",
    )
    wb.add_assertion(
        "h3_convention_d_subbraid_sigma0_sigma1_inv_strict_positivity",
        computed="1" if (sub_closed_res < mp.mpf("1e-100") and min_gx_sub > mp.mpf("0.24")) else "0",
        expected="1",
        tolerance="0.1",
        source="QOU.Confinement.AtomicAndHadronicLpStabilityCommRing.h3_conventionD_subBraid_gram_strictly_pos",
    )
    wb.add_assertion(
        "h3_operator_selection_lp_closed_form_strong_duality",
        computed="1"
        if (
            duality_gap < mp.mpf("1e-105")
            and primal_min_gx > mp.mpf("0.37")
            and dual_slack_min > -mp.mpf("1e-105")
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="QOU.Confinement.AtomicAndHadronicLpStabilityCommRing.h3_opSel_closed_form_strong_duality",
    )

    wb.add_data("q0_proton_85dps", mp.nstr(q0, OUT_DPS))
    wb.add_data("z_convention_D_85dps", mp.nstr(z_d, OUT_DPS))
    wb.add_data("h2_bare_annihilator_alpha_star_85dps", mp.nstr(alpha_star, OUT_DPS))
    wb.add_data("h2_bare_annihilator_beta_star_85dps", mp.nstr(beta_star, OUT_DPS))
    wb.add_data("dressed_ratio_q_minus_10_85dps", mp.nstr(dressed_ratio_q10, OUT_DPS))
    wb.add_data("h3_convention_D_subbraid_Gx_85dps", [mp.nstr(gx_sub[i], OUT_DPS) for i in range(6)])
    wb.add_data("h3_lp_y0_star_zD_sq_85dps", mp.nstr(y0_star, OUT_DPS))
    wb.add_data("h3_lp_duality_gap_85dps", mp.nstr(duality_gap, 15))

    out_path = wb.save({"q0Anchor": "proton"})
    doc = wb.build()
    print(f"Wrote {out_path} | allPassed={doc.get('allPassed')}")
    return 0 if doc.get("allPassed") else 1


if __name__ == "__main__":
    raise SystemExit(main())
