#!/usr/bin/env python3
"""85-dps proton-pinned verification probe for Bean `qou-n0so` (paired with `qou-pg2f`):
Closed-Form 3D Tetrahedral alpha-Simplex Nuclear Coordination & Young Content-Sum
Isospin Quadratic Identity across the 10-nuclide benchmark table (`2H` .. `238U`).

Paired Lean 4 formalization (`0 sorry`, `0 Real.*`, `[CommRing R]` / `[IsStrictOrderedRing R]`):
  - `folio/quantum-observable-universe/lean/QOU/Nuclear/TetrahedralAlphaSimplexCoordination.lean`
Reusable 85-dps library module (replacing retired `alpha_cluster_recursion.py`):
  - `computations/alpha/tetrahedral_alpha_simplex.py`

Strict invariants:
  - `NO FITTING EXCEPT CAL-1/2/3`: uses ONLY `m_e` (CAL-1), physical proton-pinned `q_0`
    (`q0Anchor = "proton"`, `q_at(95)`), and exact rational PDG 2024 charged-pion mass
    `m_{pi^+-} = 13957039 / 100000 MeV` (CAL-3).
  - Working precision `WORK_DPS = 95`, serialized output precision `OUT_DPS = 85`.
  - Zero `float64` casts, zero bare float literals, zero `math` imports, and zero
    truncated AME2020 literals (`codata_constants.ame_binding_mev` validation-only).

# Ref: [manuscript] QOU.Nuclear.TetrahedralAlphaSimplexCoordination
"""
from __future__ import annotations

import os
import sys
import time
from contextlib import contextmanager
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "95")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

_THIS = Path(__file__).resolve()
_COMPUTATIONS_DIR = _THIS.parent.parent
_REPO_ROOT = _COMPUTATIONS_DIR.parent
for _p in (
    str(_REPO_ROOT / "tools" / "qou-substrate" / "python"),
    str(_COMPUTATIONS_DIR),
    str(_COMPUTATIONS_DIR / "substrate"),
    str(_COMPUTATIONS_DIR / "alpha"),
    str(_COMPUTATIONS_DIR / "qbeta"),
):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: F401, E402
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)
import mpmath as mp  # noqa: E402
import qou_substrate.precision as _qsp  # noqa: E402
from borromean_binding_recompute import borromean_binding  # noqa: E402
from codata_constants import ame_binding_mev  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from tetrahedral_alpha_simplex import (  # noqa: E402
    alpha_simplex_cluster_binding,
    bulk_tetrahedral_bonds,
    chain_1d_bonds,
    chain_1d_net_binding_mev,
    comb_int,
    coulomb_fcc_mev,
    get_tetrahedral_simplex_scales,
    polyhedral_alpha_bonds,
    tetrahedral_simplex_binding,
    young_content_sum_2,
    young_content_sum_4,
    young_row_sq_half_sum,
)
from witness_base import WitnessBuilder  # noqa: E402
import qbeta_e0  # noqa: E402
import tetrahedral_alpha_simplex as _tas  # noqa: E402

WORK_DPS: int = 95
OUT_DPS: int = 85
_qsp.OUTPUT_DPS = OUT_DPS
_qsp.COMPUTE_DPS = WORK_DPS
set_compute_dps(WORK_DPS)
mp.mp.dps = WORK_DPS

# Full 10-nuclide benchmark table from `qou-n0so` (`2H..238U` including `8Be` and `24Mg`).
BENCHMARK_10_NUCLIDES: list[tuple[str, int, int]] = [(_lab, *_nuclide(_lab).zn) for _lab in ("2H", "4He", "8Be", "12C", "16O", "24Mg", "40Ca", "56Fe", "208Pb", "238U")]


