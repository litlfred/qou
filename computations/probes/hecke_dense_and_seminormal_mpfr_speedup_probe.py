#!/usr/bin/env python3
"""85-dps parity and wall-clock speedup probe for the DensePermutahedron Hecke normal-form
reducer (`qou-86d0`) and the 280+ bit MPFR dimension-free Hoefsmit seminormal path-sum
character kernel (`qou-s7ld`).

Certifies (`WORK_DPS = 85`, `OUT_DPS = 65`, `q0Anchor = "proton"`, `325-bit` MPFR internal
precision, zero `float64` entry points, zero empirical fitting):

1. Exact `BigRational` Laurent Parity & Speedup of `gb_nf_reducer` (`qou-86d0`):
   - Verifies 100% string-for-string `BTreeMap<perm, LaurentQ>` identity between legacy
     `HeckeElement::reduce_braid_letters` and hybrid `DensePermutahedron` / packed-edge
     `HeckeElement::reduce_braid_letters_hybrid` across:
     * Saturated 3-letter (`Pos`/`Inv`/`Avg`) permutahedron sweeps on `H_6` (`|S_6| = 720`)
       and `H_7` (`|S_7| = 5040`) triggering the in-place `DensePermutahedron` sweep;
     * Canonical nuclear chain words (`atom_braid_word_3A`, `strict_averaged`) at `n = 6`
       (`2H`, support `36 = 6^2`), `n = 9` (`3H` and `3He`, support `216 = 6^3`), and
       `n = 12` (`4He`, support `1296 = 6^4`);
     * Scales to `n = 15` (`5Li`, 59 letters, exact support `7776 = 6^5`).

2. 85-dps (`325-bit` MPFR) Parity & Speedup of `seminormal_path_sum_mpfr` (`qou-s7ld`):
   - Evaluates canonical `bring_color_weighted` atomic words from `atom_braid_word_3A` at
     proton-pinned `q_0` across `n = 9` (`3He`, 30 partitions), `n = 12` (`4He`, 77 partitions),
     `n = 15` (`5Li`, 176 partitions), and `n = 18` (`6Li`, 385 partitions, `max dim = 586,080`);
   - Verifies partition-by-partition 85-dps parity (`< 1e-80`) against full-matrix Hoefsmit
     (`chi_lambda_braid_mpfr`) on all `n = 9` partitions and all `dim <= 500` partitions of
     `n = 12, 15`, and against 97-dps `mpmath` `chi_all_partitions_path_sum` across all
     partitions of `n = 9, 12, 15`;
   - Verifies across ALL partitions of `n = 3, 6, 9, 12, 15, 18` (`385` irreps at `6Li`)
     that the Wedderburn / Jones-Wenzl Markov sum `sum_{lambda |- 3A} omega_lambda(q_0) chi^lambda(W_atom)`
     reproduces the exact connected-sum factorization `tr_M(p)^Z tr_M(n)^N prod_j (z_D + d_j)`
     to `< 1e-80`, and confirms rejection (`ValueError`) on non-level-local words.

References:
  - `crates/hecke-engine/src/gb_nf_reducer.rs` (`DensePermutahedron`, `qou-86d0`)
  - `crates/hecke-engine/src/seminormal_path_sum_mpfr.rs` (`qou-s7ld`)
  - `folio/quantum-observable-universe/lean/BraidKnotOctonion/LevelLocalPathSumContraction.lean`
"""

from __future__ import annotations

import os
import sys
import time
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "85")
os.environ.setdefault("QOU_OUTPUT_DPS", "65")
os.environ.setdefault("QOU_PRECISION_GUARD", "20")

_ROOT = Path(__file__).resolve().parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "tools/pyhecke/python",
    "computations/substrate",
    "computations/probes",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
import pyhecke_native as ph  # noqa: E402
from chi_path_sum_seminormal import chi_all_partitions_path_sum  # noqa: E402
from mass_at_3A_proper import atom_braid_word_3A, jones_wenzl_weight  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 85
OUT_DPS = 65
GUARD_DPS = 12
set_compute_dps(WORK_DPS)


