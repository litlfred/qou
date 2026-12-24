#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned zero-fit verification of Stage-T2 gamma-gamma (2,1) Wedderburn hook quark-pair projection (qou-qs1d, qou-usxh), (q-1)^3 triple-zero flavour valuation and bar-parity dichotomy (qou-agc6), and zero-parameter q-Chebyshev second-order Coleman-Glashow baryon-octet breaking against PDG 2024 (qou-8q7e).
"""85-dps proton-pinned zero-fit verification probe for the Eightfold Way & Quark-State
derivation-gap drain (`qou-qs1d`, `qou-usxh`, `qou-agc6`, `qou-8q7e` under Epics `qou-8lxd` & `qou-4iop`).

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 Matrix`, `0` post-transcription `Module`/`LinearMap`/`Algebra`,
`0 Classical`, `0 [Field]`, `0 R/C`, `0` measured literals):
  - `folio/quantum-observable-universe/lean/QOU/EightfoldWay/GammaGammaQuarkHookAndColemanGlashow.lean`

Audit report:
  - `docs/audits/2026-12-16-eightfold-quark-nf-coleman-glashow-drain.md`

Strict precision & anti-fit invariants (`NO FITTING, EXCEPT CAL-1/2/3`):
  - Working precision: `WORK_DPS = 95` (`>= 85` dps) via `set_compute_dps(WORK_DPS)`, serialized at
    `OUT_DPS = 85`.
  - Local patch benchmark: proton-pinned `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`), recognizing
    that across the framework `q(x) > 1` varies locally across spacetime patches while `q_0` is our
    local ambient patch benchmark.
  - `fitted_parameters = 0`, `selected = "none"`.
  - All PDG 2024 baryon-octet comparison masses are read directly from `qou_substrate.library`
    (`entry="pdg-2024"`) and serialized at their exact quoted significant figures via `fmt_datum`
    (`0` pasted reference literals, `0` short-decimal binary padding, `0` float64 entry points).
"""

from __future__ import annotations

import argparse
import subprocess
import sys
import tempfile
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

WORK_DPS = 95
OUT_DPS = 85

from qou_substrate.precision import fmt, fmt_datum, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

import _path_bridge  # noqa: E402, F401
from mpmath import mp  # noqa: E402
from qou_substrate import library  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _sig_digits(dec_str: str) -> int:
    cleaned = dec_str.strip().lstrip("+-")
    if "e" in cleaned.lower():
        cleaned = cleaned.lower().split("e")[0]
    digits = cleaned.replace(".", "").lstrip("0")
    return max(len(digits), 1)


def _h3_mul_L0(h: Any, y: tuple[Any, ...]) -> tuple[Any, ...]:
    return (
        y[1],
        y[0] + h * y[1],
        y[3],
        y[2] + h * y[3],
        y[5],
        y[4] + h * y[5],
    )


def _h3_mul_L1(h: Any, y: tuple[Any, ...]) -> tuple[Any, ...]:
    return (
        y[2],
        y[4],
        y[0] + h * y[2],
        y[5],
        y[1] + h * y[4],
        y[3] + h * y[5],
    )


def _h3_mul(h: Any, x: tuple[Any, ...], y: tuple[Any, ...]) -> tuple[Any, ...]:
    y0 = y
    y1 = _h3_mul_L0(h, y)
    y2 = _h3_mul_L1(h, y)
    y3 = _h3_mul_L0(h, y2)
    y4 = _h3_mul_L1(h, y1)
    y5 = _h3_mul_L0(h, y4)
    return tuple(
        x[0] * y0[i]
        + x[1] * y1[i]
        + x[2] * y2[i]
        + x[3] * y3[i]
        + x[4] * y4[i]
        + x[5] * y5[i]
        for i in range(6)
    )


def _mat2_mul(a: list[list[Any]], b: list[list[Any]]) -> list[list[Any]]:
    return [
        [a[0][0] * b[0][0] + a[0][1] * b[1][0], a[0][0] * b[0][1] + a[0][1] * b[1][1]],
        [a[1][0] * b[0][0] + a[1][1] * b[1][0], a[1][0] * b[0][1] + a[1][1] * b[1][1]],
    ]