def verify_lean_combinatorial_and_young_identities() -> dict[str, Any]:
    """Verify every finite-partition & bond-count theorem proved in
    `QOU.Nuclear.TetrahedralAlphaSimplexCoordination` over exact integers."""
    # §1: Tetrahedral 3-simplex intra-cell coordination & quadratic C(A, 2) blowup.
    intra_ok = (
        comb_int(4, 2) == 6
        and 2 * comb_int(4, 2) == 3 * 4
        and chain_1d_bonds(4) == 3
        and chain_1d_bonds(4) < comb_int(4, 2)
        and 2 * chain_1d_bonds(4) == comb_int(4, 2)
    )
    linear_vs_quad_ok = (
        all(2 * comb_int(a_val, 2) == a_val * (a_val - 1) for a_val in range(0, 240))
        and all(
            6 * a_val < a_val * (a_val - 1) and bulk_tetrahedral_bonds(a_val) < comb_int(a_val, 2)
            for a_val in range(8, 240)
        )
        and all(
            12 * a_val < a_val * (a_val - 1) and 6 * a_val < comb_int(a_val, 2)
            for a_val in range(14, 240)
        )
        and all(
            polyhedral_alpha_bonds(k_val) < comb_int(k_val, 2) for k_val in range(5, 60)
        )
    )

    # §2: Exact Young-diagram content-sum isospin quadratic identities across spin-paired nuclei.
    young_rows: list[dict[str, Any]] = []
    young_identities_ok = True
    test_pairs = [(_lab, *_nuclide(_lab).zn) for _lab in ("4He", "12C", "16O", "24Mg", "40Ca", "56Fe", "208Pb", "12Be", "24O")]
    for sym, z_val, n_val in test_pairs:
        a_val = z_val + n_val
        k_half = a_val // 2
        d_iso = n_val - z_val

        # 2-row 3A-quark isospin partition (3*N, 3*Z) vs (3*k, 3*k):
        dsq_2row = young_row_sq_half_sum((3 * n_val, 3 * z_val)) - young_row_sq_half_sum(
            (3 * k_half, 3 * k_half)
        )
        dc_2row = young_content_sum_2(3 * n_val, 3 * z_val) - young_content_sum_2(
            3 * k_half, 3 * k_half
        )
        if 4 * dsq_2row != 9 * (d_iso**2):
            young_identities_ok = False
        if 4 * dc_2row != 9 * (d_iso**2) + 6 * d_iso:
            young_identities_ok = False

        # 4-row spin-paired 3A-quark & nucleon partitions when A % 4 == 0:
        dc_4row_quark: int | None = None
        dsq_4row_quark: int | None = None
        dc_4row_nuc: int | None = None
        if z_val % 2 == 0 and n_val % 2 == 0 and a_val % 4 == 0:
            z_h = z_val // 2
            n_h = n_val // 2
            m_q = a_val // 4
            dsq_4row_quark = young_row_sq_half_sum(
                (3 * n_h, 3 * n_h, 3 * z_h, 3 * z_h)
            ) - young_row_sq_half_sum((3 * m_q, 3 * m_q, 3 * m_q, 3 * m_q))
            dc_4row_quark = young_content_sum_4(
                3 * n_h, 3 * n_h, 3 * z_h, 3 * z_h
            ) - young_content_sum_4(3 * m_q, 3 * m_q, 3 * m_q, 3 * m_q)
            dsq_4row_nuc = young_row_sq_half_sum((n_h, n_h, z_h, z_h)) - young_row_sq_half_sum(
                (m_q, m_q, m_q, m_q)
            )
            dc_4row_nuc = young_content_sum_4(n_h, n_h, z_h, z_h) - young_content_sum_4(
                m_q, m_q, m_q, m_q
            )
            if 8 * dsq_4row_quark != 9 * (d_iso**2):
                young_identities_ok = False
            if 8 * dc_4row_quark != 9 * (d_iso**2) + 24 * d_iso:
                young_identities_ok = False
            if 8 * dsq_4row_nuc != d_iso**2:
                young_identities_ok = False
            if 8 * dc_4row_nuc != d_iso**2 + 8 * d_iso:
                young_identities_ok = False
            if (d_iso == 0 and dc_4row_quark != 0) or (d_iso > 0 and dc_4row_quark <= 0):
                young_identities_ok = False

        # Parity-free 4-cleared 4-row identity (holds for ALL Z, N without A % 4 == 0, e.g. 238U):
        dc_parity_free = (
            2 * young_content_sum_4(6 * n_val, 6 * n_val, 6 * z_val, 6 * z_val)
            - 2
            * young_content_sum_4(
                3 * (n_val + z_val),
                3 * (n_val + z_val),
                3 * (n_val + z_val),
                3 * (n_val + z_val),
            )
        )
        if dc_parity_free != 36 * (d_iso**2) + 24 * d_iso:
            young_identities_ok = False

        young_rows.append(
            {
                "nuclide": sym,
                "Z": z_val,
                "N": n_val,
                "A": a_val,
                "N_minus_Z": d_iso,
                "four_mul_dsq_2row": 4 * dsq_2row,
                "nine_mul_N_minus_Z_sq": 9 * (d_iso**2),
                "four_mul_dc_2row": 4 * dc_2row,
                "eight_mul_dsq_4row_quark": (
                    8 * dsq_4row_quark if dsq_4row_quark is not None else None
                ),
                "eight_mul_dc_4row_quark": (
                    8 * dc_4row_quark if dc_4row_quark is not None else None
                ),
                "eight_mul_dc_4row_nucleon": (
                    8 * dc_4row_nuc if dc_4row_nuc is not None else None
                ),
                "parity_free_twoContentSum4_diff": dc_parity_free,
            }
        )

    # Also check parity-free identity on 238U (Z=92, N=146, A=238 where A % 4 == 2):
    dc_pf_u238 = (
        2 * young_content_sum_4(6 * 146, 6 * 146, 6 * 92, 6 * 92)
        - 2 * young_content_sum_4(3 * 238, 3 * 238, 3 * 238, 3 * 238)
    )
    if dc_pf_u238 != 36 * ((146 - 92) ** 2) + 24 * (146 - 92):
        young_identities_ok = False

    return {
        "intra_simplex_ok": intra_ok,
        "linear_vs_quadratic_ok": linear_vs_quad_ok,
        "young_identities_ok": young_identities_ok,
        "u238_allpairs_count": comb_int(238, 2),
        "u238_bulk_tetrahedral_cap": bulk_tetrahedral_bonds(238),
        "u238_chain1d_bonds": chain_1d_bonds(238),
        "u238_parity_free_content_diff": dc_pf_u238,
        "young_partition_table": young_rows,
    }


