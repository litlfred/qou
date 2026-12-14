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


#: Arb working precision (bits) of the certified main path (bean qou-sdx10).
PREC: int = 520

#: Strings the ball could not certify at the printed width (P1 findings of the sdx10
#: preregistration, reported in the witness, never widened away).
UNCERTIFIED: list = []


def _cfmt(x, field: str = "") -> str:
    """`fmt(x)` (= mp.nstr(x, OUT_DPS, strip_zeros=False)), emitted only when the whole
    ball rounds to it. A ball that holds an identity's exact 0 prints "0.0"; a ball too
    wide for OUT_DPS digits prints the digits it certifies and is recorded in UNCERTIFIED."""
    from flint import arb, ctx
    b = x if isinstance(x, arb) else arb(x)
    if b.is_zero():
        return mp.nstr(mp.mpf(0), OUT_DPS, strip_zeros=False)

    def at(v, dps, n):
        man, exp = v.mid().man_exp()
        with mp.workdps(dps):
            return mp.nstr(mp.mpf((int(man), int(exp))), n, strip_zeros=False)

    with ctx.workprec(max(ctx.prec, 64)):
        lo, hi = arb(b.lower()), arb(b.upper())
    for n in range(OUT_DPS, 0, -1):
        mid = at(b, OUT_DPS + 30, n)
        if b.rad() == 0 or {at(lo, OUT_DPS + 40, n), at(hi, OUT_DPS + 40, n)} == {mid}:
            if n < OUT_DPS:
                UNCERTIFIED.append({"field": field, "digits_requested": OUT_DPS,
                                    "digits_certified": n, "value": mid})
            return mid
    if b.contains(0):
        UNCERTIFIED.append({"field": field, "digits_requested": OUT_DPS, "digits_certified": 0,
                            "value": "0.0", "ball_radius_upper": mp.nstr(mp.mpf(b.rad().str(5, radius=False)), 3)})
        return mp.nstr(mp.mpf(0), OUT_DPS, strip_zeros=False)
    raise ArithmeticError(f"{field}: no digit certified for {b}")


def _nstr(x, n: int) -> str:
    """`mp.nstr(x, n)` of a ball, certified (display columns)."""
    import certified_cut
    return certified_cut.nstr(x, n, dps=WORK_DPS)


def recompute_ball() -> tuple[Any, ...]:
    """The 9 classic `ISO` rows on certified Arb balls (bean qou-sdx10)."""
    from fractions import Fraction
    from flint import arb, fmpq
    import certified_cut
    from tetrahedral_alpha_simplex_ball import scales_ball, tetrahedral_simplex_binding_ball

    sc = scales_ball()
    q = sc["q0"]
    h = q - 1 / q
    z = q ** 3 / (q ** 2 + 1)
    fe = certified_cut.src(M_E)
    e0 = _qbeta_e0.canonical_scaled(arb(fmpq(fe.numerator, fe.denominator)), q)
    mpc, mnc = sc["m_p_MeV"], sc["m_n_two_term_MeV"]
    rows: list[dict[str, Any]] = []
    for nm, z_cnt, n_cnt in ISO_SPECS:
        fa = certified_cut.src(ame_binding_mev(z_cnt, z_cnt + n_cnt))
        b_ame = arb(fmpq(Fraction(fa).numerator, Fraction(fa).denominator))
        leg = borromean_binding_legacy_ball(z_cnt, n_cnt, PREC)
        tet = tetrahedral_simplex_binding_ball(z_cnt, n_cnt)
        mu_2term = z_cnt * mpc + n_cnt * mnc
        b_3d = tet["B_pred_MeV"]
        rows.append({
            "iso": nm, "Z": z_cnt, "N": n_cnt, "A": z_cnt + n_cnt,
            "B_AME": b_ame, "B_3d_simplex": b_3d,
            "E_pauli_sym": tet["E_pauli_sym_MeV"], "E_C_fcc": tet["E_C_MeV"],
            "su4_partition": tet["su4_partition"], "Z4_su4_3A": tet["Z4_su4_3A"],
            "P4_su4_gs": tet["P4_su4_gs"],
            "E_hankel4_surprisal_MeV": tet["E_hankel4_surprisal_MeV"],
            "B_can0": leg["B_can0"], "B_tower": leg["B_tower"],
            "M_meas_2term_ref": mu_2term - b_ame,
            "m_can_3d_2term": mu_2term - b_3d,
            "m_can_legacy_tower": mu_2term - leg["B_tower"],
            "B_3d_rel_err_pct": 100 * (b_3d - b_ame) / b_ame,
        })
    tau = borromean_binding_legacy_ball(1, 1, PREC)["tau"]
    return q, e0, tau, z, h, mpc, mnc, rows


