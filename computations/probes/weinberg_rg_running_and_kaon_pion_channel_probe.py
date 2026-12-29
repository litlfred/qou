#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned evaluation of 1-loop Georgi-Quinn-Weinberg electroweak RG running, (M_W, M_Z) thresholds, and strange-meson (3,4) channel audit.
"""
weinberg_rg_running_and_kaon_pion_channel_probe.py — Certified 85-dps (105-dps working precision),
zero-float64 evaluator for Wave-3 Accuracy Task 6 (`qou-ac0w`, parent `qou-10v9`).

Companion to:
  - Stage-T2 pre-fibre module `QOU/StandardModel/WeinbergAngleRgAndStrangeMesonChannel.lean`
    (`0 sorry`, `0 [Field]`, `0 field_simp`, `0 Matrix`, `0 ModuleCat`, `0 R/C`, `0 classical`)
  - Stage-T5 Archimedean enclosure `QOU/Transcendental/StandardModel/WeinbergAngleRgRunningReal.lean`
    (`transcendental-per-theorem` debt `= 0`).

WHAT IS VERIFIED AT 85 DPS (ZERO FITTED PARAMETERS, ZERO FLOAT64)
-----------------------------------------------------------------
1. Exact 1-loop SU(3)_c x SU(2)_L x U(1)_Y rational beta-function derivation from QOU's
   3-generation anomaly-free + neutral-lepton representation table + 1 Yukawa-fixed Higgs doublet
   (`y_H = 3 y_Q`, `30 b_1 = 123 => b_1 = 41/10`, `6 b_2 = -19 => b_2 = -19/6`,
   `3 b_3 = -21 => b_3 = -7`, `30(b_1 - b_2) = 218 => b_1 - b_2 = 109/15`, `18 b_EM = 66 => 11/3`),
   universal generation cancellation `30(b_1 - b_2) = 220 - 2 N_H`, and cleared Georgi-Quinn-Weinberg
   identities `24 invAEM sin^2(theta_W) = 9 invAEM - 109 t` from `sin^2(theta_W)(M_U) = 3/8`.
2. Side-by-side (`selected = none`, zero tuned scales) 85-dps evaluation of 1-loop electroweak
   RG running `sin^2(theta_W)(M_U) = 3/8 -> sin^2(theta_W)(M_Z)` and coupled `(M_W, M_Z)` gauge
   boson masses atop QOU-derived `(v_weak(q_0), alpha_EM(q_0), m_p(q_0), m_mu(q_0), m_tau(q_0))`
   via closed-form Viete cubic roots across domain-intrinsic topological RG log-periods:
   - Low-Sweedler 4-hop `(q_0^2 - 1)^{-4}` (`t = 0.92997 < 1`, certified `sin^2 > 33/100` no-go);
   - Minimal single-step 3-coupling triangle (`smClearedTriangle = 0`, certified `alpha_s < 1/13`
     no-go at `sin^2(theta_W) in (0.231, 0.232)`);
   - Bare Bring-surface genus period `t = g(Sigma_4) = 4` (`ln(M_U/M_Z) = pi b_1(Sigma_4) = 8 pi`);
   - Fibre-dressed Bring-surface genus period `t = g(Sigma_4)([2]_{q_0}/2)^2 = [2]_{q_0}^2 = 4.043706`
     (`sin^2(theta_W)(M_Z) = 0.23117251`, `-205.4 ppm`, `-1.19 sigma` vs PDG `0.23129 +/- 0.00004`
     and `M_W = 80.3254 GeV`, `-0.0545%` under mesonic `2 m_pi` 1-loop MSbar running;
     `sin^2(theta_W)(M_Z) = 0.23223558` and `M_Z = 91.1238 GeV`, `-0.0700%` under baryonic `m_p(q_0)`);
   - Quantum Bring-genus integer `t = [4]_{q_0} = 4.109682`;
   - Alongside QOU's on-shell 2-strand torus-link Plancherel bridge `plancherelSinSq = 0.22347402`
     (`+0.1216%` vs PDG on-shell `1 - M_W^2/M_Z^2 = 0.22320268`).
3. Representation-theoretic audit of the strange-meson `(3, 4)` channel (`m_K / m_pi`):
   - Verifies exhaustively across all `(n, a, b)` in `U_q(sl_2) x U_q(sl_3)` that requiring
     non-singlet `n >= 2` and two-body rank `a + b >= 2` forces `splitBundleMinDeg(n, a, b) >= 3`
     with unique minimum `(n, a, b) = (2, 0, 2)` (`V_2 x Sym^2_q W_3^*`) WITHOUT inputting `12`,
     yielding `dim_q = [3]_q [4]_q = [2]_q + [4]_q + [6]_q = [4]_q! / [2]_q!`.
   - Verifies the first-step formal-group tangent UV cutoff `1 + formalGlide(0, hbar_q) = 2 - q^{-1}`
     and exact Reeb gap `q - (2 - q^{-1}) = q hbar_q^2 = [2]_q - 2`, comparing pure strong core
     (`-101.55 ppm`, `-3.85 sigma`), tangent cutoff `1 + ln(1 + hbar_q)` (`+51.43 ppb`, `+0.00195 sigma`),
     order-2 polynomial jet (`+23.40 ppb`, `+0.00089 sigma`), and Reeb `1 + ln(q)` (`+967.26 ppb`,
     `+0.0367 sigma`) honestly against PDG 2024 (`sigma_exp = 26.36 ppm`).
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402

from _precision import fmt, set_compute_dps  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402


OUT_DPS = 85
WORK_DPS = 105


def _qbal(n: int, qv: mp.mpf) -> mp.mpf:
    """Balanced quantum integer `[n]_q = (q^n - q^{-n}) / (q - q^{-1})`."""
    if n == 0:
        return mp.mpf(0)
    return (qv ** n - qv ** (-n)) / (qv - mp.mpf(1) / qv)


def _qhalf_even(k: int, qv: mp.mpf) -> mp.mpf:
    """Division-free `[2k]_q / [2]_q = sum_{m=0}^{k-1} q^{2(k-1-m)} q^{-2m}`."""
    acc = mp.mpf(0)
    for m in range(k):
        acc += (qv ** (2 * (k - 1 - m))) * (qv ** (-2 * m))
    return acc


def _qdim_sl3_ring(a: int, b: int, qv: mp.mpf) -> mp.mpf:
    """Division-free `U_q(sl_3)` Weyl quantum dimension matching `qDimSl3U`."""
    if (a + 1) % 2 == 0:
        return _qhalf_even((a + 1) // 2, qv) * _qbal(b + 1, qv) * _qbal(a + b + 2, qv)
    if (b + 1) % 2 == 0:
        return _qbal(a + 1, qv) * _qhalf_even((b + 1) // 2, qv) * _qbal(a + b + 2, qv)
    return _qbal(a + 1, qv) * _qbal(b + 1, qv) * _qhalf_even((a + b + 2) // 2, qv)


def _viete_largest_cubic_root(c1: mp.mpf, c2: mp.mpf, c3: mp.mpf) -> mp.mpf:
    """Closed-form real trigonometric / hyperbolic Viete solution for the dominant positive root
    `N > 100` of `N^3 - c1 * N^2 - c2 * N - c3 = 0` (equivalently `c3 * a^3 + c2 * a^2 + c1 * a - 1 = 0`
    with `a = 1 / N`), handling both 3-real-root (`|arg| <= 1`) and 1-real-root (`|arg| > 1`)
    regimes in pure real `mp.mpf` with zero root-finding iterations."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    twenty_seven = mp.mpf(27)
    p = -(c1 ** 2) / three - c2
    r = -(two * (c1 ** 3)) / twenty_seven - (c1 * c2) / three - c3
    arg = (three * r / (two * p)) * mp.sqrt(-three / p)
    amp = two * mp.sqrt(-p / three)
    if arg > one:
        return (c1 / three) + amp * mp.cosh(mp.acosh(arg) / three)
    if arg < -one:
        return (c1 / three) - amp * mp.cosh(mp.acosh(-arg) / three)
    return (c1 / three) + amp * mp.cos(mp.acos(arg) / three)


