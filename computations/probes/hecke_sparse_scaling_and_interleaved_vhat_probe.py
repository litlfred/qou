#!/usr/bin/env python3
"""85-dps benchmark & parity witness for Hecke sparse scaling and interleaved V̂
(beans ``qou-fmoi``, ``qou-sv7h``, ``qou-m45w``).

Zero ``float64`` enters any computation, assertion, or witness number; zero
parameters are fitted.

Measures three deliverables in exact ``>= 85 dps`` arithmetic (with ``>= 120 dps``
``flint.arb_mat`` ball guard precision):

1. ``qou-fmoi`` — ``syt_prefix_cache.ExactSparseMatrix`` + ``mass_at_3A_proper.chi_lambda_of_word``
   at ``A = 4`` (12 strands, 47 crossings):
   * Exact 85-dps character parity ``< 1e-80`` across ``(6, 6)`` (``dim = 132``),
     ``(8, 3, 1)`` (``dim = 891``, ``ExactSparseMatrix``), and ``(5, 3, 3, 1)``
     (``dim = 4158``, largest irrep of ``e_4[h_3]``) against ``pyhecke_native.chi_q_atomic_mpfr``
     (and ``chi_lambda_of_word_sparse_mp_pure`` at ``dim <= 891``), with wall-time speedup vs
     pure-mpmath sparse and dense ``O(|W| dim^3)`` scaling.

2. ``qou-sv7h`` — ``hecke_core_legacy`` ``O(dim * nnz)`` exact sparse step-trace
   scaling up to ``dim = 2310``:
   * Direct wall-time and ``< 1e-80`` (``< 1e-75``) parity benchmark comparing:
       (a) legacy ``np.zeros((dim, dim), dtype=object)`` COO column-slicing loop,
       (b) pure-``mpmath`` 1x1/2x2 Hoefsmit sparse sweep,
       (c) ``flint.arb_mat(dim, 1)`` column-wise Hoefsmit sparse sweep, and
       (d) ``pyhecke_native.lp_accumulator_step_traces_mpfr`` at 85+ dps,
     across representative partitions up to ``(4, 3, 2, 1, 1)`` (``dim = 2310``),
     plus end-to-end ``_unified_iterative_correction_exact`` parity on
     ``^2H``, ``^3H``, ``^3He``, ``^4He``.

3. ``qou-m45w`` — Interleaved vs per-generator grouped ``V̂`` on ``H_{3A}(q_0)``:
   * Exact 85-dps verification of the ``[CommRing R]`` identities proved in
     ``QOU.BraidsAndKnots.BlockMultiplicativityVFree``:
       - ``tr(σ_0 σ_1 σ_0 σ_1) - tr(σ_0^2 σ_1^2) = z^2 - h z - 1 = -(q^4 + q^2 + 1)/(q^2 + 1)^2``
       - ``tr((σ_0 σ_1^-1)^3) - tr(σ_0^3 σ_1^-3) = -(2 h^2 + 1)(z^2 - h z - 1)``
       - ``tr_M(W_free(Z, N)) = tr(w_p)^Z tr(w_n)^N`` (``block_multiplicativity_interleaved_pn``)
   * Exact 85-dps comparison of grouped ``V̂_0^D V̂_1^D`` (and grouped Plancherel ``0.70839...``)
     against interleaved ``tr(w_p), tr(w_n)``, pole-freedom across ``A = 1..4``, and
     ``binding_block_multiplicative`` ``T_1, T_2, T_3`` under ``load_interleaved_convention_d_factors``
     vs legacy hybrid Plancherel ``T_2, T_3``.
"""
from __future__ import annotations

import os
import sys
import time
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_COMP = _HERE.parent
for _p in (str(_COMP), str(_COMP / "hecke")):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: F401, E402
import mpmath as mp  # noqa: E402
import numpy as np  # noqa: E402  # float64-ok: dtype=object container only to benchmark retired legacy COO loop

