#!/usr/bin/env python3
"""qbeta_c3_geometry_derived_argument_probe.py — 85-dps proton-pinned geometry-side
evaluation of Thurston's exact figure-eight gluing volume Vol(m) and the corrected
Neumann-Zagier leading imaginary volume Im V_{4_1}(u) = (sqrt(3)/4)(Re^2 u - Im^2 u)
(bean `qou-zuk4`, third wrong-form probe upgraded to strict proton pin, 85 dps,
Convention D, and zero float64).

ANTI-FIT & PIN DISCIPLINE
-------------------------
- Strictly proton-pinned (`q_at(85)`, `q0Anchor = "proton"`, registered in
  `computations/q0_anchor_manifest.json`; zero `q_muon_at` calls and zero
  hardcoded `q_0` literals).
- Zero `float64` casts or literals (`mpmath` at 85 dps throughout).
- Evaluates exact real volume `Vol_exact(m)` via Thurston's gluing solver
  (`qbeta_c3_barodd_gluing_newton_solve.vol_of_m`) and corrected leading
  `Im V_{4_1}(u)` across both the real geometric meridian boost `u = ln q_0^{(p)}`
  and the named complex holonomy set at the active proton pin under Convention D.
"""
from __future__ import annotations

import os
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
for _p in (HERE, COMP, COMP / "substrate"):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402

from _precision import fmt, set_compute_dps  # noqa: E402
from codata_constants import M_E_MEV, Q_BETA_MEV  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qbeta_c3_barodd_gluing_newton_solve import vol_of_m  # noqa: E402
from qbeta_utils import c3_target_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402


WORK_DPS = 85


def _configure_precision() -> int:
    set_compute_dps(WORK_DPS)
    mp.mp.dps = max(int(mp.mp.dps), WORK_DPS)
    return int(mp.mp.dps)


def _vol_4_1() -> mp.mpf:
    omega = mp.exp(mp.mpc(0, 1) * mp.pi / mp.mpf(3))
    return mp.mpf(2) * mp.im(mp.polylog(2, omega))


def cs_leading(u: mp.mpc) -> mp.mpf:
    """Corrected leading NZ Im V_{4_1}(u) = (sqrt(3)/4)(Re^2 u - Im^2 u)."""
    u_c = mp.mpc(u)
    kappa = mp.sqrt(mp.mpf(3)) / mp.mpf(4)
    return kappa * (mp.re(u_c) ** 2 - mp.im(u_c) ** 2)


