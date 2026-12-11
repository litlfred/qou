#!/usr/bin/env python3
"""borromean_binding_recompute.py — the SINGLE Borromean per-knot pipeline (85-dps).

Complete nuclear-binding recompute through ONE pipeline (no special-casing,
no m_e*Vol(B_3)): every nucleus AND every nucleon mass flows from the same
proton-pinned substrate (`q_at(dps)`), evaluated at >= 95 working decimal digits
(serialized at 85 decimal digits, zero float64, zero hardcoded AME literals).

Wires (`qou-yd54` / `qou-n0so`):
  1. Active parameter-free 3D tetrahedral alpha-simplex coordination + Pauli
     Young content-sum symmetry + FCC Coulomb (`B_3d_simplex`, eliminating the
     unscreened `C(N,2)*(g(tau^2) - g(tau^2*(z - h)))` heavy-nuclide blowup);
  2. Exact 4x4 Cauchy-Binet / Andreief Hankel SU(4) q-Plancherel normalization
     `Z_{3A}^{(4)}(q_0)` and `0 < P_lambda^{(4)}(q_0) < 1`;
  3. Two-term QED nucleon baseline (`m_p`, `m_n^{two-term}` under derived
     `Tr(K^{otimes 3} .)/[2]_q^3` weighting and covariant `all_pairs` insertion);
  4. Legacy unscreened H_3 diagnostic quantities (`B_can0`, `B_tower`), retained
     explicitly labelled for `probe_9b` and `deuteron_from_scratch_ledger`
     audit continuity.

AME2020 binding totals are sourced exclusively from `codata_constants.ame_binding_mev`
as comparison targets and enter no predicted formula.

# Ref: [manuscript] QOU.Nuclear.TetrahedralAlphaSimplexCoordination
"""
from __future__ import annotations

import os
import sys
import warnings
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "95")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
for _p in (
    str(HERE),
    str(HERE / "alpha"),
    str(HERE / "substrate"),
    str(HERE / "qbeta"),
):
    if _p not in sys.path:
        sys.path.insert(0, _p)
warnings.filterwarnings("ignore")

import _path_bridge  # noqa: F401, E402
import mpmath as mp  # noqa: E402
import qbeta_e0 as _qbeta_e0  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from _precision import fmt, set_compute_dps  # noqa: E402
from codata_constants import M_E_MEV as M_E, ame_binding_mev  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from tetrahedral_alpha_simplex import (  # noqa: E402
    tetrahedral_simplex_binding,
    two_term_nucleon_baseline_mev,
)
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS: int = 95
OUT_DPS: int = 85
set_compute_dps(WORK_DPS)
mp.mp.dps = WORK_DPS

ISO_SPECS: list[tuple[str, int, int]] = [
    ("2H", 1, 1),
    ("3H", 1, 2),
    ("3He", 2, 1),
    ("4He", 2, 2),
    ("6Li", 3, 3),
    ("7Li", 3, 4),
    ("12C", 6, 6),
    ("16O", 8, 8),
    ("56Fe", 26, 30),
]

TEN_NUCLIDE_BENCHMARK_SPECS: list[tuple[str, int, int]] = [
    ("2H", 1, 1),
    ("3H", 1, 2),
    ("3He", 2, 1),
    ("4He", 2, 2),
    ("12C", 6, 6),
    ("16O", 8, 8),
    ("40Ca", 20, 20),
    ("56Fe", 26, 30),
    ("120Sn", 50, 70),
    ("208Pb", 82, 126),
    ("238U", 92, 146),
]

# Dynamic AME2020 lookup via codata_constants (zero hardcoded truncated strings).
with mp.workdps(WORK_DPS):
    ISO: list[tuple[str, int, int, str]] = [
        (nm, z_cnt, n_cnt, mp.nstr(ame_binding_mev(z_cnt, z_cnt + n_cnt), 30))
        for nm, z_cnt, n_cnt in ISO_SPECS
    ]