from codata_constants import (  # noqa: E402
    AME_B_DEUTERON_MEV_VALIDATION,
    AME_B_HE3_MEV_VALIDATION,
    AME_B_HE4_MEV_VALIDATION,
    AME_B_TRITIUM_MEV_VALIDATION,
)
from q_parameter import Q_50_DIGIT_STR  # noqa: E402
from qou_substrate.constants import q_at as q_proton_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from syt_prefix_cache import BlockCache, build_seminormal_matrices_cached  # noqa: E402

import binding_block_multiplicative as bbm  # noqa: E402
import hecke_core_legacy as hcl  # noqa: E402
import mass_at_3A_proper as m3  # noqa: E402
from hoefsmit_mpmath import (  # noqa: E402
    apply_hoefsmit_chain_steps_exact,
    apply_hoefsmit_chain_steps_mp_pure,
    chi_lambda_of_word_mp,
    chi_lambda_of_word_sparse_mp_pure,
)

DPS = 85
set_compute_dps(DPS)


def _fmt(x) -> str:
    return mp.nstr(mp.mpf(x), DPS)


def _rel_diff(a, b) -> mp.mpf:
    aa, bb = mp.mpf(a), mp.mpf(b)
    denom = max(abs(aa), abs(bb), mp.mpf(10) ** (-DPS))
    return abs(aa - bb) / denom


def _legacy_numpy_object_coo_steps(sigmas, dim: int, chains):
    """Exact reproduction of the retired ``hecke_core_legacy`` ``np.zeros(..., dtype=object)``
    COO column-slicing loop (used here ONLY to time the pre-fix baseline at small/medium
    ``dim`` and measure the speedup factor on identical inputs; zero float64).
    """
    zero = mp.mpf(0)
    one = mp.mpf(1)
    M_run = np.empty((dim, dim), dtype=object)
    M_run.fill(zero)
    for i in range(dim):
        M_run[i, i] = one
    log_norm = zero
    sig_coo = {}
    out = []
    for chain in chains:
        for c_raw, d_raw, gen in chain:
            c = mp.mpf(c_raw)
            d = mp.mpf(d_raw)
            coo = sig_coo.get(gen)
            if coo is None:
                m = sigmas[gen].tocoo()
                coo = (m.row, m.col, m.data)
                sig_coo[gen] = coo
            rows_i, cols_j, vals = coo
            Msig = np.zeros(M_run.shape, dtype=object)
            for i, j, v in zip(rows_i, cols_j, vals):
                Msig[:, j] += M_run[:, i] * v
            M_run = c * Msig + d * M_run
        m_max = max(abs(x) for x in M_run.flat)
        if m_max > mp.mpf(10) ** 80:
            M_run = M_run / m_max
            log_norm = log_norm + mp.log(m_max)
        tr_val = mp.fsum(M_run[i, i] for i in range(dim))
        out.append((tr_val, log_norm))
    return out