def _nucleon_baseline_ball(sc: dict) -> dict[str, Any]:
    """`two_term_nucleon_baseline_mev` on balls: m_p, m_n from the canonical formulas at the
    pin (`scales_ball`); the QED terms from `two_term_qtrace_weighting` at the same balls."""
    from two_term_qtrace_weighting import delta_m_qed_conn_mev, m_p_qed_conn_mev
    q, me = sc["q0"], sc["m_e_MeV"]
    return {
        "m_p_MeV": sc["m_p_MeV"], "m_n_1term_MeV": sc["m_n_two_term_MeV"],
        "m_n_two_term_MeV": sc["m_n_two_term_MeV"],
        "M_p_QED_conn_all_pairs_MeV": m_p_qed_conn_mev(q, me, "derived", "all_pairs"),
        "dm_QED_conn_all_pairs_MeV": delta_m_qed_conn_mev(q, me, "derived", "all_pairs"),
        "dm_QED_conn_adjacent_comparison_MeV": delta_m_qed_conn_mev(q, me, "derived", "adjacent"),
        "weighting": "derived", "insertion": "all_pairs",
        "lean_module": "QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm",
    }


def main() -> int:
    """Certified main path: every number is an Arb ball at PREC bits and every printed or
    witnessed string is certified (bean qou-sdx10). No working precision is set here."""
    from fractions import Fraction
    from flint import arb, ctx, fmpq
    import certified_cut
    from tetrahedral_alpha_simplex_ball import scales_ball, tetrahedral_simplex_binding_ball

    with ctx.workprec(PREC):
        q, e0, tau, z, h, mpc, mnc, rows = recompute_ball()
        nuc = _nucleon_baseline_ball(scales_ball())

        print(
            f"SINGLE Borromean + 3D Tetrahedral α-Simplex + 4x4 Hankel Z_{{3A}}^{{(4)}} pipeline"
            f"  (tau={_nstr(tau, 7)} < 1; z={_nstr(z, 6)}, z-h={_nstr(z - h, 6)})"
        )
        print(
            f"  two-term QED nucleon baseline (derived q-trace, covariant all_pairs): "
            f"m_p={_nstr(mpc, 9)}  m_n^2term={_nstr(mnc, 9)} MeV\n"
        )
        print(
            f"{'iso':6s}{'B_AME':>9s}{'B_3d':>10s}{'err3d%':>9s}"
            f"{'P4_gs':>11s}{'B_tower(leg)':>14s}{'m_can_3d':>12s}{'M_meas':>12s}  err_ppm"
        )
        for r in rows:
            m_meas = r["M_meas_2term_ref"]
            m_3d = r["m_can_3d_2term"]
            ppm_3d = (m_3d / m_meas - 1) * 10 ** 6
            print(
                f"{r['iso']:6s}{_nstr(r['B_AME'], 6):>9s}{_nstr(r['B_3d_simplex'], 6):>10s}"
                f"{_nstr(r['B_3d_rel_err_pct'], 4):>9s}"
                f"{_nstr(r['P4_su4_gs'], 4):>11s}"
                f"{_nstr(r['B_tower'], 6):>14s}"
                f"{_nstr(m_3d, 8):>12s}{_nstr(m_meas, 8):>12s}  {_nstr(ppm_3d, 5):>8s}"
            )

        bench_rows: list[dict[str, Any]] = []
        p4_all_strict = True
        heavy_simplex_accurate = True
        five_pct = arb(fmpq(5, 100))
        for nm, z_cnt, n_cnt in TEN_NUCLIDE_BENCHMARK_SPECS:
            fa = Fraction(certified_cut.src(ame_binding_mev(z_cnt, z_cnt + n_cnt)))
            b_ame = arb(fmpq(fa.numerator, fa.denominator))
            tet = tetrahedral_simplex_binding_ball(z_cnt, n_cnt)
            leg = borromean_binding_legacy_ball(z_cnt, n_cnt, PREC)
            b_3d = tet["B_pred_MeV"]
            p4_val = tet["P4_su4_gs"]
            rel_3d = abs(b_3d - b_ame) / b_ame
            if not (certified_cut.positive(p4_val) and certified_cut.positive(1 - p4_val)):
                p4_all_strict = False
            if (z_cnt + n_cnt) >= 12 and not certified_cut.positive(five_pct - rel_3d):
                heavy_simplex_accurate = False
            f = f"ten_nuclide/{nm}/"
            bench_rows.append(
                {
                    "iso": nm,
                    "Z": z_cnt,
                    "N": n_cnt,
                    "A": z_cnt + n_cnt,
                    "B_AME_MeV": _cfmt(b_ame, f + "B_AME_MeV"),
                    "B_3d_simplex_MeV": _cfmt(b_3d, f + "B_3d_simplex_MeV"),
                    "B_3d_rel_err_pct": _cfmt(100 * (b_3d - b_ame) / b_ame, f + "B_3d_rel_err_pct"),
                    "E_pauli_sym_MeV": _cfmt(tet["E_pauli_sym_MeV"], f + "E_pauli_sym_MeV"),
                    "E_C_fcc_MeV": _cfmt(tet["E_C_MeV"], f + "E_C_fcc_MeV"),
                    "su4_partition": list(tet["su4_partition"]),
                    "Z4_su4_3A": _cfmt(tet["Z4_su4_3A"], f + "Z4_su4_3A"),
                    "P4_su4_gs": _cfmt(p4_val, f + "P4_su4_gs"),
                    "E_hankel4_surprisal_MeV": _cfmt(tet["E_hankel4_surprisal_MeV"], f + "E_hankel4_surprisal_MeV"),
                    "M_nuclear_2term_MeV": _cfmt(tet["M_nuclear_2term_MeV"], f + "M_nuclear_2term_MeV"),
                    "B_tower_legacy_unscreened_MeV": _cfmt(leg["B_tower"], f + "B_tower_legacy_unscreened_MeV"),
                }
            )

        # Algebraic invariants for non-vacuous certification
        swap_ratio_dev = abs(z / (z - h) - q ** 4)
        tau_sub_unit = int(certified_cut.positive(tau) and certified_cut.positive(1 - tau))
        tower_adds_binding = int(all(
            certified_cut.positive(r["B_tower"] - r["B_can0"]) and certified_cut.positive(r["B_can0"])
            for r in rows))
        qed_all_pairs_zero = abs(nuc["dm_QED_conn_all_pairs_MeV"])

        nb = "two_term_qed_nucleon_baseline/"
        out: dict[str, Any] = {
            "schema": "borromean-binding/v2-3d-simplex-hankel4-qed2term",
            "q0": _cfmt(q, "q0"),
            "tau": _cfmt(tau, "tau"),
            "E0_MeV": _cfmt(e0, "E0_MeV"),
            "z_markov": _cfmt(z, "z_markov"),
            "converges_all_Z": True,
            "active_binding_model": "3d-tetrahedral-alpha-simplex-su4-hankel",
            "two_term_qed_nucleon_baseline": {
                "m_p_MeV": _cfmt(nuc["m_p_MeV"], nb + "m_p_MeV"),
                "m_n_1term_MeV": _cfmt(nuc["m_n_1term_MeV"], nb + "m_n_1term_MeV"),
                "m_n_two_term_MeV": _cfmt(nuc["m_n_two_term_MeV"], nb + "m_n_two_term_MeV"),
                "M_p_QED_conn_all_pairs_MeV": _cfmt(nuc["M_p_QED_conn_all_pairs_MeV"], nb + "M_p_QED_conn_all_pairs_MeV"),
                "dm_QED_conn_all_pairs_MeV": _cfmt(nuc["dm_QED_conn_all_pairs_MeV"], nb + "dm_QED_conn_all_pairs_MeV"),
                "dm_QED_conn_adjacent_comparison_MeV": _cfmt(
                    nuc["dm_QED_conn_adjacent_comparison_MeV"], nb + "dm_QED_conn_adjacent_comparison_MeV"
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
                    "B_AME": _cfmt(r["B_AME"], f"isotopes/{r['iso']}/B_AME"),
                    "B_3d_simplex": _cfmt(r["B_3d_simplex"], f"isotopes/{r['iso']}/B_3d_simplex"),
                    "B_3d_rel_err_pct": _cfmt(r["B_3d_rel_err_pct"], f"isotopes/{r['iso']}/B_3d_rel_err_pct"),
                    "E_pauli_sym_MeV": _cfmt(r["E_pauli_sym"], f"isotopes/{r['iso']}/E_pauli_sym_MeV"),
                    "E_C_fcc_MeV": _cfmt(r["E_C_fcc"], f"isotopes/{r['iso']}/E_C_fcc_MeV"),
                    "su4_partition": list(r["su4_partition"]),
                    "Z4_su4_3A": _cfmt(r["Z4_su4_3A"], f"isotopes/{r['iso']}/Z4_su4_3A"),
                    "P4_su4_gs": _cfmt(r["P4_su4_gs"], f"isotopes/{r['iso']}/P4_su4_gs"),
                    "E_hankel4_surprisal_MeV": _cfmt(r["E_hankel4_surprisal_MeV"], f"isotopes/{r['iso']}/E_hankel4_surprisal_MeV"),
                    "m_can_3d_2term_MeV": _cfmt(r["m_can_3d_2term"], f"isotopes/{r['iso']}/m_can_3d_2term_MeV"),
                    "B_can0": _cfmt(r["B_can0"], f"isotopes/{r['iso']}/B_can0"),
                    "B_tower": _cfmt(r["B_tower"], f"isotopes/{r['iso']}/B_tower"),
                    "B_tower_legacy_status": "superseded-by-B_3d_simplex",
                    "delta_K_residual": _cfmt(r["B_AME"] / r["B_tower"], f"isotopes/{r['iso']}/delta_K_residual"),
                }
                for r in rows
            ],
            "ten_nuclide_3d_simplex_benchmark": bench_rows,
        }
        swap_s = _cfmt(swap_ratio_dev, "assertion/nn_bond_swap_ratio_equals_q_fourth")
        qed_s = _cfmt(qed_all_pairs_zero, "assertion/two_term_qed_all_pairs_v3_connected_zero")
        if UNCERTIFIED:
            out["uncertified_digit_findings"] = list(UNCERTIFIED)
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
            computed=swap_s,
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
        # RETIRED CLAIM (owner card 2026-12-11, "Retire the 5% claim", bean qou-x5pc): the old
        # assertion `simplex_3d_eliminates_heavy_f_nn_blowup` claimed |B_3d - B_AME|/B_AME < 5%
        # for every A >= 12 benchmark. It fails (12C +6.7% .. 40Ca +10.8%: the simplex
        # over-binds every heavy benchmark by 7-11%). It is kept as a recorded refutation, so
        # the witness stays honest; no coefficient is tuned toward AME.
        wb.add_assertion(
            "simplex_3d_heavy_5pct_claim_refuted",
            computed=int(not heavy_simplex_accurate),
            expected=1,
            tolerance=0,
            source="RETIRED claim (owner card 2026-12-11, bean qou-x5pc): 3D tetrahedral alpha-simplex "
                   "|B_3d - B_AME|/B_AME < 5% across all A >= 12 benchmarks (12C..238U) is FALSE; "
                   "this records the refutation (B_3d_rel_err_pct per benchmark in ten_nuclide).",
        )
        wb.add_assertion(
            "two_term_qed_all_pairs_v3_connected_zero",
            computed=qed_s,
            expected="0",
            tolerance="1e-80",
            source="QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm: covariant all_pairs connected QED splitting vanishes on V^3",
        )
        p = wb.save(
            {
                "q0Anchor": "proton",
                "q0AnchorReason": "proton-ratio substrate pin q_at(95) (Physical-Observations binding pipeline)",
                "q0Value": _cfmt(q, "q0Value"),
            }
        )
        n_pass = sum(1 for a in wb.assertions if a.passed)
        n_all = len(wb.assertions)
        failed = [a.name for a in wb.assertions if not a.passed]
        print(f"  witness -> {Path(p).name}  (85-dps, {n_pass} of {n_all} assertions passed"
              + (f"; FAILED: {', '.join(failed)})" if failed else ")"))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
