#!/usr/bin/env python3
"""qbeta_geometric_boost_udeform_probe.py — 85-dps proton-pinned Convention-D
evaluation of the geometric substrate meridian holonomy u(q_0) = ln q_0 (real
boost) under the corrected Neumann-Zagier figure-eight harmonic imaginary form
Im V_{4_1}(u) = (sqrt(3)/4)(Re^2 u - Im^2 u) (bean `qou-zuk4`).

RESOLVES `qou-zuk4` `EVIDENCE-UNRELIABLE` AUDIT (2026-10-10) UNDER THE
2026-11-28 PROTON-PIN RULING & CONVENTION D:
1. Strictly proton-pinned (`q_at(85)`, `q0Anchor = "proton"`, zero `q_muon_at`
   evaluation per 2026-11-28 owner ruling; zero float64).
2. Separates the **convention-free algebraic geometry** (proved in
   `QOU/Knot/FigureEightComplexVolume.lean` and
   `QOU/Nuclear/QBetaCosResummationAndBoostD.lean`) from the **retired
   Convention-C cross-anchor swing**:
   - Real meridian boost `u = ln q_0^{(p)} = +0.10434072032... > 0` gives
     `Im V_{4_1}(ln q_0^{(p)}) = (sqrt(3)/4)(ln q_0^{(p)})^2 = +0.004714203187... > 0`
     (non-zero, killing the superseded wrong bilinear `sqrt(3) Re(u) Im(u)`
     claim that real `u` is silent).
   - Under **Convention D** at the proton pin (`z_D = q^3/(q^2 + 1)`), Form-A
     ladder inversion gives `c_3^{(D)}(q_0^{(p)}) = -974.123...` and
     `S_D(q_0^{(p)}) = c_3^{(D)} + Vol(4_1) = -972.093... < 0` (opposite sign and
     `2.06e5 x` larger in magnitude than `Im V_{4_1}(ln q_0^{(p)})` because
     `cos(alpha_D)` lacks bar-oddness), while the ruled Convention-D `Delta`
     base (`0.444700 MeV`) has an `O(1)` deficit (`+0.75924`) rather than `O(u^3)`.
   - Therefore the July 2026 *"muon-sign-correct / anchor sign-flip"* wording
     was an artefact of the excised Convention-C Form-A crossing (`S_C = -0.039459`
     at proton) and the held muon pin; at the active proton pin under Convention D,
     real boost `u = ln q_0^{(p)}` is cleanly **refuted as the full S-channel map**
     without invoking any muon-pin comparison.
   - Reaching negative `Im V_{4_1} < 0` requires crossing the null diagonal
     `|Im u| > |Re u|`: smooth SP1 half-angle fibre spin `u = ln q_0 (1 + i/2)`
     gives `+0.00353565 > 0` (stays boost-dominated), whereas the cusp-torus
     longitude geodesic `(0, 1)` (`u = ln q_0 * e^{i pi/3}`) gives
     `-0.00235710 < 0` arithmetically via `G(0, 1) = -2 < 0`.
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
import qbeta_e0 as _qbeta_e0  # noqa: E402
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


def _im_v41(u: mp.mpc) -> mp.mpf:
    """Corrected leading Im V_{4_1}(u) = (sqrt(3)/4)(Re^2 u - Im^2 u)."""
    kappa = mp.sqrt(mp.mpf(3)) / mp.mpf(4)
    return kappa * (mp.re(u) ** 2 - mp.im(u) ** 2)


def _wrong_im_form(u: mp.mpc) -> mp.mpf:
    """Superseded wrong bilinear form sqrt(3) * Re(u) * Im(u)."""
    return mp.sqrt(mp.mpf(3)) * mp.re(u) * mp.im(u)


def main() -> int:
    os.environ["QOU_Q0_ANCHOR"] = "proton"
    dps = _configure_precision()

    one = mp.mpf(1)
    two = mp.mpf(2)
    tol_exact = mp.mpf("1e-75")

    q_pr = q_at(dps)
    m_e = mp.mpf(str(M_E_MEV))
    q_cod = mp.mpf(str(Q_BETA_MEV))
    vol41 = _vol_4_1()

    # 1. Geometric meridian boost u = ln q_0^{(p)} at active proton pin
    ln_q0 = mp.log(q_pr)
    u_boost = mp.mpc(ln_q0, mp.mpf(0))
    imv_boost = _im_v41(u_boost)
    wrong_boost = _wrong_im_form(u_boost)

    # Null-diagonal e^{i pi/4} vs SP1 fibre (1 + i/2) vs cusp longitude (0, 1)
    phase_pi4 = mp.exp(mp.mpc(0, 1) * mp.pi / mp.mpf(4))
    u_diag = ln_q0 * phase_pi4
    imv_diag = _im_v41(u_diag)

    u_sp1_fibre = mp.mpc(ln_q0, ln_q0 / two)
    imv_sp1_fibre = _im_v41(u_sp1_fibre)

    omega_cusp = mp.exp(mp.mpc(0, 1) * mp.pi / mp.mpf(3))
    u_long_01 = ln_q0 * omega_cusp
    imv_long_01 = _im_v41(u_long_01)
    imv_long_01_closed = -(mp.sqrt(mp.mpf(3)) / mp.mpf(8)) * (ln_q0 ** 2)

    # 2. Convention-D targets at the proton pin (plus labelled C-historical proton value)
    c3_D_pr = c3_target_at(q_pr, q_cod, m_e, convention="D")
    s_D_pr = c3_D_pr + vol41

    h = q_pr - one / q_pr
    z_D = (q_pr ** 3) / (q_pr ** 2 + one)
    e0 = _qbeta_e0.order_zero_scaled(m_e, q_pr)
    q_ruled_D = abs((h ** 2) / two - h * z_D) * e0
    ruled_D_frac_deficit = q_cod / q_ruled_D - one

    c3_C_hist_pr = c3_target_at(q_pr, q_cod, m_e, convention="C")
    s_C_hist_pr = c3_C_hist_pr + vol41

    print("=" * 78)
    print(" geometric meridian-boost u(q_0) = ln q_0 at 85-dps proton pin (Convention D)")
    print("=" * 78)
    print(f"  q_0^(p)             = {mp.nstr(q_pr, 20)}")
    print(f"  u_boost = ln q_0    = {mp.nstr(ln_q0, 16)}")
    print(f"  Im V_41(ln q_0)     = +{mp.nstr(imv_boost, 16)}  (wrong bilinear = {mp.nstr(wrong_boost, 4)})")
    print(f"  Im V_41(u * e^ipi/4)= {mp.nstr(imv_diag, 6)}  (null diagonal)")
    print(f"  Im V_41(SP1 1+i/2)  = +{mp.nstr(imv_sp1_fibre, 16)}  (3/4 * boost > 0)")
    print(f"  Im V_41(long (0,1)) = {mp.nstr(imv_long_01, 16)}  (G(0,1) = -2 < 0)")
    print(f"  S_D(proton, formA+D)= {mp.nstr(s_D_pr, 12)}  (c3_D = {mp.nstr(c3_D_pr, 12)})")
    print(f"  ruled z_D deficit   = +{mp.nstr(ruled_D_frac_deficit, 10)} (O(1), not O(u^3))")

    wb = WitnessBuilder("qbeta-geometric-boost-udeform", engine="mpmath")
    wb._output_dir = HERE
    wb.set_description(
        "85-dps proton-pinned Convention-D resolution of bean qou-zuk4 "
        "(Lean companions QOU/Knot/FigureEightComplexVolume.lean and "
        "QOU/Nuclear/QBetaCosResummationAndBoostD.lean). Evaluates the derived "
        "geometric meridian boost u = ln q_0^{(p)} under the corrected harmonic "
        "form Im V_{4_1}(u) = (sqrt(3)/4)(Re^2 u - Im^2 u) strictly at the "
        "proton pin (zero q_muon_at calls, zero float64). Retires the 2026-07 "
        "Convention-C cross-anchor swing as a C-frame artefact and confirms: "
        "(1) real boost gives Im V_{4_1} = +0.004714203... > 0 (not silent), "
        "(2) phase pi/4 lies on the null diagonal Im V_{4_1} = 0, "
        "(3) smooth SP1 fibre spin (1 + i/2) stays positive (+3/4 of real boost), "
        "(4) Convention-D proton-pin S_D = -972.093 < 0 (and ruled z_D base has "
        "O(1) +75.9% deficit), cleanly refuting pure real boost u = ln q_0 as "
        "the full S-channel map without any muon-pin comparison."
    )
    wb.set_content_block("conj:binding-qbeta-complex-volume")
    wb.add_parameter("compute_dps", dps)
    wb.add_parameter("q0_anchor", "proton")
    wb.add_parameter("q0", fmt(q_pr))
    wb.add_parameter("convention", "D (canonical; C-historical proton scalar recorded for audit provenance only)")

    wb.add_data(
        "proton_pin_harmonic_readout",
        {
            "u_proton_ln_q0": fmt(ln_q0),
            "imV41_real_boost": fmt(imv_boost),
            "superseded_wrong_bilinear_at_real_boost": fmt(wrong_boost),
            "imV41_null_diagonal_pi_over_4": fmt(imv_diag),
            "imV41_sp1_smooth_fibre_half_angle": fmt(imv_sp1_fibre),
            "imV41_cusp_longitude_0_1": fmt(imv_long_01),
            "vol_4_1": fmt(vol41),
            "c3_D_proton_formA_alphaD": fmt(c3_D_pr),
            "S_D_proton_formA_alphaD": fmt(s_D_pr),
            "Q_ruled_D_MeV": fmt(q_ruled_D),
            "ruled_D_fractional_deficit_vs_codata": fmt(ruled_D_frac_deficit),
            "c3_C_historical_proton": fmt(c3_C_hist_pr),
            "S_C_historical_proton": fmt(s_C_hist_pr),
            "verdict": (
                "At the active proton pin under Convention D, real meridian boost "
                "u = ln q_0 gives Im V_{4_1} = +0.004714203... > 0 (refuting the "
                "old wrong-form silence claim), while S_D(proton) = -972.093 < 0 "
                "and ruled Q^{z_D} has an O(1) deficit (+75.9%); pure real boost "
                "is scope-(a) refuted as the full map without any muon-pin "
                "reliance, and sign inversion of Im V_{4_1} requires crossing "
                "the diagonal |Im u| > |Re u| (realized arithmetically on cusp "
                "longitude (0,1), G = -2 < 0, but magnitudes remain open)."
            ),
        },
    )

    assertions = [
        (
            "real_boost_imV41_strictly_positive_and_wrong_form_zero",
            imv_boost > mp.mpf(0) and abs(wrong_boost) < tol_exact,
            f"Im V_41(ln q_0^(p)) = +{mp.nstr(imv_boost, 12)} > 0 while wrong bilinear = {mp.nstr(wrong_boost, 4)}.",
        ),
        (
            "phase_pi_over_4_lies_on_null_diagonal",
            abs(imv_diag) < tol_exact,
            f"|Im V_41(ln q_0 * e^(i pi/4))| = {mp.nstr(abs(imv_diag), 4)} < 1e-75.",
        ),
        (
            "sp1_fibre_half_angle_stays_positive_three_quarters_boost",
            imv_sp1_fibre > mp.mpf(0)
            and abs(mp.mpf(4) * imv_sp1_fibre - mp.mpf(3) * imv_boost) < tol_exact,
            f"SP1 fibre u = ln q_0*(1 + i/2) gives +{mp.nstr(imv_sp1_fibre, 12)} == (3/4)*Im V_41(ln q_0) > 0.",
        ),
        (
            "cusp_longitude_0_1_crosses_diagonal_to_negative_half_boost",
            imv_long_01 < mp.mpf(0)
            and abs(imv_long_01 - imv_long_01_closed) < tol_exact
            and abs(two * imv_long_01 + imv_boost) < tol_exact,
            f"Cusp longitude (0,1) gives Im V_41 = {mp.nstr(imv_long_01, 12)} == -(1/2)*Im V_41(ln q_0) < 0.",
        ),
        (
            "real_boost_opposite_sign_to_convention_d_proton_target",
            imv_boost > mp.mpf(0) and s_D_pr < mp.mpf(-900),
            f"At proton pin, Im V_41(ln q_0) = +{mp.nstr(imv_boost, 8)} > 0 whereas Convention-D S_D = {mp.nstr(s_D_pr, 8)} < 0.",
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