def _rho21_burau(q: mp.mpf, qi: mp.mpf, x: tuple[mp.mpf, ...]) -> list[list[mp.mpf]]:
    """Independent 2x2 reduced-Burau (2,1) representation of H_3(q):
    rho(sigma_0) = [[q, 0], [q, -qi]], rho(sigma_1) = [[-qi, qi], [0, q]]."""
    zero = mp.mpf(0)
    one = mp.mpf(1)
    id2 = [[one, zero], [zero, one]]
    r0 = [[q, zero], [q, -qi]]
    r1 = [[-qi, qi], [zero, q]]
    r01 = _mat2_mul(r0, r1)
    r10 = _mat2_mul(r1, r0)
    r010 = _mat2_mul(r0, r10)
    mats = [id2, r0, r1, r01, r10, r010]
    return [
        [sum((x[k] * mats[k][i][j] for k in range(6)), zero) for j in range(2)]
        for i in range(2)
    ]


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    six = mp.mpf(6)
    tol_str = "1e-80"
    exact_tol_str = "0"
    tol_mp = mp.mpf(tol_str)

    q0 = q_at(WORK_DPS)
    qi0 = one / q0
    s0_sqrt = mp.sqrt(q0)
    si0_sqrt = one / s0_sqrt
    h0 = q0 - qi0
    d0 = q0 + qi0
    hbar0 = one - qi0
    t0 = q0 - one
    q3_0 = h0 * h0 + three

    # ── Part I: qou-qs1d & qou-usxh — H_3(q_0) Wedderburn (2,1) hook & chiral gamma_+ gamma_- ──
    e21 = (two, h0, h0, -one, -one, zero)
    e_triv = (qi0**3, qi0**2, qi0**2, qi0, qi0, one)
    e_sign = (q0**3, -(q0**2), -(q0**2), q0, q0, -one)
    one_nf = (one, zero, zero, zero, zero, zero)

    e21_sq = _h3_mul(h0, e21, e21)
    e21_triv = _h3_mul(h0, e21, e_triv)
    e21_sign = _h3_mul(h0, e21, e_sign)
    triv_sign = _h3_mul(h0, e_triv, e_sign)
    wedderburn_sum = tuple(d0 * e21[i] + e_triv[i] + e_sign[i] for i in range(6))
    wedderburn_target = tuple((d0 * q3_0) * one_nf[i] for i in range(6))

    # Independent check in 2x2 reduced-Burau representation:
    # rho_(2,1)(e21) must equal [3]_{q_0} * I_2, while rho_(2,1)(e_triv) = rho_(2,1)(e_sign) = 0!
    rho_e21 = _rho21_burau(q0, qi0, e21)
    rho_triv = _rho21_burau(q0, qi0, e_triv)
    rho_sign = _rho21_burau(q0, qi0, e_sign)
    max_wedderburn_err = max(
        max(mp.fabs(e21_sq[i] - q3_0 * e21[i]) for i in range(6)),
        max(mp.fabs(e21_triv[i]) for i in range(6)),
        max(mp.fabs(e21_sign[i]) for i in range(6)),
        max(mp.fabs(triv_sign[i]) for i in range(6)),
        max(mp.fabs(wedderburn_sum[i] - wedderburn_target[i]) for i in range(6)),
        max(
            mp.fabs(rho_e21[i][j] - (q3_0 if i == j else zero))
            for i in range(2)
            for j in range(2)
        ),
        max(mp.fabs(rho_triv[i][j]) for i in range(2) for j in range(2)),
        max(mp.fabs(rho_sign[i][j]) for i in range(2) for j in range(2)),
    )

    # Bare vacuum phi = psi = 0 vs opposite-helicity N1 chiral pair gamma_+ * gamma_-
    g_bare = (one, zero, zero, zero, zero, zero)
    bare_prod = _h3_mul(h0, g_bare, g_bare)
    bare_deg_pos = (zero,) + bare_prod[1:]
    bare_hook = _h3_mul(h0, e21, bare_deg_pos)
    max_bare_err = max(mp.fabs(x) for x in bare_hook)

    v_chiral = (zero, -h0, zero, one, zero, zero)
    v2_chiral = _h3_mul(h0, v_chiral, v_chiral)
    v_minus_v2 = tuple(v_chiral[i] - v2_chiral[i] for i in range(6))
    e21_vmv2 = _h3_mul(h0, e21, v_minus_v2)

    alpha_plus = q0 * h0
    alpha_minus = -qi0 * h0
    g_plus = (one, -h0 * alpha_plus, zero, alpha_plus, zero, zero)
    g_minus = (one, -h0 * alpha_minus, zero, alpha_minus, zero, zero)
    chiral_prod = _h3_mul(h0, g_plus, g_minus)
    chiral_deg_pos = (zero,) + chiral_prod[1:]
    chiral_hook_state = _h3_mul(h0, e21, chiral_deg_pos)

    c01_sub_c10 = chiral_hook_state[3] - chiral_hook_state[4]
    c01_sub_c10_formula = (h0**2) * (h0**2 + two) * (h0**2 + three)
    cs1_sub_cs0 = chiral_hook_state[2] - chiral_hook_state[1]
    cs1_sub_cs0_formula = (h0**3) * (h0**2 + two) * (h0**2 + three)

    max_chiral_hook_err = max(
        max(mp.fabs(e21_vmv2[i] - q3_0 * v_minus_v2[i]) for i in range(6)),
        mp.fabs(c01_sub_c10 - c01_sub_c10_formula),
        mp.fabs(chiral_hook_state[2] - (h0**3) * (two * (h0**2) + three)),
        mp.fabs(chiral_hook_state[1] + (h0**3) * ((h0**4) + three * (h0**2) + three)),
        mp.fabs(cs1_sub_cs0 - cs1_sub_cs0_formula),
    )

    # ── Part II: qou-agc6 — (q - 1)^3 triple-zero valuation, bar parity, & pivot simple-zero ──
    a_fwd = (h0**2) * hbar0 * si0_sqrt
    a_inv = ((qi0 - q0) ** 2) * (one - q0) * s0_sqrt
    b_rat_fwd = (h0**3) / d0
    b_rat_inv = ((qi0 - q0) ** 3) / (qi0 + q0)

    val_id1_err = mp.fabs((q0**3) * ((h0**2) * hbar0) - ((q0 + one) ** 2) * (t0**3))
    bar_ansatz_err = mp.fabs(a_inv - (-(q0**2) * a_fwd))
    bar_rat_err = mp.fabs(b_rat_inv + b_rat_fwd)
    jet_diff_lhs = q0 * ((q0**3) * (h0**3)) - (q0 * q0 + one) * ((q0**3) * ((h0**2) * hbar0))
    jet_diff_rhs = ((q0 + one) ** 2) * (t0**4)
    jet_diff_err = mp.fabs(jet_diff_lhs - jet_diff_rhs)

    # Check simple-zero factorization of Schur-Weyl pivot 6*(1 - q^(2k)) for k = 1..5
    max_pivot_fac_err = zero
    for k_piv in range(1, 6):
        gsum = sum((q0**j for j in range(2 * k_piv)), zero)
        lhs_piv = six * (one - (q0 ** (2 * k_piv)))
        rhs_piv = (q0 - one) * (-six * gsum)
        max_pivot_fac_err = max(max_pivot_fac_err, mp.fabs(lhs_piv - rhs_piv))

    max_agc6_err = max(
        val_id1_err, bar_ansatz_err, bar_rat_err, jet_diff_err, max_pivot_fac_err
    )

    # ── Part III: qou-8q7e — Second-Order Coleman-Glashow Discriminator vs PDG 2024 ──
    # 1. Exact Morpurgo 1+2-body cancellation & 3-body Borromean Vandermonde identity
    mu_q, md_q, ms_q = one, one + h0 * h0, one + d0
    v_mat = {
        ("u", "u"): h0,
        ("u", "d"): qi0,
        ("d", "u"): qi0,
        ("u", "s"): q0,
        ("s", "u"): q0,
        ("d", "d"): h0 * d0,
        ("d", "s"): hbar0,
        ("s", "d"): hbar0,
        ("s", "s"): d0 * d0,
    }
    w_map = {"u": one, "d": q0, "s": q0 * q0 + one}
    m_map = {"u": mu_q, "d": md_q, "s": ms_q}
    kappa3 = h0 * h0

    def _baryon_123_mass(fl1: str, fl2: str, fl3: str, k3_val: mp.mpf) -> mp.mpf:
        m12 = (
            m_map[fl1]
            + m_map[fl2]
            + m_map[fl3]
            + v_mat[(fl1, fl2)]
            + v_mat[(fl1, fl3)]
            + v_mat[(fl2, fl3)]
        )
        return m12 + k3_val * w_map[fl1] * w_map[fl2] * w_map[fl3]

    cg_12_only = (
        (_baryon_123_mass("d", "d", "s", zero) - _baryon_123_mass("u", "u", "s", zero))
        - (_baryon_123_mass("u", "d", "d", zero) - _baryon_123_mass("u", "u", "d", zero))
        - (_baryon_123_mass("d", "s", "s", zero) - _baryon_123_mass("u", "s", "s", zero))
    )
    cg_123_full = (
        (_baryon_123_mass("d", "d", "s", kappa3) - _baryon_123_mass("u", "u", "s", kappa3))
        - (_baryon_123_mass("u", "d", "d", kappa3) - _baryon_123_mass("u", "u", "d", kappa3))
        - (_baryon_123_mass("d", "s", "s", kappa3) - _baryon_123_mass("u", "s", "s", kappa3))
    )
    cg_vandermonde_rhs = (
        -kappa3
        * (w_map["d"] - w_map["u"])
        * (w_map["s"] - w_map["u"])
        * (w_map["s"] - w_map["d"])
    )
    morpurgo_vandermonde_err = max(
        mp.fabs(cg_12_only), mp.fabs(cg_123_full - cg_vandermonde_rhs)
    )

    # 2. Zero-parameter q-Chebyshev strangeness-curvature Coleman-Glashow ratios at q_0
    # Unit-step [s + 1]_q: CG / (Delta_Xi - Delta_N) = -d_0 (d_0 - 2) / (d_0^2 - 2)
    cg_ratio_unit_q0 = -(d0 * (d0 - two)) / (d0 * d0 - two)
    # Two-step [2s + 2]_q: CG_2 / (Delta_Xi - Delta_N) = -h_0^2 [4]_q / ([6]_q - [2]_q)
    q2_0 = d0
    q4_0 = d0 * (d0 * d0 - two)
    q6_0 = d0 * (d0**4 - four * (d0**2) + three)
    cg_ratio_twostep_q0 = -((h0**2) * q4_0) / (q6_0 - q2_0)

    # Verify elimination of (alpha, kappa_I) numerically
    alpha_t = three + h0
    kappa_t = two + qi0
    dn_u = alpha_t + kappa_t * one
    dsig_u = two * (alpha_t + kappa_t * d0)
    dxi_u = alpha_t + kappa_t * (d0 * d0 - one)
    cg_u = (dsig_u - dn_u) - dxi_u
    elim_unit_err = mp.fabs((d0 * d0 - two) * cg_u + d0 * (d0 - two) * (dxi_u - dn_u))

    dn_2 = alpha_t + kappa_t * q2_0
    dsig_2 = two * (alpha_t + kappa_t * q4_0)
    dxi_2 = alpha_t + kappa_t * q6_0
    cg_2 = (dsig_2 - dn_2) - dxi_2
    elim_twostep_err = mp.fabs((q6_0 - q2_0) * cg_2 + (h0**2) * q4_0 * (dxi_2 - dn_2))

    # 3. Read PDG 2024 baryon octet masses from qou_substrate.library ("pdg-2024")
    pdg_slugs = {
        "p": "p-mass-mev",
        "n": "n-mass-mev",
        "sigma_plus": "sigma-plus-mass",
        "sigma_minus": "sigma-minus-mass",
        "xi_0": "xi0-mass",
        "xi_minus": "xi-minus-mass",
    }
    pdg_val_str: dict[str, str] = {}
    pdg_unc_str: dict[str, str] = {}
    pdg_val_mp: dict[str, mp.mpf] = {}
    pdg_unc_mp: dict[str, mp.mpf] = {}
    if (_ROOT / "library" / "pdg-2024" / "values.json").is_file():
        for k_b, slug in pdg_slugs.items():
            v_s = library.exact(slug, entry="pdg-2024")
            u_raw = library.uncertainty(slug, entry="pdg-2024")
            u_s = str(u_raw) if u_raw is not None else "0"
            pdg_val_str[k_b] = v_s
            pdg_unc_str[k_b] = u_s
            pdg_val_mp[k_b] = mp.mpf(v_s)
            pdg_unc_mp[k_b] = mp.mpf(u_s)
    else:
        # Sparse-worktree fallback: materialize HEAD:library/{reference-dataset-defaults.json,pdg-2024/values.json}
        with tempfile.TemporaryDirectory(prefix="qou_pdg_lib_") as tmp_dir:
            tmp_lib = Path(tmp_dir)
            (tmp_lib / "pdg-2024").mkdir(parents=True, exist_ok=True)
            for rel_blob in ("reference-dataset-defaults.json", "pdg-2024/values.json"):
                blob_txt = subprocess.check_output(
                    ["git", "-C", str(_ROOT), "show", f"HEAD:library/{rel_blob}"],
                    text=True,
                )
                (tmp_lib / rel_blob).write_text(blob_txt, encoding="utf-8")
            for k_b, slug in pdg_slugs.items():
                v_s = library.exact(slug, entry="pdg-2024", root=tmp_lib)
                u_raw = library.uncertainty(slug, entry="pdg-2024", root=tmp_lib)
                u_s = str(u_raw) if u_raw is not None else "0"
                pdg_val_str[k_b] = v_s
                pdg_unc_str[k_b] = u_s
                pdg_val_mp[k_b] = mp.mpf(v_s)
                pdg_unc_mp[k_b] = mp.mpf(u_s)

    dn_obs = pdg_val_mp["n"] - pdg_val_mp["p"]
    dsig_obs = pdg_val_mp["sigma_minus"] - pdg_val_mp["sigma_plus"]
    dxi_obs = pdg_val_mp["xi_minus"] - pdg_val_mp["xi_0"]
    cg_obs = (dsig_obs - dn_obs) - dxi_obs
    cg_obs_unc = mp.sqrt(sum((u * u for u in pdg_unc_mp.values()), zero))

    dxi_minus_dn_obs = dxi_obs - dn_obs
    cg_pred_unit_mev = cg_ratio_unit_q0 * dxi_minus_dn_obs
    cg_pred_twostep_mev = cg_ratio_twostep_q0 * dxi_minus_dn_obs

    z_score_unit = mp.fabs(cg_pred_unit_mev - cg_obs) / cg_obs_unc
    z_score_twostep = mp.fabs(cg_pred_twostep_mev - cg_obs) / cg_obs_unc

    assertions: list[dict[str, Any]] = [
        {
            "name": "qou_qs1d_h3_wedderburn_6_eq_4_plus_1_plus_1_and_burau_match_95dps",
            "computed": fmt(max_wedderburn_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "GammaGammaQuarkHookAndColemanGlashow.hookIdemp21_central_idempotent_and_wedderburn_split",
            "passed": max_wedderburn_err <= tol_mp,
        },
        {
            "name": "qou_usxh_bare_photon_reference_yields_zero_quark_hook_state",
            "computed": fmt(max_bare_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "GammaGammaQuarkHookAndColemanGlashow.bare_vacuum_vs_chiral_photon_pair_hook21_population",
            "passed": max_bare_err <= tol_mp,
        },
        {
            "name": "qou_qs1d_chiral_photon_pair_populates_4d_hook21_block_95dps",
            "computed": fmt(max_chiral_hook_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "GammaGammaQuarkHookAndColemanGlashow.chiral_photon_pair_hook21_strictly_nonzero",
            "passed": (
                max_chiral_hook_err <= tol_mp
                and c01_sub_c10 > zero
                and cs1_sub_cs0 > zero
            ),
        },
        {
            "name": "qou_agc6_triple_zero_valuation_bar_parity_and_pivot_simple_zero_95dps",
            "computed": fmt(max_agc6_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "GammaGammaQuarkHookAndColemanGlashow.triple_zero_valuation_and_bar_parity_commRing",
            "passed": max_agc6_err <= tol_mp,
        },
        {
            "name": "qou_8q7e_morpurgo_two_body_blind_and_borromean_vandermonde_negative_95dps",
            "computed": fmt(morpurgo_vandermonde_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "GammaGammaQuarkHookAndColemanGlashow.coleman_glashow_two_body_blind_and_borromean_vandermonde",
            "passed": morpurgo_vandermonde_err <= tol_mp and cg_123_full < zero,
        },
        {
            "name": "qou_8q7e_zero_parameter_qcheb_coleman_glashow_elimination_95dps",
            "computed": fmt(max(elim_unit_err, elim_twostep_err), OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "GammaGammaQuarkHookAndColemanGlashow.coleman_glashow_qCheb_second_order_zero_parameter_law",
            "passed": (
                elim_unit_err <= tol_mp
                and elim_twostep_err <= tol_mp
                and cg_ratio_unit_q0 < zero
                and cg_ratio_twostep_q0 < zero
            ),
        },
        {
            "name": "qou_8q7e_pdg2024_coleman_glashow_negative_sign_and_1sigma_consistency",
            "computed": "1"
            if (cg_obs < zero and cg_pred_unit_mev < zero and z_score_unit < one)
            else "0",
            "expected": "1",
            "tolerance": exact_tol_str,
            "source": "GammaGammaQuarkHookAndColemanGlashow.coleman_glashow_qCheb_second_order_zero_parameter_law",
            "passed": (
                cg_obs < zero
                and cg_pred_unit_mev < zero
                and cg_pred_twostep_mev < zero
                and z_score_unit < one
                and z_score_twostep < one
            ),
        },
    ]

    data: dict[str, Any] = {
        "beans_addressed": ["qou-qs1d", "qou-usxh", "qou-agc6", "qou-8q7e"],
        "epics": ["qou-8lxd", "qou-4iop"],
        "lean_module": "folio/quantum-observable-universe/lean/QOU/EightfoldWay/GammaGammaQuarkHookAndColemanGlashow.lean",
        "audit_report": "docs/audits/2026-12-16-eightfold-quark-nf-coleman-glashow-drain.md",
        "anti_fit_declaration": {
            "policy": "NO FITTING, EXCEPT CAL-1/2/3",
            "fitted_parameters": 0,
            "selected": "none",
            "local_q_patch_note": (
                "q(x) > 1 varies locally across spacetime patches; q_0 = q_at(95) is evaluated "
                "strictly as our local proton-pinned ambient patch benchmark."
            ),
        },
        "substrate_benchmark_q0": {
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "qi0_inv_85dps": fmt(qi0, OUT_DPS),
            "h0_step_85dps": fmt(h0, OUT_DPS),
            "d0_loop_85dps": fmt(d0, OUT_DPS),
            "hbar0_85dps": fmt(hbar0, OUT_DPS),
            "q3_bracket_85dps": fmt(q3_0, OUT_DPS),
        },
        "part1_gamma_gamma_hook21_quark_projection": {
            "bare_photon_hook_residual_85dps": fmt(max_bare_err, OUT_DPS),
            "wedderburn_three_block_residual_85dps": fmt(max_wedderburn_err, OUT_DPS),
            "chiral_pair_hook21_coordinates_at_q0": {
                "c_id_85dps": fmt(chiral_hook_state[0], OUT_DPS),
                "c_sigma0_up_channel_85dps": fmt(chiral_hook_state[1], OUT_DPS),
                "c_sigma1_second_slot_85dps": fmt(chiral_hook_state[2], OUT_DPS),
                "c_01_Lplus_85dps": fmt(chiral_hook_state[3], OUT_DPS),
                "c_10_Lminus_85dps": fmt(chiral_hook_state[4], OUT_DPS),
                "c_010_85dps": fmt(chiral_hook_state[5], OUT_DPS),
                "chiral_3cycle_asymmetry_c01_minus_c10_85dps": fmt(c01_sub_c10, OUT_DPS),
                "single_letter_flavour_asymmetry_cs1_minus_cs0_85dps": fmt(cs1_sub_cs0, OUT_DPS),
            },
        },
        "part2_triple_zero_flavour_valuation_qou_agc6": {
            "selected": "none",
            "ansatz_h2_hbar_over_sqrt_q_at_q0_85dps": fmt(a_fwd, OUT_DPS),
            "ansatz_at_q0_inv_85dps": fmt(a_inv, OUT_DPS),
            "ansatz_bar_sum_nonzero_85dps": fmt(a_fwd + a_inv, OUT_DPS),
            "bar_odd_rational_chiral_hook_h3_over_d_at_q0_85dps": fmt(b_rat_fwd, OUT_DPS),
            "bar_odd_rational_at_q0_inv_85dps": fmt(b_rat_inv, OUT_DPS),
            "leading_4_q_minus_1_cubed_jet_at_q0_85dps": fmt(four * (t0**3), OUT_DPS),
            "order4_cleared_jet_difference_residual_85dps": fmt(jet_diff_err, OUT_DPS),
        },
        "part3_coleman_glashow_second_order_qou_8q7e": {
            "selected": "none",
            "zero_parameter_qcheb_ratios_at_q0": {
                "unit_step_CG_over_dXi_minus_dN_85dps": fmt(cg_ratio_unit_q0, OUT_DPS),
                "twostep_CG_over_dXi_minus_dN_85dps": fmt(cg_ratio_twostep_q0, OUT_DPS),
            },
            "pdg_2024_baryon_octet_inputs_MeV": {
                "source": "qou_substrate.library (pdg-2024)",
                "values": pdg_val_str,
                "uncertainties": pdg_unc_str,
            },
            "pdg_2024_coleman_glashow_comparison_MeV": {
                "Delta_N_n_minus_p_MeV": fmt_datum(dn_obs, 9),
                "Delta_Sigma_minus_minus_plus_MeV": fmt_datum(dsig_obs, 4),
                "Delta_Xi_minus_minus_0_MeV": fmt_datum(dxi_obs, 3),
                "Delta_Xi_minus_Delta_N_MeV": fmt_datum(dxi_minus_dn_obs, 4),
                "CG_observed_dSig_minus_dN_minus_dXi_MeV": fmt_datum(cg_obs, 3),
                "CG_observed_quadrature_unc_MeV": fmt_datum(cg_obs_unc, 3),
                "CG_predicted_unit_step_q0_MeV": fmt_datum(cg_pred_unit_mev, 4),
                "CG_predicted_twostep_q0_MeV": fmt_datum(cg_pred_twostep_mev, 4),
                "unit_step_abs_z_score": fmt_datum(z_score_unit, 3),
                "twostep_abs_z_score": fmt_datum(z_score_twostep, 3),
            },
        },
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run assertions without writing witness JSON",
    )
    args = parser.parse_args()

    t0 = time.monotonic()
    data, assertions = run_probe()
    elapsed_ms = int(round((time.monotonic() - t0) * 1000))

    passed_cnt = sum(1 for a in assertions if a["passed"])
    for a in assertions:
        mark = "PASS" if a["passed"] else "FAIL"
        print(
            f"  [{mark}] {a['name']}: computed={a['computed'][:34]} expected={a['expected'][:34]}"
        )
    print(f"All {passed_cnt}/{len(assertions)} assertions passed in {elapsed_ms} ms.")
    if passed_cnt != len(assertions):
        return 1

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "eightfold_way"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "eightfold-quark-nf-coleman-glashow",
            engine="mpmath",
            output_dir=out_dir,
            start_time=t0,
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit verification witness for Stage-T2 gamma-gamma (2,1) "
            "Wedderburn hook quark-pair projection (qou-qs1d, qou-usxh), (q-1)^3 triple-zero "
            "flavour valuation & bar-parity dichotomy (qou-agc6), and zero-parameter q-Chebyshev "
            "second-order Coleman-Glashow baryon-octet breaking against PDG 2024 (qou-8q7e)."
        )
        wb.set_audit_only("docs/audits/2026-12-16-eightfold-quark-nf-coleman-glashow-drain.md")
        wb.set_output_dps(OUT_DPS)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = fmt(mp.mpf(data["substrate_benchmark_q0"]["q0_proton_85dps"]), 50)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
        wb.add_parameter("fitted_parameters", 0)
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
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)} ({elapsed_ms} ms)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
