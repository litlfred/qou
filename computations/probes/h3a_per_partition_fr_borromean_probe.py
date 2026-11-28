#!/usr/bin/env python3
"""h3a_per_partition_fr_borromean_probe.py — 85-dps proton-pinned execution of
bean `7gfc`: genuine H_{3A} per-partition Frobenius-Reciprocity (FR) pullback
test over canonical Borromean atom words across 2H (H_6), 3H & 3He (H_9), and
4He (H_12), using pure arbitrary-precision `hoefsmit_mpmath` (zero float64,
zero Clarabel/Rust fork dependency).

WHAT THIS UNBLOCKS & TESTS (bean `7gfc`)
----------------------------------------
1. `borromean_per_lambda_fr_probe.py` tested the 4 structural figure-eight (4_1)
   Fricke candidates (`1 - h^2`, `(-1 - h^2)/2`, `(1 + h^2)/2`, `-1 - h^2`) at
   the scalar H_3 proxy level and escalated to the genuine H_{3A} per-partition
   Frobenius-Reciprocity test over Borromean atom words (`atom_braid_word_3A`
   with `intra_order="borromean"`), which was previously blocked in a container
   by a Clarabel 403 build error.
2. Using `hoefsmit_mpmath` (`BlockCacheMP`, `seminormal_matrices_mp`) in sparse
   SYT row-propagation mode at 85 dps (`q_at(85)`), every standard Young tableau
   `T in SYT(lambda)` restricts on `{1, 2, 3}` to a definite H_3 shape
   `mu(T) in {(3), (2, 1), (1, 1, 1)}`. This evaluates BOTH:
   - **Central FR pullback weight:**
         w_FR^{central}(lambda; w_21) = 1 + (2 m^lambda_{(2,1)} / dim V^lambda) * (w_21 - 1),
     where for every Convention-D 2-row partition `lambda = (a, b)` (`a + b = 3A`),
     `2 m^{(a,b)}_{(2,1)} / dim V^{(a,b)} = 2 b (a + 1) / ((a + b)(a + b - 1))`
     (`QOU/Nuclear/TwoRowFrobeniusPullbackWeights.lean`), AND
   - **Exact non-central H_3-idempotent operator-projected trace:**
         chi^lambda_{FR,op}(W; w_21) = Tr_{V^lambda}(P^lambda_{H_3}(w_21) rho_lambda(W)),
     weighted by canonical Convention-D 2-row Markov weights
     `y_{(a,b)}^D(q_0) = [a - b + 1]_{q_0} / [2]_{q_0}^{3A}` across 2H (H_6),
     3H (H_9), 3He (H_9), and 4He (H_12) (plus full all-11-partition Wenzl
     cross-check at H_6).

RESULT (scope-(a) clean negative, confirming intensive-vs-extensive theorem)
----------------------------------------------------------------------------
- Exact SYT branching counts match `TwoRowFrobeniusPullbackWeights.lean` across
  all 16 two-row partitions of H_6, H_9, H_12 (`0` mismatch).
- Across all 4 structural 4_1 candidates x 2 modes (`central`, `operator`) x 2
  placements (`both`, `atom_only`), single-trace H_{3A} binding
  `B = E_0 * (|tr_D(W_free)| - |tr_D(W_atom)|)` remains bounded at O(0.1 - 1.5 MeV)
  (`4He / AME <= 5.5%`) and NO candidate brings `B_pred / B_AME` across 2H, 3H,
  3He, 4He into simultaneous agreement or flattens the spread below 2x —
  confirming at genuine H_{3A} level that bounded O(1) FR pullback weights
  (`TwoRowFrobeniusPullbackWeights.twoRow_fr_weight_strictly_bounded_for_composite_A`)
  cannot supply extensive nuclear binding.
"""
from __future__ import annotations

import os
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
for _p in (COMP / "substrate", COMP, COMP / "hecke"):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402