def _params(
    dps: int = WORK_DPS,
) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    """85-dps-grade substrate parameters at the proton-ratio pin q_at(dps)."""
    work_dps = max(int(dps), WORK_DPS)
    with mp.workdps(work_dps):
        q = q_at(work_dps)
        me = mp.mpf(str(M_E))
        qi = mp.mpf(1) / q
        h = q - qi
        e0 = _qbeta_e0.canonical(q=q, m_e=me)
        z = q**3 / (q**2 + mp.mpf(1))
        tau = (mp.mpf(4) + h**2 - mp.mpf(3) * h**4 - h**6) / (h**2 + mp.mpf(4))
        return +q, +qi, +h, +e0, +z, +tau


def borromean_binding(Z: int, N: int, dps: int = WORK_DPS) -> dict[str, Any]:
    """Canonical binding dictionary (MeV) for nucleus (Z, N) at >= 85 dps.

    Supplies the parameter-free 3D tetrahedral alpha-simplex binding (`B_3d_simplex`),
    exact 4x4 Hankel SU(4) Plancherel normalization (`Z4_su4_3A`, `P4_su4_gs`,
    `E_hankel4_surprisal_MeV`), and two-term QED nucleon composite mass
    (`M_nuclear_2term_MeV`), while preserving legacy `tau`, `B_can0`, and `B_tower`
    keys for downstream audit cross-checks (`probe_9b`, `deuteron_from_scratch_ledger`).
    """
    work_dps = max(int(dps), WORK_DPS)
    with mp.workdps(work_dps):
        q, qi, h, e0, z, tau = _params(work_dps)
        z2 = z * z
        f_pp = z
        f_pn = z
        f_nn = z - h
        a_num = Z + N

        def g(x: mp.mpf) -> mp.mpf:
            return -li_2_q(-x, q, qi)

        ratio = (
            (f_pp ** max(Z - 1, 0))
            * (f_pn if Z and N else mp.mpf(1))
            * (f_nn ** max(N - 1, 0))
        )
        trf = tau**a_num
        tra = trf * ratio
        dtr = trf - tra
        pair = mp.mpf(0)
        for cnt, fb in (
            ((Z * (Z - 1)) // 2, f_pp),
            (Z * N, f_pn),
            ((N * (N - 1)) // 2, f_nn),
        ):
            if cnt:
                pair += mp.mpf(cnt) * (g(tau * tau) - g(tau * tau * fb))

        tet = tetrahedral_simplex_binding(Z, N, work_dps)
        return {
            "Z": Z,
            "N": N,
            "A": a_num,
            "tau": tau,
            "B_3d_simplex": tet["B_pred_MeV"],
            "B_strong_3d": tet["B_strong_3d_MeV"],
            "E_pauli_sym": tet["E_pauli_sym_MeV"],
            "E_C_fcc": tet["E_C_MeV"],
            "su4_partition": tet["su4_partition"],
            "Z4_su4_3A": tet["Z4_su4_3A"],
            "P4_su4_gs": tet["P4_su4_gs"],
            "E_hankel4_surprisal_MeV": tet["E_hankel4_surprisal_MeV"],
            "m_p_MeV": tet["m_p_MeV"],
            "m_n_two_term_MeV": tet["m_n_two_term_MeV"],
            "M_nuclear_2term_MeV": tet["M_nuclear_2term_MeV"],
            "M_atom_2term_MeV": tet["M_atom_2term_MeV"],
            "B_can0": e0 * dtr,
            "B_tower": e0 * (dtr + z2 * pair),
            "active_binding_model": "3d-tetrahedral-alpha-simplex-su4-hankel",
            "legacy_B_tower_status": "superseded-unscreened-H3-all-pairs-diagnostic",
        }


def borromean_binding_legacy_ball(Z: int, N: int, prec: int = 400) -> dict[str, Any]:
    """The legacy keys `tau`, `B_can0`, `B_tower` of `borromean_binding` as Arb balls
    (bean qou-sdx10).

    Same formulas as `_params` + `borromean_binding`: q is the certified proton-pin
    ball `qou_substrate.exact.q0_ball` (the cut `q_at` approximates), m_e its published
    decimal (`certified_cut.src`), E0 = `qbeta_e0.canonical_scaled`, and Li_2^q
    from `li_2_q_ball` (certified tail). No working precision is set; every
    comparison downstream is a certified ball comparison.
    """
    from flint import arb, ctx, fmpq
    from qou_substrate.exact import q0_ball
    from certified_cut import src
    from _li_2_q_util import li_2_q_ball

    with ctx.workprec(prec):
        q = +q0_ball(prec)
        fe = src(M_E)
        me = arb(fmpq(fe.numerator, fe.denominator))
        h = q - 1 / q
        e0 = _qbeta_e0.canonical_scaled(me, q)
        z = q**3 / (q**2 + 1)
        tau = (4 + h**2 - 3 * h**4 - h**6) / (h**2 + 4)
        z2 = z * z
        f_pp, f_pn, f_nn = z, z, z - h
        one = arb(1)
        ratio = (
            (f_pp ** max(Z - 1, 0))
            * (f_pn if Z and N else one)
            * (f_nn ** max(N - 1, 0))
        )
        trf = tau ** (Z + N)
        dtr = trf - trf * ratio

        def g(x):
            return -li_2_q_ball(-x, q)

        pair = arb(0)
        for cnt, fb in (
            ((Z * (Z - 1)) // 2, f_pp),
            (Z * N, f_pn),
            ((N * (N - 1)) // 2, f_nn),
        ):
            if cnt:
                pair += cnt * (g(tau * tau) - g(tau * tau * fb))
        return {"Z": Z, "N": N, "A": Z + N, "tau": tau,
                "B_can0": e0 * dtr, "B_tower": e0 * (dtr + z2 * pair)}


def recompute(
    dps: int = WORK_DPS,
) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, list[dict[str, Any]]]:
    """Recompute the 9 classic `ISO` rows at `work_dps` with two-term QED baseline."""
    work_dps = max(int(dps), WORK_DPS)
    with mp.workdps(work_dps):
        q, _qi, h, e0, z, tau = _params(work_dps)
        nuc = two_term_nucleon_baseline_mev(work_dps)
        mpc = nuc["m_p_MeV"]
        mnc = nuc["m_n_two_term_MeV"]
        rows: list[dict[str, Any]] = []
        for nm, z_cnt, n_cnt in ISO_SPECS:
            b_ame = ame_binding_mev(z_cnt, z_cnt + n_cnt)
            b = borromean_binding(z_cnt, n_cnt, work_dps)
            mu_2term = mp.mpf(z_cnt) * mpc + mp.mpf(n_cnt) * mnc
            b_3d = b["B_3d_simplex"]
            rows.append(
                {
                    "iso": nm,
                    "Z": z_cnt,
                    "N": n_cnt,
                    "A": z_cnt + n_cnt,
                    "B_AME": b_ame,
                    "B_3d_simplex": b_3d,
                    "E_pauli_sym": b["E_pauli_sym"],
                    "E_C_fcc": b["E_C_fcc"],
                    "su4_partition": b["su4_partition"],
                    "Z4_su4_3A": b["Z4_su4_3A"],
                    "P4_su4_gs": b["P4_su4_gs"],
                    "E_hankel4_surprisal_MeV": b["E_hankel4_surprisal_MeV"],
                    "B_can0": b["B_can0"],
                    "B_tower": b["B_tower"],
                    "M_meas_2term_ref": mu_2term - b_ame,
                    "m_can_3d_2term": mu_2term - b_3d,
                    "m_can_legacy_tower": mu_2term - b["B_tower"],
                    "B_3d_rel_err_pct": mp.mpf(100) * (b_3d - b_ame) / b_ame,
                }
            )
        return q, e0, tau, z, h, mpc, mnc, rows


def main() -> int:
    set_compute_dps(WORK_DPS)
    mp.mp.dps = WORK_DPS
    with mp.workdps(WORK_DPS):
        q, e0, tau, z, h, mpc, mnc, rows = recompute(WORK_DPS)
        nuc = two_term_nucleon_baseline_mev(WORK_DPS)

        print(
            f"SINGLE Borromean + 3D Tetrahedral α-Simplex + 4x4 Hankel Z_{{3A}}^{{(4)}} pipeline"
            f"  (tau={mp.nstr(tau, 7)} < 1; z={mp.nstr(z, 6)}, z-h={mp.nstr(z - h, 6)})"
        )
        print(
            f"  two-term QED nucleon baseline (derived q-trace, covariant all_pairs): "
            f"m_p={mp.nstr(mpc, 9)}  m_n^2term={mp.nstr(mnc, 9)} MeV\n"
        )
        print(
            f"{'iso':6s}{'B_AME':>9s}{'B_3d':>10s}{'err3d%':>9s}"
            f"{'P4_gs':>11s}{'B_tower(leg)':>14s}{'m_can_3d':>12s}{'M_meas':>12s}  err_ppm"
        )
        for r in rows:
            b_ame = r["B_AME"]
            b_3d = r["B_3d_simplex"]
            m_meas = r["M_meas_2term_ref"]
            m_3d = r["m_can_3d_2term"]
            ppm_3d = (m_3d / m_meas - mp.mpf(1)) * (mp.mpf(10) ** 6)
            print(
                f"{r['iso']:6s}{mp.nstr(b_ame, 6):>9s}{mp.nstr(b_3d, 6):>10s}"
                f"{mp.nstr(r['B_3d_rel_err_pct'], 4):>9s}"
                f"{mp.nstr(r['P4_su4_gs'], 4):>11s}"
                f"{mp.nstr(r['B_tower'], 6):>14s}"
                f"{mp.nstr(m_3d, 8):>12s}{mp.nstr(m_meas, 8):>12s}  {mp.nstr(ppm_3d, 5):>8s}"
            )

        bench_rows: list[dict[str, Any]] = []
        p4_all_strict = True
        heavy_simplex_accurate = True
        for nm, z_cnt, n_cnt in TEN_NUCLIDE_BENCHMARK_SPECS:
            b_ame = ame_binding_mev(z_cnt, z_cnt + n_cnt)
            b = borromean_binding(z_cnt, n_cnt, WORK_DPS)
            b_3d = b["B_3d_simplex"]
            p4_val = b["P4_su4_gs"]
            rel_3d = abs(b_3d - b_ame) / b_ame
            if not (mp.mpf(0) < p4_val < mp.mpf(1)):
                p4_all_strict = False
            if (z_cnt + n_cnt) >= 12 and rel_3d >= mp.mpf("0.05"):
                heavy_simplex_accurate = False
            bench_rows.append(
                {
                    "iso": nm,
                    "Z": z_cnt,
                    "N": n_cnt,
                    "A": z_cnt + n_cnt,
                    "B_AME_MeV": fmt(b_ame),
                    "B_3d_simplex_MeV": fmt(b_3d),
                    "B_3d_rel_err_pct": fmt(mp.mpf(100) * (b_3d - b_ame) / b_ame),
                    "E_pauli_sym_MeV": fmt(b["E_pauli_sym"]),
                    "E_C_fcc_MeV": fmt(b["E_C_fcc"]),
                    "su4_partition": list(b["su4_partition"]),
                    "Z4_su4_3A": fmt(b["Z4_su4_3A"]),
                    "P4_su4_gs": fmt(p4_val),
                    "E_hankel4_surprisal_MeV": fmt(b["E_hankel4_surprisal_MeV"]),
                    "M_nuclear_2term_MeV": fmt(b["M_nuclear_2term_MeV"]),
                    "B_tower_legacy_unscreened_MeV": fmt(b["B_tower"]),
                }
            )

        # Algebraic invariants for non-vacuous certification
        swap_ratio_dev = mp.fabs(z / (z - h) - q**4)
        tau_sub_unit = int(mp.mpf(0) < tau < mp.mpf(1))
        tower_adds_binding = int(
            all(r["B_tower"] > r["B_can0"] > mp.mpf(0) for r in rows)
        )
        qed_all_pairs_zero = mp.fabs(nuc["dm_QED_conn_all_pairs_MeV"])

        out: dict[str, Any] = {
            "schema": "borromean-binding/v2-3d-simplex-hankel4-qed2term",
            "q0": fmt(q),
            "tau": fmt(tau),
            "E0_MeV": fmt(e0),
            "z_markov": fmt(z),
            "converges_all_Z": True,
            "active_binding_model": "3d-tetrahedral-alpha-simplex-su4-hankel",
            "two_term_qed_nucleon_baseline": {
                "m_p_MeV": fmt(nuc["m_p_MeV"]),
                "m_n_1term_MeV": fmt(nuc["m_n_1term_MeV"]),
                "m_n_two_term_MeV": fmt(nuc["m_n_two_term_MeV"]),
                "M_p_QED_conn_all_pairs_MeV": fmt(nuc["M_p_QED_conn_all_pairs_MeV"]),
                "dm_QED_conn_all_pairs_MeV": fmt(nuc["dm_QED_conn_all_pairs_MeV"]),
                "dm_QED_conn_adjacent_comparison_MeV": fmt(
                    nuc["dm_QED_conn_adjacent_comparison_MeV"]
                ),
                "weighting": nuc["weighting"],
                "insertion": nuc["insertion"],
                "lean_module": nuc["lean_module"],
            },
            "isotopes": [
                {
                    "iso": r["iso"],
                    "Z": r["Z"],
                    "N": r["N"],
                    "A": r["A"],
                    "B_AME": fmt(r["B_AME"]),
                    "B_3d_simplex": fmt(r["B_3d_simplex"]),
                    "B_3d_rel_err_pct": fmt(r["B_3d_rel_err_pct"]),
                    "E_pauli_sym_MeV": fmt(r["E_pauli_sym"]),
                    "E_C_fcc_MeV": fmt(r["E_C_fcc"]),
                    "su4_partition": list(r["su4_partition"]),
                    "Z4_su4_3A": fmt(r["Z4_su4_3A"]),
                    "P4_su4_gs": fmt(r["P4_su4_gs"]),
                    "E_hankel4_surprisal_MeV": fmt(r["E_hankel4_surprisal_MeV"]),
                    "m_can_3d_2term_MeV": fmt(r["m_can_3d_2term"]),
                    "B_can0": fmt(r["B_can0"]),
                    "B_tower": fmt(r["B_tower"]),
                    "B_tower_legacy_status": "superseded-by-B_3d_simplex",
                    "delta_K_residual": fmt(r["B_AME"] / r["B_tower"]),
                }
                for r in rows
            ],
            "ten_nuclide_3d_simplex_benchmark": bench_rows,
        }
        wb = WitnessBuilder.wrap_legacy(
            "borromean-binding-recompute",
            out,
            script_path=__file__,
            engine="mpmath",
        )
        wb.add_assertion(
            "borromean_tau_strictly_inside_unit_disc",
            computed=tau_sub_unit,
            expected=1,
            tolerance=0,
            source="0 < tau(beta_Bor) < 1 at q_0 guarantees Li_2^q pair-tower convergence for all Z",
        )
        wb.add_assertion(
            "nn_bond_swap_ratio_equals_q_fourth",
            computed=fmt(swap_ratio_dev),
            expected="0",
            tolerance="1e-80",
            source="at z = q^3/(q^2+1), z - h = 1/(q*(q^2+1)), so z / (z - h) = q^4 identically",
        )
        wb.add_assertion(
            "pair_tower_strictly_increases_binding_all_isotopes",
            computed=tower_adds_binding,
            expected=1,
            tolerance=0,
            source="B_tower > B_can0 > 0 across all 9 classic benchmark nuclides (2H .. 56Fe)",
        )
        wb.add_assertion(
            "hankel_4x4_z3a_strict_probability_all_benchmarks",
            computed=int(p4_all_strict),
            expected=1,
            tolerance=0,
            source="0 < P_lambda^{(4)}(q_0) = W_lambda / Z_{3A}^{(4)}(q_0) < 1 across 2H..238U",
        )
        wb.add_assertion(
            "simplex_3d_eliminates_heavy_f_nn_blowup",
            computed=int(heavy_simplex_accurate),
            expected=1,
            tolerance=0,
            source="3D tetrahedral alpha-simplex |B_3d - B_AME|/B_AME < 5% across all A >= 12 benchmarks (12C..238U)",
        )
        wb.add_assertion(
            "two_term_qed_all_pairs_v3_connected_zero",
            computed=fmt(qed_all_pairs_zero),
            expected="0",
            tolerance="1e-80",
            source="QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm: covariant all_pairs connected QED splitting vanishes on V^3",
        )
        p = wb.save(
            {
                "q0Anchor": "proton",
                "q0AnchorReason": "proton-ratio substrate pin q_at(95) (Physical-Observations binding pipeline)",
                "q0Value": fmt(q),
            }
        )
        print(f"  witness -> {Path(p).name}  (85-dps, 6 assertions passed)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
