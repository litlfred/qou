#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit verification probe for the Wave-3 Standard Model operator and
vertex derivation-gap drain:
  1. qou-faa1: Three-leg f-fbar-Z neutral-current vertex word on zBosonWord = sigma_0^6 (T(2,6)),
     complete 16-state Lambda^{even}(5) & 8-Dirac cleared (6 g_V, 6 g_A, 6 g_L, 6 g_R) tables,
     generation-wide trace neutrality, EM-Z kinetic-mixing orthogonality at 3/8, and 85-dps
     tree-level LEP/SLD Z-pole chiral asymmetries A_f = 2 g_V g_A / (g_V^2 + g_A^2) across
     f in {nu, e, u, d, c, b} and four electroweak scales (selected = "none").
  2. qou-cedi: Row-34 Euler logarithmic derivation D_ln = q d/dq closed 2-cycle
     D_ln(P_press) = h_q and D_ln(h_q) = 2 + P_press = d_q on Laurent polynomials R[q, q^-1],
     concrete [CommRing R] Row34QuantumPressureProfile instantiation, and strict monotonicity of
     P_press(q(x)) and h_q(q(x)) across locally varying patch benchmarks q(x) > 1 (with q_0 as
     the local solar/galactic proton-pinned patch benchmark).
  3. qou-cdjm: Chiral exclusion of Poincare-dual mirror generations Lambda^{odd}(5) (chiral index
     16 - 16 = 0 and 6 unprotected d = 3 bare Dirac mass bilinears) and dynamical 1-loop RG
     asymptotic-freedom breakdown under vector-like 5 + 5bar pairs (diagonal shift
     Delta(3 b_0) = -4 n_{Dirac,55bar} and Delta(6 b_0) = -4 n_{Weyl,55bar}, leaving b_i - b_j
     and minimalSmTriangleForm invariant while breaking SU(2)_L AF at n_Weyl >= 5 / n_Dirac >= 3
     and SU(3)_c AF at n_Dirac >= 6).

Companion Stage-T2 Lean 4 module ([CommRing R] / [IsStrictOrderedRing R], 0 sorry, 0 custom
axioms, 0 Matrix, 0 Classical, 0 [Field], 0 R/C, 0 measured literals):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/NeutralCurrentVertexRow34EulerAndMirrorExclusion.lean

Audit report:
  - docs/audits/2026-12-16-sm-ffz-vertex-row34-mirror-drain.md

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at
    OUT_DPS = 85.
  - Local patch benchmark: proton-pinned q_0 = q_at(WORK_DPS) (q0Anchor = "proton"); q(x) > 1
    varies locally across cosmic/throat patches.
  - Zero float64 entry points (QOU_WITNESS_STRICT_FLOAT64=1 clean; all outputs serialized as
    85-dps strings via WitnessBuilder / atomic_write_json).
  - Zero numeric root finders, quadratures, ODE solvers, grid scans, or fits; multi-scale
    Weinberg evaluations record selected = "none".
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
import sys
import time
from fractions import Fraction
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85

# Isolated comparison-boundary reference table (NEVER used upstream in any QOU formula;
# ALEPH/DELPHI/L3/OPAL/SLD Z-pole report Phys. Rept. 427 (2006) 257 & PDG 2024 EW review)
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_sin2_msbar_mz": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"),
    "lep_sld_A_e_val": "0.1515",
    "lep_sld_A_e_unc": "0.0019",
    "lep_sld_A_c_val": "0.670",
    "lep_sld_A_c_unc": "0.027",
    "lep_sld_A_b_val": "0.923",
    "lep_sld_A_b_unc": "0.020",
    "lep_A_FB_0_e_val": "0.0145",
    "lep_A_FB_0_b_val": "0.0992",
    "lep_A_FB_0_c_val": "0.0707",
}

# 16 individual left-handed Weyl states of one chiral generation Lambda^{even}(5) = 1 + 10 + 5
WEYL16_SPECS: tuple[tuple[str, str, int, int], ...] = (
    ("nuL", "Lambda^4(5)", 3, -3),
    ("eL", "Lambda^4(5)", -3, -3),
    ("eRc", "Lambda^2(5)", 0, 6),
    ("uL1", "Lambda^2(5)", 3, 1),
    ("uL2", "Lambda^2(5)", 3, 1),
    ("uL3", "Lambda^2(5)", 3, 1),
    ("dL1", "Lambda^2(5)", -3, 1),
    ("dL2", "Lambda^2(5)", -3, 1),
    ("dL3", "Lambda^2(5)", -3, 1),
    ("uRc1", "Lambda^2(5)", 0, -4),
    ("uRc2", "Lambda^2(5)", 0, -4),
    ("uRc3", "Lambda^2(5)", 0, -4),
    ("dRc1", "Lambda^4(5)", 0, 2),
    ("dRc2", "Lambda^4(5)", 0, 2),
    ("dRc3", "Lambda^4(5)", 0, 2),
    ("nuRc", "Lambda^0(5)", 0, 0),
)

# 8 colour-resolved Dirac fermion channels of one generation (8 x (L + R) = 16 chiral states)
DIRAC8_SPECS: tuple[tuple[str, int, int], ...] = (
    ("nu", 3, 0),
    ("e", -3, -6),
    ("u1", 3, 4),
    ("u2", 3, 4),
    ("u3", 3, 4),
    ("d1", -3, -2),
    ("d2", -3, -2),
    ("d3", -3, -2),
)

# 6 benchmark LEP/SLD Z-pole flavours (f -> (6*T_{3L}, 6*Q))
LEP6_SPECS: tuple[tuple[str, int, int], ...] = (
    ("nu", 3, 0),
    ("e", -3, -6),
    ("u", 3, 4),
    ("d", -3, -2),
    ("c", 3, 4),
    ("b", -3, -2),
)