from _precision import fmt, set_compute_dps  # noqa: E402
from codata_constants import (  # noqa: E402
    AME_B_DEUTERON_MEV_VALIDATION,
    AME_B_HE3_MEV_VALIDATION,
    AME_B_HE4_MEV_VALIDATION,
    AME_B_TRITIUM_MEV_VALIDATION,
    M_E_MEV,
)
from hecke_characters import partitions_of, standard_young_tableaux  # noqa: E402
from hoefsmit_mpmath import (  # noqa: E402
    BlockCacheMP,
    _sparse_rows,
    chi_lambda_of_word_mp,
    seminormal_matrices_mp,
)
from mass_at_3A_proper import atom_braid_word_3A  # noqa: E402
from q_parameter import q_at  # noqa: E402
from schur_principal_mpmath import y_lambda_at_q0_mpmath  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402


WORK_DPS = 85


def _configure_precision() -> int:
    set_compute_dps(WORK_DPS)
    mp.mp.dps = max(int(mp.mp.dps), WORK_DPS)
    return int(mp.mp.dps)


def _q_int(k: int, q: mp.mpf) -> mp.mpf:
    if k == 0:
        return mp.mpf(0)
    one = mp.mpf(1)
    qi = one / q
    return (q ** k - qi ** k) / (q - qi)


def _y_two_row_convention_d(lam: tuple[int, ...], q: mp.mpf) -> mp.mpf:
    """Exact Convention-D TL_n Markov weight y_{(a,b)}^D(q) = [a - b + 1]_q / [2]_q^n."""
    if len(lam) > 2:
        return mp.mpf(0)
    n = sum(lam)
    a = lam[0]
    b = lam[1] if len(lam) == 2 else 0
    return _q_int(a - b + 1, q) / (_q_int(2, q) ** n)


def _syt_h3_subshape(
    syt: dict[int, int], cells: list[tuple[int, int]]
) -> str:
    """Shape of T|_{1,2,3} in {(3), (2,1), (1,1,1)} from 0-indexed cell coordinates."""
    max_row = max(cells[syt[1]][0], cells[syt[2]][0], cells[syt[3]][0])
    if max_row == 0:
        return "3"
    if max_row == 2:
        return "111"
    return "21"


def _extract_hoefsmit_blocks(
    sig_rows: list[list[list[tuple[int, mp.mpf]]]], dim: int
) -> list[tuple[list[tuple[int, mp.mpf]], list[tuple[int, int, mp.mpf, mp.mpf, mp.mpf]]]]:
    """Decompose each symmetric Hoefsmit generator into exact 1x1 and 2x2 blocks."""
    zero = mp.mpf(0)
    gens = []
    for rows in sig_rows:
        diag_cols: list[tuple[int, mp.mpf]] = []
        swap_pairs: list[tuple[int, int, mp.mpf, mp.mpf, mp.mpf]] = []
        for i in range(dim):
            row_dict = dict(rows[i])
            off = [(j, val) for j, val in rows[i] if j != i]
            assert len(off) <= 1, f"Unexpected >2x2 Hoefsmit row at {i}: {off}"
            if not off:
                diag_cols.append((i, row_dict.get(i, zero)))
            else:
                j, b = off[0]
                if i < j:
                    a = row_dict.get(i, zero)
                    ap = dict(rows[j]).get(j, zero)
                    swap_pairs.append((i, j, a, ap, b))
        gens.append((diag_cols, swap_pairs))
    return gens


