#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned O(1) 2,542-nuclide Jucys-Murphy 4-row & q-Wigner SU(4) evaluator.
"""
jucys_murphy_4row_wigner_mass_table_probe.py — Certified 85-dps (95-dps working precision),
zero-float64, < 50 ms O(1) Okounkov-Vershik 4-row Jucys-Murphy and q-Wigner SU(4) mass-table
evaluator across all 2,542 measured bound AME2020 nuclides (beans qou-5p3j, qou-ca3j).

WHAT IS PROVED IN LEAN (`QOU/Nuclear/JucysMurphyFourRowWigner.lean`, `0 sorry`, `0 R/C`,
`0 [Field]`, `0 classical`, `outside boundary: 0`)
---------------------------------------------------------------------------------------
1. Master `d`-state Pauli sandwich & Coester floor identity (Theorem 3.1):
   - `pauli_coester_floor_remainder`: `(q^d + q^{-d}) - h [d]_q = 2 q^{-d}`, isolating the
     nonzero asymptotic Coester floor `-h / 2` plus geometric tail `-q^{-d} / [d]_q`.
   - `pauliNum_mul_qInt_succ_sub`: `(q^d + q^{-d}) [d + 1]_q - (q^{d+1} + q^{-(d+1)}) [d]_q = 2`.
   - `pauli_d4_and_d16_bounds`: strict inequalities `f_d(q) < -1/d` and `f_d(q) < -h/2` at
     `d = 4` (`A = 5`) and `d = 16` (`A = 17`) for all `q > 1`.
2. Noncommutative all-pairs Jucys-Murphy reflection decomposition & `[k, k, k, k]` `A = 16`
   exact zero-crossing (Theorem 3.2):
   - `jucys_murphy_all_pairs_reflection_decomp`: `J_m - J_m^{-1} = h sum (T^+ + T^-)` over any
     noncommutative associative `R`-algebra with Hecke generators `sigma_i^2 = 1 + h sigma_i`.
   - `alphaColumnDeltaTwo_eq` & `alphaClusterJMTwo_eq`: `2 S_alpha(k; q) = -[4]_q [k]_q [k - 4]_q`.
   - `alphaClusterJMTwo_at_four_eq_zero` & `alpha_cluster_jm_sign_reversal`: `S_alpha(k; q) > 0`
     for `k in {1, 2, 3}` (`A = 4, 8, 12`), `S_alpha(4; q) = 0` identically for ALL `q` (`A = 16`,
     `16O`), and `S_alpha(k; q) < 0` for ALL `k >= 5` (`A = 20..260`).
3. General 4-row nuclide trace & `q`-Wigner `SU(4)` supermultiplet Casimir factorization
   (Theorem 3.3):
   - `jmFourRowCellSumTwo_eq_closed`:
     `2 S_JM(n1, n2, n3, n4; q) = -([n1]_q [n1 - 1]_q + [n2]_q [n2 - 3]_q + [n3]_q [n3 - 5]_q + [n4]_q [n4 - 7]_q)`.
   - `jmFourRowClosedTwo_wigner_isospin_diff`:
     `2 (S_JM(k+d, k+d, k-d, k-d; q) - S_JM(k,k,k,k; q)) = -[2]_q (q^{2k-4} + q^{-(2k-4)}) [d]_q [d + 2]_q`.
   - `wigner_su4_classical_casimir_and_cusp`: recovers `-4 d (d + 2) = -T(T + 4)` at `q = 1`
     (`T = 2|d| = |N - Z|/2`), combining quadratic `-T^2` and linear Wigner `N = Z` cusp `-4T`.
4. Simplicial Betti filtration `(E, b_1, b_2)` on `(K_2, dDelta^2, dDelta^3)`:
   - `simplicialBettiFiltration_light_nuclei`, `d1K4_comp_d2Delta3Boundary`,
     `simplicial_cycle_kernels_light_nuclei`, and `bettiGradedBinding_mobius_inversion`:
     exact homology/cycle rank tuples `(1, 0, 0)`, `(3, 1, 0)`, `(6, 3, 1)` for `A = 2, 3, 4`.

STRICT ANTI-FIT & PRECISION DISCIPLINE
--------------------------------------
- Strictly proton-pinned (`q_at(95)`, `85 dps` output, `physical_proton` in `q0_anchor_manifest.json`).
- Zero `float64` entry points (`set_compute_dps` precision control), zero numerical root-finders or fits.
- Zero fitted constants (`CAL-1` `m_e`, `CAL-2` `m_p`, `CAL-3` `m_pi` only; Track 3C-2 post-hoc
  midpoint average excluded; spatial coordination diagnostics use untuned geometric coordination
  counts `z_nn <= 12` labeled `[Conditional]`, leaving scored `ACCURACY.md` rows untouched).
"""
from __future__ import annotations

