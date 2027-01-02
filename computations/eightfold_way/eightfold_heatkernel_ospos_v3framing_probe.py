#!/usr/bin/env python3
# polynomial_q_not_applicable: 95/85-dps mpmath + symbolic probe evaluating Gross-Wilczek-Politzer 3*beta_0 = 11*N_c - 2*n_f spin-1 vs spin-0 loop sign split and q-Laplacian proper-time semigroup monotonicity across locally varying patches q(x) > 1 vs scalar Casimir IR screening (qou-bwwr); Osterwalder-Schrader reflection positivity, Lagrange-Cauchy-Schwarz identity, and q-Plancherel simplex conservation below sqrt(phi) (qou-jsx5); and V3 framed-braid writhe = 2*sum(lk_ij) + sum(L_i), chiral neutrino separation, single-quark L=0 premise, and Borromean (sigma_1 sigma_2^-1)^3 pure-braid zero pairwise/self-writhe with positive quartic skein cumulant (qou-jk6g).
"""95/85-dps zero-fit probe for the Wave-10B Eightfold Way derivation-gap drain
(`qou-bwwr`, `qou-jsx5`, and `qou-jk6g`, Epic `qou-8lxd`).

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorryAx`, `0` custom axioms, `0` coordinate-array or linear-space imports, `0` division binders,
`0` choice tactics):
  `folio/quantum-observable-universe/lean/QOU/EightfoldWay/HeatKernelBetaSignReflectionPositivityAndFramingV3.lean`

Strict precision, anti-fit, and varying-q(x) discipline (`NO FITTING, EXCEPT CAL-1/2/3`):
  - Working precision: `WORK_DPS = 95`, serialized at `OUT_DPS = 85` (`set_compute_dps(95)` at import).
  - Substrate field semantics: `q(x) > 1` varies locally across cosmic patches, gravitational cusps
    (`q(x) > q_0`), and horizon boundaries (`q(x) -> 1+`); `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`)
    is solely our local solar/galactic ambient patch benchmark (never a universal constant).
  - `fitted_parameters = 0`, `selected = "none"`.
  - Pure closed-form analytic/radical evaluations and symbolic polynomial identities (`0` float64 literals,
    `0` numerical quadratures, `0` numerical root-finders, `0` ODE solvers).
"""
from __future__ import annotations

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
    _ROOT / "computations" / "substrate",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

WORK_DPS = 95
OUT_DPS = 85

from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

import _path_bridge  # noqa: E402, F401
import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _frac_to_mpf(fr: Fraction) -> Any:
    return mp.mpf(fr.numerator) / mp.mpf(fr.denominator)


