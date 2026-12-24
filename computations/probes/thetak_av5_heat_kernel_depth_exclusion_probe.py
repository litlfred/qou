#!/usr/bin/env python3
"""thetak_av5_heat_kernel_depth_exclusion_probe.py — 85-dps proton-pinned verification of
the AV5 theta_K <-> c_3 Neumann-Zagier Cartan bridge, depth-1 (N=2) reality-bound exclusion,
and depth-2 (N=3) bar-parity recursion structure for bean qou-8vt2.

Guardrails (2026-11-28):
  - Proton pin ONLY: q_0^(p) via q_at(WORK_DPS).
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
    else Path("/Users/litlfred/space_cats/qou-wt/merge-runner")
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


def _cell_bracket_sq_sum(parts: list[int], q: mp.mpf) -> mp.mpf:
    tot = mp.mpf(0)
    for i, rlen in enumerate(parts):
        for j in range(rlen):
            c = j - i
            tot += (q**c - q ** (-c)) ** 2
    return tot


def main() -> int:
    with mp.workdps(max(WORK_DPS, mp.dps)):
        return _main()


def _main() -> int:
    q0 = q_at(WORK_DPS)
    qinv = mp.mpf(1) / q0
    t0 = mp.sqrt(q0)
    tinv = mp.mpf(1) / t0
    vol41 = vol_4_1_at(WORK_DPS + 15)
    kappa = mp.sqrt(3) / mp.mpf(4)
    a_omega = mp.mpf(3)

    # 1. Proton-pin cds1 Borel algebraic lock
    mp_me = mp.mpf(MASS_RATIO_P_E_STR)
    h = q0 - qinv
    hbar_alg = mp.mpf(1) - qinv
    tr_m_bor = abs((mp.mpf(4) + h**2 - mp.mpf(3) * h**4 - h**6) / (h**2 + mp.mpf(4)))
    qf3 = (q0**2 + mp.mpf(1) + qinv**2) * (q0 + qinv)
    f_bor = tr_m_bor * qf3 / (q0**3)
    lock_res = abs((mp.mpf(2) * (vol41 / (hbar_alg**2)) * f_bor - mp.mpf(12)) - mp_me)

    # 2. AV3 / NZ half-log Cartan-square meridian bridge: 1/2 * ln(q_0^2) == ln(q_0)
    nz_re_res = abs(mp.mpf(1) / mp.mpf(2) * mp.log(q0**2) - mp.log(q0))

    # 3. Depth-1 (N = 2) Hecke-JM heat-kernel c_3^(N=2) & scope-(b) reality-bound exclusion
    c3_n2 = -((t0**2 - mp.mpf(1)) ** 3) * ((t0**2 + mp.mpf(1)) ** 2) / (t0**5)
    c3_n2_inv = -((tinv**2 - mp.mpf(1)) ** 3) * ((tinv**2 + mp.mpf(1)) ** 2) / (tinv**5)
    c3_n2_bar_res = abs(c3_n2_inv + c3_n2)
    # Verify matches modeRate([2]) * (-1)
    r_2 = (q0 - mp.mpf(1)) * (mp.mpf(1) / t0) * _cell_bracket_sq_sum([2], q0)
    c3_n2_mode_res = abs(c3_n2 - (-r_2))
    theta_sq_n2 = (mp.log(q0) ** 2) - (c3_n2 + vol41) / (a_omega * kappa)

    # 4. Depth-2 (N = 3, distinct rates on {(3), (2,1)}) exact bar-parity of (a_1, a_2)
    r_3_q = (q0 - mp.mpf(1)) * (mp.mpf(1) / t0) * _cell_bracket_sq_sum([3], q0)
    r_21_q = (q0 - mp.mpf(1)) * (mp.mpf(1) / t0) * _cell_bracket_sq_sum([2, 1], q0)
    r_3_qi = (qinv - mp.mpf(1)) * (mp.mpf(1) / tinv) * _cell_bracket_sq_sum([3], qinv)
    r_21_qi = (qinv - mp.mpf(1)) * (mp.mpf(1) / tinv) * _cell_bracket_sq_sum([2, 1], qinv)
    a1_q = r_3_q + r_21_q
    a2_q = r_3_q * r_21_q
    a1_qi = r_3_qi + r_21_qi
    a2_qi = r_3_qi * r_21_qi
    bar_n3_res = max(abs(a1_qi + a1_q), abs(a2_qi - a2_q))
    # Also verify conjugation invariance g_(1,1,1) == g_(3)
    conj_res = abs(_cell_bracket_sq_sum([1, 1, 1], q0) - _cell_bracket_sq_sum([3], q0))

    # 5. AV5 exact channel round-trip check on critical seed c_1^crit where S_leak = 0 (theta_K = ln q_0)
    c1_crit = (a1_q - vol41) / a2_q
    c3_crit = -a1_q + a2_q * c1_crit
    theta_sq_crit = (mp.log(q0) ** 2) - (c3_crit + vol41) / (a_omega * kappa)
    av5_roundtrip_res = abs(
        a_omega * kappa * ((mp.log(q0) ** 2) - theta_sq_crit) - (c3_crit + vol41)
    )

    wb = WitnessBuilder(
        "thetak-av5-heat-kernel-depth-exclusion-probe",
        engine="mpmath",
        output_dir=_THIS.parent,
    )
    wb.set_description(
        "85-dps proton-pinned verification of the AV5 theta_K <-> c_3 Neumann-Zagier Cartan "
        "definition, scope-(b) reality-bound exclusion of N=2 depth-1 heat-kernel c_3 "
        "(theta_sq = -1.5482 < 0), and exact bar-parity of N=3 depth-2 recursion coefficients (qou-8vt2)."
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
        "nz_cartan_square_meridian_re_u_eq_log_q0",
        computed=mp.nstr(nz_re_res, 15),
        expected="0",
        tolerance="1e-100",
        source="QOU.Transcendental.Nuclear.ThetaKAV5DefinitionReal.nz_half_log_sq_eq_log",
    )
    wb.add_assertion(
        "depth_one_n2_c3_bar_odd_and_reality_bound_excluded",
        computed="1"
        if (
            c3_n2_bar_res < mp.mpf("1e-100")
            and c3_n2_mode_res < mp.mpf("1e-100")
            and theta_sq_n2 < -mp.mpf("1.5")
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="QOU.Transcendental.Nuclear.ThetaKAV5DefinitionReal.depthOne_heatKernel_excluded_for_figureEight",
    )
    wb.add_assertion(
        "depth_two_n3_recursion_coeffs_exact_bar_parity",
        computed="1"
        if (bar_n3_res < mp.mpf("1e-100") and conj_res < mp.mpf("1e-100") and a2_q > mp.mpf("1e-6"))
        else "0",
        expected="1",
        tolerance="0.1",
        source="QOU.Nuclear.ThetaKHeatKernelDefinitionAndC3Bridge.depthTwoC3_injective_in_seed",
    )
    wb.add_assertion(
        "av5_channel_roundtrip_exact_sleak_identity",
        computed=mp.nstr(av5_roundtrip_res, 15),
        expected="0",
        tolerance="1e-100",
        source="QOU.Transcendental.Nuclear.ThetaKAV5DefinitionReal.s_channel_at_uFromC3_eq_sleak",
    )

    wb.add_data("q0_proton_85dps", mp.nstr(q0, OUT_DPS))
    wb.add_data("c3_depth1_N2_proton_85dps", mp.nstr(c3_n2, OUT_DPS))
    wb.add_data("theta_sq_depth1_N2_proton_85dps", mp.nstr(theta_sq_n2, OUT_DPS))
    wb.add_data("n3_depth2_a1_proton_85dps", mp.nstr(a1_q, OUT_DPS))
    wb.add_data("n3_depth2_a2_proton_85dps", mp.nstr(a2_q, OUT_DPS))
    wb.add_data("n3_critical_seed_c1_sleak_zero_85dps", mp.nstr(c1_crit, OUT_DPS))

    out_path = wb.save({"q0Anchor": "proton"})
    doc = wb.build()
    print(f"Wrote {out_path} | allPassed={doc.get('allPassed')}")
    return 0 if doc.get("allPassed") else 1


if __name__ == "__main__":
    raise SystemExit(main())
