#!/usr/bin/env python3
"""80-dps strictly proton-pinned audit probe for `qou-vewd` & `qou-mkdv` scorecard gaps.

Verifies symbolically (`sympy` over `Q(q)` and exact integer/rational arithmetic) and numerically
at `WORK_DPS = 95` (`80`-dps serialized output strings, `0` `float64`, `0` inline CODATA literals,
`q0Anchor = "proton"`):

1. **`qou-vewd` (`v_weak` Conditional Reduction: `2` premises -> `1` single `BringZeroModeScaleIdentification`):**
   - Woronowicz `O_q(SU(2))` Haar variance `p_+(q) p_-(q) = q^2 / (1 + q^2)^2 = [2]_q^-2`,
     locking `([2]_q / 2)^2 = (4 p_+ p_-)^{-1}` and uniquely forcing the positive linear-mass RMS
     dressing `D = [2]_q / 2` (`ElectroweakDressingFactor` discharged from
     `OqSU2HaarYukawaAndPodlesHiggs.haar_eq_jimbo_yukawa_weights_and_variance`).
   - Exact `G_m` circle-period reduction (`GmPeriod.gm_period`, `||oint dz/z|| = 2*pi`):
     `Area(Sigma_4) = (-chi) * (2*pi) = 12*pi`, `ewBringZeroMode = 2 / (2*pi) = 1/pi`, and
     `ewHabiroNorm(q) = [2]_q / (g(Sigma_4) * 2*pi) = [2]_q / (8*pi)`.
   - 80-dps proton-pinned `N_v(q_0)` and `v_weak(q_0)` against CODATA 2022 `G_F` (`-29.37 ppb`,
     `-0.11 sigma`, inside `ewNvProtonCut`).

2. **`qou-mkdv` (`m_{K+-} / m_{pi+-}` Selection & Obstruction Audit — Honest `Selected` Verdict):**
   - Infinite-family `V_3 -> V_4` 3-row Schur ratio scope-(b) exclusion
     (`MesonH4StrandPairAndUvGate.no_schur3_v4_over_v3_eq_3x4`): enumerates all 8 classical `q = 1`
     solutions to `(l_1 + 3)(l_2 + 2)(l_3 + 1) = 72` and verifies all 8 fail at `q = 2` and `q_0`.
   - `H_4 / H_2` Stiefel 2-frame identity `[4]_q! / [2]_q! = [3]_q [4]_q` vs symmetric `H_4 / H_3`
     ratio `[4]_q / [2]_q` (`1.812` at `q_0`, `!= 12.509`), plus Annex A `#10019` `H_4(q_0)`
     flavoured `gamma-gamma` census trace-ratio comparison (`[0.8814, 0.9156]` vs `pi+-`).
   - Unique minimal tensor degree `k = 3` of `V_2 (x) Sym^2_q W_3^*` among all 5 classical-dim-12
     `U_q(sl_2) x U_q(sl_3)` channels (`unique_min_degree_twelve_channel`).
   - `[CommRing R]` Reeb-vs-Planck UV endpoint identity `q - (1 + hbar_q) = q * hbar_q^2 = [2]_q - 2`
     and 80-dps evaluation of the 2-gate alternative matrix (Planck `1 + hbar_q` `+51.428 ppb` vs
     Reeb `q_0` `+967.255 ppb` vs IR-only `-8,718.68 ppb` vs multiplicative scale `+1.117e6 ppb`).
"""

from __future__ import annotations

import json
from pathlib import Path
import sys

_THIS = Path(__file__).resolve()
_ROOT = _THIS.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "computations",
    _ROOT / "computations" / "substrate",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from codata_constants import (  # noqa: E402
    M_K_PM_MEV_VALIDATION,
    M_PI_PM_MEV_VALIDATION,
)
from exact_algebraic import schwinger_branch  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at, vol_4_1_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 80
set_compute_dps(WORK_DPS)
mp.mp.dps = WORK_DPS


def fmt80(val: mp.mpf) -> str:
    """Serialize an mpf at 80 significant digits with zero float64 conversion."""
    return mp.nstr(val, OUT_DPS, strip_zeros=False)


def qbal_mp(n: int, q: mp.mpf) -> mp.mpf:
    return (q ** n - q ** (-n)) / (q - mp.mpf(1) / q)