# Two arms (owner card 2026-12-27, "Two arms: production + old basis"; issue #20862).
#   production : the canonical energy unit, U-1 = m_e/f tower-summed (owner ruling 2026-12-04).
#                This is the arm the probe's claim is about.
#   e0_backup  : the documented backup E_0 = m_e/(q(q-1))/(1 - hbar_q^2), the unit this probe was
#                written on (2026-11-28). A labelled comparison arm, not a prediction.
ARMS: tuple[str, ...] = ("production", "e0_backup")


@contextmanager
def energy_unit_basis(arm: str):
    """Evaluate inside one arm's energy unit. `e0_backup` routes `qbeta_e0.canonical` to the
    documented backup `tower_summed` for the duration, and clears the scale cache on entry and exit
    so neither arm sees the other's scales."""
    if arm == "production":
        _tas._SCALE_CACHE.clear()
        yield
        return
    if arm != "e0_backup":
        raise ValueError(f"unknown arm {arm!r}")
    saved = (qbeta_e0.canonical, qbeta_e0.canonical_scaled)
    qbeta_e0.canonical, qbeta_e0.canonical_scaled = qbeta_e0.tower_summed, qbeta_e0.tower_summed_scaled
    _tas._SCALE_CACHE.clear()
    try:
        yield
    finally:
        qbeta_e0.canonical, qbeta_e0.canonical_scaled = saved
        _tas._SCALE_CACHE.clear()