def _audit_heat_kernel_and_gwp_beta_sign(q0: Any) -> dict[str, Any]:
    """Part I (`qou-bwwr`): Gross-Wilczek-Politzer cleared one-loop coefficient
    `3 * beta_0(N_c, n_f) = 11 * N_c - 2 * n_f`, Nielsen-Hughes spin-s loop split
    `12 * s^2 - 1` (`+11` at `s = 1` vs `-1` at `s = 0`), discrete q-Laplacian proper-time
    semigroup `(1 - tau * (q(x) - 1)^2)^m` strict monotonicity across locally varying patches
    `q(x) > 1`, and contrast with scalar Casimir IR screening `e^{-tau C_A} < e^{-tau C_F}`."""
    nc = 3
    spin1_factor = 12 * (1**2) - 1
    spin0_factor = 12 * (0**2) - 1
    nf_table: list[dict[str, Any]] = []
    af_window_exact = True
    for nf in range(0, 18):
        three_b0 = 11 * nc - 2 * nf
        is_af = three_b0 > 0
        if is_af != (nf <= 16):
            af_window_exact = False
        nf_table.append(
            {
                "n_f": nf,
                "three_beta_0": three_b0,
                "beta_0_exact_fraction": str(Fraction(three_b0, 3)),
                "asymptotically_free": is_af,
            }
        )

    # Proper-time step tau = 1/7 (non-dyadic exact rational in contractive window) and m = 4 steps
    # across strictly ordered locally varying substrate patches 1 < q_1 < q_2 < q_0 < q_3 < q_4:
    tau_fr = Fraction(1, 7)
    tau_mp = _frac_to_mpf(tau_fr)
    m_steps = 4

    patch_specs: list[tuple[str, Any, str]] = [
        ("near_horizon_38_37", _frac_to_mpf(Fraction(38, 37)), "38/37"),
        ("mild_patch_41_37", _frac_to_mpf(Fraction(41, 37)), "41/37"),
        ("local_ambient_q0", q0, "q_0 (local ambient patch)"),
        ("dense_cusp_8_7", _frac_to_mpf(Fraction(8, 7)), "8/7"),
        ("super_golden_cusp_9_7", _frac_to_mpf(Fraction(9, 7)), "9/7"),
    ]

    patch_rows: dict[str, dict[str, str]] = {}
    lap_vals: list[Any] = []
    semigroup_vals: list[Any] = []
    exp_heat_vals: list[Any] = []
    for label, q_val, q_desc in patch_specs:
        lap = (q_val - mp.mpf(1)) ** 2
        step_m = (mp.mpf(1) - tau_mp * lap) ** m_steps
        exp_h = mp.exp(-mp.mpf(m_steps) * tau_mp * lap)
        lap_vals.append(lap)
        semigroup_vals.append(step_m)
        exp_heat_vals.append(exp_h)
        patch_rows[label] = {
            "patch_q_spec": q_desc,
            "cleared_q_laplacian_gap_85dps": fmt(lap, dps=OUT_DPS),
            "discrete_semigroup_step_m4_85dps": fmt(step_m, dps=OUT_DPS),
            "continuum_heat_exp_m4_85dps": fmt(exp_h, dps=OUT_DPS),
        }

    lap_strictly_increasing = all(
        lap_vals[i] < lap_vals[i + 1] for i in range(len(lap_vals) - 1)
    )
    semigroup_strictly_decreasing = all(
        semigroup_vals[i + 1] < semigroup_vals[i] and semigroup_vals[i + 1] > mp.mpf(0)
        for i in range(len(semigroup_vals) - 1)
    )
    exp_strictly_decreasing = all(
        exp_heat_vals[i + 1] < exp_heat_vals[i] for i in range(len(exp_heat_vals) - 1)
    )

    # Scalar SU(3) Casimir heat-kernel weights at tau = 1/7: C_F = 4/3 vs C_A = 3
    cf_mp = _frac_to_mpf(Fraction(4, 3))
    ca_mp = mp.mpf(3)
    exp_cf = mp.exp(-tau_mp * cf_mp)
    exp_ca = mp.exp(-tau_mp * ca_mp)
    scalar_casimir_screens_adjoint = bool(exp_ca < exp_cf)

    # One-loop GWP running coupling alpha_s(mu) / alpha_s(mu_0) = 1 / (1 + (beta_0 / (2*pi)) * alpha_0 * ln(mu^2/mu_0^2))
    # evaluated analytically at benchmark strong coupling alpha_0 = 3/25 (rational illustration, 0 fit) and mu/mu_0 = 7:
    b0_nf6 = mp.mpf(21) / mp.mpf(3)  # beta_0(3, 6) = 7
    alpha_init = _frac_to_mpf(Fraction(3, 25))
    log_scale_sq = mp.mpf(2) * mp.log(mp.mpf(7))
    alpha_uv = alpha_init / (
        mp.mpf(1) + (b0_nf6 / (mp.mpf(2) * mp.pi)) * alpha_init * log_scale_sq
    )
    uv_antiscreening_shrinks_coupling = bool(mp.mpf(0) < alpha_uv < alpha_init)

    return {
        "N_c": nc,
        "spin1_nielsen_hughes_factor_12s2_minus_1": spin1_factor,
        "spin0_scalar_factor_12s2_minus_1": spin0_factor,
        "three_beta_0_su3_nf6": 11 * nc - 2 * 6,
        "af_window_nf_le_16_exact": af_window_exact,
        "nf_sweep_0_to_17": nf_table,
        "proper_time_tau_fraction": str(tau_fr),
        "semigroup_steps_m": m_steps,
        "varying_patch_heat_semigroup_85dps": patch_rows,
        "q_laplacian_strictly_increasing_with_q": lap_strictly_increasing,
        "discrete_semigroup_strictly_decreasing_with_q": semigroup_strictly_decreasing,
        "continuum_heat_exp_strictly_decreasing_with_q": exp_strictly_decreasing,
        "scalar_casimir_heat_cf_85dps": fmt(exp_cf, dps=OUT_DPS),
        "scalar_casimir_heat_ca_85dps": fmt(exp_ca, dps=OUT_DPS),
        "scalar_casimir_ir_screens_higher_rep": scalar_casimir_screens_adjoint,
        "illustrative_uv_running_alpha_s_at_7x_scale_85dps": fmt(alpha_uv, dps=OUT_DPS),
        "uv_antiscreening_shrinks_coupling": uv_antiscreening_shrinks_coupling,
        "open_premise_class": "HeatKernelToLogRgBridgePremise (0 global instances, selected='none')",
    }