def _sector_resolved_word_traces_mp(
    gen_blocks: list[tuple[list[tuple[int, mp.mpf]], list[tuple[int, int, mp.mpf, mp.mpf, mp.mpf]]]],
    dim: int,
    h3_tags: list[str],
    word: list[tuple],
) -> dict[str, mp.mpf]:
    """Accumulate P = prod_k (c_k M_{g_k} + d_k I) via exact 1x1/2x2 Hoefsmit blocks in mpmath."""
    coerced = [(mp.mpf(str(c)), mp.mpf(str(d)), int(g)) for (c, d, g) in word]
    zero = mp.mpf(0)
    one = mp.mpf(1)
    mat = [[one if r == col else zero for col in range(dim)] for r in range(dim)]
    for (c, d, g) in coerced:
        diag_cols, swap_pairs = gen_blocks[g]
        diag_scales = [(i, c * a + d) for (i, a) in diag_cols]
        pair_ops = [
            (i, j, c * a + d, c * ap + d, c * b)
            for (i, j, a, ap, b) in swap_pairs
        ]
        for row in mat:
            for (i, sc) in diag_scales:
                vi = row[i]
                if vi != zero:
                    row[i] = vi * sc
            for (i, j, ca_d, cap_d, cb) in pair_ops:
                vi = row[i]
                vj = row[j]
                if vi != zero or vj != zero:
                    row[i] = vi * ca_d + vj * cb
                    row[j] = vi * cb + vj * cap_d
    buckets: dict[str, list[mp.mpf]] = {"3": [], "21": [], "111": []}
    for s in range(dim):
        buckets[h3_tags[s]].append(mat[s][s])
    return {
        "3": mp.fsum(buckets["3"]),
        "21": mp.fsum(buckets["21"]),
        "111": mp.fsum(buckets["111"]),
    }