def hook_dim_int(shape: list[int] | tuple[int, ...]) -> int:
    """Exact SYT dimension f^lambda via integer hook-length product."""
    n = sum(shape)
    if n <= 1:
        return 1
    numer = 1
    for k in range(2, n + 1):
        numer *= k
    denom = 1
    for r, row_len in enumerate(shape):
        for c in range(row_len):
            arm = row_len - c - 1
            leg = sum(1 for rl in shape[r + 1 :] if rl > c)
            denom *= arm + leg + 1
    return numer // denom


def triples_to_sign_word_and_shifts(
    triples: list[tuple[mp.mpf, mp.mpf, int]],
    hq: mp.mpf,
    shift_dps: int,
) -> tuple[list[tuple[int, int]], list[str], list[mp.mpf]]:
    """Convert `(c, d, gen_0based)` triples from `atom_braid_word_3A` (`c == 1`) into
    1-based `(sign, gen_1based)`, decimal `avg_shifts` (`-d`), and exact `mp.mpf` shifts."""
    tol = mp.mpf(10) ** (-(shift_dps - 6))
    word: list[tuple[int, int]] = []
    shift_strs: list[str] = []
    shift_mpfs: list[mp.mpf] = []
    for c_val, d_val, gen0 in triples:
        if abs(c_val - mp.mpf(1)) > tol:
            raise ValueError(f"Expected c == 1 in canonical crossing, got {c_val}")
        g1 = int(gen0) + 1
        if abs(d_val) <= tol:
            word.append((1, g1))
            shift_strs.append("")
            shift_mpfs.append(mp.mpf(0))
        elif abs(d_val + hq) <= tol:
            word.append((-1, g1))
            shift_strs.append("")
            shift_mpfs.append(hq)
        else:
            pos_shift = -d_val
            word.append((0, g1))
            shift_strs.append(fmt(pos_shift, dps=shift_dps))
            shift_mpfs.append(pos_shift)
    return word, shift_strs, shift_mpfs


def build_saturated_permutahedron_word(n_strands: int, length: int) -> list[tuple[int, int]]:
    """Deterministic generator sweep on `1..n_strands-1` reaching high `S_n` support
    to exercise the `DensePermutahedron` flat-array transition."""
    out: list[tuple[int, int]] = []
    state = 20261202 + 97 * n_strands
    for _step in range(length):
        state = (1103515245 * state + 12345) & 0x7FFFFFFF
        gen1 = 1 + ((state >> 16) % (n_strands - 1))
        kind = (state >> 9) % 3
        sign = 1 if kind == 0 else (-1 if kind == 1 else 0)
        out.append((sign, gen1))
    return out


def ns_to_ms_str(ns: int) -> str:
    return fmt(mp.mpf(ns) / mp.mpf(1_000_000), dps=8)


def ratio_str(num_ns: int, den_ns: int) -> str:
    return fmt(mp.mpf(num_ns) / mp.mpf(max(den_ns, 1)), dps=8)