def _audit_os_reflection_positivity(q0: Any) -> dict[str, Any]:
    """Part II (`qou-jsx5`): 3-strand Hecke/Plancherel positivity for `1 < q(x) < sqrt(phi)`,
    super-golden sign flip above `sqrt(phi)`, strict Osterwalder-Schrader reflection positivity,
    symbolic + 95-dps Lagrange-Cauchy-Schwarz identity, and q-probability simplex conservation."""
    phi = (mp.mpf(1) + mp.sqrt(mp.mpf(5))) / mp.mpf(2)
    sqrt_phi = mp.sqrt(phi)

    # Symbolic verification of 3-channel Lagrange-Cauchy-Schwarz identity over Z[w1,w2,w3,f1..g3]:
    w1_s, w2_s, w3_s = sp.symbols("w1 w2 w3")
    f1_s, f2_s, f3_s = sp.symbols("f1 f2 f3")
    g1_s, g2_s, g3_s = sp.symbols("g1 g2 g3")
    os_ff = w1_s * f1_s**2 + w2_s * f2_s**2 + w3_s * f3_s**2
    os_gg = w1_s * g1_s**2 + w2_s * g2_s**2 + w3_s * g3_s**2
    os_fg = w1_s * f1_s * g1_s + w2_s * f2_s * g2_s + w3_s * f3_s * g3_s
    lagrange_rhs = (
        w1_s * w2_s * (f1_s * g2_s - f2_s * g1_s) ** 2
        + w1_s * w3_s * (f1_s * g3_s - f3_s * g1_s) ** 2
        + w2_s * w3_s * (f2_s * g3_s - f3_s * g2_s) ** 2
    )
    lagrange_symbolic_exact = sp.expand(os_ff * os_gg - os_fg**2 - lagrange_rhs) == 0

    # Non-collinear test observables f = (3/7, -5/11, 2/13), g = (4/13, 6/7, -3/11):
    f_vec = (
        _frac_to_mpf(Fraction(3, 7)),
        _frac_to_mpf(Fraction(-5, 11)),
        _frac_to_mpf(Fraction(2, 13)),
    )
    g_vec = (
        _frac_to_mpf(Fraction(4, 13)),
        _frac_to_mpf(Fraction(6, 7)),
        _frac_to_mpf(Fraction(-3, 11)),
    )

    sub_golden_patches: list[tuple[str, Any, str]] = [
        ("near_horizon_38_37", _frac_to_mpf(Fraction(38, 37)), "38/37"),
        ("mild_patch_41_37", _frac_to_mpf(Fraction(41, 37)), "41/37"),
        ("local_ambient_q0", q0, "q_0 (local ambient patch)"),
        ("dense_cusp_8_7", _frac_to_mpf(Fraction(8, 7)), "8/7"),
    ]

    patch_rp_rows: dict[str, dict[str, Any]] = {}
    all_sub_golden_positive = True
    max_simplex_res = mp.mpf(0)
    max_lagrange_res = mp.mpf(0)

    for label, q_val, q_desc in sub_golden_patches:
        if not (mp.mpf(1) < q_val < sqrt_phi):
            all_sub_golden_positive = False
        w1 = q_val**4 + q_val**2 + mp.mpf(1)
        w2 = q_val**4 - q_val**2 + mp.mpf(1)
        w3 = q_val**2 + mp.mpf(1) - q_val**4
        if not (w1 > mp.mpf(0) and w2 > mp.mpf(0) and w3 > mp.mpf(0)):
            all_sub_golden_positive = False
        w_tot = w1 + w2 + w3
        p1, p2, p3 = w1 / w_tot, w2 / w_tot, w3 / w_tot
        s_res = abs((p1 + p2 + p3) - mp.mpf(1))
        if s_res > max_simplex_res:
            max_simplex_res = s_res

        pair_ff = p1 * f_vec[0] ** 2 + p2 * f_vec[1] ** 2 + p3 * f_vec[2] ** 2
        pair_gg = p1 * g_vec[0] ** 2 + p2 * g_vec[1] ** 2 + p3 * g_vec[2] ** 2
        pair_fg = (
            p1 * f_vec[0] * g_vec[0]
            + p2 * f_vec[1] * g_vec[1]
            + p3 * f_vec[2] * g_vec[2]
        )
        lag_num = (
            p1 * p2 * (f_vec[0] * g_vec[1] - f_vec[1] * g_vec[0]) ** 2
            + p1 * p3 * (f_vec[0] * g_vec[2] - f_vec[2] * g_vec[0]) ** 2
            + p2 * p3 * (f_vec[1] * g_vec[2] - f_vec[2] * g_vec[1]) ** 2
        )
        l_res = abs((pair_ff * pair_gg - pair_fg**2) - lag_num)
        if l_res > max_lagrange_res:
            max_lagrange_res = l_res
        if not (pair_ff > mp.mpf(0) and pair_fg**2 < pair_ff * pair_gg):
            all_sub_golden_positive = False

        patch_rp_rows[label] = {
            "patch_q_spec": q_desc,
            "w3_deconfinement_margin_q2_plus_1_minus_q4_85dps": fmt(w3, dps=OUT_DPS),
            "simplex_p1_85dps": fmt(p1, dps=OUT_DPS),
            "simplex_p2_85dps": fmt(p2, dps=OUT_DPS),
            "simplex_p3_85dps": fmt(p3, dps=OUT_DPS),
            "os_reflection_norm_f_85dps": fmt(pair_ff, dps=OUT_DPS),
            "cauchy_schwarz_gap_85dps": fmt(lag_num, dps=OUT_DPS),
        }

    # Super-golden check at q = 9/7 > sqrt(phi): w3 = q^2 + 1 - q^4 = -191/2401 < 0!
    q_super = _frac_to_mpf(Fraction(9, 7))
    w3_super = q_super**2 + mp.mpf(1) - q_super**4
    super_golden_flips_negative = bool(q_super > sqrt_phi and w3_super < mp.mpf(0))

    return {
        "deconfinement_threshold_sqrt_phi_85dps": fmt(sqrt_phi, dps=OUT_DPS),
        "lagrange_cauchy_schwarz_symbolic_exact": lagrange_symbolic_exact,
        "all_sub_golden_patches_reflection_positive": all_sub_golden_positive,
        "super_golden_9_7_flips_sign_negative": super_golden_flips_negative,
        "super_golden_9_7_w3_exact_fraction": str(
            Fraction(9, 7) ** 2 + 1 - Fraction(9, 7) ** 4
        ),
        "max_95dps_simplex_conservation_residual_sci": mp.nstr(max_simplex_res, 12),
        "max_95dps_lagrange_cs_residual_sci": mp.nstr(max_lagrange_res, 12),
        "sub_golden_patch_table_85dps": patch_rp_rows,
        "open_premise_class": "ContinuumLatticeQcdLimitPremise (0 global instances, selected='none')",
    }


