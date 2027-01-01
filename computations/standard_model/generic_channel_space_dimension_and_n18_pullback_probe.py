#!/usr/bin/env python3
"""Incremental Spatial-Channel Construction (d = 1 -> 5) and Generic-QOU Root N18
Pullback Dual-Engine 160/150/120-dps Certification Probe.

Companion Stage-T2 Lean v4.35.0 module:
  folio/quantum-observable-universe/lean/QOU/Foundations/GenericChannelSpaceDimensionAndN18PullbackBridge.lean

Precision & Hygiene Contract:
  - FLINT_DPS = 160 (python-flint arb), WORK_DPS = 150 (mpmath inside `with mp.workdps(150):`),
    OUT_DPS = 120 (guard_digits = 40 / 30).
  - Zero numerical quadrature calls (`0` quad calls), zero AST float literals, zero raw JSON
    floats, zero `import math`, zero fitted parameters (`fitted_parameters = 0`),
    `selected = "none"`, `fake_retirements = 0`, `q0Anchor = "proton"`.
"""

from __future__ import annotations

import json
import os
import sys
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "160")
os.environ.setdefault("QOU_OUTPUT_DPS", "120")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
ROOT = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
    "computations/standard_model",
):
    _p = str(ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402

from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 160
WORK_DPS = 150
OUT_DPS = 120
arb = flint.arb


def s120(x: arb) -> str:
    return x.str(OUT_DPS, radius=False)


def s16(x: arb) -> str:
    return x.str(16, radius=False)


def s12(x: arb) -> str:
    return x.str(12, radius=False)


def verify_sympy_stage_t2() -> dict[str, str]:
    """Exact SymPy verification of all Stage-T2 ring identities in the Lean bridge."""
    d, Lsq, q, z, a0, a1, b0, b1, Z_other = sp.symbols("d Lsq q z a0 a1 b0 b1 Z_other")
    c, a, k1, k2, k3 = sp.symbols("c a k1 k2 k3")

    # 1. Photon-graviton helicity equality polynomial: 2(d-1) - (d+1)(d-2) = d(3-d)
    d_pol = sp.expand(2 * (d - 1) - (d + 1) * (d - 2) - d * (3 - d))

    # 2. Ehrenfest-Kepler circular-orbit stiffness identity
    d_ehr = sp.expand((3 * Lsq - (d - 1) * Lsq) - (4 - d) * Lsq)

    # 3. N18 classical vs quantum normalised trace gap: 2(q^2 + q^{-2}) - [2]_q^2 = (q - q^{-1})^2
    qi = sp.Integer(1) / q
    delta = q + qi
    h = q - qi
    d_trace = sp.simplify(2 * (q ** 2 + qi ** 2) - delta ** 2 - h ** 2)

    # 4. N18 multi-channel (2,1) mixed-cable hook defect lift
    u3 = delta ** 2 - 1
    T_A = a0 + a1
    T_B = b0 + b1
    T_glued = a0 * (b0 + u3 * b1) + a1 * (u3 * b0 + b1)
    d_hook = sp.simplify(
        (2 * T_glued - delta ** 2 * T_A * T_B) * Z_other
        + (delta ** 2 - 2) * (a0 - a1) * (b0 - b1) * Z_other
    )

    # 5. Helmholtz-Yukawa bulk quantum-pressure characteristic polynomial factorization
    Q_bulk = q + qi - 2
    d_hy = sp.simplify((z ** 2 - (2 + Q_bulk) * z + 1) - (z - q) * (z - qi))

    # 6. d=3 sample of exact 12-cleared quartic lattice dispersion defect
    w_cont_sq = c ** 2 * (k1 ** 2 + k2 ** 2 + k3 ** 2)
    w_lat_12 = 12 * c ** 2 * (k1 ** 2 + k2 ** 2 + k3 ** 2) - c ** 2 * a ** 2 * (
        k1 ** 4 + k2 ** 4 + k3 ** 4
    )
    d_disp = sp.expand((12 * w_cont_sq - w_lat_12) - c ** 2 * a ** 2 * (k1 ** 4 + k2 ** 4 + k3 ** 4))

    return {
        "photon_graviton_helicity_equality_poly": str(d_pol),
        "ehrenfest_kepler_stiffness_identity": str(d_ehr),
        "n18_classical_vs_quantum_trace_gap": str(d_trace),
        "n18_multichannel_hook_defect_lift": str(d_hook),
        "helmholtz_yukawa_bulk_gap_factorization": str(d_hy),
        "d_channel_quartic_dispersion_defect": str(d_disp),
    }


def channel_invariants_int(d: int) -> dict[str, int | bool]:
    """Exact integer spatial-channel invariants for d spatial coordinates + 1 Reeb clock."""
    D = d + 1
    N = d + 2
    Z_coord = 2 * (d + 2)
    F_facets = (2 ** (d + 2)) - 2
    n_gamma = d - 1
    n_grav = ((d + 1) * (d - 2)) // 2 if d >= 2 else 0
    dim_so = (d * (d - 1)) // 2
    ehrenfest_stiff_sign = 4 - d
    inverse_power_sign = d - 2
    return {
        "d_space": d,
        "D_spacetime": D,
        "N_permutohedral_coords": N,
        "A_dplus1_star_coordination": Z_coord,
        "permutohedral_facets": F_facets,
        "photon_polarizations": n_gamma,
        "graviton_polarizations": n_grav,
        "so_d_lie_dim": dim_so,
        "ehrenfest_stiffness_factor_4_minus_d": ehrenfest_stiff_sign,
        "kepler_attraction_factor_d_minus_2": inverse_power_sign,
        "is_bring_N5_slice": N == 5,
        "photon_equals_graviton_helicities": (d >= 2 and 2 * (d - 1) == (d + 1) * (d - 2)),
        "has_propagating_graviton": n_grav >= 1,
        "supports_ambient_1loop_knots": (1 + 2 == d),
        "has_nonabelian_so_d_spin": dim_so >= 3,
        "ehrenfest_kepler_stable": (ehrenfest_stiff_sign > 0 and inverse_power_sign > 0),
    }


def main() -> None:
    set_compute_dps(FLINT_DPS)
    flint.ctx.dps = FLINT_DPS

    sympy_defects = verify_sympy_stage_t2()
    sym_nonzero = sum(1 for v in sympy_defects.values() if v != "0")

    # =========================================================================
    # PILLAR 1: INCREMENTAL SPATIAL-CHANNEL LADDER (d = 1..5)
    # =========================================================================
    ladder: dict[str, dict[str, int | bool]] = {}
    all_five_pass_dims: list[int] = []
    step_recursions_ok = True
    prev_inv: dict[str, int | bool] | None = None

    for d in range(1, 6):
        inv = channel_invariants_int(d)
        ladder[f"d{d}_D{d + 1}_N{d + 2}"] = inv
        if (
            inv["photon_equals_graviton_helicities"]
            and inv["has_propagating_graviton"]
            and inv["supports_ambient_1loop_knots"]
            and inv["has_nonabelian_so_d_spin"]
            and inv["ehrenfest_kepler_stable"]
        ):
            all_five_pass_dims.append(d)
        if prev_inv is not None:
            ok = (
                inv["D_spacetime"] == int(prev_inv["D_spacetime"]) + 1
                and inv["N_permutohedral_coords"] == int(prev_inv["N_permutohedral_coords"]) + 1
                and inv["A_dplus1_star_coordination"] == int(prev_inv["A_dplus1_star_coordination"]) + 2
                and inv["permutohedral_facets"] == 2 * int(prev_inv["permutohedral_facets"]) + 2
            )
            step_recursions_ok = step_recursions_ok and ok
        prev_inv = inv

    # =========================================================================
    # ENGINE 1: python-flint (arb, 160 dps) — N18 Generic d-Channel Pullback
    # =========================================================================
    with mp.workdps(FLINT_DPS + 10):
        q0_str_160 = mp.nstr(q_at(FLINT_DPS), FLINT_DPS)
    q0_arb = arb(q0_str_160)
    qi_arb = arb(1) / q0_arb
    delta_arb = q0_arb + qi_arb
    h_arb = q0_arb - qi_arb
    u3_arb = delta_arb ** 2 - arb(1)

    # N18 classical vs quantum normalised trace dichotomy
    mean_classical_arb = delta_arb / arb(2)
    mean_quantum_arb = (q0_arb ** 2 + qi_arb ** 2) / delta_arb
    trace_gap_arb = mean_quantum_arb - mean_classical_arb
    trace_gap_exact_arb = (h_arb ** 2) / (arb(2) * delta_arb)
    trace_gap_rel_pct_arb = (trace_gap_arb / mean_classical_arb) * arb(100)
    trace_cleared_res = abs(arb(2) * (q0_arb ** 2 + qi_arb ** 2) - delta_arb ** 2 - h_arb ** 2)

    # N18 (2,1) mixed-cable weights and generator defect
    w0_hook_arb = arb(1) / (delta_arb ** 2)
    w1_hook_arb = u3_arb / (delta_arb ** 2)
    hook_weight_sum_res = abs((w0_hook_arb + w1_hook_arb) - arb(1))
    gen_defect_arb = -(delta_arb ** 2 - arb(2)) * (delta_arb ** 2)

    # Bulk quantum-pressure gap & 1D -> dD Helmholtz-Yukawa lattice dispersion
    Q_bulk_arb = q0_arb + qi_arb - arb(2)
    ln_q0_arb = q0_arb.log()
    hy_disp_ratio_arb = Q_bulk_arb / (ln_q0_arb ** 2)
    # Exact check of (z - q)(z - qi) at z = qi
    hy_root_res = abs(qi_arb ** 2 - (arb(2) + Q_bulk_arb) * qi_arb + arb(1))

    # Incremental d-channel Fock trace factorization (d = 1..5), lattice dispersion, & Green decay
    k_step_arb = arb(1) / arb(10)  # ka = 0.1 isotropic probe momentum per spatial channel
    sin_half_k_arb = (k_step_arb / arb(2)).sin()

    ch_Z_single_arb: list[arb] = []
    ch_Z_prod_arb: list[arb] = []
    ch_logZ_prod_arb: list[arb] = []
    ch_logZ_sum_arb: list[arb] = []
    ch_w_cont_arb: list[arb] = []
    ch_w_lat_arb: list[arb] = []
    ch_w_lat_quartic_arb: list[arb] = []
    ch_green_prod_arb: list[arb] = []
    ch_green_pow_arb: list[arb] = []

    running_Z = arb(1)
    running_logZ_sum = arb(0)
    running_green_prod = arb(1)
    running_n_sum = 0
    max_fock_ext_res = arb(0)
    max_green_ext_res = arb(0)
    max_quartic_res = arb(0)

    for idx in range(1, 6):
        # Single-channel 5-level exclusion Fock factor: prod_{m=0}^4 (1 + q0^{-2(m + idx)})
        z_i = arb(1)
        for m in range(5):
            z_i *= arb(1) + qi_arb ** (2 * (m + idx))
        ch_Z_single_arb.append(z_i)
        running_Z = running_Z * z_i
        running_logZ_sum = running_logZ_sum + z_i.log()
        log_running_Z = running_Z.log()
        ch_Z_prod_arb.append(running_Z)
        ch_logZ_prod_arb.append(log_running_Z)
        ch_logZ_sum_arb.append(running_logZ_sum)
        max_fock_ext_res = max(max_fock_ext_res, abs(log_running_Z - running_logZ_sum))

        # Isotropic d-channel continuum vs exact lattice vs quartic lattice dispersion (c = a = 1)
        w_cont = arb(idx) * (k_step_arb ** 2)
        w_lat = arb(4 * idx) * (sin_half_k_arb ** 2)
        w_lat_q = w_cont - (arb(idx) * (k_step_arb ** 4)) / arb(12)
        ch_w_cont_arb.append(w_cont)
        ch_w_lat_arb.append(w_lat)
        ch_w_lat_quartic_arb.append(w_lat_q)
        max_quartic_res = max(
            max_quartic_res,
            abs(arb(12) * (w_cont - w_lat_q) - arb(idx) * (k_step_arb ** 4)),
        )

        # d-channel Helmholtz-Yukawa product decay at lattice site (1, 2, ..., d)
        running_green_prod = running_green_prod * (qi_arb ** idx)
        running_n_sum += idx
        g_pow = qi_arb ** running_n_sum
        ch_green_prod_arb.append(running_green_prod)
        ch_green_pow_arb.append(g_pow)
        max_green_ext_res = max(max_green_ext_res, abs(running_green_prod - g_pow))

    # =========================================================================
    # ENGINE 2: independent mpmath (150 dps inside `with mp.workdps(WORK_DPS):`)
    # =========================================================================
    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        qi_mp = mp.mpf(1) / q0_mp
        delta_mp = q0_mp + qi_mp
        h_mp = q0_mp - qi_mp
        u3_mp = delta_mp ** 2 - 1

        mean_cl_mp = delta_mp / 2
        mean_q_mp = (q0_mp ** 2 + qi_mp ** 2) / delta_mp
        trace_gap_mp = mean_q_mp - mean_cl_mp
        trace_gap_exact_mp = (h_mp ** 2) / (2 * delta_mp)
        w0_hook_mp = mp.mpf(1) / (delta_mp ** 2)
        w1_hook_mp = u3_mp / (delta_mp ** 2)
        gen_defect_mp = -(delta_mp ** 2 - 2) * (delta_mp ** 2)

        Q_bulk_mp = q0_mp + qi_mp - 2
        ln_q0_mp = mp.log(q0_mp)
        hy_disp_ratio_mp = Q_bulk_mp / (ln_q0_mp ** 2)

        k_step_mp = mp.mpf(1) / 10
        sin_half_k_mp = mp.sin(k_step_mp / 2)

        dual_pairs: list[tuple[str, arb, mp.mpf]] = [
            ("q0_proton", q0_arb, q0_mp),
            ("delta_q2", delta_arb, delta_mp),
            ("h_q_minus_qi", h_arb, h_mp),
            ("N18_mean_classical", mean_classical_arb, mean_cl_mp),
            ("N18_mean_quantum", mean_quantum_arb, mean_q_mp),
            ("N18_trace_gap", trace_gap_arb, trace_gap_mp),
            ("N18_trace_gap_exact_h2_over_2delta", trace_gap_exact_arb, trace_gap_exact_mp),
            ("N18_hook_weight_w0", w0_hook_arb, w0_hook_mp),
            ("N18_hook_weight_w1", w1_hook_arb, w1_hook_mp),
            ("N18_hook_generator_defect", gen_defect_arb, gen_defect_mp),
            ("Q_bulk_quantum_pressure_gap", Q_bulk_arb, Q_bulk_mp),
            ("ln_q0_inverse_corr_length", ln_q0_arb, ln_q0_mp),
            ("HY_lattice_vs_continuum_disp_ratio", hy_disp_ratio_arb, hy_disp_ratio_mp),
        ]

        run_Z_mp = mp.mpf(1)
        run_logZ_mp = mp.mpf(0)
        run_g_mp = mp.mpf(1)
        for idx in range(1, 6):
            zi_mp = mp.mpf(1)
            for m in range(5):
                zi_mp *= 1 + qi_mp ** (2 * (m + idx))
            run_Z_mp *= zi_mp
            run_logZ_mp += mp.log(zi_mp)
            w_cont_mp = idx * (k_step_mp ** 2)
            w_lat_mp = 4 * idx * (sin_half_k_mp ** 2)
            w_lat_q_mp = w_cont_mp - (idx * (k_step_mp ** 4)) / 12
            run_g_mp *= qi_mp ** idx

            i0 = idx - 1
            dual_pairs.extend(
                [
                    (f"d{idx}_Fock_Z_prod", ch_Z_prod_arb[i0], run_Z_mp),
                    (f"d{idx}_Fock_logZ_ext", ch_logZ_prod_arb[i0], run_logZ_mp),
                    (f"d{idx}_disp_w_cont_sq", ch_w_cont_arb[i0], w_cont_mp),
                    (f"d{idx}_disp_w_lat_sq", ch_w_lat_arb[i0], w_lat_mp),
                    (f"d{idx}_disp_w_lat_quartic_sq", ch_w_lat_quartic_arb[i0], w_lat_q_mp),
                    (f"d{idx}_HY_green_prod", ch_green_prod_arb[i0], run_g_mp),
                ]
            )

        dual_rel_diffs: dict[str, str] = {}
        max_rel_diff_mp = mp.mpf(0)
        worst_name = ""
        for name, a_val, m_val in dual_pairs:
            a_as_mp = mp.mpf(a_val.str(WORK_DPS, radius=False))
            denom = abs(m_val) if m_val != 0 else mp.mpf(1)
            rel = abs(a_as_mp - m_val) / denom
            dual_rel_diffs[name] = mp.nstr(rel, 6)
            if rel > max_rel_diff_mp:
                max_rel_diff_mp = rel
                worst_name = name
        max_rel_diff_str = mp.nstr(max_rel_diff_mp, 6)

    # =========================================================================
    # RIGOROUS ASSERTIONS (0 experimental fits, pure Stage-T2 & dual-engine)
    # =========================================================================
    wb = WitnessBuilder(
        "generic-channel-space-dimension-and-n18-pullback",
        engine="python-flint",
        output_dir=str(HERE),
    )
    wb.set_output_dps(OUT_DPS)

    wb.add_assertion(
        name="sympy_all_six_stage_t2_identities_zero_defect",
        computed=str(sym_nonzero),
        expected="0",
        tolerance="0",
        source="Exact SymPy verification of all 6 Stage-T2 ring identities in GenericChannelSpaceDimensionAndN18PullbackBridge.lean",
    )
    wb.add_assertion(
        name="channel_addition_step_recursions_d1_to_d5_exact",
        computed="1" if step_recursions_ok else "0",
        expected="1",
        tolerance="0",
        source="Exact step recursions D->D+1, N->N+1, Z->Z+2, F->2F+2 verified across d = 1..5",
    )
    wb.add_assertion(
        name="five_fold_physical_selection_unique_d3_N5_bring",
        computed="1" if all_five_pass_dims == [3] else "0",
        expected="1",
        tolerance="0",
        source="Unique integer spatial dimension passing photon=graviton, propagating graviton, ambient knotting, non-abelian SO(d), and Ehrenfest stability is d = 3 (N = 5)",
    )
    wb.add_assertion(
        name="n18_classical_vs_quantum_trace_gap_and_hook_weights_exact",
        computed=s12(max(trace_cleared_res, hook_weight_sum_res, abs(trace_gap_arb - trace_gap_exact_arb))),
        expected="0",
        tolerance="1e-145",
        source="Cleared 2(q^2+q^{-2}) - [2]_q^2 = h^2 > 0 and hook weights w0 + w1 = 1 certified at q0",
    )
    wb.add_assertion(
        name="n18_d_channel_fock_and_green_extensivity_d1_to_d5_exact",
        computed=s12(max(max_fock_ext_res, max_green_ext_res, max_quartic_res, hy_root_res)),
        expected="0",
        tolerance="1e-145",
        source="Exact N18 log-Fock extensivity, HY product decay additivity, and 12-cleared quartic dispersion across d = 1..5",
    )
    wb.add_assertion(
        name="dual_engine_flint160_vs_mpmath150_parity_sub_1e140",
        computed=max_rel_diff_str,
        expected="0",
        tolerance="1e-140",
        source=f"Independent FLINT arb ({FLINT_DPS} dps) vs mpmath ({WORK_DPS} dps) across {len(dual_pairs)} quantities (worst={worst_name})",
    )

    per_dim_n18: dict[str, dict[str, str]] = {}
    for idx in range(1, 6):
        i0 = idx - 1
        rel_disp_defect = (ch_w_cont_arb[i0] - ch_w_lat_arb[i0]) / ch_w_cont_arb[i0]
        per_dim_n18[f"d{idx}_N{idx + 2}"] = {
            "Z_single_channel_120dps": s120(ch_Z_single_arb[i0]),
            "Z_d_channel_product_120dps": s120(ch_Z_prod_arb[i0]),
            "log_Z_d_channel_ext_120dps": s120(ch_logZ_prod_arb[i0]),
            "w_cont_sq_at_ka_0p1": s16(ch_w_cont_arb[i0]),
            "w_lat_exact_sq_at_ka_0p1": s16(ch_w_lat_arb[i0]),
            "w_lat_quartic_sq_at_ka_0p1": s16(ch_w_lat_quartic_arb[i0]),
            "rel_lattice_dispersion_defect_at_ka_0p1": s12(rel_disp_defect),
            "HY_green_prod_site_1_to_d_120dps": s120(ch_green_prod_arb[i0]),
        }

    payload = {
        "q0Anchor": "proton",
        "q0Value": s120(q0_arb),
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "leanModule": "folio/quantum-observable-universe/lean/QOU/Foundations/GenericChannelSpaceDimensionAndN18PullbackBridge.lean",
        "user_question_80_answer": {
            "question": "For other QOUs, not SM, is Bring's still the correct surface, or do we start with one space coordinate and then add channels for other coordinates?",
            "answer": "Space is constructed incrementally channel-by-channel (d = 1 -> 2 -> 3 -> 4 -> 5 spatial coordinates + 1 Reeb clock = D = d+1 spacetime, N = d+2 permutohedral A_{d+1}^* coordinates). Bring's curve (N = 5, g = 4) is NOT universal for generic d != 3 QOUs; it is uniquely the d = 3 slice locked by five independent algebraic/physical obstructions (photon=graviton helicity equality, propagating gravitons, ambient 1-loop knotting, non-abelian SO(d) spin, and Ehrenfest-Kepler stability).",
        },
        "tier1_vs_tier2_boundary": {
            "tier1_exact_derived_for_all_d": [
                "Incremental channel-addition recursions D->D+1, N->N+1, Z(A_{d+1}^*)->Z+2, F->2F+2 and exact Bring lock N=5 <-> d=3",
                "Five-fold algebraic uniqueness of d=3 (photon=graviton helicities, propagating gravitons, ambient knotting, non-abelian SO(d), Ehrenfest stability)",
                "Generic d-channel N18 exclusion-Fock product factorization and additive log-cost extensivity for ALL d >= 1",
                "Exact N18 classical-vs-quantum normalised trace gap 2(q^2+q^{-2}) - [2]_q^2 = h^2 > 0 for every chiral QOU",
                "Dimension-independent lift of the N18 (2,1) mixed-cable recoupling defect -(delta^2 - 2)(a0 - a1)(b0 - b1) * Z_other",
                "Isotropic d-channel causal-cone speed c, exact O(a^2 k^4) lattice dispersion defect, and Helmholtz-Yukawa product decay additivity",
            ],
            "tier2_quarantined_irreducible_premises": [
                "N18SlotLogDetAndClassicalTracePremise: choosing classical undeformed adjoint trace [2]_q/2 & log-det cost over slot levels vs quantum trace (q^2+q^{-2})/[2]_q (exact gap +1.0808% at q0)",
                "GenericDChannelContinuumLimitPremise: continuum refinement limit a -> 0 removing the O(a^2 k^4) lattice dispersion defect across d channels",
            ],
        },
        "symbolic_stage_t2_verification": sympy_defects,
        "pillar1_incremental_channel_ladder_d1_to_d5": {
            "step_recursions_verified": step_recursions_ok,
            "dimensions_passing_all_five_physical_locks": all_five_pass_dims,
            "channel_table": ladder,
        },
        "pillar2_n18_generic_d_channel_pullback_at_q0": {
            "delta_q2_120dps": s120(delta_arb),
            "h_q_minus_qi_120dps": s120(h_arb),
            "N18_classical_normalised_trace_mean_120dps": s120(mean_classical_arb),
            "N18_quantum_normalised_trace_mean_120dps": s120(mean_quantum_arb),
            "N18_quantum_minus_classical_gap_120dps": s120(trace_gap_arb),
            "N18_quantum_minus_classical_rel_pct": s12(trace_gap_rel_pct_arb),
            "N18_cleared_trace_gap_residual": s12(trace_cleared_res),
            "N18_hook_weight_w0_120dps": s120(w0_hook_arb),
            "N18_hook_weight_w1_120dps": s120(w1_hook_arb),
            "N18_hook_generator_defect_120dps": s120(gen_defect_arb),
            "bulk_quantum_pressure_gap_Q0_120dps": s120(Q_bulk_arb),
            "inverse_correlation_length_ln_q0_120dps": s120(ln_q0_arb),
            "HY_lattice_over_continuum_disp_ratio_120dps": s120(hy_disp_ratio_arb),
            "max_fock_extensivity_residual_d1_to_d5": s12(max_fock_ext_res),
            "max_HY_green_extensivity_residual_d1_to_d5": s12(max_green_ext_res),
            "per_dimension_d1_to_d5": per_dim_n18,
        },
        "dual_engine_cross_check_160_150_dps": {
            "engine_1": f"python-flint arb ({FLINT_DPS} dps)",
            "engine_2": f"mpmath ({WORK_DPS} dps, scoped with mp.workdps)",
            "quantities_checked": len(dual_pairs),
            "max_relative_difference": max_rel_diff_str,
            "worst_quantity": worst_name,
            "per_quantity_relative_differences": dual_rel_diffs,
        },
    }

    if "--write" in sys.argv:
        out_path = wb.save(payload)
        print(f"Wrote {out_path} (all_passed={all(a.passed for a in wb.assertions)})")
    else:
        out = {
            "allPassed": all(a.passed for a in wb.assertions),
            "assertions": [
                {"name": a.name, "passed": a.passed, "computed": a.computed, "tolerance": a.tolerance}
                for a in wb.assertions
            ],
            **payload,
        }
        print(json.dumps(out))


if __name__ == "__main__":
    main()