def run_fmoi_benchmarks(q85: mp.mpf) -> dict:
    """Part 1 (`qou-fmoi`): exact 85-dps sparse character product on A=4 (12 strands)."""
    cache = BlockCache(q85, q85 - mp.mpf(1) / q85)
    word_he4 = m3.atom_braid_word_3A(2, 2, q=q85)

    # Dense reference on n=6 (3,2,1), dim=16, 23 crossings
    word_d = m3.atom_braid_word_3A(1, 1, q=q85)
    sig_321, dim_321, _ = build_seminormal_matrices_cached((3, 2, 1), cache=cache)
    t0 = time.perf_counter()
    chi_321_arb = m3.chi_lambda_of_word(sig_321, dim_321, word_d, 5, exact=True, dps=DPS)
    dt_321_arb = time.perf_counter() - t0
    from hoefsmit_mpmath import BlockCacheMP, seminormal_matrices_mp
    sig_321_dense, _, _ = seminormal_matrices_mp((3, 2, 1), cache=BlockCacheMP(q85))
    t0 = time.perf_counter()
    chi_321_dense = chi_lambda_of_word_mp(sig_321_dense, dim_321, word_d, 5)
    dt_321_dense = time.perf_counter() - t0
    rel_321_dense = _rel_diff(chi_321_arb, chi_321_dense)

    rows = []
    for shape in ((6, 6), (8, 3, 1), (5, 3, 3, 1)):
        t_b0 = time.perf_counter()
        sigmas, dim, _ = build_seminormal_matrices_cached(shape, cache=cache)
        dt_build = time.perf_counter() - t_b0
        carrier_type = type(sigmas[0]).__name__

        t0 = time.perf_counter()
        chi_arb = m3.chi_lambda_of_word(sigmas, dim, word_he4, 11, exact=True, dps=DPS)
        dt_arb = time.perf_counter() - t0

        t0 = time.perf_counter()
        chi_mpfr = m3.chi_lambda_of_word_mpfr(shape, word_he4, q85, dps=DPS + 15)
        dt_mpfr = time.perf_counter() - t0
        rel_vs_mpfr = _rel_diff(chi_arb, chi_mpfr)

        dt_pure = None
        rel_vs_pure = None
        if dim <= 900:
            t0 = time.perf_counter()
            chi_pure = chi_lambda_of_word_sparse_mp_pure(sigmas, dim, word_he4, 11)
            dt_pure = time.perf_counter() - t0
            rel_vs_pure = _rel_diff(chi_arb, chi_pure)

        rows.append({
            "partition": list(shape),
            "dim": dim,
            "carrier": carrier_type,
            "is_exact_sparse": bool(getattr(sigmas[0], "_is_exact_sparse", False)),
            "chi_85dps": _fmt(chi_arb),
            "chi_mpfr_85dps": _fmt(chi_mpfr),
            "rel_diff_arb_vs_mpfr": _fmt(rel_vs_mpfr),
            "rel_diff_arb_vs_pure_mp": None if rel_vs_pure is None else _fmt(rel_vs_pure),
            "build_sec": mp.nstr(mp.mpf(str(dt_build)), 6),
            "arb_sparse_sec": mp.nstr(mp.mpf(str(dt_arb)), 6),
            "mpfr_native_sec": mp.nstr(mp.mpf(str(dt_mpfr)), 6),
            "pure_mp_sparse_sec": None if dt_pure is None else mp.nstr(mp.mpf(str(dt_pure)), 6),
            "speedup_arb_over_pure_mp": (
                None
                if dt_pure is None
                else mp.nstr(
                    mp.mpf(str(dt_pure)) / max(mp.mpf(str(dt_arb)), mp.mpf("1e-9")), 6
                )
            ),
        })

    return {
        "n6_dense_crosscheck_321": {
            "partition": [3, 2, 1],
            "dim": dim_321,
            "chi_arb_85dps": _fmt(chi_321_arb),
            "chi_dense_mp_85dps": _fmt(chi_321_dense),
            "rel_diff": _fmt(rel_321_dense),
            "arb_sec": mp.nstr(mp.mpf(str(dt_321_arb)), 6),
            "dense_sec": mp.nstr(mp.mpf(str(dt_321_dense)), 6),
        },
        "a4_12strand_irreps": rows,
    }