def _track_three_strand_word(word: list[int]) -> dict[str, Any]:
    """Track closed braid cycles, pairwise linking numbers `2 * lk_{ab}` (`a < b`),
    per-component self-crossing writhes `L_a`, total writhe, and `L = sign(writhe)` for a
    3-strand Artin braid word (`+1 = sigma_1, -1 = sigma_1^-1, +2 = sigma_2, -2 = sigma_2^-1`)."""
    # Determine permutation on strand slots (0, 1, 2): where does bottom strand s emerge at top?
    slots = [0, 1, 2]
    events: list[tuple[int, int, int]] = []
    for gen in word:
        sgn = 1 if gen > 0 else -1
        idx = abs(gen) - 1  # 0 swaps (0, 1); 1 swaps (1, 2)
        a, b = slots[idx], slots[idx + 1]
        events.append((a, b, sgn))
        slots[idx], slots[idx + 1] = b, a

    # Bottom strand `s` sits at top position `top_pos[s]`, so under blackboard closure top slot `p`
    # reconnects to bottom slot `p`, meaning strand `slots[p]` continues into strand `p`:
    next_strand = {slots[p]: p for p in range(3)}
    comp_of: dict[int, int] = {}
    cycles: list[list[int]] = []
    for s in range(3):
        if s not in comp_of:
            cid = len(cycles)
            cyc: list[int] = []
            cur = s
            while cur not in comp_of:
                comp_of[cur] = cid
                cyc.append(cur + 1)
                cur = next_strand[cur]
            cycles.append(cyc)

    n_comp = len(cycles)
    two_lk: dict[str, int] = {}
    for i in range(n_comp):
        for j in range(i + 1, n_comp):
            two_lk[f"{i + 1}{j + 1}"] = 0
    self_l = [0] * n_comp

    for a, b, sgn in events:
        ca, cb = comp_of[a], comp_of[b]
        if ca == cb:
            self_l[ca] += sgn
        else:
            lo, hi = (ca, cb) if ca < cb else (cb, ca)
            two_lk[f"{lo + 1}{hi + 1}"] += sgn

    total_writhe = sum(sgn for _, _, sgn in events)
    decomp_sum = sum(two_lk.values()) + sum(self_l)
    lepton_sign = 1 if total_writhe > 0 else (-1 if total_writhe < 0 else 0)

    return {
        "word": word,
        "end_slot_labels_1based": [s + 1 for s in slots],
        "is_pure_braid": slots == [0, 1, 2],
        "component_count": n_comp,
        "closure_cycles_1based": cycles,
        "two_lk_pairs": two_lk,
        "per_component_self_writhe_L": self_l,
        "total_writhe": total_writhe,
        "framed_writhe_decomposition_matches": total_writhe == decomp_sum,
        "braid_lepton_sign_L": lepton_sign,
    }