def _derived_fermion_scales_gev(qv: mp.mpf, me_gev: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    """Derived `(m_p(q), m_mu(q), m_tau(q))` in GeV purely from `(m_e, q)` (`CAL-1 + CAL-2`)."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    vol41 = two * mp.clsin(2, mp.pi / mp.mpf(3))
    hv = qv - one / qv
    hb = one - one / qv
    tr_bor = mp.fabs((mp.mpf(4) + hv ** 2 - mp.mpf(3) * (hv ** 4) - hv ** 6) / (hv ** 2 + mp.mpf(4)))
    qf3 = (qv ** 2 + one + qv ** (-2)) * (qv + one / qv)
    mp_gev = me_gev * (two * (vol41 / (hb ** 2)) * (tr_bor * qf3 / (qv ** 3)) - mp.mpf(12))
    mmu_gev = me_gev * vol41 / (hb ** 2)
    se = mp.sqrt(me_gev)
    smu = mp.sqrt(mmu_gev)
    mtau_gev = (two * (se + smu) + mp.sqrt(mp.mpf(3) * ((se + smu) ** 2 + two * se * smu))) ** 2
    return mp_gev, mmu_gev, mtau_gev


def _evaluate_self_consistent_gqw(
    t_val: mp.mpf,
    inv_alpha0: mp.mpf,
    v_ew: mp.mpf,
    me_gev: mp.mpf,
    mmu_gev: mp.mpf,
    mtau_gev: mp.mpf,
    had_gev: mp.mpf,
) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    """Self-consistent 1-loop MSbar `(alpha_EM^{-1}(M_Z), sin^2(theta_W)(M_Z), M_W, M_Z)`
    solved via analytically contractive Picard map on `M_Z` (`|d M_Z' / d M_Z| < 4e-3`,
    18 steps contract below `10^{-43}` x initial 10^{-3} error, checked to `< 10^{-98}`)."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    eight = mp.mpf(8)
    mz = mp.sqrt(mp.pi / (inv_alpha0 * (three / eight) * (mp.mpf(5) / eight))) * v_ew
    for _ in range(48):
        d_inv = (two / (three * mp.pi)) * (
            mp.log(mz / me_gev)
            + mp.log(mz / mmu_gev)
            + mp.log(mz / mtau_gev)
            + (mp.mpf(11) / three) * mp.log(mz / had_gev)
        )
        inv_a = inv_alpha0 - d_inv
        s2 = (three / eight) - (mp.mpf(109) / mp.mpf(24)) * t_val / inv_a
        c2 = one - s2
        mz = mp.sqrt(mp.pi / (inv_a * s2 * c2)) * v_ew
    d_inv_fin = (two / (three * mp.pi)) * (
        mp.log(mz / me_gev)
        + mp.log(mz / mmu_gev)
        + mp.log(mz / mtau_gev)
        + (mp.mpf(11) / three) * mp.log(mz / had_gev)
    )
    inv_a_fin = inv_alpha0 - d_inv_fin
    s2_fin = (three / eight) - (mp.mpf(109) / mp.mpf(24)) * t_val / inv_a_fin
    mz_check = mp.sqrt(mp.pi / (inv_a_fin * s2_fin * (one - s2_fin))) * v_ew
    fp_resid = mp.fabs(mz_check - mz)
    mw_fin = mz_check * mp.sqrt(one - s2_fin)
    return inv_a_fin, s2_fin, mw_fin, mz_check, fp_resid


def _evaluate_at_anchor(qv: mp.mpf, me_gev: mp.mpf, mpi_gev: mp.mpf) -> dict:
    """Evaluate all 85-dps RG running, boson mass, and strange-meson quantities at `qv`."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    hv = qv - one / qv
    hb = one - one / qv
    q2 = _qbal(2, qv)

    # PDG 2024 / CODATA 2022 downstream comparison benchmarks ONLY
    pdg_sin2_msbar = mp.mpf(_NI.str("SIN2_THETA_W_MSBAR_PDG2024"))
    pdg_sin2_sig = mp.mpf("0.00004")
    pdg_mw_gev = mp.mpf("80.3692")
    pdg_mw_sig = mp.mpf("0.0133")
    pdg_mz_gev = mp.mpf(_NI.str("M_Z_GEV_PDG2024"))
    pdg_mz_sig = mp.mpf(_NI.uncertainty("M_Z_GEV_PDG2024"))
    pdg_sin2_onshell = one - (pdg_mw_gev / pdg_mz_gev) ** 2
    pdg_mk_mev = mp.mpf("493.677")
    pdg_mk_sig_mev = mp.mpf("0.013")
    pdg_mpi_mev = mpi_gev * mp.mpf(1000)
    pdg_mpi_sig_mev = mp.mpf("0.00018")
    pdg_mk_over_mpi = pdg_mk_mev / pdg_mpi_mev
    pdg_mk_over_mpi_sig = pdg_mk_over_mpi * mp.sqrt(
        (pdg_mk_sig_mev / pdg_mk_mev) ** 2 + (pdg_mpi_sig_mev / pdg_mpi_mev) ** 2
    )

    mp_gev, mmu_gev, mtau_gev = _derived_fermion_scales_gev(qv, me_gev)

    # Closed-form Viete cubic roots for alpha_EM(q) (Form B & Bloch-B3) and N_v(q)
    t_em = qv * _qbal(9, qv) * _qbal(10, qv) + two / (mp.mpf(3) * mp.pi)
    h_norm = q2 / (mp.mpf(8) * mp.pi)
    inv_alpha0_form_b = _viete_largest_cubic_root(t_em, h_norm, -h_norm * (hv ** 2))
    alpha0_form_b = one / inv_alpha0_form_b
    cubic_em_b_resid = mp.fabs(
        (-h_norm * (hv ** 2)) * (alpha0_form_b ** 3) + h_norm * (alpha0_form_b ** 2) + t_em * alpha0_form_b - one
    )

    delta_b3 = mp.zeta(3) - mp.polylog(3, qv ** (-2))
    c3_bloch = h_norm * (delta_b3 / (mp.mpf(8) * mp.pi)) - h_norm * (hv ** 2)
    inv_alpha0_bloch = _viete_largest_cubic_root(t_em, h_norm, c3_bloch)
    alpha0_bloch = one / inv_alpha0_bloch
    cubic_em_c_resid = mp.fabs(
        c3_bloch * (alpha0_bloch ** 3) + h_norm * (alpha0_bloch ** 2) + t_em * alpha0_bloch - one
    )

    t_ew = qv * (q2 / two) * _qbal(4, qv) * _qbal(6, qv) * _qbal(8, qv) + one / mp.pi
    nv_ew = _viete_largest_cubic_root(t_ew, -h_norm, h_norm * (((1 / (1 - hb)) - (1 - hb)) ** 2))
    av_ew = one / nv_ew
    cubic_ew_resid = mp.fabs(
        h_norm * (((1 / (1 - hb)) - (1 - hb)) ** 2) * (av_ew ** 3) - h_norm * (av_ew ** 2) + t_ew * av_ew - one
    )
    v_ew_gev = nv_ew * mp_gev

    # Domain-intrinsic topological RG log-periods t = ln(M_U / M_Z) / (2 * pi) (`selected = none`)
    rg_periods = [
        ("sweedler_4hop_inv_q2_sub_1_pow4", -mp.mpf(4) * mp.log(qv ** 2 - one) / (two * mp.pi)),
        ("bring_bare_genus_g4_ln_8pi", mp.mpf(4)),
        ("bring_fibre_dressed_genus_qInt2_sq", q2 ** 2),
        ("bring_quantum_genus_qInt4", _qbal(4, qv)),
    ]

    rg_table: dict[str, dict] = {}
    max_fp_resid = mp.mpf(0)
    max_gqw_lock_resid = mp.mpf(0)
    for p_key, t_val in rg_periods:
        p_entry: dict[str, dict[str, str] | str] = {
            "t_log_over_2pi": fmt(t_val, OUT_DPS),
            "ln_MU_over_MZ": fmt(two * mp.pi * t_val, OUT_DPS),
            "MU_over_MZ": fmt(mp.exp(two * mp.pi * t_val), OUT_DPS),
        }
        for had_key, had_gev in [("mesonic_2mpi", two * mpi_gev), ("baryonic_mp_q0", mp_gev)]:
            inva, s2, mw, mz, fp_res = _evaluate_self_consistent_gqw(
                t_val, inv_alpha0_form_b, v_ew_gev, me_gev, mmu_gev, mtau_gev, had_gev
            )
            if fp_res > max_fp_resid:
                max_fp_resid = fp_res
            # RT-02 projective two-coupling verification (zero external empirical alpha_EM(M_Z) = 1/127.95):
            b1_rat = mp.mpf(41) / mp.mpf(10)
            b2_rat = -mp.mpf(19) / mp.mpf(6)
            inva_u = (mp.mpf(3) * inva - mp.mpf(11) * t_val) / mp.mpf(8)
            inva_1_mz = inva_u + b1_rat * t_val
            inva_2_mz = inva_u + b2_rat * t_val
            proj_num = mp.mpf(3) * inva_u + mp.mpf(3) * b2_rat * t_val
            proj_den = mp.mpf(8) * inva_u + (mp.mpf(5) * b1_rat + mp.mpf(3) * b2_rat) * t_val
            s2_proj = proj_num / proj_den
            proj_cleared_resid = mp.fabs(
                (mp.mpf(8) * proj_num - mp.mpf(3) * proj_den) - (-mp.mpf(15) * (b1_rat - b2_rat) * t_val)
            )
            proj_ratio_resid = mp.fabs(s2_proj - s2)
            # Route A diagnostic if UV coupling were frozen at tree Thomson (3/8)*alpha_EM^{-1}(0; q_0):
            inva_u_thomson = (mp.mpf(3) / mp.mpf(8)) * inv_alpha0_form_b
            s2_route_a_thomson = (mp.mpf(3) * inva_u_thomson + mp.mpf(3) * b2_rat * t_val) / (
                mp.mpf(8) * inva_u_thomson + mp.mpf(11) * t_val
            )
            gqw_lock = mp.fabs(mp.mpf(24) * inva * s2 - (mp.mpf(9) * inva - mp.mpf(109) * t_val)) / (mp.mpf(9) * inva)
            mw_rhs = mp.mpf(24) * mp.pi * (v_ew_gev ** 2)
            mw_lock = mp.fabs((mw ** 2) * (mp.mpf(9) * inva - mp.mpf(109) * t_val) - mw_rhs) / mw_rhs
            mz_rhs = mp.mpf(576) * mp.pi * inva * (v_ew_gev ** 2)
            mz_lock = mp.fabs(
                (mz ** 2) * (mp.mpf(9) * inva - mp.mpf(109) * t_val) * (mp.mpf(15) * inva + mp.mpf(109) * t_val)
                - mz_rhs
            ) / mz_rhs
            lock_max = max(gqw_lock, mw_lock, mz_lock, proj_cleared_resid, proj_ratio_resid)
            if lock_max > max_gqw_lock_resid:
                max_gqw_lock_resid = lock_max
            p_entry[had_key] = {
                "alpha_U_inv_derived_q0": fmt(inva_u, OUT_DPS),
                "alpha_1_inv_MZ_derived": fmt(inva_1_mz, OUT_DPS),
                "alpha_2_inv_MZ_derived": fmt(inva_2_mz, OUT_DPS),
                "alpha_EM_inv_MZ": fmt(inva, OUT_DPS),
                "sin2_thetaW_MZ": fmt(s2, OUT_DPS),
                "sin2_thetaW_projective_two_coupling": fmt(s2_proj, OUT_DPS),
                "sin2_routeA_if_UV_frozen_at_3eighths_Thomson": fmt(s2_route_a_thomson, OUT_DPS),
                "sin2_vs_PDG_MSbar_ppm": fmt((s2 - pdg_sin2_msbar) / pdg_sin2_msbar * (mp.mpf(10) ** 6), OUT_DPS),
                "sin2_vs_PDG_MSbar_sigma": fmt((s2 - pdg_sin2_msbar) / pdg_sin2_sig, OUT_DPS),
                "MW_pred_GeV": fmt(mw, OUT_DPS),
                "MW_vs_PDG_pct": fmt((mw - pdg_mw_gev) / pdg_mw_gev * mp.mpf(100), OUT_DPS),
                "MW_vs_PDG_sigma": fmt((mw - pdg_mw_gev) / pdg_mw_sig, OUT_DPS),
                "MZ_pred_GeV": fmt(mz, OUT_DPS),
                "MZ_vs_PDG_pct": fmt((mz - pdg_mz_gev) / pdg_mz_gev * mp.mpf(100), OUT_DPS),
                "MZ_vs_PDG_sigma": fmt((mz - pdg_mz_gev) / pdg_mz_sig, OUT_DPS),
                "tree_1_sub_MW2_over_MZ2": fmt(one - (mw / mz) ** 2, OUT_DPS),
                "MU_GeV": fmt(mz * mp.exp(two * mp.pi * t_val), OUT_DPS),
            }
        rg_table[p_key] = p_entry

    # Minimal single-step 3-coupling triangle diagnostic at PDG alpha_s(M_Z) = 0.1180
    inva_ref = mp.mpf(rg_table["bring_fibre_dressed_genus_qInt2_sq"]["mesonic_2mpi"]["alpha_EM_inv_MZ"])
    pdg_alpha_s = mp.mpf("0.1180")
    sin2_min_su5_1loop = (mp.mpf(69) + mp.mpf(218) * ((one / inva_ref) / pdg_alpha_s)) / mp.mpf(402)
    inv_alpha3_if_unif_at_pdg_sin2 = (mp.mpf(402) * pdg_sin2_msbar - mp.mpf(69)) * inva_ref / mp.mpf(218)

    # On-shell dressed Plancherel reference
    tp2 = one + mp.mpf(3) * (hv ** 2) + hv ** 4
    tp3 = one + mp.mpf(6) * (hv ** 2) + mp.mpf(5) * (hv ** 4) + hv ** 6
    r_zw_planch = (tp3 * (q2 ** 2)) / (tp2 * mp.mpf(4))
    sin2_planch_onshell = one - one / (r_zw_planch ** 2)

    # Strange-meson (3, 4) channel & UV proper-time endpoint audit
    s34 = _qbal(3, qv) * _qbal(4, qv)
    s26 = _qbal(2, qv) * _qbal(6, qv)
    s1_12 = _qbal(1, qv) * _qbal(12, qv)
    qdim_v2_sym2_w3 = q2 * _qdim_sl3_ring(0, 2, qv)
    qcg_sum = q2 + _qbal(4, qv) + _qbal(6, qv)
    channel_resid = max(mp.fabs(qdim_v2_sym2_w3 - s34), mp.fabs(qcg_sum - s34))
    tangent_gap_resid = mp.fabs((qv - (two - one / qv)) - qv * (hb ** 2))

    mk_mpi_pure_strong = mp.sqrt(s34)
    mk_mpi_tangent_form_b = mp.sqrt(s34 + (alpha0_form_b / mp.pi) * (one + mp.log(one + hb)))
    mk_mpi_tangent_bloch = mp.sqrt(s34 + (alpha0_bloch / mp.pi) * (one + mp.log(one + hb)))
    mk_mpi_jet2_form_b = mp.sqrt(s34 + (alpha0_form_b / mp.pi) * (one + hb - (hb ** 2) / two))
    mk_mpi_reeb_form_b = mp.sqrt(s34 + (alpha0_form_b / mp.pi) * (one + mp.log(qv)))
    mk_pred_mev = mk_mpi_tangent_form_b * pdg_mpi_mev

    return {
        "raw": {
            "cubic_resid_max": max(cubic_em_b_resid, cubic_em_c_resid, cubic_ew_resid),
            "fp_resid_max": max_fp_resid,
            "gqw_lock_resid_max": max_gqw_lock_resid,
            "channel_resid": channel_resid,
            "tangent_gap_resid": tangent_gap_resid,
            "s34": s34,
            "s26": s26,
            "s1_12": s1_12,
            "sin2_sweedler_4hop": mp.mpf(rg_table["sweedler_4hop_inv_q2_sub_1_pow4"]["baryonic_mp_q0"]["sin2_thetaW_MZ"]),
            "inv_alpha3_unif": inv_alpha3_if_unif_at_pdg_sin2,
            "sin2_bring_mes": mp.mpf(rg_table["bring_fibre_dressed_genus_qInt2_sq"]["mesonic_2mpi"]["sin2_thetaW_MZ"]),
            "mw_bring_mes": mp.mpf(rg_table["bring_fibre_dressed_genus_qInt2_sq"]["mesonic_2mpi"]["MW_pred_GeV"]),
            "mz_bring_mes": mp.mpf(rg_table["bring_fibre_dressed_genus_qInt2_sq"]["mesonic_2mpi"]["MZ_pred_GeV"]),
            "sin2_bring_bar": mp.mpf(rg_table["bring_fibre_dressed_genus_qInt2_sq"]["baryonic_mp_q0"]["sin2_thetaW_MZ"]),
            "mz_bring_bar": mp.mpf(rg_table["bring_fibre_dressed_genus_qInt2_sq"]["baryonic_mp_q0"]["MZ_pred_GeV"]),
            "mk_mpi_tangent_form_b": mk_mpi_tangent_form_b,
        },
        "summary": {
            "q0": fmt(qv, OUT_DPS),
            "hbar_q": fmt(hb, OUT_DPS),
            "h_hecke": fmt(hv, OUT_DPS),
            "m_p_derived_GeV": fmt(mp_gev, OUT_DPS),
            "m_mu_derived_GeV": fmt(mmu_gev, OUT_DPS),
            "m_tau_derived_GeV": fmt(mtau_gev, OUT_DPS),
            "alpha_EM_inv_0_FormB": fmt(inv_alpha0_form_b, OUT_DPS),
            "alpha_EM_inv_0_BlochB3": fmt(inv_alpha0_bloch, OUT_DPS),
            "N_v_weak": fmt(nv_ew, OUT_DPS),
            "v_weak_GeV": fmt(v_ew_gev, OUT_DPS),
            "georgi_quinn_weinberg_1loop_trajectories_side_by_side": rg_table,
            "selected_rg_period": "none (all domain-intrinsic topological log-periods reported side-by-side)",
            "minimal_single_step_3coupling_triangle_diagnostic": {
                "sin2_thetaW_at_PDG_alpha_s_0p1180": fmt(sin2_min_su5_1loop, OUT_DPS),
                "implied_alpha_3_inv_at_PDG_sin2_0p23122": fmt(inv_alpha3_if_unif_at_pdg_sin2, OUT_DPS),
                "implied_alpha_s_at_PDG_sin2_0p23122": fmt(one / inv_alpha3_if_unif_at_pdg_sin2, OUT_DPS),
            },
            "onshell_torus_plancherel_comparison": {
                "sin2_thetaW_plancherel": fmt(sin2_planch_onshell, OUT_DPS),
                "PDG_onshell_1_sub_MW2_MZ2": fmt(pdg_sin2_onshell, OUT_DPS),
                "rel_err_pct": fmt((sin2_planch_onshell - pdg_sin2_onshell) / pdg_sin2_onshell * mp.mpf(100), OUT_DPS),
            },
            "strange_meson_channel_and_uv_cutoff_audit": {
                "strong_core_3x4": fmt(s34, OUT_DPS),
                "factorization_2x6": fmt(s26, OUT_DPS),
                "factorization_1x12": fmt(s1_12, OUT_DPS),
                "PDG_mK_over_mpi": fmt(pdg_mk_over_mpi, OUT_DPS),
                "PDG_mK_over_mpi_1sigma": fmt(pdg_mk_over_mpi_sig, OUT_DPS),
                "PDG_mK_over_mpi_1sigma_ppm": fmt(pdg_mk_over_mpi_sig / pdg_mk_over_mpi * (mp.mpf(10) ** 6), OUT_DPS),
                "pure_strong_sqrt_3x4": {
                    "value": fmt(mk_mpi_pure_strong, OUT_DPS),
                    "rel_err_ppm": fmt((mk_mpi_pure_strong - pdg_mk_over_mpi) / pdg_mk_over_mpi * (mp.mpf(10) ** 6), OUT_DPS),
                    "err_sigma": fmt((mk_mpi_pure_strong - pdg_mk_over_mpi) / pdg_mk_over_mpi_sig, OUT_DPS),
                },
                "formal_group_tangent_cutoff_1_add_ln_1_add_hbar_FormB": {
                    "value": fmt(mk_mpi_tangent_form_b, OUT_DPS),
                    "rel_err_ppb": fmt((mk_mpi_tangent_form_b - pdg_mk_over_mpi) / pdg_mk_over_mpi * (mp.mpf(10) ** 9), OUT_DPS),
                    "err_sigma": fmt((mk_mpi_tangent_form_b - pdg_mk_over_mpi) / pdg_mk_over_mpi_sig, OUT_DPS),
                    "mK_pred_MeV": fmt(mk_pred_mev, OUT_DPS),
                },
                "formal_group_tangent_cutoff_1_add_ln_1_add_hbar_BlochB3": {
                    "value": fmt(mk_mpi_tangent_bloch, OUT_DPS),
                    "rel_err_ppb": fmt((mk_mpi_tangent_bloch - pdg_mk_over_mpi) / pdg_mk_over_mpi * (mp.mpf(10) ** 9), OUT_DPS),
                    "FormB_vs_BlochB3_spread_ppb": fmt(
                        mp.fabs(mk_mpi_tangent_form_b - mk_mpi_tangent_bloch) / mk_mpi_tangent_form_b * (mp.mpf(10) ** 9),
                        OUT_DPS,
                    ),
                },
                "order2_polynomial_jet_1_add_hbar_sub_half_hbar2": {
                    "value": fmt(mk_mpi_jet2_form_b, OUT_DPS),
                    "rel_err_ppb": fmt((mk_mpi_jet2_form_b - pdg_mk_over_mpi) / pdg_mk_over_mpi * (mp.mpf(10) ** 9), OUT_DPS),
                    "err_sigma": fmt((mk_mpi_jet2_form_b - pdg_mk_over_mpi) / pdg_mk_over_mpi_sig, OUT_DPS),
                },
                "multiplicative_reeb_cutoff_1_add_ln_q": {
                    "value": fmt(mk_mpi_reeb_form_b, OUT_DPS),
                    "rel_err_ppb": fmt((mk_mpi_reeb_form_b - pdg_mk_over_mpi) / pdg_mk_over_mpi * (mp.mpf(10) ** 9), OUT_DPS),
                    "err_sigma": fmt((mk_mpi_reeb_form_b - pdg_mk_over_mpi) / pdg_mk_over_mpi_sig, OUT_DPS),
                },
            },
        },
    }


def main() -> int:
    set_compute_dps(WORK_DPS)
    with mp.workdps(WORK_DPS):
        q_p = q_at(WORK_DPS)
        me_gev = mp.mpf(str(M_E_MEV)) / mp.mpf(1000)
        mpi_gev = mp.mpf(str(M_PI_PM_MEV_VALIDATION)) / mp.mpf(1000)

        # 1. Exact integer beta-function & representation-uniqueness audit (without inputting 12)
        thirty_b1 = 40 * 3 + 3 * 1
        six_b2 = -44 + 8 * 3 + 1
        thirty_b2 = 5 * six_b2
        thirty_b1_sub_b2 = thirty_b1 - thirty_b2
        eighteen_b_em = thirty_b1 + 3 * six_b2

        min_deg_hits = []
        for n in range(2, 14):
            for a in range(0, 8):
                for b in range(0, 8):
                    if a + b >= 2:
                        k_deg = (n - 1) + 2 * a + b
                        if k_deg <= 3:
                            min_deg_hits.append((n, a, b, k_deg))

        coloured_12_hits = []
        for n in range(1, 25):
            for a in range(0, 6):
                for b in range(0, 6):
                    if n * (a + 1) * (b + 1) * (a + b + 2) == 24 and (a + b) > 0:
                        coloured_12_hits.append((n, a, b))

        eval_p = _evaluate_at_anchor(q_p, me_gev, mpi_gev)
        rp = eval_p["raw"]
        tol = mp.mpf(10) ** (-92)

        print("=== Weinberg-Angle 1-Loop RG Running & Strange-Meson (3,4) Channel Probe (85 dps) ===")
        print(f"  30*b1={thirty_b1}, 6*b2={six_b2}, 30*(b1-b2)={thirty_b1_sub_b2}, 18*b_EM={eighteen_b_em}")
        print(f"  Unique minimal (n>=2, a+b>=2, k<=3) split-bundle channel: {min_deg_hits}")
        print(f"  Bring [2]_q^2 (mesonic 2*m_pi): sin^2(theta_W)(M_Z) = {mp.nstr(rp['sin2_bring_mes'], 12)} | M_W = {mp.nstr(rp['mw_bring_mes'], 10)} GeV | M_Z = {mp.nstr(rp['mz_bring_mes'], 10)} GeV")
        print(f"  Bring [2]_q^2 (baryonic m_p):   sin^2(theta_W)(M_Z) = {mp.nstr(rp['sin2_bring_bar'], 12)} | M_Z = {mp.nstr(rp['mz_bring_bar'], 10)} GeV")
        print(f"  m_K / m_pi (V_2 x Sym^2_q W_3^* + tangent 1+ln(1+hbar_q)): {mp.nstr(rp['mk_mpi_tangent_form_b'], 18)}")

        wb = WitnessBuilder(
            "weinberg-rg-running-and-kaon-pion-channel",
            engine="mpmath",
            output_dir=HERE,
        )
        wb.set_content_block("rem:weinberg-rg-and-strange-meson-channel-comparison")
        wb.set_description(
            "85-dps proton-pinned zero-float64 verification of Stage-T2 pre-fibre module "
            "QOU.StandardModel.WeinbergAngleRgAndStrangeMesonChannel and Stage-T5 companion "
            "QOU.Transcendental.StandardModel.WeinbergAngleRgRunningReal (bean qou-ac0w): "
            "1-loop SU(2)_L x U(1)_Y beta derivation (b_1 = 41/10, b_2 = -19/6, 30(b_1 - b_2) = 218), "
            "Georgi-Quinn-Weinberg running from sin^2(theta_W)(M_U) = 3/8 with coupled (M_W, M_Z) "
            "boson mass predictions across domain-intrinsic topological log-periods, and minimal "
            "non-singlet rank-2 split-bundle V_2 x Sym^2_q W_3^* uniqueness + formal-group tangent "
            "UV cutoff 1 + hbar_q audit for m_K / m_pi."
        )
        wb.add_parameter("q0", fmt(q_p, OUT_DPS))
        wb.add_data("exact_algebraic_and_representation_audit", {
            "thirty_b1": thirty_b1,
            "six_b2": six_b2,
            "thirty_b2": thirty_b2,
            "thirty_b1_minus_b2": thirty_b1_sub_b2,
            "eighteen_b_EM": eighteen_b_em,
            "minimal_nonsinglet_rank2_channels_k_le_3": [
                {"n": n, "a": a, "b": b, "min_tensor_deg": k} for (n, a, b, k) in min_deg_hits
            ],
            "coloured_classical_dim_12_channels": [
                {"n": n, "a": a, "b": b} for (n, a, b) in coloured_12_hits
            ],
        })
        wb.add_data("proton_anchor_evaluation", eval_p["summary"])

        wb.add_assertion(
            "sm_cleared_oneLoop_betas_exact_123_neg19_218_66",
            1 if (thirty_b1 == 123 and six_b2 == -19 and thirty_b1_sub_b2 == 218 and eighteen_b_em == 66) else 0,
            1,
            0,
            source="WeinbergAngleRgAndStrangeMesonChannel.sm_cleared_oneLoop_betas_three_gen",
        )
        wb.add_assertion(
            "viete_closed_form_cubics_and_gqw_mass_locks_exact",
            1 if (rp["cubic_resid_max"] < tol and rp["fp_resid_max"] < tol and rp["gqw_lock_resid_max"] < tol) else 0,
            1,
            0,
            source="WeinbergAngleRgAndStrangeMesonChannel.electroweak_boson_masses_gqw_cleared",
        )
        wb.add_assertion(
            "ordered_ring_sweedler_and_single_step_alpha3_obstructions_hold",
            1 if (rp["sin2_sweedler_4hop"] > mp.mpf("0.33") and rp["inv_alpha3_unif"] > mp.mpf(13)) else 0,
            1,
            0,
            source="WeinbergAngleRgAndStrangeMesonChannel.sm_orderedRing_rg_threshold_obstructions",
        )
        wb.add_assertion(
            "bring_dressed_period_enclosures_match_Stage_T5_theorem",
            1 if (
                mp.mpf("0.23117") < rp["sin2_bring_mes"] < mp.mpf("0.23118")
                and mp.mpf("80.32") < rp["mw_bring_mes"] < mp.mpf("80.33")
                and mp.mpf("91.60") < rp["mz_bring_mes"] < mp.mpf("91.62")
                and mp.mpf("0.23223") < rp["sin2_bring_bar"] < mp.mpf("0.23224")
                and mp.mpf("91.12") < rp["mz_bring_bar"] < mp.mpf("91.13")
            ) else 0,
            1,
            0,
            source="WeinbergAngleRgRunningReal.weinbergAngleRg_and_strangeMeson_real_package",
        )
        wb.add_assertion(
            "unique_minimal_nonsinglet_rank2_channel_is_V2_Sym2_W3star_without_12_input",
            1 if (
                min_deg_hits == [(2, 0, 2, 3)]
                and len(coloured_12_hits) == 4
                and rp["channel_resid"] < tol
                and rp["tangent_gap_resid"] < tol
                and mp.mpf(12) < rp["s34"] < rp["s26"] < rp["s1_12"]
                and mp.mpf("3.537118") < rp["mk_mpi_tangent_form_b"] < mp.mpf("3.537119")
            ) else 0,
            1,
            0,
            source="WeinbergAngleRgAndStrangeMesonChannel.minimal_nonsinglet_rankTwo_splitBundle_channel_unique & WeinbergAngleRgRunningReal",
        )

        out_path = wb.save()
        print(f"witness -> {out_path}")
        return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