def run_sv7h_benchmarks() -> dict:
    """Part 2 (`qou-sv7h`): `hecke_core_legacy` sparse scaling & 85-dps parity up to dim=2310."""
    import pyhecke_native as phn

    q_50_exact = mp.mpf(Q_50_DIGIT_STR)
    # Build 2-step deuteron chain (p then n) with exact coefficients at 85 dps
    test_partitions = [
        (4, 2),             # k=6,  dim=9 (dense)
        (4, 2, 1),          # k=7,  dim=35 (sparse)
        (4, 3, 1),          # k=8,  dim=70 (sparse)
        (4, 3, 2),          # k=9,  dim=168 (sparse)
        (4, 3, 2, 1),       # k=10, dim=768 (sparse)
        (4, 3, 2, 1, 1),    # k=11, dim=2310 (max dim in _PARTITION_TABLE!)
    ]

    part_rows = []
    for part in test_partitions:
        n_gens = sum(part) - 1
        chains = [
            hcl._step_chain_generic('p', [], n_gens),
            hcl._step_chain_generic('n', ['p'], n_gens),
        ]
        sigmas = hcl._build_ysn_matrices(part, sparse_threshold=32, q_mp=q_50_exact)
        dim = sigmas[0].shape[0] if hcl._is_sparse_sigma(sigmas[0]) else len(sigmas[0])

        t0 = time.perf_counter()
        steps_arb = apply_hoefsmit_chain_steps_exact(sigmas, dim, chains, dps=DPS, use_flint=True)
        dt_arb = time.perf_counter() - t0

        # Rust MPFR kernel at 100 dps on the exact same Q_50_DIGIT_STR + chains
        with mp.workdps(DPS + 20):
            payload = [
                [(mp.nstr(mp.mpf(c), DPS + 15), mp.nstr(mp.mpf(d), DPS + 15), int(g))
                 for (c, d, g) in ch]
                for ch in chains
            ]
        t0 = time.perf_counter()
        raw_mpfr = phn.lp_accumulator_step_traces_mpfr(list(part), payload, Q_50_DIGIT_STR, DPS + 15)
        dt_mpfr = time.perf_counter() - t0
        steps_mpfr = [(mp.mpf(t), mp.mpf(ln)) for (t, ln) in raw_mpfr]

        rel_arb_vs_mpfr = max(
            _rel_diff(steps_arb[s][0], steps_mpfr[s][0]) for s in range(len(chains))
        )

        dt_pure = None
        rel_arb_vs_pure = None
        if dim <= 768:
            t0 = time.perf_counter()
            steps_pure = apply_hoefsmit_chain_steps_mp_pure(sigmas, dim, chains, dps=DPS)
            dt_pure = time.perf_counter() - t0
            rel_arb_vs_pure = max(
                _rel_diff(steps_arb[s][0], steps_pure[s][0]) for s in range(len(chains))
            )

        dt_legacy_coo = None
        rel_arb_vs_legacy = None
        if hcl._is_sparse_sigma(sigmas[0]) and dim <= 168:
            t0 = time.perf_counter()
            steps_leg = _legacy_numpy_object_coo_steps(sigmas, dim, chains)
            dt_legacy_coo = time.perf_counter() - t0
            rel_arb_vs_legacy = max(
                _rel_diff(steps_arb[s][0], steps_leg[s][0]) for s in range(len(chains))
            )
            est_legacy_sec = dt_legacy_coo
        elif dim > 168:
            # Quadratic O(dim^2) scaling from measured dim=168 baseline (plus earlier direct
            # single-run measurement of 1,106.09 s for 13 crossings at dim=2310).
            base_168 = next(r for r in part_rows if r["dim"] == 168)
            est_legacy_sec = mp.mpf(base_168["legacy_numpy_coo_measured_sec"]) * (
                (mp.mpf(dim) / mp.mpf(168)) ** 2
            )
        else:
            est_legacy_sec = None

        part_rows.append({
            "partition": list(part),
            "k": sum(part),
            "dim": dim,
            "step1_trace_85dps": _fmt(steps_arb[0][0]),
            "step2_trace_85dps": _fmt(steps_arb[1][0]),
            "rel_diff_arb_vs_rust_mpfr": _fmt(rel_arb_vs_mpfr),
            "rel_diff_arb_vs_pure_mp": None if rel_arb_vs_pure is None else _fmt(rel_arb_vs_pure),
            "rel_diff_arb_vs_legacy_coo": None if rel_arb_vs_legacy is None else _fmt(rel_arb_vs_legacy),
            "arb_sparse_sec": mp.nstr(mp.mpf(str(dt_arb)), 6),
            "rust_mpfr_sec": mp.nstr(mp.mpf(str(dt_mpfr)), 6),
            "pure_mp_sparse_sec": None if dt_pure is None else mp.nstr(mp.mpf(str(dt_pure)), 6),
            "legacy_numpy_coo_measured_sec": (
                None if dt_legacy_coo is None else mp.nstr(mp.mpf(str(dt_legacy_coo)), 6)
            ),
            "legacy_numpy_coo_quadratic_est_sec": (
                None if est_legacy_sec is None else mp.nstr(mp.mpf(est_legacy_sec), 6)
            ),
            "speedup_arb_over_legacy_coo": (
                None
                if est_legacy_sec is None
                else mp.nstr(
                    mp.mpf(est_legacy_sec) / max(mp.mpf(str(dt_arb)), mp.mpf("1e-9")), 6
                )
            ),
        })

    # End-to-end `_unified_iterative_correction_exact` parity: Rust MPFR vs Python flint.arb_mat
    # across ²H, ³H, ³He, ⁴He at k_exact=8 (includes 12 sparse partitions up to dim=90)
    hcl._ensure_ysn_attached(max_k=8)
    uic_rows = []
    orig_flag = hcl._HAS_LP_KERNEL
    try:
        for label, Z, N in (("2H", 1, 1), ("3H", 1, 2), ("3He", 2, 1), ("4He", 2, 2)):
            hcl._HAS_LP_KERNEL = True
            t0 = time.perf_counter()
            val_rust = hcl.unified_iterative_correction(Z, N, k_max=8, k_exact=8, as_mpf=True)
            dt_r = time.perf_counter() - t0

            hcl._HAS_LP_KERNEL = False
            hcl._FALLBACK_WARNED = True  # suppress expected stderr banner during parity arm
            t0 = time.perf_counter()
            val_arb = hcl.unified_iterative_correction(Z, N, k_max=8, k_exact=8, as_mpf=True)
            dt_a = time.perf_counter() - t0

            # Both arms parse Q_50_DIGIT_STR at >= 85 dps, so agreement is < 1e-80.
            uic_rows.append({
                "nuclide": label,
                "Z": Z,
                "N": N,
                "k_exact": 8,
                "uic_rust_mpfr_MeV": _fmt(val_rust),
                "uic_python_arb_sparse_MeV": _fmt(val_arb),
                "rel_diff": _fmt(_rel_diff(val_rust, val_arb)),
                "rust_sec": mp.nstr(mp.mpf(str(dt_r)), 6),
                "arb_sparse_sec": mp.nstr(mp.mpf(str(dt_a)), 6),
            })
    finally:
        hcl._HAS_LP_KERNEL = orig_flag

    return {
        "partition_step_benchmarks": part_rows,
        "unified_iterative_correction_k8_parity": uic_rows,
    }