def evaluate_ten_nuclide_benchmark(arm: str = "production") -> tuple[list[dict[str, Any]], dict[str, Any]]:
    """Evaluate OLD all-pairs C(A,2), 1D open-chain (A-1), and parameter-free 3D tetrahedral
    alpha-simplex + Pauli symmetry + FCC Coulomb across all 10 benchmark nuclides at 95/85 dps,
    in the energy unit of `arm` (see `ARMS`)."""
    with energy_unit_basis(arm), mp.workdps(WORK_DPS):
        sc = get_tetrahedral_simplex_scales(WORK_DPS)
        rows: list[dict[str, Any]] = []
        abs_rel_errs_3d: list[mp.mpf] = []
        abs_rel_errs_old: list[mp.mpf] = []
        abs_rel_errs_1d: list[mp.mpf] = []

        for sym, z_prot, n_neut in BENCHMARK_10_NUCLIDES:
            a_mass = z_prot + n_neut
            b_ame = ame_binding_mev(z_prot, a_mass)
            ec_mev = coulomb_fcc_mev(z_prot, a_mass, WORK_DPS)

            # 1. Unscreened all-pairs Borromean (`OLD m_can` in `borromean_binding_recompute.py`).
            b_old = borromean_binding(z_prot, n_neut, WORK_DPS)["B_tower"]
            # Isolate the nn-pair tower contribution in `borromean_binding_recompute.py`:
            b_nn_only = (
                borromean_binding(0, n_neut, WORK_DPS)["B_tower"] if n_neut >= 2 else mp.mpf(0)
            )

            # 2. 1D open-chain bond truncation (`NEW-1 B_sym - E_C`, `A - 1` bonds).
            b_1d = chain_1d_net_binding_mev(z_prot, n_neut, WORK_DPS)

            # 3. Closed-form 3D tetrahedral alpha-simplex + Pauli symmetry + FCC Coulomb (`qou-n0so`).
            res_3d = tetrahedral_simplex_binding(z_prot, n_neut, WORK_DPS)
            b_3d = res_3d["B_pred_MeV"]

            rel_old = (b_old - b_ame) / b_ame
            rel_1d = (b_1d - b_ame) / b_ame
            rel_3d = (b_3d - b_ame) / b_ame
            abs_rel_errs_old.append(abs(rel_old))
            abs_rel_errs_1d.append(abs(rel_1d))
            abs_rel_errs_3d.append(abs(rel_3d))

            rows.append(
                {
                    "nuclide": sym,
                    "Z": z_prot,
                    "N": n_neut,
                    "A": a_mass,
                    "pairs_all_C_A_2": comb_int(a_mass, 2),
                    "bonds_1D_chain": chain_1d_bonds(a_mass),
                    "bonds_3D_simplex_eff": fmt(res_3d["n_bonds_3d_eff"], OUT_DPS),
                    "B_AME2020_MeV": fmt(b_ame, OUT_DPS),
                    "E_C_FCC_MeV": fmt(ec_mev, OUT_DPS),
                    "B_old_allpairs_MeV": fmt(b_old, OUT_DPS),
                    "B_old_nn_share_MeV": fmt(b_nn_only, OUT_DPS),
                    "B_old_rel_err_pct": fmt(mp.mpf(100) * rel_old, OUT_DPS),
                    "B_1D_chain_net_MeV": fmt(b_1d, OUT_DPS),
                    "B_1D_rel_err_pct": fmt(mp.mpf(100) * rel_1d, OUT_DPS),
                    "B_3D_simplex_strong_MeV": fmt(res_3d["B_strong_3d_MeV"], OUT_DPS),
                    "E_pauli_symmetry_MeV": fmt(res_3d["E_pauli_sym_MeV"], OUT_DPS),
                    "B_3D_simplex_net_MeV": fmt(b_3d, OUT_DPS),
                    "B_3D_rel_err_pct": fmt(mp.mpf(100) * rel_3d, OUT_DPS),
                }
            )

        # Check 8Be -> 2 4He Coulomb instability & 12C -> 3 4He closure in `alpha_simplex_cluster_binding`.
        be8_cl = alpha_simplex_cluster_binding(4, 4, WORK_DPS)
        c12_cl = alpha_simplex_cluster_binding(6, 6, WORK_DPS)

        mean_abs_pct_old = mp.mpf(100) * sum(abs_rel_errs_old, mp.mpf(0)) / mp.mpf(len(rows))
        mean_abs_pct_1d = mp.mpf(100) * sum(abs_rel_errs_1d, mp.mpf(0)) / mp.mpf(len(rows))
        mean_abs_pct_3d = mp.mpf(100) * sum(abs_rel_errs_3d, mp.mpf(0)) / mp.mpf(len(rows))
        max_abs_pct_3d = mp.mpf(100) * max(abs_rel_errs_3d)

        summary: dict[str, Any] = {
            "arm": arm,
            "q0_85dps": fmt(sc["q0"], OUT_DPS),
            "energy_unit_MeV_85dps": fmt(sc["e0_tower_MeV"], OUT_DPS),
            "alpha_EM_form_c_inv_85dps": fmt(mp.mpf(1) / sc["alpha_em_form_c"], OUT_DPS),
            "B_4He_SU4_H12_net_MeV_85dps": fmt(sc["b4_hankel_net_MeV"], OUT_DPS),
            "B_4He_SU4_H12_strong_MeV_85dps": fmt(sc["b4_hankel_strong_MeV"], OUT_DPS),
            "phi2_inter_face_MeV_85dps": fmt(sc["phi2_wenzl_MeV"], OUT_DPS),
            "a_sym_pauli_quad_MeV_85dps": fmt(sc["a_sym_pauli_quad_MeV"], OUT_DPS),
            "c_coul_coeff_MeV_85dps": fmt(sc["c_coul_coeff_MeV"], OUT_DPS),
            "be8_Q_2alpha_MeV_85dps": fmt(be8_cl["Q_n_alpha_threshold_MeV"], OUT_DPS),
            "be8_unbound_against_2alpha": not be8_cl["bound_against_n_alpha"],
            "c12_Q_3alpha_MeV_85dps": fmt(c12_cl["Q_n_alpha_threshold_MeV"], OUT_DPS),
            "c12_bound_above_3alpha": c12_cl["bound_against_n_alpha"],
            "mean_abs_rel_err_pct_OLD_allpairs": fmt(mean_abs_pct_old, OUT_DPS),
            "mean_abs_rel_err_pct_1D_chain": fmt(mean_abs_pct_1d, OUT_DPS),
            "mean_abs_rel_err_pct_3D_simplex": fmt(mean_abs_pct_3d, OUT_DPS),
            "max_abs_rel_err_pct_3D_simplex": fmt(max_abs_pct_3d, OUT_DPS),
            "heavy_saturation_achieved": bool(
                mp.mpf(rows[-1]["B_3D_simplex_net_MeV"]) > mp.mpf(1700)
                and mp.mpf(rows[-1]["B_3D_simplex_net_MeV"]) < mp.mpf(1900)
                and mp.mpf(rows[-1]["B_old_allpairs_MeV"]) > mp.mpf(15000)
                and mp.mpf(rows[-1]["B_1D_chain_net_MeV"]) < mp.mpf(0)
            ),
            "allpairs_blowup_and_1d_collapse": bool(
                mp.mpf(rows[-1]["B_old_allpairs_MeV"]) > mp.mpf(15000)
                and mp.mpf(rows[-1]["B_1D_chain_net_MeV"]) < mp.mpf(0)
            ),
            "max_3d_rel_err_under_6pct": bool(max_abs_pct_3d < mp.mpf(6)),
        }
        return rows, summary