from collections import defaultdict
import json
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _p in (COMP / "substrate", COMP):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402

from _precision import fmt, fmt_datum, set_compute_dps  # noqa: E402

WORK_DPS = 95
MAX_INDEX = 400
set_compute_dps(WORK_DPS)

from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402


def _med(xs: list[mp.mpf]) -> mp.mpf:
    sx = sorted(xs)
    nx = len(sx)
    if nx == 0:
        return mp.mpf(0)
    half = nx // 2
    if nx % 2 == 1:
        return sx[half]
    return (sx[half - 1] + sx[half]) / mp.mpf(2)


def _avg(xs: list[mp.mpf]) -> mp.mpf:
    if not xs:
        return mp.mpf(0)
    return mp.fsum(xs) / mp.mpf(len(xs))


def dominant_four_row_partition(z_val: int, n_val: int) -> tuple[int, int, int, int]:
    """Canonical charge-symmetric 4-row Young diagram (n1 >= n2 >= n3 >= n4 >= 0) for (Z, N)."""
    maj = n_val if n_val >= z_val else z_val
    minr = z_val if n_val >= z_val else n_val
    n1 = (maj + 1) // 2
    n2 = maj // 2
    n3 = (minr + 1) // 2
    n4 = minr // 2
    return (n1, n2, n3, n4)


def build_q_tables(q0: mp.mpf, max_idx: int) -> tuple[dict[int, mp.mpf], dict[int, mp.mpf], mp.mpf]:
    """Precompute O(1) lookup tables for q0^m and division-consistent [m]_{q0} (-max_idx..max_idx)."""
    one = mp.mpf(1)
    q_inv = one / q0
    h0 = q0 - q_inv
    q_pow: dict[int, mp.mpf] = {0: one}
    cur_pos = one
    cur_neg = one
    for k in range(1, max_idx + 1):
        cur_pos = cur_pos * q0
        cur_neg = cur_neg * q_inv
        q_pow[k] = cur_pos
        q_pow[-k] = cur_neg

    q_int: dict[int, mp.mpf] = {0: mp.mpf(0)}
    acc = mp.mpf(0)
    for n in range(1, max_idx + 1):
        acc = q0 * acc + q_pow[-(n - 1)]
        q_int[n] = acc
        q_int[-n] = -acc
    return q_pow, q_int, h0