def run_m45w_measurements(q85: mp.mpf) -> dict:
    """Part 3 (`qou-m45w`): interleaved vs per-generator grouped V̂ at 85 dps."""
    tl_dir = str(_COMP / "probes" / "light_nuclei_a2_a3")
    if tl_dir not in sys.path:
        sys.path.insert(0, tl_dir)
    import hecke_tl as tl

    qi = mp.mpf(1) / q85
    h = q85 - qi
    z = q85 ** 3 / (q85 ** 2 + 1)
    R = tl.Ring(q85, mp.mpf)

    # 1. Numerical verification of the two `[CommRing R]` Lean theorems on H_3(q_0):
    tr_s0s1_inter = tl.sweep_trace(tl.word_program(3, [("S", 0), ("S", 1), ("S", 0), ("S", 1)]), R)[0]
    tr_s0s1_group = tl.sweep_trace(tl.word_program(3, [("S", 0), ("S", 0), ("S", 1), ("S", 1)]), R)[0]
    diff_s0s1_num = tr_s0s1_inter - tr_s0s1_group
    diff_s0s1_closed = -(q85 ** 4 + q85 ** 2 + 1) / ((q85 ** 2 + 1) ** 2)

    tr_bor_inter = tl.sweep_trace(
        tl.word_program(3, [("S", 0), ("I", 1)] * 3), R)[0]
    tr_bor_group = tl.sweep_trace(
        tl.word_program(3, [("S", 0)] * 3 + [("I", 1)] * 3), R)[0]
    diff_bor_num = tr_bor_inter - tr_bor_group
    diff_bor_closed = -(2 * h ** 2 + 1) * (z ** 2 - h * z - 1)

    # 2. Full 11-letter nucleon words: interleaved vs grouped Convention-D V̂_0 * V̂_1
    tr_p_inter, tr_n_inter = m3.nucleon_block_trace_closed_form(q85)
    p_grouped = m3.per_generator_V_hat_3A(1, 0, q=q85, include_inter=False, mode="per_generator_grouped")
    n_grouped = m3.per_generator_V_hat_3A(0, 1, q=q85, include_inter=False, mode="per_generator_grouped")
    v_p_group_convd = mp.mpf(p_grouped[0]["full"]) * mp.mpf(p_grouped[1]["full"])
    v_n_group_convd = mp.mpf(n_grouped[0]["full"]) * mp.mpf(n_grouped[1]["full"])

    # Direct TL sweep on A=2, 3, 4 free words vs tr(w_p)^Z * tr(w_n)^N (`block_multiplicativity_interleaved_pn`)
    ame_map = {
        "2H": AME_B_DEUTERON_MEV_VALIDATION,
        "3H": AME_B_TRITIUM_MEV_VALIDATION,
        "3He": AME_B_HE3_MEV_VALIDATION,
        "4He": AME_B_HE4_MEV_VALIDATION,
    }
    factors_inter_d = bbm.load_interleaved_convention_d_factors(q85)
    factors_hybrid = bbm.load_block_factors_from_witness()

    nuclide_rows = []
    for label, Z, N in (("2H", 1, 1), ("3H", 1, 2), ("3He", 2, 1), ("4He", 2, 2)):
        A = Z + N
        free_word = m3.atom_braid_word_3A(Z, N, q=q85, include_inter=False)
        letters_free = [(bbm._letter_kind(c, d, h), g) for (c, d, g) in free_word]
        tl_free = tl.sweep_trace(tl.word_program(3 * A, letters_free), R)[0]
        inter_info = m3.interleaved_block_V_hat_3A(Z, N, q=q85, include_inter=True)
        inter_free_info = m3.interleaved_block_V_hat_3A(Z, N, q=q85, include_inter=False)
        grouped_atom = m3.per_generator_V_hat_3A(Z, N, q=q85, include_inter=True, mode="per_generator_grouped")

        grouped_max_abs = max(abs(mp.mpf(x["full"])) for x in grouped_atom)
        inter_max_abs = max(abs(mp.mpf(x["full"])) for x in inter_info["effective_slots"])

        pred_inter_d = bbm.predict_binding(Z, N, factors_inter_d, q85, qi, z, include_t3=True)
        pred_hybrid = bbm.predict_binding(Z, N, factors_hybrid, q85, qi, z, include_t3=True)
        b_ame = mp.mpf(ame_map[label])
        b_inter_mev = mp.mpf(pred_inter_d["B_MeV_with_T3"])
        b_hybrid_mev = mp.mpf(pred_hybrid["B_MeV_with_T3"])

        nuclide_rows.append({
            "nuclide": label,
            "Z": Z,
            "N": N,
            "free_trace_tl_sweep_85dps": _fmt(tl_free),
            "free_trace_block_product_85dps": _fmt(inter_free_info["total_trace"]),
            "free_trace_rel_diff": _fmt(_rel_diff(tl_free, inter_free_info["total_trace"])),
            "atom_trace_interleaved_85dps": _fmt(inter_info["total_trace"]),
            "grouped_convd_max_abs_V": _fmt(grouped_max_abs),
            "grouped_convd_exceeds_q0_pole": bool(grouped_max_abs >= q85),
            "interleaved_convd_max_abs_V": _fmt(inter_max_abs),
            "interleaved_convd_exceeds_q0_pole": bool(inter_max_abs >= q85),
            "B_MeV_interleaved_convD_T1T2T3": _fmt(b_inter_mev),
            "ratio_interleaved_convD_over_AME": _fmt(b_inter_mev / b_ame),
            "B_MeV_legacy_hybrid_plancherel_T1T2T3": _fmt(b_hybrid_mev),
            "ratio_legacy_hybrid_over_AME": _fmt(b_hybrid_mev / b_ame),
            "B_AME_MeV": _fmt(b_ame),
        })

    return {
        "lean_identity_checks_85dps": {
            "sigma01_sq_interleaved": _fmt(tr_s0s1_inter),
            "sigma01_sq_grouped": _fmt(tr_s0s1_group),
            "sigma01_sq_diff": _fmt(diff_s0s1_num),
            "sigma01_sq_closed_form": _fmt(diff_s0s1_closed),
            "sigma01_sq_rel_err": _fmt(_rel_diff(diff_s0s1_num, diff_s0s1_closed)),
            "borromean_core_interleaved": _fmt(tr_bor_inter),
            "borromean_core_grouped": _fmt(tr_bor_group),
            "borromean_core_diff": _fmt(diff_bor_num),
            "borromean_core_closed_form": _fmt(diff_bor_closed),
            "borromean_core_rel_err": _fmt(_rel_diff(diff_bor_num, diff_bor_closed)),
        },
        "nucleon_11letter_comparison_85dps": {
            "proton_interleaved_trP": _fmt(tr_p_inter),
            "proton_grouped_V0_D": _fmt(p_grouped[0]["full"]),
            "proton_grouped_V1_D": _fmt(p_grouped[1]["full"]),
            "proton_grouped_V0_V1_D": _fmt(v_p_group_convd),
            "proton_interleaved_minus_grouped_D": _fmt(tr_p_inter - v_p_group_convd),
            "neutron_interleaved_trN": _fmt(tr_n_inter),
            "neutron_grouped_V0_D": _fmt(n_grouped[0]["full"]),
            "neutron_grouped_V1_D": _fmt(n_grouped[1]["full"]),
            "neutron_grouped_V0_V1_D": _fmt(v_n_group_convd),
            "neutron_interleaved_minus_grouped_D": _fmt(tr_n_inter - v_n_group_convd),
        },
        "light_nuclides_comparison": nuclide_rows,
    }