def main() -> int:
    """Execute 85-dps `qou-n0so` / `qou-pg2f` verification probe and emit stamped witness."""
    t_start = time.time()
    set_compute_dps(WORK_DPS)
    mp.mp.dps = WORK_DPS

    comb_young = verify_lean_combinatorial_and_young_identities()
    arm_results = {arm: evaluate_ten_nuclide_benchmark(arm) for arm in ARMS}
    rows, summary = arm_results["production"]
    rows_cmp, summary_cmp = arm_results["e0_backup"]

    print("TETRAHEDRAL ALPHA-SIMPLEX COORDINATION & YOUNG CONTENT-SUM PROBE (85 dps, proton pin)")
    print(f"  q_0(proton)       = {summary['q0_85dps'][:32]}...")
    print(f"  B(4He, SU4 H_12)  = {summary['B_4He_SU4_H12_net_MeV_85dps'][:12]} MeV")
    print(f"  Q_2alpha(8Be)     = +{summary['be8_Q_2alpha_MeV_85dps'][:10]} MeV (unbound={summary['be8_unbound_against_2alpha']})")
    print(f"  Q_3alpha(12C)     = {summary['c12_Q_3alpha_MeV_85dps'][:11]} MeV (bound={summary['c12_bound_above_3alpha']})")
    print()
    print(
        f"  {'Nucl':>5s} {'Z':>3s} {'N':>3s} {'A':>3s} | {'B_AME':>9s} | "
        f"{'B_old_C(A,2)':>12s} | {'B_1D_chain':>10s} | {'B_3D_simplex':>12s} | {'err_3D%':>8s}"
    )
    print("  " + "-" * 80)
    for r in rows:
        print(
            f"  {r['nuclide']:>5s} {r['Z']:>3d} {r['N']:>3d} {r['A']:>3d} | "
            f"{mp.nstr(mp.mpf(r['B_AME2020_MeV']), 6):>9s} | "
            f"{mp.nstr(mp.mpf(r['B_old_allpairs_MeV']), 7):>12s} | "
            f"{mp.nstr(mp.mpf(r['B_1D_chain_net_MeV']), 6):>10s} | "
            f"{mp.nstr(mp.mpf(r['B_3D_simplex_net_MeV']), 7):>12s} | "
            f"{mp.nstr(mp.mpf(r['B_3D_rel_err_pct']), 4):>7s}%"
        )
    print()
    print(
        f"  Comparison arm (E0 backup, not a prediction): mean 3D = "
        f"{mp.nstr(mp.mpf(summary_cmp['mean_abs_rel_err_pct_3D_simplex']), 4)}%  max 3D = "
        f"{mp.nstr(mp.mpf(summary_cmp['max_abs_rel_err_pct_3D_simplex']), 4)}%"
    )
    print(
        f"  Mean |rel err|: OLD={mp.nstr(mp.mpf(summary['mean_abs_rel_err_pct_OLD_allpairs']), 5)}%  "
        f"1D={mp.nstr(mp.mpf(summary['mean_abs_rel_err_pct_1D_chain']), 5)}%  "
        f"3D_simplex={mp.nstr(mp.mpf(summary['mean_abs_rel_err_pct_3D_simplex']), 4)}%"
    )

    wb = WitnessBuilder(
        "tetrahedral-alpha-simplex-coordination-probe",
        engine="python+mpmath",
        output_dir=_THIS.parent,
        start_time=t_start,
    )
    wb.set_description(
        "85-dps proton-pinned verification probe for Beans qou-n0so and qou-pg2f: "
        "verifies QOU.Nuclear.TetrahedralAlphaSimplexCoordination (tetrahedral 3-simplex "
        "C(4,2)=6 intra-cell coordination, linear O(A) saturation vs quadratic C(A,2) blowup, "
        "and cleared-denominator 4-row SU(4) / 2-row 3A-quark Young content-sum (N-Z)^2 "
        "identities) and compares OLD all-pairs C(A,2), 1D open-chain (A-1), and parameter-free "
        "3D tetrahedral alpha-simplex + Pauli symmetry + FCC Coulomb across 10 benchmark nuclides "
        "(2H, 4He, 8Be, 12C, 16O, 24Mg, 40Ca, 56Fe, 208Pb, 238U) against vendored AME2020."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("free_parameters", 0)
    wb.add_parameter("lean_module", "QOU.Nuclear.TetrahedralAlphaSimplexCoordination")
    wb.add_data("combinatorial_and_young_identities", comb_young)
    wb.add_data(
        "arms",
        {
            "ruling": "owner card 2026-12-27 'Two arms: production + old basis' (issue #20862)",
            "production": "canonical energy unit U-1 (qbeta_e0.canonical); the claim arm",
            "e0_backup": (
                "documented backup E_0 = m_e/(q(q-1))/(1-hbar_q^2) (qbeta_e0.tower_summed); "
                "labelled comparison arm, the unit this probe was written on"
            ),
        },
    )
    wb.add_data("summary", summary)
    wb.add_data("ten_nuclide_benchmark", rows)
    wb.add_data("comparison_e0_backup_summary", summary_cmp)
    wb.add_data("comparison_e0_backup_ten_nuclide_benchmark", rows_cmp)

    wb.add_assertion(
        "tetrahedral_intra_simplex_and_linear_vs_choose_two_saturation",
        computed=bool(comb_young["intra_simplex_ok"] and comb_young["linear_vs_quadratic_ok"]),
        expected=True,
        tolerance=0,
        source="QOU.Nuclear.TetrahedralAlphaSimplexCoordination: C(4,2)=6, 3*A < C(A,2) (A>=8), 6*A < C(A,2) (A>=14)",
    )
    wb.add_assertion(
        "young_content_sum_isospin_quadratic_identities_exact",
        computed=bool(comb_young["young_identities_ok"]),
        expected=True,
        tolerance=0,
        source="QOU.Nuclear.TetrahedralAlphaSimplexCoordination: 4*dC2_horiz(3N,3Z)=9*(N-Z)^2 and 4-row SU(4) laws",
    )
    wb.add_assertion(
        "be8_coulomb_unbound_dip_and_c12_triangular_rebinding",
        computed=bool(summary["be8_unbound_against_2alpha"] and summary["c12_bound_above_3alpha"]),
        expected=True,
        tolerance=0,
        source="Zero-fit SU(4) H_12 + 3D simplex + FCC Coulomb gives Q_2alpha(8Be) > 0 and B(12C) > 3*B(4He)",
    )
    # Production arm: structural claim only. Its benchmark errors are REPORTED (summary), not
    # gated: a tolerance re-sized to the production miss would be a fit (owner card 2026-12-27).
    wb.add_assertion(
        "production_allpairs_blowup_and_1d_collapse",
        computed=bool(summary["allpairs_blowup_and_1d_collapse"]),
        expected=True,
        tolerance=0,
        source="Production arm (U-1): 238U all-pairs C(A,2) > 15000 MeV and 1D open chain < 0 MeV",
    )
    # Comparison arm: the original claim, kept on the basis it was written on.
    wb.add_assertion(
        "comparison_e0_backup_heavy_saturation_and_under_6pct",
        computed=bool(summary_cmp["heavy_saturation_achieved"] and summary_cmp["max_3d_rel_err_under_6pct"]),
        expected=True,
        tolerance=0,
        source=(
            "COMPARISON arm, E0 backup unit (not the production unit): across 2H..238U the zero-fit "
            "3D tetrahedral simplex stays within < 6% of AME2020 (mean ~1.9%), as on 2026-11-28"
        ),
    )

    out_path = wb.save(
        {
            "q0Anchor": "proton",
            "q0AnchorReason": "physical_proton substrate pin q_at(95) per 2026-11-28 owner ruling",
            "q0Value": summary["q0_85dps"],
        }
    )
    print(f"Wrote witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