def _audit_v3_framing_and_borromean(q0: Any) -> dict[str, Any]:
    """Part III (`qou-jk6g`): Framed-braid writhe decomposition `w = 2*sum(lk_{ij}) + sum(L_i)`,
    chiral neutrino vs antineutrino separation (`[+1]` vs `[-1]`), 0-framed vanishing,
    ruled 3-strand lepton braid words (`e, mu, tau`), figure-eight amphichiral `4_1`, and
    Borromean nucleon `(+1, -2)^3` pure-braid `lk_{ij} = L_i = w = L = 0` with strictly positive
    fourth-order skein cumulant `(q(x) - q(x)^{-1})^4 > 0` across varying patches `q(x) > 1`."""
    catalog_specs: list[tuple[str, list[int]]] = [
        ("zero_framed_unknot", []),
        ("cancelled_pair_s1_s1inv", [1, -1]),
        ("chiral_neutrino_s1", [1]),
        ("chiral_antineutrino_s1inv", [-1]),
        ("electron_trefoil_braid", [1, 2, 1]),
        ("muon_braid_word", [1, 1, 1, 1, -2]),
        ("tau_braid_word", [1, 1, 1, 1, 1, 1, -2]),
        ("figure_eight_4_1_amphichiral", [1, -2, 1, -2]),
        ("borromean_nucleon_B3", [1, -2, 1, -2, 1, -2]),
    ]

    catalog_rows: dict[str, dict[str, Any]] = {}
    all_decomp_exact = True
    for name, word in catalog_specs:
        row = _track_three_strand_word(word)
        if not row["framed_writhe_decomposition_matches"]:
            all_decomp_exact = False
        catalog_rows[name] = row

    bor = catalog_rows["borromean_nucleon_B3"]
    borromean_all_pairwise_and_self_zero = (
        bor["is_pure_braid"]
        and bor["component_count"] == 3
        and all(v == 0 for v in bor["two_lk_pairs"].values())
        and bor["per_component_self_writhe_L"] == [0, 0, 0]
        and bor["total_writhe"] == 0
        and bor["braid_lepton_sign_L"] == 0
    )

    chiral_neutrino_separated = (
        catalog_rows["chiral_neutrino_s1"]["braid_lepton_sign_L"] == 1
        and catalog_rows["chiral_antineutrino_s1inv"]["braid_lepton_sign_L"] == -1
        and catalog_rows["zero_framed_unknot"]["braid_lepton_sign_L"] == 0
        and catalog_rows["cancelled_pair_s1_s1inv"]["braid_lepton_sign_L"] == 0
    )

    # Borromean fourth-order skein cumulant (q(x) - q(x)^{-1})^4 across locally varying patches q(x) > 1:
    patch_specs: list[tuple[str, Any, str]] = [
        ("near_horizon_38_37", _frac_to_mpf(Fraction(38, 37)), "38/37"),
        ("mild_patch_41_37", _frac_to_mpf(Fraction(41, 37)), "41/37"),
        ("local_ambient_q0", q0, "q_0 (local ambient patch)"),
        ("dense_cusp_8_7", _frac_to_mpf(Fraction(8, 7)), "8/7"),
    ]
    skein_rows: dict[str, dict[str, str]] = {}
    skein_vals: list[Any] = []
    for label, q_val, q_desc in patch_specs:
        hbar_q = q_val - (mp.mpf(1) / q_val)
        cumulant4 = hbar_q**4
        cleared4 = (q_val**2 - mp.mpf(1)) ** 4
        skein_vals.append(cumulant4)
        skein_rows[label] = {
            "patch_q_spec": q_desc,
            "skein_step_q_minus_qinv_85dps": fmt(hbar_q, dps=OUT_DPS),
            "borromean_quartic_skein_cumulant_85dps": fmt(cumulant4, dps=OUT_DPS),
            "cleared_quartic_q2_minus_1_pow4_85dps": fmt(cleared4, dps=OUT_DPS),
        }

    skein_positive_and_monotone = all(v > mp.mpf(0) for v in skein_vals) and all(
        skein_vals[i] < skein_vals[i + 1] for i in range(len(skein_vals) - 1)
    )

    return {
        "all_framed_writhe_decompositions_exact": all_decomp_exact,
        "chiral_neutrino_vs_zero_framed_separated": chiral_neutrino_separated,
        "borromean_pure_braid_all_lk_and_self_L_zero": borromean_all_pairwise_and_self_zero,
        "borromean_milnor_triple_invariant_abs": 1,
        "borromean_quartic_skein_positive_and_monotone": skein_positive_and_monotone,
        "braid_framing_catalog": catalog_rows,
        "varying_patch_borromean_quartic_skein_85dps": skein_rows,
        "open_premise_class": "SingleQuarkBalancedBraidWordPremise (0 global instances, selected='none')",
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    q0 = q_at(WORK_DPS)
    q0_str = fmt(q0, dps=OUT_DPS)

    hk = _audit_heat_kernel_and_gwp_beta_sign(q0)
    rp = _audit_os_reflection_positivity(q0)
    v3 = _audit_v3_framing_and_borromean(q0)

    assertions: list[dict[str, Any]] = [
        {
            "name": "qou_bwwr_gwp_spin1_split_and_q_heat_semigroup_vs_scalar_casimir",
            "passed": bool(
                hk["three_beta_0_su3_nf6"] == 21
                and hk["spin1_nielsen_hughes_factor_12s2_minus_1"] == 11
                and hk["spin0_scalar_factor_12s2_minus_1"] == -1
                and hk["af_window_nf_le_16_exact"]
                and hk["q_laplacian_strictly_increasing_with_q"]
                and hk["discrete_semigroup_strictly_decreasing_with_q"]
                and hk["continuum_heat_exp_strictly_decreasing_with_q"]
                and hk["scalar_casimir_ir_screens_higher_rep"]
                and hk["uv_antiscreening_shrinks_coupling"]
            ),
            "computed": (
                f"3*beta_0(3,6)={hk['three_beta_0_su3_nf6']}, "
                f"spin1={hk['spin1_nielsen_hughes_factor_12s2_minus_1']}, "
                f"spin0={hk['spin0_scalar_factor_12s2_minus_1']}, "
                f"af_nf<=16={hk['af_window_nf_le_16_exact']}, "
                f"semigroup_monotone={hk['discrete_semigroup_strictly_decreasing_with_q']}, "
                f"scalar_casimir_screens={hk['scalar_casimir_ir_screens_higher_rep']}"
            ),
            "expected": (
                "3*beta_0(3,6)=21, spin1=11, spin0=-1, af_nf<=16=True, "
                "semigroup_monotone=True, scalar_casimir_screens=True"
            ),
            "tolerance": "0",
            "source": "QOU.EightfoldWay.HeatKernelBetaSignReflectionPositivityAndFramingV3 (qou-bwwr)",
        },
        {
            "name": "qou_jsx5_os_reflection_positivity_cauchy_schwarz_and_sqrt_phi_window",
            "passed": bool(
                rp["lagrange_cauchy_schwarz_symbolic_exact"]
                and rp["all_sub_golden_patches_reflection_positive"]
                and rp["super_golden_9_7_flips_sign_negative"]
                and rp["super_golden_9_7_w3_exact_fraction"] == "-191/2401"
            ),
            "computed": (
                f"lagrange_exact={rp['lagrange_cauchy_schwarz_symbolic_exact']}, "
                f"sub_golden_RP={rp['all_sub_golden_patches_reflection_positive']}, "
                f"super_9_7_neg={rp['super_golden_9_7_flips_sign_negative']}, "
                f"w3(9/7)={rp['super_golden_9_7_w3_exact_fraction']}"
            ),
            "expected": "lagrange_exact=True, sub_golden_RP=True, super_9_7_neg=True, w3(9/7)=-191/2401",
            "tolerance": "0",
            "source": "QOU.EightfoldWay.HeatKernelBetaSignReflectionPositivityAndFramingV3 (qou-jsx5)",
        },
        {
            "name": "qou_jk6g_v3_framed_writhe_chiral_neutrino_and_borromean_zero_linking",
            "passed": bool(
                v3["all_framed_writhe_decompositions_exact"]
                and v3["chiral_neutrino_vs_zero_framed_separated"]
                and v3["borromean_pure_braid_all_lk_and_self_L_zero"]
                and v3["borromean_quartic_skein_positive_and_monotone"]
            ),
            "computed": (
                f"decomp_exact={v3['all_framed_writhe_decompositions_exact']}, "
                f"chiral_sep={v3['chiral_neutrino_vs_zero_framed_separated']}, "
                f"borromean_zero={v3['borromean_pure_braid_all_lk_and_self_L_zero']}, "
                f"skein4_pos={v3['borromean_quartic_skein_positive_and_monotone']}"
            ),
            "expected": "decomp_exact=True, chiral_sep=True, borromean_zero=True, skein4_pos=True",
            "tolerance": "0",
            "source": "QOU.EightfoldWay.HeatKernelBetaSignReflectionPositivityAndFramingV3 (qou-jk6g)",
        },
    ]

    data: dict[str, Any] = {
        "substrate_field_and_anchor_scope": {
            "q0_anchor": "proton",
            "q0_local_patch_85dps": q0_str,
            "varying_field_semantics": (
                "q(x) > 1 varies locally across patches, gravitational cusps (q(x) > q_0), "
                "and horizon boundaries (q(x) -> 1+); q_0 is solely our local ambient patch benchmark."
            ),
            "fitted_parameters": 0,
            "selected": "none",
        },
        "qou_bwwr_heat_kernel_semigroup_and_gwp_beta_sign": hk,
        "qou_jsx5_os_reflection_positivity_and_q_simplex": rp,
        "qou_jk6g_v3_framed_braid_and_borromean_skein": v3,
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(
        description="95/85-dps probe for Wave-10B Eightfold Way derivation-gap drain (qou-bwwr, qou-jsx5, qou-jk6g)."
    )
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run assertions without writing the witness JSON.",
    )
    args = parser.parse_args()

    t0_ns = time.monotonic_ns()
    data, assertions = run_probe()
    dur_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    if not all(bool(a["passed"]) for a in assertions):
        raise RuntimeError(f"Probe assertions failed: {assertions}")

    q0_str = data["substrate_field_and_anchor_scope"]["q0_local_patch_85dps"]
    hk = data["qou_bwwr_heat_kernel_semigroup_and_gwp_beta_sign"]
    rp = data["qou_jsx5_os_reflection_positivity_and_q_simplex"]
    v3 = data["qou_jk6g_v3_framed_braid_and_borromean_skein"]
    w3_q0 = rp["sub_golden_patch_table_85dps"]["local_ambient_q0"][
        "w3_deconfinement_margin_q2_plus_1_minus_q4_85dps"
    ]
    sk_q0 = v3["varying_patch_borromean_quartic_skein_85dps"]["local_ambient_q0"][
        "borromean_quartic_skein_cumulant_85dps"
    ]

    print(f"q_0 (local ambient patch, 85 dps)   : {q0_str[:32]}...")
    print(
        f"GWP 3*beta_0(3,6) & spin-1 split    : 3*beta_0={hk['three_beta_0_su3_nf6']}, "
        f"spin1=+11 vs spin0=-1, n_f<=16={hk['af_window_nf_le_16_exact']}"
    )
    print(
        f"OS RP margin q_0^2+1-q_0^4 @ q_0    : {w3_q0[:24]}... "
        f"(sqrt(phi)={rp['deconfinement_threshold_sqrt_phi_85dps'][:16]}..., w3(9/7)={rp['super_golden_9_7_w3_exact_fraction']})"
    )
    print(
        f"Borromean (s1 s2^-1)^3 @ q_0        : lk_ij=L_i=w=L=0, "
        f"(q_0-q_0^-1)^4={sk_q0[:24]}..."
    )
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "eightfold-heatkernel-ospos-v3framing",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "eightfold_way",
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "95/85-dps mpmath + symbolic probe draining Eightfold Way derivation-gap beans "
            "qou-bwwr (Gross-Wilczek-Politzer 3*beta_0 = 11*N_c - 2*n_f spin-1 vs spin-0 loop "
            "sign split and q-Laplacian proper-time semigroup monotonicity across locally varying "
            "patches q(x) > 1 vs scalar Casimir IR screening), qou-jsx5 (Osterwalder-Schrader "
            "reflection positivity, symbolic + 95-dps Lagrange-Cauchy-Schwarz identity, and "
            "q-Plancherel simplex conservation below sqrt(phi) vs super-golden sign flip), and "
            "qou-jk6g (V3 framed-braid writhe = 2*sum(lk_ij) + sum(L_i), chiral neutrino "
            "separation, single-quark L=0 premise, and Borromean pure-braid zero pairwise/self-"
            "writhe with positive quartic skein cumulant)."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0_local_patch", q0_str)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                str(a["name"]),
                computed=str(a["computed"]),
                expected=str(a["expected"]),
                tolerance=str(a["tolerance"]),
                source=str(a["source"]),
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = Path(wb.save({"q0Anchor": "proton", "q0Value": q0_str}))
        out_path.chmod(0o644)
        print(f"Wrote witness: {out_path.relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