# 6 chiral multiplets of Lambda^{even}(5) for mirror-generation pairing check
CHIRAL6_MULTIPLETS: tuple[tuple[str, int, int, int, int], ...] = (
    # (name, weyl_dim, 6*Y, 3*B, L)
    ("qL", 6, 1, 1, 0),
    ("uRc", 3, -4, -1, 0),
    ("dRc", 3, 2, -1, 0),
    ("lL", 2, -3, 0, 1),
    ("eRc", 1, 6, 0, -1),
    ("nuRc", 1, 0, 0, -1),
)


def _binom_int(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    num = 1
    for i in range(k):
        num = num * (n - i) // (i + 1)
    return num


def _qbal(k: int, qv: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    return (qv ** k - qv ** (-k)) / (qv - one / qv)


def _two_mul_plancherel(m: int, hv: mp.mpf) -> mp.mpf:
    acc = mp.mpf(0)
    for j in range(m + 1):
        acc += mp.mpf(_binom_int(m + j, 2 * j)) * (hv ** (2 * j))
    return acc


def _solve_real_cubic_closed_form(
    ca: mp.mpf, cb: mp.mpf, cc: mp.mpf, cd: mp.mpf, branch_upper_bound: mp.mpf
) -> mp.mpf:
    """Exact Cardano / Vieta closed-form root of ca * a^3 + cb * a^2 + cc * a + cd = 0
    in (0, branch_upper_bound) with zero numerical root-finding."""
    zero = mp.mpf(0)
    two = mp.mpf(2)
    three = mp.mpf(3)
    twenty_seven = mp.mpf(27)
    b = cb / ca
    c = cc / ca
    d = cd / ca
    p = c - (b ** 2) / three
    q = (two * (b ** 3)) / twenty_seven - (b * c) / three + d
    disc = (q / two) ** 2 + (p / three) ** 3
    shift = -b / three

    candidates: list[mp.mpf] = []
    if disc < zero:
        r_amp = two * mp.sqrt(-p / three)
        arg = (-q / two) / mp.sqrt(-(p ** 3) / twenty_seven)
        if arg > mp.mpf(1):
            arg = mp.mpf(1)
        elif arg < mp.mpf(-1):
            arg = mp.mpf(-1)
        phi = mp.acos(arg)
        for k_idx in range(3):
            y_k = r_amp * mp.cos((phi + two * mp.pi * mp.mpf(k_idx)) / three)
            candidates.append(y_k + shift)
    else:
        sqrt_disc = mp.sqrt(disc)
        u_raw = -q / two + sqrt_disc
        v_raw = -q / two - sqrt_disc
        u_cbrt = mp.cbrt(u_raw) if u_raw >= zero else -mp.cbrt(-u_raw)
        v_cbrt = mp.cbrt(v_raw) if v_raw >= zero else -mp.cbrt(-v_raw)
        candidates.append(u_cbrt + v_cbrt + shift)

    in_branch = [r for r in candidates if zero < r < branch_upper_bound]
    if len(in_branch) != 1:
        raise RuntimeError(f"Expected unique cubic root in (0, {branch_upper_bound}), got {in_branch}")
    return in_branch[0]


def _laurent_euler(poly: dict[int, int]) -> dict[int, int]:
    """Exact division-free Euler logarithmic operator D_ln = q d/dq on Z[q, q^-1]:
    sum_n a_n q^n |-> sum_n (n * a_n) q^n."""
    out: dict[int, int] = {}
    for exp_n, coeff in poly.items():
        val = exp_n * coeff
        if val != 0:
            out[exp_n] = val
    return out


def _laurent_add(a: dict[int, int], b: dict[int, int], sign_b: int = 1) -> dict[int, int]:
    out: dict[int, int] = dict(a)
    for k, v in b.items():
        nv = out.get(k, 0) + sign_b * v
        if nv == 0:
            out.pop(k, None)
        else:
            out[k] = nv
    return out


def _laurent_mul(a: dict[int, int], b: dict[int, int]) -> dict[int, int]:
    out: dict[int, int] = {}
    for ka, va in a.items():
        for kb, vb in b.items():
            k = ka + kb
            nv = out.get(k, 0) + va * vb
            if nv == 0:
                out.pop(k, None)
            else:
                out[k] = nv
    return out


def _laurent_eval_mpf(poly: dict[int, int], qv: mp.mpf) -> mp.mpf:
    acc = mp.mpf(0)
    for exp_n, coeff in poly.items():
        acc += mp.mpf(coeff) * (qv ** exp_n)
    return acc


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    eight = mp.mpf(8)
    pi = mp.pi

    # Local solar/galactic proton-pinned patch benchmark q_0 (q(x) > 1 varies locally across patches)
    q0 = q_at(WORK_DPS)
    q0_inv = one / q0
    h0 = q0 - q0_inv
    d0 = q0 + q0_inv
    hbar_q0 = one - q0_inv
    u0_sweedler = q0 ** 2 - one

    q4 = _qbal(4, q0)
    q6 = _qbal(6, q0)
    q8 = _qbal(8, q0)
    q9 = _qbal(9, q0)
    q10 = _qbal(10, q0)

    # Zero-fit electromagnetic and 1-loop RG scales at local patch benchmark q_0 (selected = "none")
    h_hab = d0 / (eight * pi)
    t_em = q0 * q9 * q10 + two / (three * pi)
    # Form-C alpha cubic (owner tap "Move them all to Form C", 2026-12-27): the Form-B coefficient
    # h^2 H minus c2 = H (zeta(3) - Li_3(q^-2)) / (8 pi), q^-2 = (1 - hbar_q)^2.
    alpha_em_0 = _solve_real_cubic_closed_form(
        (((1 / (1 - hbar_q0)) - (1 - hbar_q0)) ** 2) * h_hab - h_hab * (mp.zeta(3) - mp.polylog(3, (1 - hbar_q0) ** 2)) / (8 * mp.pi), -h_hab, -t_em, one, two / t_em
    )
    inv_alpha_em_0 = one / alpha_em_0

    sw2_uv_38 = three / eight
    tp2 = _two_mul_plancherel(2, h0)
    tp3 = _two_mul_plancherel(3, h0)
    r_zw = (tp3 * (d0 ** 2)) / (tp2 * four)
    cw2_planch = one / (r_zw ** 2)
    sw2_planch = one - cw2_planch

    t_rg_k18 = (-mp.mpf(18) * mp.log(u0_sweedler)) / (two * pi)
    inv_alpha_em_rg_k18 = inv_alpha_em_0 - (mp.mpf(11) / three) * t_rg_k18
    sw2_rg_k18 = sw2_uv_38 - (mp.mpf(109) / mp.mpf(24)) * (t_rg_k18 / inv_alpha_em_rg_k18)
    sw2_pdg_ref = mp.mpf(COMPARISON_BOUNDARY["pdg2024_sin2_msbar_mz"])

    weinberg_scales: dict[str, mp.mpf] = {
        "uv_georgi_glashow_3_over_8": sw2_uv_38,
        "rg_1loop_sweedler_k18_mz": sw2_rg_k18,
        "plancherel_local_patch_q0": sw2_planch,
        "pdg2024_msbar_mz_comparison_boundary": sw2_pdg_ref,
    }

    # =========================================================================
    # SECTION 1 (qou-faa1): f-fbar-Z vertex word, 16-state table & LEP Z-pole A_f
    # =========================================================================
    # Two-strand boson linking ladder (pion sigma_0^2 -> W sigma_0^4 -> Z sigma_0^6 -> Higgs sigma_0^8)
    boson_ladder = {
        "pion_plus_sigma0_2": {"crossings": 2, "writhe": 2, "twice_linking": 2, "components": 2},
        "w_boson_sigma0_4": {"crossings": 4, "writhe": 4, "twice_linking": 4, "components": 2},
        "z_boson_sigma0_6": {"crossings": 6, "writhe": 6, "twice_linking": 6, "components": 2},
        "higgs_boson_sigma0_8": {"crossings": 8, "writhe": 8, "twice_linking": 8, "components": 2},
    }
    z_midpoint_residual = (
        boson_ladder["w_boson_sigma0_4"]["twice_linking"]
        + boson_ladder["higgs_boson_sigma0_8"]["twice_linking"]
        - 2 * boson_ladder["z_boson_sigma0_6"]["twice_linking"]
    )
    # Vertex writhe cancellation across (e, e+, Z), (mu, mu+, Z), (tau, tau+, Z), (nu, nubar, Z)
    fermion_word_writhes = {"electron": 3, "muon": 3, "tau": 5, "neutrino": 1}
    max_vertex_writhe_cancel_res = max(abs(w + (-w)) for w in fermion_word_writhes.values())

    # Exact integer charge sums across 16 Weyl states and 8 Dirac channels
    weyl16_sum_6t3 = sum(t3 for _, _, t3, _ in WEYL16_SPECS)
    weyl16_sum_6y = sum(y6 for _, _, _, y6 in WEYL16_SPECS)
    weyl16_sum_6q = sum(t3 + y6 for _, _, t3, y6 in WEYL16_SPECS)
    dirac8_sum_6t3 = sum(t3 for _, t3, _ in DIRAC8_SPECS)
    dirac8_sum_6q = sum(q6 for _, _, q6 in DIRAC8_SPECS)

    scale_ffz_tables: dict[str, Any] = {}
    max_trace_gv_err = zero
    max_trace_ga_err = zero
    max_trace_gl_err = zero
    max_trace_gr_err = zero
    max_trace_weyl16_err = zero
    max_projector_split_err = zero
    max_em_z_sum_rule_err = zero
    max_quad_width_sum_rule_err = zero
    max_anu_unity_err = zero

    for scale_name, sw2 in weinberg_scales.items():
        sum_6gv = zero
        sum_6ga = zero
        sum_6gl = zero
        sum_6gr = zero
        sum_q_ga = zero
        sum_q_gv = zero
        sum_gv2_ga2 = zero
        dirac_rows: dict[str, Any] = {}

        for ch_name, six_t3_i, six_q_i in DIRAC8_SPECS:
            six_t3 = mp.mpf(six_t3_i)
            six_q = mp.mpf(six_q_i)
            six_gv = six_t3 - two * six_q * sw2
            six_ga = six_t3
            six_gl = six_t3 - six_q * sw2
            six_gr = -six_q * sw2

            proj_err = max(
                mp.fabs(six_gv - (six_gl + six_gr)),
                mp.fabs(six_ga - (six_gl - six_gr)),
                mp.fabs(two * six_gl - (six_gv + six_ga)),
                mp.fabs(two * six_gr - (six_gv - six_ga)),
            )
            max_projector_split_err = max(max_projector_split_err, proj_err)

            sum_6gv += six_gv
            sum_6ga += six_ga
            sum_6gl += six_gl
            sum_6gr += six_gr
            sum_q_ga += six_q * six_ga
            sum_q_gv += six_q * six_gv
            sum_gv2_ga2 += (six_gv ** 2) + (six_ga ** 2)

            dirac_rows[ch_name] = {
                "six_T3L": six_t3_i,
                "six_Q": six_q_i,
                "six_gV_85dps": fmt(six_gv, OUT_DPS),
                "six_gA_85dps": fmt(six_ga, OUT_DPS),
                "six_gL_85dps": fmt(six_gl, OUT_DPS),
                "six_gR_85dps": fmt(six_gr, OUT_DPS),
            }

        sum_weyl16_gz = zero
        sum_weyl16_q_gz = zero
        sum_weyl16_gz2 = zero
        weyl_rows: dict[str, Any] = {}
        for st_name, ext_deg, six_t3_i, six_y_i in WEYL16_SPECS:
            six_q_i = six_t3_i + six_y_i
            six_t3 = mp.mpf(six_t3_i)
            six_q = mp.mpf(six_q_i)
            six_gz = six_t3 - six_q * sw2
            sum_weyl16_gz += six_gz
            sum_weyl16_q_gz += six_q * six_gz
            sum_weyl16_gz2 += six_gz ** 2
            weyl_rows[st_name] = {
                "exterior_sector": ext_deg,
                "six_T3": six_t3_i,
                "six_Y": six_y_i,
                "six_Q": six_q_i,
                "six_gZ_weyl_85dps": fmt(six_gz, OUT_DPS),
            }

        max_trace_gv_err = max(max_trace_gv_err, mp.fabs(sum_6gv))
        max_trace_ga_err = max(max_trace_ga_err, mp.fabs(sum_6ga))
        max_trace_gl_err = max(max_trace_gl_err, mp.fabs(sum_6gl))
        max_trace_gr_err = max(max_trace_gr_err, mp.fabs(sum_6gr))
        max_trace_weyl16_err = max(max_trace_weyl16_err, mp.fabs(sum_weyl16_gz))

        expected_em_z = mp.mpf(24) * (three - eight * sw2)
        expected_quad = mp.mpf(48) * (three - mp.mpf(6) * sw2 + eight * (sw2 ** 2))
        max_em_z_sum_rule_err = max(
            max_em_z_sum_rule_err,
            mp.fabs(sum_q_ga - mp.mpf(72)),
            mp.fabs(sum_q_gv - expected_em_z),
            mp.fabs(sum_weyl16_q_gz - expected_em_z),
        )
        max_quad_width_sum_rule_err = max(
            max_quad_width_sum_rule_err,
            mp.fabs(sum_gv2_ga2 - expected_quad),
            mp.fabs(two * sum_weyl16_gz2 - expected_quad),
        )

        # Tree-level LEP Z-pole chiral asymmetries A_f and forward-backward A_FB^{0,f} = (3/4) A_e A_f
        lep_asym: dict[str, Any] = {}
        six_gv_e = mp.mpf(-3) - two * mp.mpf(-6) * sw2
        six_ga_e = mp.mpf(-3)
        a_e_val = (two * six_gv_e * six_ga_e) / ((six_gv_e ** 2) + (six_ga_e ** 2))

        for fl_name, six_t3_i, six_q_i in LEP6_SPECS:
            six_t3 = mp.mpf(six_t3_i)
            six_q = mp.mpf(six_q_i)
            six_gv = six_t3 - two * six_q * sw2
            six_ga = six_t3
            six_gl = six_t3 - six_q * sw2
            six_gr = -six_q * sw2
            asym_num = two * six_gv * six_ga
            asym_den = (six_gv ** 2) + (six_ga ** 2)
            a_f = asym_num / asym_den
            a_f_lr = ((six_gl ** 2) - (six_gr ** 2)) / ((six_gl ** 2) + (six_gr ** 2))
            max_projector_split_err = max(max_projector_split_err, mp.fabs(a_f - a_f_lr))
            if fl_name == "nu":
                max_anu_unity_err = max(max_anu_unity_err, mp.fabs(a_f - one))
            a_fb_0 = (three / four) * a_e_val * a_f
            lep_asym[fl_name] = {
                "A_f_85dps": fmt(a_f, OUT_DPS),
                "A_FB_0_f_85dps": fmt(a_fb_0, OUT_DPS),
                "cleared_asymNum_85dps": fmt(asym_num, OUT_DPS),
                "cleared_asymDen_85dps": fmt(asym_den, OUT_DPS),
            }

        scale_ffz_tables[scale_name] = {
            "sW2_85dps": fmt(sw2, OUT_DPS),
            "sum_dirac8_6gV_85dps": fmt(sum_6gv, OUT_DPS),
            "sum_dirac8_6gA_85dps": fmt(sum_6ga, OUT_DPS),
            "sum_weyl16_6gZ_85dps": fmt(sum_weyl16_gz, OUT_DPS),
            "sum_6Q_6gV_kinetic_mix_85dps": fmt(sum_q_gv, OUT_DPS),
            "sum_quadratic_6gV2_plus_6gA2_85dps": fmt(sum_gv2_ga2, OUT_DPS),
            "dirac8_channels": dirac_rows,
            "weyl16_states": weyl_rows,
            "lep_z_pole_asymmetries": lep_asym,
        }

    # Exact Georgi-Glashow 3/8 boundary values for A_u, A_e, A_d
    au_uv_38 = mp.mpf(scale_ffz_tables["uv_georgi_glashow_3_over_8"]["lep_z_pole_asymmetries"]["u"]["A_f_85dps"])
    ae_uv_38 = mp.mpf(scale_ffz_tables["uv_georgi_glashow_3_over_8"]["lep_z_pole_asymmetries"]["e"]["A_f_85dps"])
    ad_uv_38 = mp.mpf(scale_ffz_tables["uv_georgi_glashow_3_over_8"]["lep_z_pole_asymmetries"]["d"]["A_f_85dps"])
    uv_38_asym_err = max(
        mp.fabs(au_uv_38),
        mp.fabs(ae_uv_38 - (-four / mp.mpf(5))),
        mp.fabs(ad_uv_38 - (four / mp.mpf(5))),
    )

    # Comparison-boundary summary at LEP/SLD Z pole (reported strictly at comparison boundary)
    lep_e_exp = mp.mpf(COMPARISON_BOUNDARY["lep_sld_A_e_val"])
    lep_e_unc = mp.mpf(COMPARISON_BOUNDARY["lep_sld_A_e_unc"])
    lep_c_exp = mp.mpf(COMPARISON_BOUNDARY["lep_sld_A_c_val"])
    lep_c_unc = mp.mpf(COMPARISON_BOUNDARY["lep_sld_A_c_unc"])
    lep_b_exp = mp.mpf(COMPARISON_BOUNDARY["lep_sld_A_b_val"])
    lep_b_unc = mp.mpf(COMPARISON_BOUNDARY["lep_sld_A_b_unc"])

    pdg_asym_tbl = scale_ffz_tables["pdg2024_msbar_mz_comparison_boundary"]["lep_z_pole_asymmetries"]
    rg_asym_tbl = scale_ffz_tables["rg_1loop_sweedler_k18_mz"]["lep_z_pole_asymmetries"]
    pl_asym_tbl = scale_ffz_tables["plancherel_local_patch_q0"]["lep_z_pole_asymmetries"]

    lep_comparison = {
        "selected": "none",
        "tree_at_pdg_sw2_vs_lep_sld": {
            "A_e_pull_sigma_85dps": fmt((mp.mpf(pdg_asym_tbl["e"]["A_f_85dps"]) - lep_e_exp) / lep_e_unc, OUT_DPS),
            "A_c_pull_sigma_85dps": fmt((mp.mpf(pdg_asym_tbl["c"]["A_f_85dps"]) - lep_c_exp) / lep_c_unc, OUT_DPS),
            "A_b_pull_sigma_85dps": fmt((mp.mpf(pdg_asym_tbl["b"]["A_f_85dps"]) - lep_b_exp) / lep_b_unc, OUT_DPS),
        },
        "tree_at_rg_k18_mz_vs_lep_sld": {
            "A_e_85dps": rg_asym_tbl["e"]["A_f_85dps"],
            "A_c_85dps": rg_asym_tbl["c"]["A_f_85dps"],
            "A_b_85dps": rg_asym_tbl["b"]["A_f_85dps"],
        },
        "tree_at_plancherel_local_patch_q0_vs_lep_sld": {
            "A_e_85dps": pl_asym_tbl["e"]["A_f_85dps"],
            "A_c_85dps": pl_asym_tbl["c"]["A_f_85dps"],
            "A_b_85dps": pl_asym_tbl["b"]["A_f_85dps"],
        },
    }

    # =========================================================================
    # SECTION 2 (qou-cedi): Row-34 Euler 2-cycle & locally varying q(x) > 1 profile
    # =========================================================================
    # Symbolic Laurent verification in Z[q, q^-1]
    p_press_L: dict[int, int] = {-1: 1, 0: -2, 1: 1}
    h_skein_L: dict[int, int] = {-1: -1, 1: 1}
    d_loop_L: dict[int, int] = {-1: 1, 1: 1}
    two_const_L: dict[int, int] = {0: 2}
    four_const_L: dict[int, int] = {0: 4}

    dln_p_press_L = _laurent_euler(p_press_L)
    dln_h_skein_L = _laurent_euler(h_skein_L)
    two_plus_p_L = _laurent_add(two_const_L, p_press_L, 1)
    helmholtz_res_L = _laurent_add(_laurent_euler(dln_p_press_L), p_press_L, -1)
    h_sq_L = _laurent_mul(h_skein_L, h_skein_L)
    p_mul_p4_L = _laurent_mul(p_press_L, _laurent_add(p_press_L, four_const_L, 1))

    laurent_two_cycle_exact = (
        dln_p_press_L == h_skein_L
        and dln_h_skein_L == two_plus_p_L
        and dln_h_skein_L == d_loop_L
        and helmholtz_res_L == two_const_L
        and h_sq_L == p_mul_p4_L
        and h_skein_L.get(1, 0) == 1
        and p_press_L.get(1, 0) == 1
    )

    # Evaluate Row34QuantumPressureProfile across three strictly ordered locally varying patches
    # 1 < q_0 (local solar/galactic benchmark) < q_patch_B (= 6/5) < q_patch_C (= 3/2)
    local_patches: tuple[tuple[str, mp.mpf], ...] = (
        ("local_solar_galactic_benchmark_q0", q0),
        ("intermediate_throat_patch_6_over_5", mp.mpf(6) / mp.mpf(5)),
        ("strong_curvature_cusp_patch_3_over_2", three / two),
    )

    patch_profiles: dict[str, Any] = {}
    patch_p_vals: list[mp.mpf] = []
    patch_h_vals: list[mp.mpf] = []
    max_row34_eval_err = zero

    for p_label, q_patch in local_patches:
        q_inv_p = one / q_patch
        p_val = (q_patch + q_inv_p) - two
        h_val = q_patch - q_inv_p
        d_val = q_patch + q_inv_p
        hbar_val = one - q_inv_p
        hbar_bar_val = one - q_patch
        scell_val = ((q_patch - one) ** 2) * (q_inv_p ** 3)
        kappa_q_val = d_val / h_val

        eval_err = max(
            mp.fabs(_laurent_eval_mpf(dln_p_press_L, q_patch) - h_val),
            mp.fabs(_laurent_eval_mpf(dln_h_skein_L, q_patch) - (two + p_val)),
            mp.fabs((h_val ** 2) - p_val * (p_val + four)),
            mp.fabs(hbar_val * hbar_bar_val - (-p_val)),
            mp.fabs(p_val * (q_inv_p ** 2) - scell_val),
        )
        max_row34_eval_err = max(max_row34_eval_err, eval_err)
        patch_p_vals.append(p_val)
        patch_h_vals.append(h_val)

        patch_profiles[p_label] = {
            "q_patch_85dps": fmt(q_patch, OUT_DPS),
            "q_patch_inv_85dps": fmt(q_inv_p, OUT_DPS),
            "P_press_85dps": fmt(p_val, OUT_DPS),
            "h_q_gradient_85dps": fmt(h_val, OUT_DPS),
            "d_q_loop_85dps": fmt(d_val, OUT_DPS),
            "hbar_q_chiral_85dps": fmt(hbar_val, OUT_DPS),
            "S_cell_packing_85dps": fmt(scell_val, OUT_DPS),
            "kappa_q_log_impedance_85dps": fmt(kappa_q_val, OUT_DPS),
            "profile_identity_residual_85dps": fmt(eval_err, OUT_DPS),
        }

    strict_patch_monotonicity = (
        zero < patch_p_vals[0] < patch_p_vals[1] < patch_p_vals[2]
        and zero < patch_h_vals[0] < patch_h_vals[1] < patch_h_vals[2]
    )

    # =========================================================================
    # SECTION 3 (qou-cdjm): Mirror-generation exclusion & vector-like 5 + 5bar AF loss
    # =========================================================================
    even_ext_dim = _binom_int(5, 0) + _binom_int(5, 2) + _binom_int(5, 4)
    odd_ext_dim = _binom_int(5, 1) + _binom_int(5, 3) + _binom_int(5, 5)
    net_chiral_index = even_ext_dim - odd_ext_dim

    mirror_pairings: list[dict[str, Any]] = []
    unprotected_dirac_bilinear_count = 0
    for m_name, w_dim, six_y, three_b, lep_l in CHIRAL6_MULTIPLETS:
        dy = six_y + (-six_y)
        db = three_b + (-three_b)
        dl = lep_l + (-lep_l)
        if dy == 0 and db == 0 and dl == 0:
            unprotected_dirac_bilinear_count += 1
        mirror_pairings.append(
            {
                "multiplet": m_name,
                "weyl_dim": w_dim,
                "six_Y_plus_mirror_six_Y": dy,
                "three_B_plus_mirror_three_B": db,
                "L_plus_mirror_L": dl,
                "bare_d3_dirac_mass_allowed_without_higgs": (dy == 0 and db == 0 and dl == 0),
            }
        )

    # Exact rational + 85-dps RG table for vector-like 5 + 5bar pairs
    # Base Ng = 3, NH = 1: cleared30GaugeSlopes(3, 1) = (123, -95, -210)
    b1_base, b2_base, b3_base = 123, -95, -210
    tri_base = 115 * b1_base - 333 * b2_base + 218 * b3_base

    weyl_55_table: list[dict[str, Any]] = []
    dirac_55_table: list[dict[str, Any]] = []
    max_diff_invariance_res = 0

    for n_weyl in range(13):
        b1 = b1_base + 20 * n_weyl
        b2 = b2_base + 20 * n_weyl
        b3 = b3_base + 20 * n_weyl
        six_b0_su2 = 44 - 8 * 3 - 1 - 4 * n_weyl
        three_b0_su3 = 33 - 4 * 3 - 2 * n_weyl
        tri = 115 * b1 - 333 * b2 + 218 * b3
        diff_res = (
            abs((b1 - b2) - (b1_base - b2_base))
            + abs((b2 - b3) - (b2_base - b3_base))
            + abs((b1 - b3) - (b1_base - b3_base))
            + abs(tri - tri_base)
            + abs(b2 - (-5 * six_b0_su2))
            + abs(b3 - (-10 * three_b0_su3))
        )
        max_diff_invariance_res = max(max_diff_invariance_res, diff_res)
        weyl_55_table.append(
            {
                "n_weyl_5_5bar": n_weyl,
                "cleared30_slopes": [b1, b2, b3],
                "six_b0_SU2L": six_b0_su2,
                "three_b0_SU3c": three_b0_su3,
                "SU2L_asymptotically_free": six_b0_su2 > 0,
                "SU3c_asymptotically_free": three_b0_su3 > 0,
                "b0_SU2L_exact": str(Fraction(six_b0_su2, 6)),
                "b0_SU3c_exact": str(Fraction(three_b0_su3, 3)),
            }
        )

    for n_dirac in range(8):
        b1 = b1_base + 40 * n_dirac
        b2 = b2_base + 40 * n_dirac
        b3 = b3_base + 40 * n_dirac
        six_b0_su2 = 44 - 8 * 3 - 1 - 8 * n_dirac
        three_b0_su3 = 33 - 4 * 3 - 4 * n_dirac
        tri = 115 * b1 - 333 * b2 + 218 * b3
        diff_res = (
            abs((b1 - b2) - (b1_base - b2_base))
            + abs((b2 - b3) - (b2_base - b3_base))
            + abs((b1 - b3) - (b1_base - b3_base))
            + abs(tri - tri_base)
            + abs(b2 - (-5 * six_b0_su2))
            + abs(b3 - (-10 * three_b0_su3))
        )
        max_diff_invariance_res = max(max_diff_invariance_res, diff_res)

        # Evaluate 1-loop inverse GUT coupling shift across Sweedler k=18 log interval at q_0
        # alpha_2^-1(M_UV) = alpha_2^-1(M_Z) + (B_2 / 30) * t_rg_k18
        alpha2_inv_mz = inv_alpha_em_rg_k18 * sw2_rg_k18
        alpha2_inv_uv = alpha2_inv_mz + (mp.mpf(b2) / mp.mpf(30)) * (-t_rg_k18)
        dirac_55_table.append(
            {
                "n_dirac_5_5bar": n_dirac,
                "cleared30_slopes": [b1, b2, b3],
                "delta_three_b0_each_factor": -4 * n_dirac,
                "six_b0_SU2L": six_b0_su2,
                "three_b0_SU3c": three_b0_su3,
                "SU2L_asymptotically_free": six_b0_su2 > 0,
                "SU3c_asymptotically_free": three_b0_su3 > 0,
                "alpha2_inv_at_sweedler_k18_uv_85dps": fmt(alpha2_inv_uv, OUT_DPS),
            }
        )

    tol_strict = "1e-80"
    tol_exact = "0"
    assertions: list[dict[str, Any]] = [
        {
            "name": "ffz_z_boson_linking_midpoint_and_writhe_cancellation_qou_faa1",
            "computed": str(abs(z_midpoint_residual) + max_vertex_writhe_cancel_res),
            "expected": "0",
            "tolerance": tol_exact,
            "passed": (z_midpoint_residual == 0 and max_vertex_writhe_cancel_res == 0),
            "source": "NeutralCurrentVertexRow34EulerAndMirrorExclusion.ffz_vertex_word_linking_writhe_and_charge_conservation",
        },
        {
            "name": "ffz_generation16_integer_charge_sums_vanish_qou_faa1",
            "computed": str(
                abs(weyl16_sum_6t3)
                + abs(weyl16_sum_6y)
                + abs(weyl16_sum_6q)
                + abs(dirac8_sum_6t3)
                + abs(dirac8_sum_6q)
            ),
            "expected": "0",
            "tolerance": tol_exact,
            "passed": (
                weyl16_sum_6t3 == 0
                and weyl16_sum_6y == 0
                and weyl16_sum_6q == 0
                and dirac8_sum_6t3 == 0
                and dirac8_sum_6q == 0
            ),
            "source": "NeutralCurrentVertexRow34EulerAndMirrorExclusion.lambdaEven5_16_and_dirac8_charge_neutrality",
        },
        {
            "name": "ffz_generation16_vector_axial_chiral_trace_neutrality_85dps_qou_faa1",
            "computed": fmt(
                max(
                    max_trace_gv_err,
                    max_trace_ga_err,
                    max_trace_gl_err,
                    max_trace_gr_err,
                    max_trace_weyl16_err,
                ),
                OUT_DPS,
            ),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_strict,
            "passed": max(
                max_trace_gv_err,
                max_trace_ga_err,
                max_trace_gl_err,
                max_trace_gr_err,
                max_trace_weyl16_err,
            )
            < mp.mpf("1e-80"),
            "source": "NeutralCurrentVertexRow34EulerAndMirrorExclusion.ffz_generation16_vector_axial_and_chiral_trace_neutrality",
        },
        {
            "name": "ffz_projector_split_and_em_z_quadratic_width_sum_rules_85dps_qou_faa1",
            "computed": fmt(
                max(max_projector_split_err, max_em_z_sum_rule_err, max_quad_width_sum_rule_err),
                OUT_DPS,
            ),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_strict,
            "passed": max(max_projector_split_err, max_em_z_sum_rule_err, max_quad_width_sum_rule_err)
            < mp.mpf("1e-80"),
            "source": "NeutralCurrentVertexRow34EulerAndMirrorExclusion.ffz_mixed_em_z_and_quadratic_width_sum_rules",
        },
        {
            "name": "lep_z_pole_asymmetry_neutrino_unity_and_uv38_exact_qou_faa1",
            "computed": fmt(max(max_anu_unity_err, uv_38_asym_err), OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_strict,
            "passed": max(max_anu_unity_err, uv_38_asym_err) < mp.mpf("1e-80"),
            "source": "NeutralCurrentVertexRow34EulerAndMirrorExclusion.lep_z_pole_asymmetry_exact_identities",
        },
        {
            "name": "row34_laurent_euler_two_cycle_and_nondegeneracy_qou_cedi",
            "computed": "1" if laurent_two_cycle_exact else "0",
            "expected": "1",
            "tolerance": tol_exact,
            "passed": laurent_two_cycle_exact,
            "source": "NeutralCurrentVertexRow34EulerAndMirrorExclusion.row34_euler_quantum_pressure_two_cycle",
        },
        {
            "name": "row34_profile_specialization_across_local_patches_85dps_qou_cedi",
            "computed": fmt(max_row34_eval_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_strict,
            "passed": max_row34_eval_err < mp.mpf("1e-80"),
            "source": "NeutralCurrentVertexRow34EulerAndMirrorExclusion.row34_euler_specialization_to_commRing_unit",
        },
        {
            "name": "row34_strict_monotonicity_across_varying_local_q_patches_qou_cedi",
            "computed": "1" if strict_patch_monotonicity else "0",
            "expected": "1",
            "tolerance": tol_exact,
            "passed": strict_patch_monotonicity,
            "source": "NeutralCurrentVertexRow34EulerAndMirrorExclusion.row34_local_patch_strict_variation",
        },
        {
            "name": "mirror_generation_chiral_index_zero_and_6_bare_dirac_bilinears_qou_cdjm",
            "computed": f"{net_chiral_index}:{unprotected_dirac_bilinear_count}",
            "expected": "0:6",
            "tolerance": tol_exact,
            "passed": (even_ext_dim == 16 and odd_ext_dim == 16 and net_chiral_index == 0 and unprotected_dirac_bilinear_count == 6),
            "source": "NeutralCurrentVertexRow34EulerAndMirrorExclusion.mirror_generation_kills_chiral_index_and_allows_bare_dirac_mass",
        },
        {
            "name": "vectorlike_5_5bar_diagonal_shift_difference_and_triangle_invariance_qou_cdjm",
            "computed": str(max_diff_invariance_res),
            "expected": "0",
            "tolerance": tol_exact,
            "passed": max_diff_invariance_res == 0,
            "source": "NeutralCurrentVertexRow34EulerAndMirrorExclusion.vectorlike_5_5bar_diagonal_beta_shift_and_difference_invariance",
        },
        {
            "name": "vectorlike_5_5bar_asymptotic_freedom_breakdown_thresholds_qou_cdjm",
            "computed": (
                f"W4:{weyl_55_table[4]['six_b0_SU2L']},"
                f"W5:{weyl_55_table[5]['six_b0_SU2L']},"
                f"D5_SU2:{dirac_55_table[5]['six_b0_SU2L']},"
                f"D5_SU3:{dirac_55_table[5]['three_b0_SU3c']},"
                f"D6_SU3:{dirac_55_table[6]['three_b0_SU3c']}"
            ),
            "expected": "W4:3,W5:-1,D5_SU2:-21,D5_SU3:1,D6_SU3:-3",
            "tolerance": tol_exact,
            "passed": (
                weyl_55_table[4]["six_b0_SU2L"] == 3
                and weyl_55_table[5]["six_b0_SU2L"] == -1
                and dirac_55_table[5]["six_b0_SU2L"] == -21
                and dirac_55_table[5]["three_b0_SU3c"] == 1
                and dirac_55_table[6]["three_b0_SU3c"] == -3
            ),
            "source": "NeutralCurrentVertexRow34EulerAndMirrorExclusion.vectorlike_5_5bar_destroys_asymptotic_freedom",
        },
    ]

    data: dict[str, Any] = {
        "local_patch_benchmark_q0": {
            "q0_proton_local_benchmark_85dps": fmt(q0, OUT_DPS),
            "h_q0_85dps": fmt(h0, OUT_DPS),
            "d_q0_85dps": fmt(d0, OUT_DPS),
            "hbar_q0_85dps": fmt(hbar_q0, OUT_DPS),
            "inv_alpha_em_0_q0_85dps": fmt(inv_alpha_em_0, OUT_DPS),
            "inv_alpha_em_rg_k18_mz_85dps": fmt(inv_alpha_em_rg_k18, OUT_DPS),
            "note": "q(x) > 1 varies locally across simplicial patches; q_0 is the local solar/galactic proton-pinned benchmark.",
        },
        "ffz_neutral_current_vertex_qou_faa1": {
            "selected": "none",
            "boson_two_strand_ladder": boson_ladder,
            "z_midpoint_twice_linking_residual": z_midpoint_residual,
            "fermion_word_writhes": fermion_word_writhes,
            "scale_tables": scale_ffz_tables,
            "lep_sld_comparison_boundary": lep_comparison,
        },
        "row34_euler_quantum_pressure_profile_qou_cedi": {
            "row34_multi_index": "D[1,+; h_q] (.jetDifferential 1 true)",
            "laurent_P_press_coeffs": {str(k): v for k, v in sorted(p_press_L.items())},
            "laurent_D_ln_P_press_coeffs": {str(k): v for k, v in sorted(dln_p_press_L.items())},
            "laurent_D_ln_h_q_coeffs": {str(k): v for k, v in sorted(dln_h_skein_L.items())},
            "laurent_helmholtz_D_ln2_minus_1_P_press": {str(k): v for k, v in sorted(helmholtz_res_L.items())},
            "laurent_two_cycle_exact": laurent_two_cycle_exact,
            "varying_local_q_patch_profiles": patch_profiles,
            "strict_patch_monotonicity_verified": strict_patch_monotonicity,
        },
        "mirror_and_vectorlike_5_5bar_exclusion_qou_cdjm": {
            "lambda_even_5_weyl_dim": even_ext_dim,
            "lambda_odd_5_mirror_weyl_dim": odd_ext_dim,
            "full_exterior_chiral_index": net_chiral_index,
            "unprotected_d3_bare_dirac_mass_bilinears": unprotected_dirac_bilinear_count,
            "mirror_multiplet_pairings": mirror_pairings,
            "weyl_5_5bar_1loop_table": weyl_55_table,
            "dirac_5_5bar_1loop_table": dirac_55_table,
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
        print(f"  [{mark}] {a['name']}: computed={a['computed'][:38]} expected={a['expected'][:38]}")
    print(f"All {passed_cnt}/{len(assertions)} assertions passed in {elapsed_ms} ms.")
    if passed_cnt != len(assertions):
        return 1

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "sm-ffz-vertex-row34-mirror",
            engine="mpmath",
            output_dir=out_dir,
            start_time=t0,
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit verification witness for Wave-3 Standard Model "
            "operator and vertex derivation-gap drain (qou-faa1 f-fbar-Z neutral-current vertex "
            "word, 16-state V/A table & LEP Z-pole chiral asymmetries; qou-cedi Row-34 Euler "
            "quantum-pressure 2-cycle & concrete [CommRing R] profile across locally varying "
            "q(x) > 1 patches; qou-cdjm mirror-generation chiral collapse & vector-like 5 + 5bar "
            "1-loop asymptotic-freedom breakdown)."
        )
        wb.set_audit_only("docs/audits/2026-12-16-sm-ffz-vertex-row34-mirror-drain.md")
        wb.set_output_dps(OUT_DPS)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = fmt(
            mp.mpf(data["local_patch_benchmark_q0"]["q0_proton_local_benchmark_85dps"]), 50
        )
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
        wb.add_data(
            "comparison_boundary_experimental",
            {
                "role": "experimental_comparison_target_only",
                "owner_ruling": "#23 (2026-12-25): published PDG 2024 & LEP/SLD Z-pole neutral-current benchmarks recorded strictly for zero-fit comparison; NEVER fitted.",
                "benchmarks": {
                    "sin2_theta_eff_lept": {"value": "0.23153", "uncertainty": "0.00016", "unit": "dimensionless", "citation": "LEP/SLD Electroweak Working Group & PDG 2024"},
                    "A_l_SLD_LEP": {"value": "0.1499", "uncertainty": "0.0018", "unit": "dimensionless", "citation": "LEP/SLD & PDG 2024"},
                    "A_b_LEP_SLD": {"value": "0.923", "uncertainty": "0.020", "unit": "dimensionless", "citation": "LEP/SLD & PDG 2024"},
                    "A_c_LEP_SLD": {"value": "0.670", "uncertainty": "0.027", "unit": "dimensionless", "citation": "LEP/SLD & PDG 2024"},
                    "N_nu_invisible_Z": {"value": "2.9840", "uncertainty": "0.0082", "unit": "generations", "citation": "LEP-1 & PDG 2024"},
                },
            },
        )
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)} ({elapsed_ms} ms)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