def m_candidates(q0: mp.mpf) -> dict[str, mp.mpc]:
    """Named principled complex meridian holonomies at proton pin q_0."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    phase = mp.exp(mp.mpc(0, 1) * mp.pi / mp.mpf(4))
    t = mp.log(q0)
    hbar_q = one - one / q0
    return {
        "u=t*e^{i*pi/4}": t * phase,
        "u=2t*e^{i*pi/4}": two * t * phase,
        "u=hbar_q^2*e^{i*pi/4}": (hbar_q ** 2) * phase,
        "u=b^2 (=i*t/2pi)": mp.mpc(0, 1) * t / (two * mp.pi),
        "u=2pi*b^2*e^{i*pi/4}": t * mp.mpc(0, 1) * phase,
    }


def main() -> int:
    os.environ["QOU_Q0_ANCHOR"] = "proton"
    dps = _configure_precision()

    one = mp.mpf(1)
    two = mp.mpf(2)
    gate_tol = mp.mpf("1e-3")
    null_tol = mp.mpf("1e-75")

    q_pr = q_at(dps)
    m_e = mp.mpf(str(M_E_MEV))
    q_cod = mp.mpf(str(Q_BETA_MEV))
    vol41 = _vol_4_1()

    # Convention-D proton-pin S target (and labelled C-historical proton comparison)
    c3_D_pr = c3_target_at(q_pr, q_cod, m_e, convention="D")
    s_D_pr = c3_D_pr + vol41
    c3_C_hist_pr = c3_target_at(q_pr, q_cod, m_e, convention="C")
    s_C_hist_pr = c3_C_hist_pr + vol41

    # (A) Real geometric meridian boost u = ln q_0^{(p)}
    ln_q0 = mp.log(q_pr)
    u_real = mp.mpc(ln_q0, mp.mpf(0))
    imv_real = cs_leading(u_real)
    m_real = mp.exp(u_real / two)
    vol_real_c, _, _ = vol_of_m(m_real)
    vol_real = mp.re(vol_real_c)

    # (B) Named complex candidates
    cands = m_candidates(q_pr)
    rows = []
    any_candidate_D = False
    pi4_null_ok = True
    pure_imag_neg_ok = False

    print("=" * 78)
    print(" c_3 bar-odd S — 85-dps proton-pinned geometry readout (Convention D)")
    print("=" * 78)
    print(
        f"  real boost u = ln q_0^(p): Im V_41 = +{mp.nstr(imv_real, 12)}, "
        f"Vol_exact = {mp.nstr(vol_real, 12)}, S_D = {mp.nstr(s_D_pr, 10)}"
    )

    for name, uc in cands.items():
        m_val = mp.exp(uc / two)
        vol_c, _, _ = vol_of_m(m_val)
        vol_x = mp.re(vol_c)
        imv_x = cs_leading(uc)
        rel_err_D = abs(imv_x / s_D_pr - one)
        same_sign_D = (imv_x * s_D_pr) > mp.mpf(0)
        is_cand = bool(same_sign_D and rel_err_D < gate_tol)
        any_candidate_D = any_candidate_D or is_cand

        if "e^{i*pi/4}" in name:
            pi4_null_ok = pi4_null_ok and (abs(imv_x) < null_tol)
        if name == "u=b^2 (=i*t/2pi)":
            pure_imag_neg_ok = imv_x < mp.mpf(0)

        print(
            f"  {name:24s}: ImV_lead = {mp.nstr(imv_x, 8):>15s}  "
            f"Vol_exact = {mp.nstr(vol_x, 10)}  |dS_D/S_D| = {mp.nstr(rel_err_D, 6)}"
        )
        rows.append(
            {
                "argument": name,
                "ImV_leading_proton": fmt(imv_x),
                "Vol_exact_proton": fmt(vol_x),
                "relerr_vs_S_D": fmt(rel_err_D),
                "candidate_D": is_cand,
            }
        )

    wb = WitnessBuilder("qbeta-c3-geometry-derived-argument", engine="mpmath")
    wb._output_dir = HERE
    wb.set_description(
        "85-dps proton-pinned Convention-D geometry-side readout for c_3 bar-odd S "
        "(bean qou-zuk4; Lean companions QOU/Knot/FigureEightComplexVolume.lean and "
        "QOU/Nuclear/QBetaCosResummationAndBoostD.lean). Evaluates exact Thurston "
        "gluing volume Vol_exact(m) and corrected leading Im V_{4_1}(u) = "
        "(sqrt(3)/4)(Re^2 u - Im^2 u) strictly at the proton pin (zero q_muon_at, "
        "zero hardcoded q_0 literals, zero float64). Confirms real boost u = ln q_0 "
        "is strictly positive (+0.004714203...), all phase-pi/4 candidates lie on "
        "the null diagonal (|Im V_{4_1}| < 1e-75), pure imaginary u = i*t/(2*pi) "
        "crosses into negative Im V_{4_1} < 0, and none matches Convention-D S_D."
    )
    wb.set_content_block("prop:phi-b-unitary-bar-odd")
    wb.add_parameter("compute_dps", dps)
    wb.add_parameter("q0_anchor", "proton")
    wb.add_parameter("q0", fmt(q_pr))
    wb.add_parameter("convention", "D (canonical)")

    wb.add_data(
        "targets_proton_pin",
        {
            "c3_D_proton": fmt(c3_D_pr),
            "S_D_proton": fmt(s_D_pr),
            "c3_C_historical_proton": fmt(c3_C_hist_pr),
            "S_C_historical_proton": fmt(s_C_hist_pr),
            "vol_4_1_complete": fmt(vol41),
        },
    )
    wb.add_data(
        "real_boost_proton",
        {
            "u_ln_q0": fmt(ln_q0),
            "imV41_leading": fmt(imv_real),
            "vol_exact_gluing": fmt(vol_real),
        },
    )
    wb.add_data("complex_candidates_proton", rows)
    wb.add_data("verdict", "candidate" if any_candidate_D else "clean_negative")

    assertions = [
        (
            "real_boost_imV_nonzero_positive",
            imv_real > mp.mpf(0),
            f"Im V_41(ln q_0^(p)) = +{mp.nstr(imv_real, 12)} > 0 under corrected harmonic form.",
        ),
        (
            "phase_pi4_candidates_on_null_diagonal",
            pi4_null_ok,
            "All four phase-e^{i*pi/4} candidates satisfy |Im V_41| < 1e-75 on |Re u| = |Im u|.",
        ),
        (
            "pure_imaginary_spin_candidate_negative",
            pure_imag_neg_ok,
            "Pure spin candidate u = i*ln(q_0)/(2*pi) crosses diagonal to Im V_41 < 0.",
        ),
        (
            "thurston_gluing_solver_real_boost_near_complete_vol41",
            abs(vol_real - vol41) < mp.mpf("0.01"),
            f"Exact gluing Vol(e^(ln q_0 / 2)) = {mp.nstr(vol_real, 10)} near complete Vol(4_1) = {mp.nstr(vol41, 10)}.",
        ),
        (
            "no_candidate_found_under_convention_d_gate",
            not any_candidate_D,
            "Zero-parameter Convention-D gate at proton pin yields clean scope-(a) negative.",
        ),
    ]

    all_ok = True
    for name, ok, detail in assertions:
        all_ok = all_ok and bool(ok)
        wb.add_assertion(
            name=name,
            computed="PASS" if ok else "FAIL",
            expected="PASS",
            tolerance="0",
            source=detail,
        )

    out = wb.save({"q0Anchor": "proton"})
    print(f"\n  witness -> {out}")
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