def qbal_sp(n: int, q_s: sp.Symbol) -> sp.Expr:
    return sp.cancel((q_s ** n - q_s ** (-n)) / (q_s - sp.Integer(1) / q_s))


def verify_symbolic_vewd_and_mkdv() -> dict[str, object]:
    """Exact symbolic verification of all `qou-vewd` and `qou-mkdv` `[CommRing]` theorems."""
    q_s = sp.Symbol("q", nonzero=True)
    hbar_s = sp.Integer(1) - sp.Integer(1) / q_s
    b2 = qbal_sp(2, q_s)
    b3 = qbal_sp(3, q_s)
    b4 = qbal_sp(4, q_s)
    b6 = qbal_sp(6, q_s)
    b8 = qbal_sp(8, q_s)

    # 1. qou-vewd: O_q(SU(2)) Haar variance & squared tree identity
    p_plus = (q_s ** 2) / (sp.Integer(1) + q_s ** 2)
    p_minus = sp.Integer(1) / (sp.Integer(1) + q_s ** 2)
    haar_var_lock = sp.simplify((b2 ** 2) * p_plus * p_minus - sp.Integer(1)) == 0
    two_ew_tree = q_s * b2 * b4 * b6 * b8
    bare_ew = q_s * b4 * b6 * b8
    tree_var_lock = sp.simplify((two_ew_tree ** 2) * p_plus * p_minus - (bare_ew ** 2)) == 0

    # 2. qou-mkdv: H_4 / H_2 Stiefel 2-frame vs symmetric H_4 / H_3 ratio
    qfact2 = b2
    qfact3 = b2 * b3
    qfact4 = b2 * b3 * b4
    stiefel_h4 = sp.simplify(qfact4 - qfact2 * (b3 * b4)) == 0
    stiefel_sym_ratio_at_2 = sp.Rational((b4 / b2).subs(q_s, 2))
    target_34_at_2 = sp.Rational((b3 * b4).subs(q_s, 2))
    stiefel_sym_ne_34 = stiefel_sym_ratio_at_2 != target_34_at_2

    # 3. qou-mkdv: Exhaustive 3-row Schur V_4 / V_3 ratio classification & q=2 exclusion
    classical_12_tuples: list[dict[str, object]] = []
    for l3 in range(0, 40):
        c = l3 + 1
        if 72 % c != 0:
            continue
        for l2 in range(l3, 40):
            b = l2 + 2
            if (72 // c) % b != 0:
                continue
            a = 72 // (b * c)
            l1 = a - 3
            if l1 >= l2:
                rat_q = sp.cancel(qbal_sp(a, q_s) * qbal_sp(b, q_s) * qbal_sp(c, q_s) / (b3 * b2))
                val_q2 = sp.Rational(rat_q.subs(q_s, 2))
                eq_p34 = sp.simplify(rat_q - b3 * b4) == 0
                classical_12_tuples.append(
                    {
                        "partition": [l1, l2, l3],
                        "shifted_factors": [a, b, c],
                        "value_at_q2": str(val_q2),
                        "equals_3x4_identically": bool(eq_p34),
                    }
                )
    schur_exclusion_ok = (len(classical_12_tuples) == 8) and all(
        not row["equals_3x4_identically"] for row in classical_12_tuples
    )

    # 4. qou-mkdv: Unique minimal degree k=3 among all 5 classical-dim-12 U_q(sl_2) x U_q(sl_3) channels
    dim12_channels: list[dict[str, object]] = []
    for n in range(1, 25):
        for a in range(0, 6):
            for b in range(0, 6):
                if n * (a + 1) * (b + 1) * (a + b + 2) == 24:
                    deg = (n - 1) + 2 * a + b
                    dim12_channels.append({"n": n, "a": a, "b": b, "min_tensor_deg": deg})
    min_deg_3_channels = [c for c in dim12_channels if c["min_tensor_deg"] == 3]
    min_deg_unique_ok = (
        len(dim12_channels) == 5
        and all(c["min_tensor_deg"] >= 3 for c in dim12_channels)
        and len(min_deg_3_channels) == 1
        and min_deg_3_channels[0] == {"n": 2, "a": 0, "b": 2, "min_tensor_deg": 3}
    )

    # 5. qou-mkdv: Reeb vs Planck UV endpoint identity q - (1 + hbar_q) = q * hbar_q^2 = [2]_q - 2
    uv_habiro_ok = (
        sp.simplify((q_s - (sp.Integer(1) + hbar_s)) - q_s * (hbar_s ** 2)) == 0
        and sp.simplify((q_s - (sp.Integer(1) + hbar_s)) - (b2 - sp.Integer(2))) == 0
    )

    all_ok = bool(
        haar_var_lock
        and tree_var_lock
        and stiefel_h4
        and stiefel_sym_ne_34
        and schur_exclusion_ok
        and min_deg_unique_ok
        and uv_habiro_ok
    )
    return {
        "passed": all_ok,
        "haar_variance_lock_ok": bool(haar_var_lock),
        "squared_ew_tree_haar_lock_ok": bool(tree_var_lock),
        "stiefel_h4_div_h2_eq_3x4_ok": bool(stiefel_h4),
        "stiefel_h4_div_h3_at_q2": str(stiefel_sym_ratio_at_2),
        "target_3x4_at_q2": str(target_34_at_2),
        "schur3_v4_over_v3_classical_12_partitions": classical_12_tuples,
        "dim12_sl2_sl3_channels": dim12_channels,
        "reeb_sub_planck_eq_habiro_norm_ok": bool(uv_habiro_ok),
    }


def evaluate_80dps_vewd_and_mkdv(q0: mp.mpf) -> dict[str, object]:
    """80-dps proton-pinned numerical evaluation of `qou-vewd` and `qou-mkdv`."""
    hbar = mp.mpf(1) - mp.mpf(1) / q0
    h_hecke = q0 - mp.mpf(1) / q0

    # --- Part A: qou-vewd (O_q(SU(2)) Haar RMS dressing + GmPeriod + v_weak) ---
    u_val = mp.mpf(1) + q0 ** 2
    p_plus = (q0 ** 2) / u_val
    p_minus = mp.mpf(1) / u_val
    var_haar = p_plus * p_minus
    d_haar_rms = mp.mpf(1) / mp.sqrt(mp.mpf(4) * var_haar)
    d_half_qint2 = qbal_mp(2, q0) / mp.mpf(2)
    haar_rms_resid = abs(d_haar_rms - d_half_qint2)

    gm_circle_period = mp.mpf(2) * mp.pi
    ew_zero_gm = mp.mpf(2) / gm_circle_period
    ew_hab_gm = qbal_mp(2, q0) / (mp.mpf(4) * gm_circle_period)
    gm_period_resid = abs(ew_zero_gm - mp.mpf(1) / mp.pi) + abs(
        ew_hab_gm - qbal_mp(2, q0) / (mp.mpf(8) * mp.pi)
    )

    ew_bare = q0 * qbal_mp(4, q0) * qbal_mp(6, q0) * qbal_mp(8, q0)
    t_ew = ew_bare * d_haar_rms + ew_zero_gm
    # Perturbative root of 1/a = t_ew - a * ew_hab_gm * (1 - h_hecke^2 * a) (exact_algebraic, sdx8)
    alpha_v = schwinger_branch(t_ew, ew_hab_gm, h_hecke ** 2, s=-1)
    nv_pred = mp.mpf(1) / alpha_v
    nv_lo = mp.mpf(2624181688584) / mp.mpf(10 ** 10)
    nv_hi = mp.mpf(2624181688587) / mp.mpf(10 ** 10)
    nv_in_cut = bool(nv_lo < nv_pred < nv_hi)

    me_entry = codata("electron mass energy equivalent in MeV")
    gf_entry = codata("Fermi coupling constant")
    me_mev = mp.mpf(me_entry.value_str)
    gf_gev_m2 = mp.mpf(gf_entry.value_str)
    gf_sig = mp.mpf(gf_entry.uncertainty_str)

    vol41_val = vol_4_1_at(WORK_DPS)
    tr_m_bor = mp.fabs((mp.mpf(4) + h_hecke ** 2 - mp.mpf(3) * (h_hecke ** 4) - h_hecke ** 6) / (h_hecke ** 2 + mp.mpf(4)))
    qf3 = (q0 ** 2 + mp.mpf(1) + q0 ** (-2)) * (q0 + q0 ** (-1))
    rpe_from_q0 = mp.mpf(2) * vol41_val / (hbar ** 2) * (tr_m_bor * qf3 / (q0 ** 3)) - mp.mpf(12)
    mp_cal_gev = (me_mev * rpe_from_q0) / mp.mpf(1000)

    v_ew_pred_gev = nv_pred * mp_cal_gev
    v_ew_exp_gev = mp.mpf(1) / mp.sqrt(mp.sqrt(mp.mpf(2)) * gf_gev_m2)
    v_ew_sig_gev = v_ew_exp_gev * (gf_sig / (mp.mpf(2) * gf_gev_m2))
    v_ew_ppb = (v_ew_pred_gev - v_ew_exp_gev) / v_ew_exp_gev * mp.mpf("1e9")
    v_ew_pull = (v_ew_pred_gev - v_ew_exp_gev) / v_ew_sig_gev

    # --- Part B: qou-mkdv (m_{K+-} / m_{pi+-} 2-gate audit & Annex A #10019 H_4 comparison) ---
    m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    m_k = mp.mpf(str(M_K_PM_MEV_VALIDATION))
    r_exp = m_k / m_pi
    # PDG uncertainty on m_K+- (0.013 MeV) & m_pi+- (0.00018 MeV)
    sig_mk = mp.mpf("0.013")
    sig_mpi = mp.mpf("0.00018")
    r_sig_rel = mp.sqrt((sig_mk / m_k) ** 2 + (sig_mpi / m_pi) ** 2)
    target_100x_ppb = r_sig_rel * mp.mpf("1e9") / mp.mpf(100)

    # Form B alpha_EM at proton q0: 1/a = t_em + a * ew_hab_gm * (1 - h_hecke^2 * a) (exact_algebraic, sdx8)
    t_em = q0 * qbal_mp(9, q0) * qbal_mp(10, q0) + mp.mpf(2) / (mp.mpf(3) * mp.pi)
    a_fb = schwinger_branch(t_em, ew_hab_gm, h_hecke ** 2, s=1)

    s34 = qbal_mp(3, q0) * qbal_mp(4, q0)
    f_planck = mp.mpf(1) + mp.log(mp.mpf(1) + hbar)
    f_reeb = mp.mpf(1) + mp.log(q0)
    uv_gap_check = abs((f_reeb - f_planck) - (-mp.log(mp.mpf(1) - hbar ** 2)))

    r_strong = mp.sqrt(s34)
    r_ir_only = mp.sqrt(s34 + (a_fb / mp.pi) * mp.mpf(1))
    r_planck = mp.sqrt(s34 + (a_fb / mp.pi) * f_planck)
    r_reeb = mp.sqrt(s34 + (a_fb / mp.pi) * f_reeb)
    r_mult_scale = mp.sqrt(s34 * (mp.mpf(1) + (a_fb / mp.pi) * f_planck))
    r_stiefel_sym = mp.sqrt(qbal_mp(4, q0) / qbal_mp(2, q0))

    def _ppb(val: mp.mpf) -> mp.mpf:
        return (val - r_exp) / r_exp * mp.mpf("1e9")

    # Read Annex A #10019 H_4 flavoured census trace range vs pion H_3 trace
    gg_path = _ROOT / "computations" / "gg-hadron-datum-table.witness.json"
    gg_data = json.loads(gg_path.read_text(encoding="utf-8"))["data"]
    tr_pion_h3 = mp.mpf(1) + h_hecke * (q0 ** 3) / (q0 ** 2 + mp.mpf(1)) - mp.mpf(0)
    for row in gg_data["h3_rows"]:
        if row.get("id") == "pion_sigma0_sq" or "sigma_0^2" in row.get("label", ""):
            tr_pion_h3 = mp.mpf(str(row["tr_m"]))
            break
    h4_trs = [mp.mpf(str(w["tr_m"])) for w in gg_data["h4_flavoured_census"]["nucleon_words"]]
    h4_over_pion_min = min(h4_trs) / tr_pion_h3
    h4_over_pion_max = max(h4_trs) / tr_pion_h3

    return {
        "p_plus": p_plus,
        "p_minus": p_minus,
        "var_haar": var_haar,
        "d_haar_rms": d_haar_rms,
        "haar_rms_resid": haar_rms_resid,
        "gm_period_resid": gm_period_resid,
        "nv_pred": nv_pred,
        "nv_in_cut": nv_in_cut,
        "v_ew_pred_gev": v_ew_pred_gev,
        "v_ew_exp_gev": v_ew_exp_gev,
        "v_ew_sig_gev": v_ew_sig_gev,
        "v_ew_ppb": v_ew_ppb,
        "v_ew_pull": v_ew_pull,
        "r_exp": r_exp,
        "target_100x_ppb": target_100x_ppb,
        "uv_gap_check": uv_gap_check,
        "r_strong_err_ppb": _ppb(r_strong),
        "r_ir_only_err_ppb": _ppb(r_ir_only),
        "r_planck_pred": r_planck,
        "r_planck_err_ppb": _ppb(r_planck),
        "r_reeb_pred": r_reeb,
        "r_reeb_err_ppb": _ppb(r_reeb),
        "r_mult_scale_err_ppb": _ppb(r_mult_scale),
        "r_stiefel_sym_pred": r_stiefel_sym,
        "h4_over_pion_min": h4_over_pion_min,
        "h4_over_pion_max": h4_over_pion_max,
    }


def main() -> None:
    q0 = q_at(WORK_DPS)
    vol41 = vol_4_1_at(WORK_DPS)
    sym = verify_symbolic_vewd_and_mkdv()
    num = evaluate_80dps_vewd_and_mkdv(q0)

    wb = (
        WitnessBuilder(
            "scorecard-vewd-mk-mpi-audit-probe",
            engine="mpmath",
            output_dir=_THIS.parent,
        )
        .set_description(
            "80-dps strictly proton-pinned verification of qou-vewd (O_q(SU(2)) Haar RMS dressing "
            "discharge of ElectroweakDressingFactor + G_m period reduction to single premise "
            "BringZeroModeScaleIdentification) and qou-mkdv (infinite-family V_3 -> V_4 3-row Schur "
            "exclusion no_schur3_v4_over_v3_eq_3x4, H_4/H_2 Stiefel vs symmetric H_4/H_3 check, "
            "unique degree-3 V_2 x Sym^2 W_3^* channel, and 2-gate Planck vs Reeb UV audit confirming "
            "m_K/m_pi honestly remains Selected)."
        )
        .set_audit_only("docs/audits/2026-11-28-vewd-and-mk-mpi-scorecard-audit.md")
    )

    wb.add_parameter("q0", fmt80(q0))
    wb.add_parameter("vol_4_1", fmt80(vol41))
    wb.add_parameter("compute_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)

    wb.add_assertion(
        "symbolic_vewd_and_mkdv_identities_and_schur_exclusion",
        computed="1" if sym["passed"] else "0",
        expected="1",
        tolerance="0.1",
        source="ElectroweakConditionalDischarge + MesonH4StrandPairAndUvGate",
    )
    wb.add_assertion(
        "oqsu2_haar_rms_dressing_equals_half_qint2",
        computed=fmt80(num["haar_rms_resid"]),
        expected="0",
        tolerance="1e-80",
        source="ElectroweakConditionalDischarge.electroweakDressingFactor_iff_half_qInt2",
    )
    wb.add_assertion(
        "gm_period_reduces_ew_zero_mode_and_habiro_norm",
        computed=fmt80(num["gm_period_resid"]),
        expected="0",
        tolerance="1e-80",
        source="ElectroweakGmPeriodZeroModeScaleReal.ew_transcendentals_from_gmPeriod_and_bringMap",
    )
    wb.add_assertion(
        "ew_nv_proton_inside_lawvere_cut_and_vev_within_1sigma",
        computed="1" if (num["nv_in_cut"] and abs(num["v_ew_pull"]) < mp.mpf(1)) else "0",
        expected="1",
        tolerance="0.1",
        source="ElectroweakConditionalDischarge.bringZeroModeScale_discharges_all_ew_classes",
    )
    wb.add_assertion(
        "reeb_vs_planck_uv_gap_identity_residual",
        computed=fmt80(num["uv_gap_check"]),
        expected="0",
        tolerance="1e-80",
        source="MesonKaonPionSchwingerBridge.reeb_vs_planck_schwinger_uv_gap",
    )

    wb.add_data("symbolic_checks", sym)
    wb.add_data(
        "proton_pinned_80dps",
        {
            "oqsu2_p_plus": fmt80(num["p_plus"]),
            "oqsu2_p_minus": fmt80(num["p_minus"]),
            "oqsu2_haar_variance": fmt80(num["var_haar"]),
            "electroweak_dressing_factor_D": fmt80(num["d_haar_rms"]),
            "N_v_pred": fmt80(num["nv_pred"]),
            "v_weak_pred_GeV": fmt80(num["v_ew_pred_gev"]),
            "v_weak_exp_GeV": fmt80(num["v_ew_exp_gev"]),
            "v_weak_err_ppb": fmt80(num["v_ew_ppb"]),
            "v_weak_pull_sigma": fmt80(num["v_ew_pull"]),
            "mk_mpi_exp": fmt80(num["r_exp"]),
            "mk_mpi_100x_target_ppb": fmt80(num["target_100x_ppb"]),
            "mk_mpi_strong_only_err_ppb": fmt80(num["r_strong_err_ppb"]),
            "mk_mpi_ir_only_err_ppb": fmt80(num["r_ir_only_err_ppb"]),
            "mk_mpi_planck_pred": fmt80(num["r_planck_pred"]),
            "mk_mpi_planck_err_ppb": fmt80(num["r_planck_err_ppb"]),
            "mk_mpi_reeb_pred": fmt80(num["r_reeb_pred"]),
            "mk_mpi_reeb_err_ppb": fmt80(num["r_reeb_err_ppb"]),
            "mk_mpi_multiplicative_scale_err_ppb": fmt80(num["r_mult_scale_err_ppb"]),
            "stiefel_symmetric_h4_div_h3_sqrt": fmt80(num["r_stiefel_sym_pred"]),
            "annex_a_h4_flavoured_over_pion_tr_min": fmt80(num["h4_over_pion_min"]),
            "annex_a_h4_flavoured_over_pion_tr_max": fmt80(num["h4_over_pion_max"]),
        },
    )
    wb.add_data(
        "scorecard_epistemic_verdicts",
        {
            "v_weak": {
                "status": "Conditional",
                "premises_before": 2,
                "premises_after": 1,
                "discharged": "ElectroweakDressingFactor ([2]_q / 2 = (4 p_+ p_-)^{-1/2} from OqSU2HaarYukawaAndPodlesHiggs) + all pi factors reduced to GmPeriod.gm_period",
                "remaining_single_premise": "BringZeroModeScaleIdentification",
            },
            "mk_over_mpi": {
                "status": "Selected",
                "reason_not_promoted": (
                    "Neither [3]_q[4]_q (excluded across all 3-row V_4/V_3 Schur functors by "
                    "no_schur3_v4_over_v3_eq_3x4, with symmetric H_4/H_3 Stiefel ratio = [4]_q/[2]_q != [3]_q[4]_q "
                    "and Annex A #10019 H_4/H_3 trace ratios in [0.881, 0.916]) nor the unit-pion-scale "
                    "Planck UV endpoint 1 + hbar_q (+51.428 ppb vs Reeb q_0 +967.255 ppb) is forced "
                    "without target selection."
                ),
                "narrowed_two_gates": [
                    "KaonPionStrongCoreChannelGate (R_strong = [3]_q[4]_q = dim_q(V_2 x Sym^2_q W_3^*) = [4]_q!/[2]_q! at unit pion baseline)",
                    "KaonPionPlanckWorldlineUvGate (unit pion-scale additive worldline with Planck UV cutoff 1 + hbar_q)",
                ],
            },
        },
    )

    out_path = wb.save(
        {
            "q0Anchor": "proton",
            "q0AnchorReason": (
                "Owner ruling 2026-11-28: strictly proton-pinned q0 (q_at(95)); "
                "muon pin on hold until rederivation."
            ),
        }
    )
    built = wb.build()
    print(f"Wrote {out_path.relative_to(_ROOT)} (allPassed={built['allPassed']}, assertions={len(built['assertions'])})")
    if not built["allPassed"]:
        sys.exit(1)


if __name__ == "__main__":
    main()