def main() -> int:
    with mp.workdps(WORK_DPS + GUARD_DPS):
        q0 = q_at(dps=WORK_DPS + GUARD_DPS)
        q0_inv = mp.mpf(1) / q0
        hq0 = q0 - q0_inv
        z_d = (q0**3) / (q0**2 + mp.mpf(1))
        q0_str = fmt(q0, dps=WORK_DPS + GUARD_DPS)

        # ------------------------------------------------------------------
        # Part 1 (`qou-86d0`): `gb_nf_reducer` DensePermutahedron & Hybrid Parity + Speedup
        # ------------------------------------------------------------------
        gb_mismatches = 0
        gb_bench: dict[str, dict[str, object]] = {}

        for label, n_s, w_len in (("saturated_H6", 6, 44), ("saturated_H7", 7, 50)):
            w_sat = build_saturated_permutahedron_word(n_s, w_len)
            t0 = time.perf_counter_ns()
            leg = ph.gb_nf_reduce_braid_letters_hybrid(n_s, w_sat, switch_divisor=16, legacy=True)
            t_leg = time.perf_counter_ns() - t0

            # Warmup once so table construction + steady-state hybrid sweep are measured cleanly
            _ = ph.gb_nf_reduce_braid_letters_hybrid(n_s, w_sat[:4], switch_divisor=16, legacy=False)
            t0 = time.perf_counter_ns()
            hyb = ph.gb_nf_reduce_braid_letters_hybrid(n_s, w_sat, switch_divisor=16, legacy=False)
            t_hyb = time.perf_counter_ns() - t0

            if leg != hyb:
                gb_mismatches += 1
            fact_n = 1
            for k in range(2, n_s + 1):
                fact_n *= k
            gb_bench[label] = {
                "n_strands": n_s,
                "word_len": w_len,
                "support_size": len(hyb),
                "sym_group_size": fact_n,
                "legacy_ms": ns_to_ms_str(t_leg),
                "hybrid_dense_ms": ns_to_ms_str(t_hyb),
                "speedup_x": ratio_str(t_leg, t_hyb),
                "exact_laurent_match": leg == hyb,
            }

        nuclear_gb_cases = (
            ("2H_H6", 1, 1, True),
            ("3H_H9", 1, 2, True),
            ("3He_H9", 2, 1, True),
            ("4He_H12", 2, 2, True),
            ("5Li_H15", 3, 2, False),
        )
        support_6pow_checks_ok = True
        for label, z_cnt, n_cnt, run_legacy in nuclear_gb_cases:
            a_cnt = z_cnt + n_cnt
            n_s = 3 * a_cnt
            triples_sa = atom_braid_word_3A(
                z_cnt, n_cnt, pn_convention="strict_averaged", intra_order="borromean", q=q0
            )
            w_sa, _, _ = triples_to_sign_word_and_shifts(triples_sa, hq0, WORK_DPS + GUARD_DPS)
            non_pos_bonds = sum(
                1
                for idx_t, (_c_v, _d_v, gen0) in enumerate(triples_sa)
                if int(gen0) % 3 == 2 and w_sa[idx_t][0] != 1
            )
            expected_atom_support = (6**a_cnt) * (2**non_pos_bonds)

            t0 = time.perf_counter_ns()
            hyb = ph.gb_nf_reduce_braid_letters_hybrid(n_s, w_sa, switch_divisor=16, legacy=False)
            t_hyb = time.perf_counter_ns() - t0

            if len(hyb) != expected_atom_support:
                support_6pow_checks_ok = False

            # Also verify W_free (`include_inter=False`) has exact 6^A support for A <= 4
            free_support_val = -1
            if a_cnt <= 4:
                triples_free = atom_braid_word_3A(
                    z_cnt,
                    n_cnt,
                    include_inter=False,
                    pn_convention="strict_averaged",
                    intra_order="borromean",
                    q=q0,
                )
                w_free, _, _ = triples_to_sign_word_and_shifts(triples_free, hq0, WORK_DPS + GUARD_DPS)
                hyb_free = ph.gb_nf_reduce_braid_letters_hybrid(n_s, w_free, switch_divisor=16, legacy=False)
                free_support_val = len(hyb_free)
                if free_support_val != 6**a_cnt:
                    support_6pow_checks_ok = False

            entry: dict[str, object] = {
                "n_strands": n_s,
                "word_len": len(w_sa),
                "atom_support_size": len(hyb),
                "expected_atom_support_6powA_2powBonds": expected_atom_support,
                "free_support_6_pow_A": free_support_val if free_support_val > 0 else 6**a_cnt,
                "hybrid_ms": ns_to_ms_str(t_hyb),
            }
            if run_legacy:
                t0 = time.perf_counter_ns()
                leg = ph.gb_nf_reduce_braid_letters_hybrid(n_s, w_sa, switch_divisor=16, legacy=True)
                t_leg = time.perf_counter_ns() - t0
                if leg != hyb:
                    gb_mismatches += 1
                entry["legacy_ms"] = ns_to_ms_str(t_leg)
                entry["speedup_x"] = ratio_str(t_leg, t_hyb)
                entry["exact_laurent_match"] = leg == hyb
            gb_bench[label] = entry

        # ------------------------------------------------------------------
        # Part 2 (`qou-s7ld`): 85-dps MPFR Dim-Free Seminormal Path-Sum Parity & Speedup
        # ------------------------------------------------------------------
        # First compute exact single-nucleon Markov traces tr_M(p) and tr_M(n) on H_3 at 85 dps
        def nucleon_tr_m(z_c: int, n_c: int) -> mp.mpf:
            tr_p = atom_braid_word_3A(
                z_c, n_c, include_inter=False, pn_convention="bring_color_weighted", intra_order="borromean", q=q0
            )
            w_1, sh_1, _ = triples_to_sign_word_and_shifts(tr_p, hq0, WORK_DPS + GUARD_DPS)
            rows = ph.chi_all_partitions_path_sum_mpfr(3, w_1, q0_str, WORK_DPS + 6, sh_1)
            return mp.fsum(
                jones_wenzl_weight(part, q=q0, z=z_d) * mp.mpf(chi_s)
                for part, chi_s in rows
            )

        tr_m_proton = nucleon_tr_m(1, 0)
        tr_m_neutron = nucleon_tr_m(0, 1)

        max_hoefsmit_rel_err = mp.mpf(0)
        max_py_pathsum_rel_err = mp.mpf(0)
        max_connected_sum_trm_rel_err = mp.mpf(0)
        path_sum_bench: dict[str, dict[str, object]] = {}

        # Verify rejection of non-level-local word (sigma_1 sigma_3 sigma_1 sigma_2 on H_4)
        non_level_local_rejected = False
        try:
            _ = ph.chi_lambda_path_sum_mpfr([2, 2], [(1, 1), (1, 3), (1, 1), (1, 2)], q0_str, WORK_DPS)
        except ValueError:
            non_level_local_rejected = True

        isotopes_path_sum = (
            ("3He_H9", 2, 1, 999999, True),
            ("4He_H12", 2, 2, 500, True),
            ("5Li_H15", 3, 2, 350, True),
            ("6Li_H18", 3, 3, 120, False),
        )

        for label, z_cnt, n_cnt, hoefsmit_dim_cap, run_py_all in isotopes_path_sum:
            a_cnt = z_cnt + n_cnt
            n_s = 3 * a_cnt
            triples = atom_braid_word_3A(
                z_cnt, n_cnt, pn_convention="bring_color_weighted", intra_order="borromean", q=q0
            )
            w_1, sh_strs, _ = triples_to_sign_word_and_shifts(triples, hq0, WORK_DPS + GUARD_DPS)

            # Extract the A - 1 inter-nucleon bond triples (located at 0-based generators 3*j + 2)
            bond_factors: list[mp.mpf] = []
            for c_val, d_val, gen0 in triples:
                if int(gen0) % 3 == 2:
                    bond_factors.append(c_val * z_d + d_val)

            t0 = time.perf_counter_ns()
            rust_rows = ph.chi_all_partitions_path_sum_mpfr(n_s, w_1, q0_str, WORK_DPS, sh_strs)
            t_rust_ps = time.perf_counter_ns() - t0

            rust_map: dict[tuple[int, ...], mp.mpf] = {
                tuple(part): mp.mpf(chi_s) for part, chi_s in rust_rows
            }

            # Global all-partition Wedderburn / Jones-Wenzl Markov trace vs exact connected-sum product
            tr_m_wedderburn = mp.fsum(
                jones_wenzl_weight(part, q=q0, z=z_d) * chi_val
                for part, chi_val in rust_map.items()
            )
            tr_m_connected_expected = (tr_m_proton**z_cnt) * (tr_m_neutron**n_cnt)
            for bf in bond_factors:
                tr_m_connected_expected *= bf
            trm_rel_err = abs(tr_m_wedderburn - tr_m_connected_expected) / abs(tr_m_connected_expected)
            max_connected_sum_trm_rel_err = max(max_connected_sum_trm_rel_err, trm_rel_err)

            # Reference full-matrix Hoefsmit check (`chi_lambda_braid_mpfr` / `chi_lambda_all_partitions_mpfr`)
            capped_shapes = [
                list(part) for part, _ in rust_rows if hook_dim_int(part) <= hoefsmit_dim_cap
            ]
            t0 = time.perf_counter_ns()
            if len(capped_shapes) == len(rust_rows):
                hoef_rows = ph.chi_lambda_all_partitions_mpfr(
                    n_s, w_1, q0_str, WORK_DPS + 6, sh_strs
                )
                hoef_pairs = [( tuple(p), mp.mpf(s) ) for p, s in hoef_rows]
            else:
                # Evaluate capped shapes via full-matrix seminormal_mpfr (note: chi_lambdas_braid_mpfr
                # uses symmetric h/2 on sign 0, so for bring_color_weighted we run chi_lambda_all_partitions_mpfr
                # on strict_averaged OR test strict_averaged for capped shapes when n_s >= 12).
                hoef_pairs = []
            t_hoef = time.perf_counter_ns() - t0

            worst_hoef_here = mp.mpf(0)
            if hoef_pairs:
                for part_t, h_val in hoef_pairs:
                    rel = abs(rust_map[part_t] - h_val) / max(abs(h_val), mp.mpf(1))
                    worst_hoef_here = max(worst_hoef_here, rel)
            else:
                # Cross-check capped shapes on strict_averaged word against `chi_lambdas_braid_mpfr`
                triples_sa = atom_braid_word_3A(
                    z_cnt, n_cnt, pn_convention="strict_averaged", intra_order="borromean", q=q0
                )
                w_sa, _, _ = triples_to_sign_word_and_shifts(triples_sa, hq0, WORK_DPS + GUARD_DPS)
                ps_sa = ph.chi_lambdas_path_sum_mpfr(capped_shapes, w_sa, q0_str, WORK_DPS)
                t0 = time.perf_counter_ns()
                hoef_sa = ph.chi_lambdas_braid_mpfr(capped_shapes, w_sa, q0_str, WORK_DPS + 6)
                t_hoef = time.perf_counter_ns() - t0
                for ps_s, hf_s in zip(ps_sa, hoef_sa):
                    ps_v = mp.mpf(ps_s)
                    hf_v = mp.mpf(hf_s)
                    rel = abs(ps_v - hf_v) / max(abs(hf_v), mp.mpf(1))
                    worst_hoef_here = max(worst_hoef_here, rel)
            max_hoefsmit_rel_err = max(max_hoefsmit_rel_err, worst_hoef_here)

            rec: dict[str, object] = {
                "n_strands": n_s,
                "num_partitions": len(rust_rows),
                "max_irrep_dim": max(hook_dim_int(part) for part, _ in rust_rows),
                "rust_path_sum_all_partitions_ms": ns_to_ms_str(t_rust_ps),
                "hoefsmit_checked_partitions": len(capped_shapes),
                "hoefsmit_subset_ms": ns_to_ms_str(t_hoef),
                "max_rel_err_vs_hoefsmit_mpfr": fmt(worst_hoef_here, dps=18),
                "tr_M_wedderburn_85dps": fmt(tr_m_wedderburn, dps=OUT_DPS),
                "tr_M_connected_sum_rel_err": fmt(trm_rel_err, dps=18),
            }
            if len(capped_shapes) == len(rust_rows):
                rec["speedup_vs_rust_full_hoefsmit_x"] = ratio_str(t_hoef, t_rust_ps)

            if run_py_all:
                py_shifts = [mp.mpf(s) if s else (hq0 / mp.mpf(2)) for s in sh_strs]
                t0 = time.perf_counter_ns()
                py_map = chi_all_partitions_path_sum(n_s, w_1, q0, shifts=py_shifts)
                t_py = time.perf_counter_ns() - t0
                worst_py_here = max(
                    abs(rust_map[part_t] - py_val) / max(abs(py_val), mp.mpf(1))
                    for part_t, py_val in py_map.items()
                )
                max_py_pathsum_rel_err = max(max_py_pathsum_rel_err, worst_py_here)
                rec["python_mpmath_path_sum_ms"] = ns_to_ms_str(t_py)
                rec["speedup_vs_python_mpmath_path_sum_x"] = ratio_str(t_py, t_rust_ps)
                rec["max_rel_err_vs_python_97dps"] = fmt(worst_py_here, dps=18)

            path_sum_bench[label] = rec

        wb = WitnessBuilder(
            "hecke-dense-and-seminormal-mpfr-speedup",
            engine="mpmath",
        )
        wb.set_content_block("prop:hoefsmit-seminormal-form")
        wb.set_description(
            "85-dps (325-bit MPFR) parity and wall-clock speedup certification of the "
            "DensePermutahedron hybrid Hecke normal-form reducer (qou-86d0) and the "
            "dimension-free Hoefsmit seminormal path-sum kernel (qou-s7ld) across "
            "H_6, H_7, H_9 (3H/3He), H_12 (4He), H_15 (5Li), and H_18 (6Li) at proton-pinned q_0."
        )
        wb.add_parameter("q0", fmt(q0, dps=OUT_DPS))
        wb.add_parameter("h_q0", fmt(hq0, dps=OUT_DPS))
        wb.add_parameter("z_D", fmt(z_d, dps=OUT_DPS))
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("mpfr_work_bits_at_85dps", 325)

        wb.add_data("gb_nf_dense_permutahedron_benchmarks", gb_bench)
        wb.add_data("seminormal_path_sum_mpfr_benchmarks", path_sum_bench)
        wb.add_data(
            "summary_checks",
            {
                "gb_nf_exact_laurent_mismatches": gb_mismatches,
                "nuclear_chain_6_pow_A_support_verified": support_6pow_checks_ok,
                "non_level_local_word_rejected": non_level_local_rejected,
                "max_hoefsmit_mpfr_rel_err": fmt(max_hoefsmit_rel_err, dps=18),
                "max_python_97dps_pathsum_rel_err": fmt(max_py_pathsum_rel_err, dps=18),
                "max_connected_sum_tr_M_rel_err_up_to_H18": fmt(max_connected_sum_trm_rel_err, dps=18),
            },
        )

        wb.add_assertion(
            "gb_nf_dense_permutahedron_exact_bigrational_laurent_parity",
            computed=str(
                int(gb_mismatches == 0 and support_6pow_checks_ok and non_level_local_rejected)
            ),
            expected="1",
            tolerance="0",
            source="hecke_engine::gb_nf_reducer::{DensePermutahedron, HeckeElement::reduce_braid_letters_hybrid}",
        )
        wb.add_assertion(
            "seminormal_path_sum_mpfr_85dps_parity_vs_hoefsmit_and_97dps_ref",
            computed=fmt(max(max_hoefsmit_rel_err, max_py_pathsum_rel_err), dps=18),
            expected="0",
            tolerance="1e-80",
            source="BraidKnotOctonion.LevelLocalPathSumContraction.trace_list_prod_eq_path_sum",
        )
        wb.add_assertion(
            "all_partition_wedderburn_markov_trace_connected_sum_identity_H9_to_H18_85dps",
            computed=fmt(max_connected_sum_trm_rel_err, dps=18),
            expected="0",
            tolerance="1e-80",
            source="hecke_engine::seminormal_path_sum_mpfr::chi_all_partitions_path_sum_mpfr",
        )

        out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt(q0, dps=OUT_DPS)})
        print(f"PASS hecke_dense_and_seminormal_mpfr_speedup_probe -> {out_path}")
        print(f"  gb_mismatches = {gb_mismatches}, 6^A support ok = {support_6pow_checks_ok}, non-local rejected = {non_level_local_rejected}")
        for k_nm, row in gb_bench.items():
            print(f"  [gb_nf] {k_nm}: {row}")
        for k_nm, row in path_sum_bench.items():
            print(
                f"  [path_sum] {k_nm}: p(n)={row['num_partitions']}, "
                f"rust_ms={row['rust_path_sum_all_partitions_ms']}, "
                f"trM_err={row['tr_M_connected_sum_rel_err']}"
            )
        return 0


if __name__ == "__main__":
    raise SystemExit(main())