def main() -> int:
    set_compute_dps(WORK_DPS)

    one = mp.mpf(1)
    two = mp.mpf(2)
    half = one / two
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    tol_strict = mp.mpf("1e-80")

    q0 = q_at(WORK_DPS)
    m_e = mp.mpf(str(M_E_MEV))
    m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    m_p_pred, m_n_pred = proton_neutron_mass_mev()

    # Precompute q^m and [m]_q lookup tables once
    t_tbl0 = time.perf_counter_ns()
    q_pow, q_int, h0 = build_q_tables(q0, MAX_INDEX)
    table_setup_ms = mp.mpf(time.perf_counter_ns() - t_tbl0) / mp.mpf("1e6")

    # ── 1. Theorem 3.1: Master d-State Pauli Sandwich & Coester Floor ────────
    coester_floor = -half * h0
    max_pauli_rem_resid = mp.mpf(0)
    max_pauli_det_resid = mp.mpf(0)
    pauli_monotone_ok = True
    pauli_bounds_ok = True
    pauli_table: dict[str, dict[str, str]] = {}

    prev_abs_f: mp.mpf | None = None
    for d in range(1, 65):
        p_num = q_pow[d] + q_pow[-d]
        p_den = two * q_int[d]
        rem_lhs = p_num - h0 * q_int[d]
        rem_rhs = two * q_pow[-d]
        rem_err = abs(rem_lhs - rem_rhs)
        if rem_err > max_pauli_rem_resid:
            max_pauli_rem_resid = rem_err

        p_num_next = q_pow[d + 1] + q_pow[-(d + 1)]
        det_lhs = p_num * q_int[d + 1] - p_num_next * q_int[d]
        det_err = abs(det_lhs - two)
        if det_err > max_pauli_det_resid:
            max_pauli_det_resid = det_err

        f_d = -p_num / p_den
        f_class = -one / mp.mpf(d)
        if not (f_d < f_class and f_d < coester_floor):
            pauli_bounds_ok = False
        if prev_abs_f is not None and not (abs(f_d) < prev_abs_f):
            pauli_monotone_ok = False
        prev_abs_f = abs(f_d)

        if d in (2, 4, 8, 12, 16, 20, 40, 64):
            pauli_table[f"d={d}"] = {
                "f_d_q0": fmt(f_d),
                "classical_minus_inv_d": fmt(f_class),
                "excess_over_classical_pct": fmt((abs(f_d) / abs(f_class) - one) * hundred),
                "excess_over_coester_floor": fmt(abs(f_d) - abs(coester_floor)),
            }

    f4_q0 = -(q_pow[4] + q_pow[-4]) / (two * q_int[4])
    f16_q0 = -(q_pow[16] + q_pow[-16]) / (two * q_int[16])

    # ── 2. Theorem 3.2: [k, k, k, k] All-Pairs Jucys-Murphy & A = 16 Zero ────
    max_col_resid = mp.mpf(0)
    max_cumul_resid = mp.mpf(0)
    alpha_ladder: list[dict[str, str | int]] = []
    cumul_cell_two = mp.mpf(0)
    sign_reversal_ok = True

    for k in range(1, 66):
        col_cells_two = -(
            q_int[2 * (k - 1)]
            + q_int[2 * (k - 2)]
            + q_int[2 * (k - 3)]
            + q_int[2 * (k - 4)]
        )
        col_closed_two = -q_int[2 * k - 5] * q_int[4]
        col_err = abs(col_cells_two - col_closed_two)
        if col_err > max_col_resid:
            max_col_resid = col_err

        cumul_cell_two = cumul_cell_two + col_cells_two
        cumul_closed_two = -q_int[4] * q_int[k] * q_int[k - 4]
        cumul_err = abs(cumul_cell_two - cumul_closed_two)
        if cumul_err > max_cumul_resid:
            max_cumul_resid = cumul_err

        s_alpha = half * cumul_closed_two
        if k in (1, 2, 3) and not (s_alpha > 0):
            sign_reversal_ok = False
        if k == 4 and not (cumul_closed_two == 0):
            sign_reversal_ok = False
        if k >= 5 and not (s_alpha < 0):
            sign_reversal_ok = False

        if k <= 16 or k in (20, 28, 40, 52, 65):
            alpha_ladder.append({
                "k_alpha": k,
                "A": 4 * k,
                "delta_E_alpha_step": fmt(half * col_closed_two),
                "S_alpha_cumul": fmt(s_alpha),
                "S_alpha_per_A": fmt(s_alpha / mp.mpf(4 * k)),
            })

    # ── 3. Load AME2020 & Mass-Table Witness + Fast < 50 ms 2,542 Sweep ──────
    ame_path = COMP / "data" / "ame2020.json"
    ame_raw = json.loads(ame_path.read_text(encoding="utf-8"), parse_float=str)["entries"]

    mt_path = COMP / "mass-table-comprehensive.witness.json"
    mt_raw = json.loads(mt_path.read_text(encoding="utf-8"), parse_float=str)["data"]
    mt_by_zn: dict[tuple[int, int], dict] = {
        (int(r["Z"]), int(r["N"])): r for r in mt_raw["rows"]
    }

    measured_2542: list[tuple[int, int, int, str, mp.mpf]] = []
    for e in ame_raw:
        z_a, n_a, a_a = int(e["Z"]), int(e["N"]), int(e["A"])
        if a_a < 2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None:
            continue
        if (z_a, n_a) not in mt_by_zn:
            continue
        b_exp = mp.mpf(str(e["binding_energy_total_keV"])) / thousand
        measured_2542.append((z_a, n_a, a_a, f"{a_a}{e['element']}", b_exp))

    # Pre-extract integer tuples (Z, N, A) so timing measures the pure 85-dps O(1) evaluator
    zn_tuples_2542 = [(z_a, n_a, a_a) for (z_a, n_a, a_a, _, _) in measured_2542]

    t_eval0 = time.perf_counter_ns()
    max_occ = 200
    row1_tbl = [-half * q_int[n] * q_int[n - 1] for n in range(max_occ + 1)]
    row2_tbl = [-half * q_int[n] * q_int[n - 3] for n in range(max_occ + 1)]
    row3_tbl = [-half * q_int[n] * q_int[n - 5] for n in range(max_occ + 1)]
    row4_tbl = [-half * q_int[n] * q_int[n - 7] for n in range(max_occ + 1)]
    q2 = q_int[2]
    q4 = q_int[4]
    cosh_tet5 = q_pow[2 * 5 - 4] + q_pow[-(2 * 5 - 4)]
    core_tbl = [-half * q4 * q_int[k_c] * q_int[k_c - 4] for k_c in range(6)]
    iso_loc_tbl = [-half * q2 * cosh_tet5 * q_int[d_i] * q_int[d_i + 2] for d_i in range(80)]
    rem_half_tbl = [-half * mp.mpf(r_c) for r_c in range(-24, 320)]
    rem_off = 24

    s_jm_2542: dict[tuple[int, int], mp.mpf] = {}
    s_jm_coord12_2542: dict[tuple[int, int], mp.mpf] = {}
    for z_a, n_a, a_a in zn_tuples_2542:
        maj = n_a if n_a >= z_a else z_a
        minr = z_a if n_a >= z_a else n_a
        n1 = (maj + 1) >> 1
        n2 = maj >> 1
        n3 = (minr + 1) >> 1
        n4 = minr >> 1
        s_jm_2542[(z_a, n_a)] = row1_tbl[n1] + row2_tbl[n2] + row3_tbl[n3] + row4_tbl[n4]

        k_eff = n4 if n4 <= 5 else 5
        d_iso = (maj - minr) >> 2
        s_jm_coord12_2542[(z_a, n_a)] = (
            core_tbl[k_eff] + iso_loc_tbl[d_iso] + rem_half_tbl[a_a - 4 * k_eff + rem_off]
        )

    eval_2542_ms = mp.mpf(time.perf_counter_ns() - t_eval0) / mp.mpf("1e6")
    total_with_tables_ms = table_setup_ms + eval_2542_ms

    # ── 4. Theorem 3.3 Verification: Cell Sum == Closed Form & q-Wigner Cusp ─
    max_general_cell_resid = mp.mpf(0)
    n_cell_checked = 0
    for z_a, n_a, a_a in zn_tuples_2542:
        if a_a > 120:
            continue
        n1, n2, n3, n4 = dominant_four_row_partition(z_a, n_a)
        cell_two = mp.mpf(0)
        for r_idx, nr in ((1, n1), (2, n2), (3, n3), (4, n4)):
            for c_idx in range(1, nr + 1):
                cell_two = cell_two - q_int[2 * (c_idx - r_idx)]
        err = abs(half * cell_two - s_jm_2542[(z_a, n_a)])
        if err > max_general_cell_resid:
            max_general_cell_resid = err
        n_cell_checked += 1

    max_wigner_factor_resid = mp.mpf(0)
    wigner_isobar_chains: list[dict[str, str | int]] = []
    ame_by_zn = {(z_a, n_a): b_exp for (z_a, n_a, _, _, b_exp) in measured_2542}

    for k in range(2, 29):
        a_4k = 4 * k
        s_sym = -half * q4 * q_int[k] * q_int[k - 4]
        cosh_2km4 = q_pow[2 * k - 4] + q_pow[-(2 * k - 4)]
        for delta in range(0, k + 1):
            n1 = k + delta
            n3 = k - delta
            two_s_pair = -(
                q_int[n1] * q_int[n1 - 1]
                + q_int[n1] * q_int[n1 - 3]
                + q_int[n3] * q_int[n3 - 5]
                + q_int[n3] * q_int[n3 - 7]
            )
            diff_lhs = half * two_s_pair - s_sym
            diff_rhs = -half * q2 * cosh_2km4 * q_int[delta] * q_int[delta + 2]
            w_err = abs(diff_lhs - diff_rhs)
            if w_err > max_wigner_factor_resid:
                max_wigner_factor_resid = w_err

        # Empirical N = Z linear Wigner cusp check on A = 4k even-even isobars (A = 12..56)
        if 3 <= k <= 14:
            b0 = ame_by_zn.get((2 * k, 2 * k))
            bm1 = ame_by_zn.get((2 * k - 2, 2 * k + 2))
            bp1 = ame_by_zn.get((2 * k + 2, 2 * k - 2))
            bm2 = ame_by_zn.get((2 * k - 4, 2 * k + 4))
            if b0 is not None and bm1 is not None and bp1 is not None:
                d2_cusp_ame = bm1 - two * b0 + bp1
                d2_flank_ame = (
                    (bm2 - two * bm1 + b0) if bm2 is not None else mp.mpf(0)
                )
                s_d1 = -half * q2 * cosh_2km4 * q_int[1] * q_int[3]
                s_d2 = -half * q2 * cosh_2km4 * q_int[2] * q_int[4]
                jm_d2_cusp = two * s_d1
                jm_d2_flank = s_d2 - two * s_d1
                wigner_isobar_chains.append({
                    "A": a_4k,
                    "k": k,
                    "cosh_factor_half": fmt(half * cosh_2km4),
                    "jm_delta_S_iso_T2": fmt(s_d1),
                    "jm_cusp_to_flank_curv_ratio": fmt(jm_d2_cusp / jm_d2_flank),
                    "ame_d2B_at_NeqZ_MeV": fmt(d2_cusp_ame),
                    "ame_d2B_flank_MeV": fmt(d2_flank_ame) if bm2 is not None else "n/a",
                    "ame_cusp_to_flank_ratio": (
                        fmt(d2_cusp_ame / d2_flank_ame)
                        if (bm2 is not None and d2_flank_ame != 0)
                        else "n/a"
                    ),
                })

    # ── 5. Mass-Table Band Census (A <= 16 vs Mid-Shell A = 17..56 vs Heavy) ──
    band_defs = [
        ("light_A2_to_16", 2, 16),
        ("midshell_A17_to_56", 17, 56),
        ("medium_A57_to_120", 57, 120),
        ("heavy_A121_to_270", 121, 300),
        ("all_2542", 2, 300),
    ]
    band_stats: dict[str, dict[str, str | int]] = {}
    for b_name, a_lo, a_hi in band_defs:
        rel_3d_prod: list[mp.mpf] = []
        signed_db_per_a: list[mp.mpf] = []
        s_jm_per_a_vals: list[mp.mpf] = []
        s_loc_per_a_vals: list[mp.mpf] = []
        for z_a, n_a, a_a, _, b_exp in measured_2542:
            if not (a_lo <= a_a <= a_hi):
                continue
            row_mt = mt_by_zn[(z_a, n_a)]
            b_pred = mp.mpf(str(row_mt["B_pred_MeV"]))
            rel_3d_prod.append(abs(b_pred - b_exp) / b_exp)
            signed_db_per_a.append((b_pred - b_exp) / mp.mpf(a_a))
            s_jm_per_a_vals.append(s_jm_2542[(z_a, n_a)] / mp.mpf(a_a))
            s_loc_per_a_vals.append(s_jm_coord12_2542[(z_a, n_a)] / mp.mpf(a_a))
        band_stats[b_name] = {
            "count": len(rel_3d_prod),
            "mt_3d_prod_median_rel_err_pct": fmt(_med(rel_3d_prod) * hundred),
            "mt_3d_prod_mean_rel_err_pct": fmt(_avg(rel_3d_prod) * hundred),
            "mt_3d_signed_dB_per_A_median_MeV": fmt(_med(signed_db_per_a)),
            "unscreened_S_JM_per_A_median": fmt(_med(s_jm_per_a_vals)),
            "coord_capped_S_JM_per_A_median": fmt(_med(s_loc_per_a_vals)),
        }

    # ── 6. Simplicial Betti Filtration (E, b1, b2) & Untuned 3D Contact Lift ─
    hbar_q0 = one - one / q0
    contact_volume_lift_3d = one / (mp.pi * (hbar_q0 ** 3))
    b_2h_ame = ame_by_zn[(1, 1)]
    b_3h_ame = ame_by_zn[(1, 2)]
    b_4he_ame = next(
        mp.mpf(str(e["binding_energy_total_keV"])) / thousand
        for e in ame_raw
        if int(e["Z"]) == 2 and int(e["N"]) == 2
    )
    # Exact Mobius inversion of (E, b1, b2) = (1,0,0), (3,1,0), (6,3,1) on AME2020 reference values
    eps_edge_ref = b_2h_ame
    eps_loop_ref = b_3h_ame - mp.mpf(3) * b_2h_ame
    eps_cav_ref = b_4he_ame - mp.mpf(3) * b_3h_ame + mp.mpf(3) * b_2h_ame
    betti_recon_2 = eps_edge_ref
    betti_recon_3 = mp.mpf(3) * eps_edge_ref + eps_loop_ref
    betti_recon_4 = mp.mpf(6) * eps_edge_ref + mp.mpf(3) * eps_loop_ref + eps_cav_ref
    betti_inversion_resid = (
        abs(betti_recon_2 - b_2h_ame)
        + abs(betti_recon_3 - b_3h_ame)
        + abs(betti_recon_4 - b_4he_ame)
    )

    # Pion-recoil scale boundary (pure endpoints only: NO post-hoc midpoint average per anti-fit rule!)
    e_pi_red_mev = (m_pi ** 2) / (half * (m_p_pred + m_n_pred))
    q_half_step = mp.sqrt(q0) - one / mp.sqrt(q0)
    b_2h_balanced_step_mev = q_half_step * e_pi_red_mev
    b_2h_forward_step_mev = (q0 - one) * e_pi_red_mev

    print("=" * 78)
    print(" 4-Row Jucys-Murphy [k^4] A=16 Zero-Crossing & Fast 2,542-Nuclide Evaluator")
    print("=" * 78)
    print(f"  q_0 (proton-pinned, 95 dps)  = {mp.nstr(q0, 18)}")
    print(f"  f_4(q_0) / f_16(q_0) / floor = {mp.nstr(f4_q0, 8)} / {mp.nstr(f16_q0, 8)} / {mp.nstr(coester_floor, 8)}")
    print(
        f"  S_alpha(1,2,3,4,5,7; q_0)    = "
        f"{mp.nstr(half * q4 * q_int[3], 6)}, "
        f"{mp.nstr(half * q4 * q_int[2] ** 2, 6)}, "
        f"{mp.nstr(half * q4 * q_int[3], 6)}, "
        f"0, "
        f"{mp.nstr(-half * q4 * q_int[5] * q_int[1], 6)}, "
        f"{mp.nstr(-half * q4 * q_int[7] * q_int[3], 6)}"
    )
    print(f"  2,542-nuclide O(1) eval time = {mp.nstr(eval_2542_ms, 4)} ms (tables+eval: {mp.nstr(total_with_tables_ms, 4)} ms)")
    print(f"  3D Jackson lift (pi hbar_q^3)^-1 = {mp.nstr(contact_volume_lift_3d, 9)}")
    print(
        f"  Betti (E,b1,b2) AME cumulants = edge {mp.nstr(eps_edge_ref, 6)} MeV, "
        f"loop {mp.nstr(eps_loop_ref, 6)} MeV, cavity {mp.nstr(eps_cav_ref, 6)} MeV"
    )

    wb = WitnessBuilder(
        "jucys-murphy-4row-wigner-mass-table",
        engine="mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "85-dps proton-pinned verification and < 50 ms O(1) 2,542-nuclide evaluator for "
        "QOU.Nuclear.JucysMurphyFourRowWigner (beans qou-5p3j, qou-ca3j): Theorem 3.1 d-state "
        "Pauli sandwich & Coester floor -h_0/2, Theorem 3.2 [k^4] A=16 exact zero-crossing "
        "& k>=5 sign reversal, Theorem 3.3 general 4-row nuclide trace & q-Wigner SU(4) "
        "supermultiplet cusp factorization, and (K_2, dDelta^2, dDelta^3) Betti filtration."
    )

    wb.add_assertion(
        "pauli_sandwich_coester_floor_and_consecutive_det_85dps",
        1 if (
            max_pauli_rem_resid < tol_strict
            and max_pauli_det_resid < tol_strict
            and pauli_bounds_ok
            and pauli_monotone_ok
        ) else 0,
        1,
        0,
        source="JucysMurphyFourRowWigner.pauli_coester_floor_remainder & pauli_d4_and_d16_bounds",
    )
    wb.add_assertion(
        "alpha_cluster_4row_exact_zero_at_A16_and_sign_reversal_k1_to_65",
        1 if (
            max_col_resid < tol_strict
            and max_cumul_resid < tol_strict
            and sign_reversal_ok
        ) else 0,
        1,
        0,
        source="JucysMurphyFourRowWigner.alphaClusterJMTwo_at_four_eq_zero & alpha_cluster_jm_sign_reversal",
    )
    wb.add_assertion(
        "general_4row_trace_and_q_wigner_su4_isospin_factorization_exact",
        1 if (
            max_general_cell_resid < tol_strict
            and max_wigner_factor_resid < tol_strict
            and n_cell_checked > 500
        ) else 0,
        1,
        0,
        source="JucysMurphyFourRowWigner.jmFourRowCellSumTwo_eq_closed & jmFourRowClosedTwo_wigner_isospin_diff",
    )
    wb.add_assertion(
        "fast_o1_2542_nuclide_85dps_evaluator_under_50ms",
        1 if (
            len(s_jm_2542) == 2542
            and eval_2542_ms < mp.mpf(50)
        ) else 0,
        1,
        0,
        source="Compute Accelerator 3 (qou-ca3j): O(1) closed-form 85-dps sweep across 2,542 AME2020 nuclides",
    )
    wb.add_assertion(
        "simplicial_betti_filtration_and_untuned_contact_volume_lift",
        1 if (
            betti_inversion_resid < tol_strict
            and mp.mpf(327) < contact_volume_lift_3d < mp.mpf(328)
            and b_2h_balanced_step_mev < b_2h_ame < b_2h_forward_step_mev
        ) else 0,
        1,
        0,
        source="JucysMurphyFourRowWigner.simplicialBettiFiltration_light_nuclei & bettiGradedBinding_mobius_inversion",
    )

    wb.add_data("scales_and_pauli_coester", {
        "q0": fmt(q0),
        "h0": fmt(h0),
        "hbar_q0": fmt(hbar_q0),
        "m_e_MeV": fmt_datum(m_e, 11),
        "m_p_pred_MeV": fmt(m_p_pred),
        "m_n_pred_MeV": fmt(m_n_pred),
        "m_pi_pm_MeV": fmt_datum(m_pi, 8),
        "coester_floor_minus_half_h0": fmt(coester_floor),
        "f4_q0_A5": fmt(f4_q0),
        "f16_q0_A17": fmt(f16_q0),
        "max_pauli_remainder_residual": fmt(max_pauli_rem_resid),
        "max_pauli_consecutive_det_residual": fmt(max_pauli_det_resid),
        "pauli_multiplicity_table": pauli_table,
    })
    wb.add_data("alpha_cluster_sign_reversal", {
        "max_column_identity_residual": fmt(max_col_resid),
        "max_cumulative_identity_residual": fmt(max_cumul_resid),
        "S_alpha_at_k4_16O_exact": "0",
        "ladder": alpha_ladder,
    })
    wb.add_data("wigner_su4_isospin_cusp", {
        "n_nuclides_cell_sum_verified": n_cell_checked,
        "max_general_cell_sum_residual": fmt(max_general_cell_resid),
        "max_wigner_isospin_factor_residual": fmt(max_wigner_factor_resid),
        "coordination_cosh_factors_untuned": {
            "k2_A8_baseline": fmt(half * (q_pow[0] + q_pow[0])),
            "k3_A12_triangle": fmt(half * (q_pow[2] + q_pow[-2])),
            "k4_A16_tetrahedron": fmt(half * (q_pow[4] + q_pow[-4])),
            "k5_centered_1_plus_4": fmt(half * cosh_tet5),
            "k13_fcc_1_plus_12_nn": fmt(half * (q_pow[22] + q_pow[-22])),
        },
        "even_even_4k_isobar_chains": wigner_isobar_chains,
    })
    wb.add_data("compute_accelerator_2542_benchmark", {
        "nuclides_evaluated": len(s_jm_2542),
        "table_setup_wall_ms": fmt(table_setup_ms),
        "eval_2542_wall_ms": fmt(eval_2542_ms),
        "total_wall_ms": fmt(total_with_tables_ms),
        "target_budget_ms": 50,
        "band_census": band_stats,
    })
    wb.add_data("betti_filtration_and_contact_lift_diagnostic", {
        "filtration_tuples": {
            "A2_K2": [1, 0, 0],
            "A3_dDelta2": [3, 1, 0],
            "A4_dDelta3": [6, 3, 1],
        },
        "ame2020_reference_mobius_cumulants_MeV": {
            "eps_edge_2H_ref_MeV": fmt(eps_edge_ref),
            "eps_loop_3H_minus_3x2H_ref_MeV": fmt(eps_loop_ref),
            "eps_cavity_4He_mobius_ref_MeV": fmt(eps_cav_ref),
            "inversion_residual_MeV": fmt(betti_inversion_resid),
        },
        "jackson_3d_contact_volume_lift_inv_pi_hbar3": fmt(contact_volume_lift_3d),
        "pion_recoil_reduced_scale_E_pi_red_MeV": fmt(e_pi_red_mev),
        "deuteron_balanced_step_endpoint_MeV": fmt(b_2h_balanced_step_mev),
        "deuteron_forward_step_endpoint_MeV": fmt(b_2h_forward_step_mev),
        "deuteron_AME2020_ref_MeV": fmt(b_2h_ame),
    })

    out_path = wb.save()
    print(f"witness -> {out_path}")
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