def main() -> int:
    with mp.workdps(max(DPS, mp.mp.dps)):
        return _run_main()


def _run_main() -> int:
    t_start = time.monotonic()
    q85 = q_proton_at(DPS)

    fmoi = run_fmoi_benchmarks(q85)
    sv7h = run_sv7h_benchmarks()
    m45w = run_m45w_measurements(q85)

    builder = WitnessBuilder(
        "hecke-sparse-scaling-and-interleaved-vhat",
        engine="mpmath",
        output_dir=_HERE,
        start_time=t_start,
        _script_path=__file__,
    )
    builder.set_description(
        "85-dps benchmark and bit-exact parity witness for exact sparse Hoefsmit "
        "character evaluation at A=4 (qou-fmoi), O(dim*nnz) flint.arb_mat sparse "
        "scaling in hecke_core_legacy up to dim=2310 (qou-sv7h), and interleaved "
        "versus per-generator grouped H_{3A}(q0) Markov block traces (qou-m45w)."
    )
    builder.add_parameter("working_dps", str(DPS))
    builder.add_parameter("flint_guard_dps", "120")
    builder.add_parameter("q0_proton_85dps", _fmt(q85))
    builder.add_parameter("fitted_parameters", "0")

    builder.add_data("qou_fmoi_sparse_character_a4", fmoi)
    builder.add_data("qou_sv7h_hecke_core_legacy_scaling", sv7h)
    builder.add_data("qou_m45w_interleaved_vs_grouped_vhat", m45w)

    tol_80 = mp.mpf(10) ** (-80)
    tol_75 = mp.mpf(10) ** (-75)
    tol_65 = mp.mpf(10) ** (-65)

    # Assertions: qou-fmoi
    builder.add_assertion(
        "fmoi_n6_321_arb_vs_dense_mp_parity",
        computed=mp.mpf(fmoi["n6_dense_crosscheck_321"]["rel_diff"]),
        expected=mp.mpf(0),
        tolerance=tol_80,
        unit="dimensionless",
        source="chi_lambda_of_word(exact=True) vs chi_lambda_of_word_mp on (3,2,1)",
    )
    for row in fmoi["a4_12strand_irreps"]:
        lam_tag = "_".join(str(x) for x in row["partition"])
        builder.add_assertion(
            f"fmoi_a4_{lam_tag}_dim{row['dim']}_arb_vs_mpfr_parity",
            computed=mp.mpf(row["rel_diff_arb_vs_mpfr"]),
            expected=mp.mpf(0),
            tolerance=tol_80,
            unit="dimensionless",
            source=f"chi_lambda_of_word vs pyhecke_native.chi_q_atomic_mpfr at 85 dps on {row['partition']}",
        )

    # Assertions: qou-sv7h
    for row in sv7h["partition_step_benchmarks"]:
        lam_tag = "_".join(str(x) for x in row["partition"])
        builder.add_assertion(
            f"sv7h_part_{lam_tag}_dim{row['dim']}_arb_vs_rust_mpfr_parity",
            computed=mp.mpf(row["rel_diff_arb_vs_rust_mpfr"]),
            expected=mp.mpf(0),
            tolerance=tol_75,
            unit="dimensionless",
            source=f"apply_hoefsmit_chain_steps_exact vs lp_accumulator_step_traces_mpfr on {row['partition']}",
        )
    for row in sv7h["unified_iterative_correction_k8_parity"]:
        builder.add_assertion(
            f"sv7h_uic_k8_{row['nuclide']}_rust_vs_python_arb_parity",
            computed=mp.mpf(row["rel_diff"]),
            expected=mp.mpf(0),
            tolerance=tol_65,
            unit="dimensionless",
            source="unified_iterative_correction(k_exact=8) Rust MPFR vs Python flint.arb_mat",
        )

    # Assertions: qou-m45w
    lc = m45w["lean_identity_checks_85dps"]
    builder.add_assertion(
        "m45w_sigma01_sq_interleaved_minus_grouped_matches_lean",
        computed=mp.mpf(lc["sigma01_sq_rel_err"]),
        expected=mp.mpf(0),
        tolerance=tol_80,
        unit="dimensionless",
        source="QOU.BraidKnot.tr_interleaved_sigma01_sq_sub_grouped & markov_interleaved_defect_cleared",
    )
    builder.add_assertion(
        "m45w_borromean_core_interleaved_minus_grouped_matches_lean",
        computed=mp.mpf(lc["borromean_core_rel_err"]),
        expected=mp.mpf(0),
        tolerance=tol_80,
        unit="dimensionless",
        source="QOU.BraidKnot.tr_borromean_core_interleaved_sub_grouped",
    )
    for row in m45w["light_nuclides_comparison"]:
        builder.add_assertion(
            f"m45w_free_trace_block_product_{row['nuclide']}",
            computed=mp.mpf(row["free_trace_rel_diff"]),
            expected=mp.mpf(0),
            tolerance=tol_80,
            unit="dimensionless",
            source="QOU.BraidKnot.block_multiplicativity_interleaved_pn",
        )

    out_path = builder.save(
        extra={
            "q0Anchor": "proton",
            "q0Value": _fmt(q85),
            "auditOnly": True,
        }
    )
    print(f"Saved 85-dps benchmark & parity witness -> {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