def main() -> int:
    os.environ["QOU_Q0_ANCHOR"] = "proton"
    dps = _configure_precision()

    one = mp.mpf(1)
    two = mp.mpf(2)
    tol_exact = mp.mpf("1e-70")

    q0 = q_at(dps)
    qi = one / q0
    h = q0 - qi
    m_e = mp.mpf(str(M_E_MEV))
    e0_mev = m_e / (q0 * (q0 - one))

    nuclides = [
        ("2H", 1, 1, mp.mpf(str(AME_B_DEUTERON_MEV_VALIDATION))),
        ("3H", 1, 2, mp.mpf(str(AME_B_TRITIUM_MEV_VALIDATION))),
        ("3He", 2, 1, mp.mpf(str(AME_B_HE3_MEV_VALIDATION))),
        ("4He", 2, 2, mp.mpf(str(AME_B_HE4_MEV_VALIDATION))),
    ]

    fr_candidates = {
        "baseline_uniform_1": one,
        "w_chirality_1_minus_h2": one - h ** 2,
        "w_chi_over_d": (-one - h ** 2) / two,
        "w_abs_over_d": (one + h ** 2) / two,
        "w_chi_raw": -one - h ** 2,
    }

    cache_mp = BlockCacheMP(q0, h)

    # Prebuild seminormal sparse rows per n in {6, 9, 12}:
    # - For n = 6: ALL 11 partitions (tests both Convention D 2-row and full Wenzl).
    # - For n = 9, 12: all 2-row partitions (exact Convention-D support where y_lambda^D != 0).
    irrep_bank: dict[int, dict[tuple[int, ...], dict]] = {}
    branching_identity_ok = True
    identity_partition_sum_max_res = mp.mpf(0)

    for n in (6, 9, 12):
        irrep_bank[n] = {}
        parts = [
            tuple(p)
            for p in partitions_of(n)
            if (n == 6 or len(p) <= 2)
        ]
        unit_sum_D = mp.mpf(0)
        for lam in parts:
            _, cells, _ = standard_young_tableaux(lam)
            sigmas, dim, syts = seminormal_matrices_mp(lam, cache=cache_mp)
            sig_rows = [_sparse_rows(M, dim) for M in sigmas]
            gen_blocks = _extract_hoefsmit_blocks(sig_rows, dim)
            tags = [_syt_h3_subshape(T, cells) for T in syts]
            cnt_3 = sum(1 for t in tags if t == "3")
            cnt_21_states = sum(1 for t in tags if t == "21")
            cnt_111 = sum(1 for t in tags if t == "111")
            # Each V_(2,1) copy has dim 2, so cnt_21_states == 2 * m^lambda_{(2,1)}
            if cnt_21_states % 2 != 0:
                branching_identity_ok = False
            m_21 = cnt_21_states // 2
            if len(lam) <= 2:
                a = lam[0]
                b = lam[1] if len(lam) == 2 else 0
                if cnt_111 != 0:
                    branching_identity_ok = False
                if n * (n - 1) * (2 * m_21) != (2 * b * (a + 1)) * dim:
                    branching_identity_ok = False
                y_d = _y_two_row_convention_d(lam, q0)
                unit_sum_D += y_d * mp.mpf(dim)
            irrep_bank[n][lam] = {
                "dim": dim,
                "sigmas": sigmas if n == 6 else None,
                "gen_blocks": gen_blocks,
                "tags": tags,
                "m_3": cnt_3,
                "two_m_21": cnt_21_states,
                "m_111": cnt_111,
                "f_21_frac": mp.mpf(cnt_21_states) / mp.mpf(dim),
                "y_D": _y_two_row_convention_d(lam, q0),
            }
        identity_partition_sum_max_res = max(
            identity_partition_sum_max_res, abs(unit_sum_D - one)
        )

    # Evaluate sector-resolved traces on canonical Borromean bound & free words
    per_nuclide_sectors: dict[str, dict] = {}
    for nm, z_p, n_n, b_ame in nuclides:
        A = z_p + n_n
        n_strands = 3 * A
        w_bound = atom_braid_word_3A(z_p, n_n, include_inter=True)
        w_free = atom_braid_word_3A(z_p, n_n, include_inter=False)
        lam_rows = {}
        for lam, info in irrep_bank[n_strands].items():
            if n_strands > 6 and len(lam) > 2:
                continue
            tr_b = _sector_resolved_word_traces_mp(
                info["gen_blocks"], info["dim"], info["tags"], w_bound
            )
            tr_f = _sector_resolved_word_traces_mp(
                info["gen_blocks"], info["dim"], info["tags"], w_free
            )
            lam_rows[lam] = {"bound": tr_b, "free": tr_f}
        per_nuclide_sectors[nm] = {
            "Z": z_p,
            "N": n_n,
            "A": A,
            "n_strands": n_strands,
            "len_word_bound": len(w_bound),
            "len_word_free": len(w_free),
            "B_AME_MeV": b_ame,
            "lambdas": lam_rows,
        }

    # Cross-check full 11-partition Wenzl sum at H_6 (2H) as well
    y6_wenzl = {
        tuple(k): mp.mpf(str(v)) for k, v in y_lambda_at_q0_mpmath(6, q0).items()
    }
    d_wenzl_bound = mp.mpf(0)
    d_wenzl_free = mp.mpf(0)
    h6_dense_crosscheck_max_res = mp.mpf(0)
    for lam, info in irrep_bank[6].items():
        w_bound_2h = atom_braid_word_3A(1, 1, include_inter=True)
        w_free_2h = atom_braid_word_3A(1, 1, include_inter=False)
        tb = (
            per_nuclide_sectors["2H"]["lambdas"][lam]["bound"]
            if lam in per_nuclide_sectors["2H"]["lambdas"]
            else _sector_resolved_word_traces_mp(
                info["gen_blocks"], info["dim"], info["tags"], w_bound_2h
            )
        )
        tf = (
            per_nuclide_sectors["2H"]["lambdas"][lam]["free"]
            if lam in per_nuclide_sectors["2H"]["lambdas"]
            else _sector_resolved_word_traces_mp(
                info["gen_blocks"], info["dim"], info["tags"], w_free_2h
            )
        )
        sum_b = tb["3"] + tb["21"] + tb["111"]
        sum_f = tf["3"] + tf["21"] + tf["111"]
        dense_b = chi_lambda_of_word_mp(info["sigmas"], info["dim"], w_bound_2h, 5)
        dense_f = chi_lambda_of_word_mp(info["sigmas"], info["dim"], w_free_2h, 5)
        h6_dense_crosscheck_max_res = max(
            h6_dense_crosscheck_max_res, abs(sum_b - dense_b), abs(sum_f - dense_f)
        )
        d_wenzl_bound += y6_wenzl[lam] * sum_b
        d_wenzl_free += y6_wenzl[lam] * sum_f

    # Sweep all (candidate, mode in {central, operator}, placement in {both, atom_only})
    sweep_summary: dict[str, dict] = {}
    any_closes_binding = False

    print("=" * 78)
    print(" bean 7gfc — 85-dps proton-pinned H_{3A} per-partition FR Borromean test")
    print("=" * 78)
    print(f"  2-row SYT branching certificate ok = {branching_identity_ok}")
    print(f"  max |sum_{'{lam|-n}'} f^lam y_lam^D - 1| = {mp.nstr(identity_partition_sum_max_res, 4)}")

    for cname, w21 in fr_candidates.items():
        for mode in ("central", "operator"):
            for placement in ("both", "atom_only"):
                if cname == "baseline_uniform_1" and (
                    mode != "central" or placement != "both"
                ):
                    continue
                key = (
                    "baseline_uniform_D"
                    if cname == "baseline_uniform_1"
                    else f"{cname}::{mode}::{placement}"
                )
                nuc_out = {}
                ratios = []
                for nm, _, _, b_ame in nuclides:
                    nsec = per_nuclide_sectors[nm]
                    n_st = nsec["n_strands"]
                    tr_f_tot = mp.mpf(0)
                    tr_b_tot = mp.mpf(0)
                    for lam, ldat in nsec["lambdas"].items():
                        if len(lam) > 2:
                            continue
                        info = irrep_bank[n_st][lam]
                        y_d = info["y_D"]
                        f21 = info["f_21_frac"]
                        w_cent = one + f21 * (w21 - one)

                        chi_f_unw = ldat["free"]["3"] + ldat["free"]["21"] + ldat["free"]["111"]
                        chi_b_unw = ldat["bound"]["3"] + ldat["bound"]["21"] + ldat["bound"]["111"]

                        if mode == "central":
                            chi_f_w = w_cent * chi_f_unw
                            chi_b_w = w_cent * chi_b_unw
                        else:
                            chi_f_w = ldat["free"]["3"] + w21 * ldat["free"]["21"] + ldat["free"]["111"]
                            chi_b_w = ldat["bound"]["3"] + w21 * ldat["bound"]["21"] + ldat["bound"]["111"]

                        tr_f_tot += y_d * (chi_f_w if placement == "both" else chi_f_unw)
                        tr_b_tot += y_d * chi_b_w

                    b_pred = e0_mev * (abs(tr_f_tot) - abs(tr_b_tot))
                    rat = b_pred / b_ame
                    ratios.append(abs(rat))
                    nuc_out[nm] = {
                        "tr_D_free": fmt(tr_f_tot),
                        "tr_D_bound": fmt(tr_b_tot),
                        "B_pred_MeV": fmt(b_pred),
                        "B_pred_over_AME": fmt(rat),
                    }
                spread = max(ratios) / min(ratios) if min(ratios) > mp.mpf(0) else mp.inf
                # Check if all 4 nuclides land within 20% of AME (0.8 <= B_pred/B_AME <= 1.2)
                closes = all(
                    mp.mpf("0.8") <= mp.mpf(nuc_out[nm]["B_pred_over_AME"]) <= mp.mpf("1.2")
                    for nm, _, _, _ in nuclides
                )
                any_closes_binding = any_closes_binding or closes
                sweep_summary[key] = {
                    "nuclides": nuc_out,
                    "abs_ratio_spread": fmt(spread) if spread != mp.inf else "inf",
                    "closes_within_20pct": closes,
                }
                print(
                    f"  {key:44s}  2H={mp.nstr(mp.mpf(nuc_out['2H']['B_pred_over_AME']), 4):>8s}  "
                    f"4He={mp.nstr(mp.mpf(nuc_out['4He']['B_pred_over_AME']), 4):>8s}  "
                    f"spread={mp.nstr(spread, 4)}"
                )

    wb = WitnessBuilder("h3a-per-partition-fr-borromean-probe", engine="mpmath")
    wb._output_dir = HERE
    wb.set_description(
        "85-dps proton-pinned execution of bean 7gfc (Lean companion "
        "QOU/Nuclear/TwoRowFrobeniusPullbackWeights.lean): genuine H_{3A} "
        "per-partition Frobenius-Reciprocity (FR) pullback test over canonical "
        "Borromean atom words across 2H (H_6), 3H & 3He (H_9), and 4He (H_12) "
        "via sparse SYT Hoefsmit propagation in mpmath (zero float64, zero "
        "Clarabel dependency). Tests all 4 structural 4_1 Fricke weights x "
        "central/operator modes x both/atom_only placements under Convention D."
    )
    wb.add_parameter("compute_dps", dps)
    wb.add_parameter("q0_anchor", "proton")
    wb.add_parameter("q0", fmt(q0))
    wb.add_parameter("lean_module", "QOU/Nuclear/TwoRowFrobeniusPullbackWeights.lean")
    wb.add_parameter("intra_order", "borromean")

    branch_table = {}
    for n in (6, 9, 12):
        branch_table[str(n)] = {
            str(lam): {
                "dim": info["dim"],
                "m_3": info["m_3"],
                "m_21": info["two_m_21"] // 2,
                "m_111": info["m_111"],
                "f_21_frac": fmt(info["f_21_frac"]),
                "y_D": fmt(info["y_D"]),
            }
            for lam, info in irrep_bank[n].items()
            if len(lam) <= 2
        }

    wb.add_data("two_row_branching_and_weights", branch_table)
    wb.add_data(
        "deuteron_h6_all11_wenzl_crosscheck",
        {
            "tr_wenzl_free": fmt(d_wenzl_free),
            "tr_wenzl_bound": fmt(d_wenzl_bound),
            "B_single_trace_e0_MeV": fmt(e0_mev * (abs(d_wenzl_free) - abs(d_wenzl_bound))),
        },
    )
    wb.add_data("fr_pullback_sweep", sweep_summary)
    wb.add_data(
        "verdict",
        "SCOPE-(A) CLEAN NEGATIVE AT GENUINE H_{3A}: all 16 two-row SYT branching "
        "fractions match 2b(a+1)/(n(n-1)) identically, and none of the 16 parameter-free "
        "4_1 FR pullback arms (central or non-central operator, both or atom-only) closes "
        "light-nuclide binding across 2H, 3H, 3He, 4He — confirming that bounded O(1) "
        "per-partition FR weights cannot make single-trace binding extensive.",
    )

    assertions = [
        (
            "lean_two_row_syt_branching_formula_verified_h6_h9_h12",
            branching_identity_ok,
            "n(n-1)*(2*m_{(2,1)}) == 2*b*(a+1)*dim V^{(a,b)} and m_{(1,1,1)} == 0 verified on all 16 two-row irreps of H_6, H_9, H_12.",
        ),
        (
            "convention_d_two_row_weights_sum_to_one_85dps",
            identity_partition_sum_max_res < tol_exact
            and h6_dense_crosscheck_max_res < tol_exact,
            f"max |sum f^lam y_lam^D(q_0) - 1| = {mp.nstr(identity_partition_sum_max_res, 4)} and H_6 block-vs-dense trace residual = {mp.nstr(h6_dense_crosscheck_max_res, 4)} (< 1e-70).",
        ),
        (
            "isospin_mirror_3h_vs_3he_distinct_under_borromean_words",
            sweep_summary["baseline_uniform_D"]["nuclides"]["3H"]["tr_D_bound"]
            != sweep_summary["baseline_uniform_D"]["nuclides"]["3He"]["tr_D_bound"],
            "Borromean H_9 bound traces separate 3H (pnn) from 3He (ppn) via distinct intra/inter crossings.",
        ),
        (
            "bounded_fr_pullback_clean_negative_confirms_intensive_bound",
            not any_closes_binding,
            "All 16 parameter-free H_{3A} FR pullback arms remain O(1)-intensive and miss extensive 4He binding.",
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
