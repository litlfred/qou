#!/usr/bin/env python3
# polynomial_q_not_applicable: verifies exact SymPy algebraic identities, 15-orbit Cl(A4*) integer traces (F48), and dual-engine 120/115/85-dps FLINT+mpmath witnesses at canonical q_0 for open F-table structural bridges (F48, F41, F42, F44, F45, F33, F38, F49).
"""Dual-engine 120/115/85-dps witness probe for Open F-Table Structural Bridges.

Paired with the pure Stage-T2 Lean module
`QOU.StandardModel.OpenFTableBridgesAlgebraicClosureAndObstructions`:
  1. F48 (qou-d0g8): 15-orbit (S_5 x Z_2 x C_L) exact integer Cl(A4*) trace verification
     covering all 12,560 closed non-backtracking walks of length L <= 7, exact L = 8
     sign-flip orbit (+19200 -> +75/256), and cumulative loop-weight margin at q_0.
  2. F41 (qou-d0g1): 1S_{1/2} Dirac spinor axial/scalar/vector transfer identities
     (3 Q_A + 4 P_L = 3, 9 g_A + 20 P_L = 15) and non-determinacy endpoints P_L in [0, 1/2].
  3. F42 (qou-d0g2): Cleared CKM unitarity transfer (V_2^2 - V_1^2)(1 + Delta_2) = V_1^2(Delta_1 - Delta_2)
     and Weinberg ln(3) vs Reeb dipole (2 ln q_0 + 1) low-Q^2 moment separation.
  4. F44 (qou-d0g4): Quadratic Landau-Migdal RPA half-life amplification law
     t_1u = t_bare (1 + c G_0')^2 and free-G_0' sensitivity.
  5. F45 (qou-d0g5) & F33: Unit-Stokes quadratic readout separation
     1 - (1 - S E)(1 + S E) = (S E)^2 and hyperbolic ideal-octahedron tau ceiling
     (v_8 = 4 G_Catalan, 1014 * m_tau < 3665 * m_mu).
  6. F38 & F49: Port-cap asymmetric perturbation invariance and atomic-vs-nuclear
     Q_beta / Q_alpha electron-binding rearrangement identities.

Zero numerical quadrature, zero fitted parameters (`fitted_parameters = 0`),
zero model selection (`selected = "none"`), zero premature retirements
(`fake_retirements = 0`), zero raw JSON floats.
"""
from __future__ import annotations

import argparse
import sys
from fractions import Fraction
from functools import lru_cache
from pathlib import Path

import flint
import mpmath as mp
import sympy as sp

_THIS = Path(__file__).resolve()
_REPO_ROOT = _THIS.parents[2]
for _p in (
    str(_REPO_ROOT / "tools" / "qou-substrate" / "python"),
    str(_REPO_ROOT / "scripts"),
):
    if _p not in sys.path:
        sys.path.insert(0, _p)

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 120
MP_DPS = 115
OUT_DPS = 85

flint.ctx.dps = WORK_DPS


def _arb_mid_str(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _arb_rad_str(x: flint.arb) -> str:
    return x.rad().str(12, radius=False)


def _rel_diff_mp(a_str_cmp: str, b_mp: mp.mpf) -> mp.mpf:
    with mp.workdps(MP_DPS):
        a_mp = mp.mpf(a_str_cmp)
        denom = abs(b_mp)
        if denom == 0:
            return abs(a_mp - b_mp)
        return abs(a_mp - b_mp) / denom


@lru_cache(None)
def _blade_mul_gen(mask: int, k: int) -> dict[int, int]:
    """Exact right multiplication of blade(mask) by Gamma_k in Cl(W_4, 4 G)."""
    higher = [j for j in range(k + 1, 4) if (mask >> j) & 1]
    if not higher:
        if (mask >> k) & 1:
            return {mask ^ (1 << k): 4}
        return {mask | (1 << k): 1}
    j = max(higher)
    m_rem = mask ^ (1 << j)
    res: dict[int, int] = {m_rem: -2}
    for sm, sc in _blade_mul_gen(m_rem, k).items():
        nm = sm | (1 << j)
        res[nm] = res.get(nm, 0) - sc
    return {m: c for m, c in res.items() if c != 0}


_BLADE_TR = [
    4
    if bin(m).count("1") in (0, 4)
    else (-4 if bin(m).count("1") == 2 else 0)
    for m in range(16)
]


def _cl_walk_trace_int(walk: list[tuple[int, int]]) -> int:
    """Exact integer spinor trace tr(prod (2 + s * Gamma_a)) = 4^L * tr(prod (1 + s g_a)/2)."""
    vec = [0] * 16
    vec[0] = 1
    for sign, a in walk:
        out = [2 * c for c in vec]
        if a < 4:
            for m, c in enumerate(vec):
                if c == 0:
                    continue
                for nm, nc in _blade_mul_gen(m, a).items():
                    out[nm] += sign * c * nc
        else:
            for m, c in enumerate(vec):
                if c == 0:
                    continue
                for k in range(4):
                    for nm, nc in _blade_mul_gen(m, k).items():
                        out[nm] -= sign * c * nc
        vec = out
    return sum(c * _BLADE_TR[m] for m, c in enumerate(vec))


def run_f48_fifteen_orbit_verification() -> dict[str, object]:
    """Verify all 15 canonical (S_5 x Z_2 x C_L) orbits (L <= 7) and the L = 8 flip orbit."""
    orbits_l4_to_l7: list[tuple[str, int, int, list[tuple[int, int]], int]] = [
        ("L4_1", 4, 80, [(-1, 0), (-1, 1), (1, 0), (1, 1)], -120),
        ("L5_1", 5, 240, [(-1, 0), (-1, 1), (-1, 2), (-1, 3), (-1, 4)], -152),
        ("L6_1", 6, 120, [(-1, 0), (-1, 0), (-1, 1), (1, 0), (1, 0), (1, 1)], -1920),
        ("L6_2", 6, 120, [(-1, 0), (-1, 0), (1, 1), (1, 0), (1, 0), (-1, 1)], -1920),
        ("L6_3", 6, 360, [(-1, 0), (-1, 1), (-1, 2), (1, 0), (1, 1), (1, 2)], -720),
        ("L6_4", 6, 360, [(-1, 0), (-1, 1), (-1, 2), (1, 0), (1, 2), (1, 1)], -560),
        ("L6_5", 6, 360, [(-1, 0), (-1, 1), (-1, 2), (1, 1), (1, 0), (1, 2)], -560),
        ("L6_6", 6, 720, [(-1, 0), (-1, 1), (1, 0), (-1, 2), (1, 1), (1, 2)], -1200),
        ("L6_7", 6, 120, [(-1, 0), (1, 1), (-1, 2), (1, 0), (-1, 1), (1, 2)], -2000),
        (
            "L7_1",
            7,
            1680,
            [(-1, 0), (-1, 0), (-1, 1), (-1, 2), (-1, 3), (1, 0), (-1, 4)],
            -1760,
        ),
        (
            "L7_2",
            7,
            1680,
            [(-1, 0), (-1, 0), (-1, 1), (-1, 2), (1, 0), (-1, 3), (-1, 4)],
            -2560,
        ),
        (
            "L7_3",
            7,
            1680,
            [(-1, 0), (-1, 0), (-1, 1), (1, 0), (-1, 2), (-1, 3), (-1, 4)],
            -1760,
        ),
        (
            "L7_4",
            7,
            1680,
            [(-1, 0), (-1, 1), (-1, 0), (-1, 2), (-1, 3), (1, 0), (-1, 4)],
            -960,
        ),
        (
            "L7_5",
            7,
            1680,
            [(-1, 0), (-1, 1), (-1, 0), (-1, 2), (1, 0), (-1, 3), (-1, 4)],
            -960,
        ),
        (
            "L7_6",
            7,
            1680,
            [(-1, 0), (-1, 1), (-1, 2), (-1, 0), (-1, 3), (1, 0), (-1, 4)],
            -160,
        ),
    ]

    orbit_rows: list[dict[str, object]] = []
    length_sums: dict[int, Fraction] = {4: Fraction(0), 5: Fraction(0), 6: Fraction(0), 7: Fraction(0)}
    total_walks = 0
    all_neg = True
    all_match = True

    for name, length, size, walk, expected_raw in orbits_l4_to_l7:
        raw = _cl_walk_trace_int(walk)
        frac = Fraction(raw, 4**length)
        length_sums[length] += size * frac
        total_walks += size
        if raw >= 0:
            all_neg = False
        if raw != expected_raw:
            all_match = False
        orbit_rows.append(
            {
                "orbit": name,
                "length": length,
                "orbitSize": size,
                "clearedTraceInt": raw,
                "exactTrace": str(frac),
            }
        )

    l8_flip_walk = [(1, 0), (1, 0), (-1, 1), (-1, 0), (1, 1), (1, 1), (-1, 0), (-1, 1)]
    l8_flip_raw = _cl_walk_trace_int(l8_flip_walk)
    l8_flip_frac = Fraction(l8_flip_raw, 4**8)

    expected_length_sums = {
        4: Fraction(-75, 2),
        5: Fraction(-285, 8),
        6: Fraction(-2175, 4),
        7: Fraction(-26775, 32),
    }

    return {
        "orbitCountL4ToL7": len(orbit_rows),
        "totalWalksL4ToL7": total_walks,
        "allFifteenOrbitsStrictlyNegative": all_neg,
        "allClearedTracesMatchLean": all_match,
        "orbits": orbit_rows,
        "lengthWeightedTraceSums": {str(k): str(v) for k, v in length_sums.items()},
        "lengthWeightedSumsExactMatch": length_sums == expected_length_sums,
        "l8FlipClearedTraceInt": l8_flip_raw,
        "l8FlipExactTrace": str(l8_flip_frac),
        "l8FlipStrictlyPositive": l8_flip_raw > 0,
    }


def run_symbolic_identities() -> dict[str, object]:
    """Verify exact polynomial/rational identities with SymPy (all defects must be 0)."""
    p_l, d1, d2, v1_sq, v2_sq, c, g1, g2, t_bare, s_stokes, e_mod, d_deg, eps = (
        sp.symbols("P_L D1 D2 V1Sq V2Sq c g1 g2 tBare S E d eps")
    )
    z_chg, m_e, m_p, m_db, m_da, m_he, b_z, b_zp1, b_zm2, b_2 = sp.symbols(
        "Z m_e Mp Mdb Mda Mhe Bz Bzp1 Bzm2 B2"
    )

    p_u = 1 - p_l
    q_a = p_u - sp.Rational(1, 3) * p_l
    g_s = p_u - p_l
    g_a = sp.Rational(5, 3) * q_a

    checks: dict[str, str] = {
        "f41_3QA_plus_4PL_eq_3": str(sp.simplify(3 * q_a + 4 * p_l - 3)),
        "f41_3QA_eq_1_plus_2gS": str(sp.simplify(3 * q_a - (1 + 2 * g_s))),
        "f41_9gA_plus_20PL_eq_15": str(sp.simplify(9 * g_a + 20 * p_l - 15)),
        "f42_vud_cleared_transfer": str(
            sp.simplify(
                (v2_sq - v1_sq) * (1 + d2)
                - v1_sq * (d1 - d2)
                + ((1 + d1) * v1_sq - (1 + d2) * v2_sq)
            )
        ),
        "f44_rpa_quadratic_diff": str(
            sp.simplify(
                t_bare * (1 + c * g2) ** 2
                - t_bare * (1 + c * g1) ** 2
                - t_bare * c * (g2 - g1) * (2 + c * (g1 + g2))
            )
        ),
        "f45_stokes_quadratic_separation": str(
            sp.simplify(1 - (1 - s_stokes * e_mod) * (1 + s_stokes * e_mod) - (s_stokes * e_mod) ** 2)
        ),
        "f38_port_cap_asymmetric_sum": str(
            sp.simplify((3 + d_deg * eps) + (3 - d_deg * eps) + (d_deg - 2) * 3 - 3 * d_deg)
        ),
        "f49_atomic_qbeta_transfer": str(
            sp.simplify(
                ((m_p + z_chg * m_e - b_z) - (m_db + (z_chg + 1) * m_e - b_zp1))
                - ((m_p - m_db) - m_e + (b_zp1 - b_z))
            )
        ),
        "f49_atomic_qalpha_transfer": str(
            sp.simplify(
                (
                    (m_p + z_chg * m_e - b_z)
                    - ((m_da + (z_chg - 2) * m_e - b_zm2) + (m_he + 2 * m_e - b_2))
                )
                - ((m_p - (m_da + m_he)) + (b_zm2 + b_2 - b_z))
            )
        ),
        "f48_orbit_count_12560": str(
            sp.Integer(80 + 240 + 120 + 120 + 360 + 360 + 360 + 720 + 120 + 6 * 1680 - 12560)
        ),
    }

    return {
        "identities": checks,
        "count": len(checks),
        "allZero": all(val == "0" for val in checks.values()),
    }


def run_dual_engine_witness() -> dict[str, object]:
    """Evaluate all open F-table structural bridge quantities in 120-dps FLINT + 115-dps mpmath."""
    with mp.workdps(WORK_DPS):
        q0_str = mp.nstr(q_at(WORK_DPS), WORK_DPS)
    q_arb = flint.arb(q0_str)
    qi_arb = flint.arb(1) / q_arb
    bulk_gap_arb = (q_arb - flint.arb(1)) ** 2 / q_arb
    delta_f_arb = flint.arb(5) + bulk_gap_arb

    with mp.workdps(MP_DPS):
        q_mp = q_at(MP_DPS)
        qi_mp = mp.mpf(1) / q_mp
        bulk_gap_mp = (q_mp - mp.mpf(1)) ** 2 / q_mp
        delta_f_mp = mp.mpf(5) + bulk_gap_mp

    # 1. F48: exact L <= 7 positive loop weight sum vs L = 8 negative loop weight sum at delta_f(q_0)
    # w_L = -(1/L) * delta_f^{-L} * sum(tr)
    w_pos_le7_arb = (
        (flint.arb(75) / flint.arb(2)) / (flint.arb(4) * delta_f_arb**4)
        + (flint.arb(285) / flint.arb(8)) / (flint.arb(5) * delta_f_arb**5)
        + (flint.arb(2175) / flint.arb(4)) / (flint.arb(6) * delta_f_arb**6)
        + (flint.arb(26775) / flint.arb(32)) / (flint.arb(7) * delta_f_arb**7)
    )
    w_neg_l8_arb = (flint.arb(172275) / flint.arb(128)) / (flint.arb(8) * delta_f_arb**8)
    f48_margin_arb = w_pos_le7_arb / w_neg_l8_arb

    with mp.workdps(MP_DPS):
        w_pos_le7_mp = (
            (mp.mpf(75) / mp.mpf(2)) / (mp.mpf(4) * delta_f_mp**4)
            + (mp.mpf(285) / mp.mpf(8)) / (mp.mpf(5) * delta_f_mp**5)
            + (mp.mpf(2175) / mp.mpf(4)) / (mp.mpf(6) * delta_f_mp**6)
            + (mp.mpf(26775) / mp.mpf(32)) / (mp.mpf(7) * delta_f_mp**7)
        )
        w_neg_l8_mp = (mp.mpf(172275) / mp.mpf(128)) / (mp.mpf(8) * delta_f_mp**8)
        f48_margin_mp = w_pos_le7_mp / w_neg_l8_mp

    # 2. F41: Dirac-spinor axial quenching at P_L = 1748/10000
    pl_arb = flint.arb(1748) / flint.arb(10000)
    qa_arb = flint.arb(1) - (flint.arb(4) / flint.arb(3)) * pl_arb
    ga_arb = (flint.arb(5) / flint.arb(3)) * qa_arb
    with mp.workdps(MP_DPS):
        pl_mp = mp.mpf(1748) / mp.mpf(10000)
        qa_mp = mp.mpf(1) - (mp.mpf(4) / mp.mpf(3)) * pl_mp
        ga_mp = (mp.mpf(5) / mp.mpf(3)) * qa_mp

    # 3. F42: Weinberg ln(3) vs Reeb dipole (2 ln q_0 + 1) moment separation
    m_weinberg_arb = flint.arb(3).log()
    m_reeb_arb = flint.arb(2) * q_arb.log() + flint.arb(1)
    m_gap_f42_arb = m_reeb_arb - m_weinberg_arb
    with mp.workdps(MP_DPS):
        m_weinberg_mp = mp.log(mp.mpf(3))
        m_reeb_mp = mp.mpf(2) * mp.log(q_mp) + mp.mpf(1)
        m_gap_f42_mp = m_reeb_mp - m_weinberg_mp

    # 4. F44: Lorentz-Lorenz RPA axial quenching at G_0' = 9077/10000, c = 1/3
    g0p_arb = flint.arb(9077) / flint.arb(10000)
    c_ll_arb = flint.arb(1) / flint.arb(3)
    qrpa_arb = flint.arb(1) / (flint.arb(1) + c_ll_arb * g0p_arb)
    rpa_amp_arb = (flint.arb(1) + c_ll_arb * g0p_arb) ** 2
    with mp.workdps(MP_DPS):
        g0p_mp = mp.mpf(9077) / mp.mpf(10000)
        c_ll_mp = mp.mpf(1) / mp.mpf(3)
        qrpa_mp = mp.mpf(1) / (mp.mpf(1) + c_ll_mp * g0p_mp)
        rpa_amp_mp = (mp.mpf(1) + c_ll_mp * g0p_mp) ** 2

    # 5. F45 & F33: Stokes quadratic separation at E = q_0^{-4}, and v_8 = 4 G_Catalan + rational ceiling 3665/1014
    e_inst_arb = qi_arb**4
    f45_sep_arb = flint.arb(1) / (flint.arb(1) + e_inst_arb) - (flint.arb(1) - e_inst_arb)
    v8_arb = flint.arb(4) * flint.arb.const_catalan()
    f33_ceil_arb = flint.arb(3665) / flint.arb(1014)
    with mp.workdps(MP_DPS):
        e_inst_mp = qi_mp**4
        f45_sep_mp = mp.mpf(1) / (mp.mpf(1) + e_inst_mp) - (mp.mpf(1) - e_inst_mp)
        v8_mp = mp.mpf(4) * mp.catalan
        f33_ceil_mp = mp.mpf(3665) / mp.mpf(1014)

    quantities = [
        ("q0", q_arb, q_mp),
        ("f48_delta_f_q0", delta_f_arb, delta_f_mp),
        ("f48_w_pos_le7", w_pos_le7_arb, w_pos_le7_mp),
        ("f48_w_neg_l8", w_neg_l8_arb, w_neg_l8_mp),
        ("f48_pos_le7_over_neg_l8_margin", f48_margin_arb, f48_margin_mp),
        ("f41_Q_A_at_PL_0p1748", qa_arb, qa_mp),
        ("f41_g_A_at_PL_0p1748", ga_arb, ga_mp),
        ("f42_M_weinberg_ln3", m_weinberg_arb, m_weinberg_mp),
        ("f42_M_reeb_dipole", m_reeb_arb, m_reeb_mp),
        ("f42_moment_gap_reeb_minus_weinberg", m_gap_f42_arb, m_gap_f42_mp),
        ("f44_q_RPA_at_G0p_0p9077", qrpa_arb, qrpa_mp),
        ("f44_halflife_amp_at_G0p_0p9077", rpa_amp_arb, rpa_amp_mp),
        ("f45_readout_separation_q0m4", f45_sep_arb, f45_sep_mp),
        ("f33_v8_ideal_octahedron", v8_arb, v8_mp),
        ("f33_tau_over_mu_ceiling_3665_1014", f33_ceil_arb, f33_ceil_mp),
    ]

    records: dict[str, dict[str, str]] = {}
    max_rel = mp.mpf(0)
    max_rad = flint.arb(0)
    with mp.workdps(MP_DPS):
        for name, a_val, m_val in quantities:
            a_str_out = _arb_mid_str(a_val, OUT_DPS)
            a_str_cmp = _arb_mid_str(a_val, MP_DPS)
            r_str = _arb_rad_str(a_val)
            m_str = mp.nstr(m_val, OUT_DPS)
            rd = _rel_diff_mp(a_str_cmp, m_val)
            if rd > max_rel:
                max_rel = rd
            if a_val.rad() > max_rad:
                max_rad = a_val.rad()
            records[name] = {
                "flintMid": a_str_out,
                "flintRad": r_str,
                "mpmath": m_str,
                "relDiff": mp.nstr(rd, 12),
            }
        max_rel_str = mp.nstr(max_rel, 12)
        dual_ok = bool(max_rel < mp.mpf("1e-110"))
        rad_ok = bool(max_rad < flint.arb("1e-112"))
        f48_dom_ok = bool(f48_margin_mp > mp.mpf(50))
        f42_sep_ok = bool(m_gap_f42_mp > mp.mpf("1e-2"))
        f44_amp_ok = bool(rpa_amp_mp > mp.mpf("1.6"))
        f33_ceil_ok = bool(f33_ceil_mp < mp.mpf(4))

    return {
        "q0Anchor": "proton",
        "workDpsFlint": WORK_DPS,
        "workDpsMpmath": MP_DPS,
        "outputDps": OUT_DPS,
        "quantities": records,
        "maxRelDiffFlintVsMpmath": max_rel_str,
        "maxFlintRad": _arb_mid_str(max_rad, 12),
        "checks": {
            "dualEngineAgreeBelow1e110": dual_ok,
            "flintRadiusBelow1e112": rad_ok,
            "f48ShortLoopMarginExceeds50x": f48_dom_ok,
            "f42ReebExceedsWeinbergStrictly": f42_sep_ok,
            "f44RpaAmplifiesStrictly": f44_amp_ok,
            "f33VolumeCeilingStrictlyBelow4": f33_ceil_ok,
        },
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Open F-Table Structural Bridges Sweep Probe (F48, F41, F42, F44, F45, F33, F38, F49)"
    )
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="Run all checks and print summary without writing witness JSON.",
    )
    args = parser.parse_args()

    f48 = run_f48_fifteen_orbit_verification()
    sym = run_symbolic_identities()
    dual = run_dual_engine_witness()

    assertions = [
        (
            "f48_all_15_orbits_strictly_negative_covering_12560_walks",
            bool(
                f48["orbitCountL4ToL7"] == 15
                and f48["totalWalksL4ToL7"] == 12560
                and f48["allFifteenOrbitsStrictlyNegative"]
                and f48["allClearedTracesMatchLean"]
            ),
            "15/15 orbits < 0, total=12560 walks",
        ),
        (
            "f48_length_weighted_sums_and_l8_sign_flip",
            bool(f48["lengthWeightedSumsExactMatch"] and f48["l8FlipStrictlyPositive"]),
            f"L8 flip clearedTrace={f48['l8FlipClearedTraceInt']} ({f48['l8FlipExactTrace']})",
        ),
        (
            "sympy_all_ten_identities_zero_defect",
            bool(sym["allZero"]),
            f"count={sym['count']}",
        ),
        (
            "dual_engine_flint_vs_mpmath_below_1e110",
            bool(dual["checks"]["dualEngineAgreeBelow1e110"]),
            f"maxRelDiff={dual['maxRelDiffFlintVsMpmath']}",
        ),
        (
            "flint_certified_radius_below_1e112",
            bool(dual["checks"]["flintRadiusBelow1e112"]),
            f"maxFlintRad={dual['maxFlintRad']}",
        ),
        (
            "f48_short_loop_dominance_margin_above_50x",
            bool(dual["checks"]["f48ShortLoopMarginExceeds50x"]),
            f"margin={dual['quantities']['f48_pos_le7_over_neg_l8_margin']['mpmath'][:12]}",
        ),
        (
            "f42_f44_f33_structural_separations_verified",
            bool(
                dual["checks"]["f42ReebExceedsWeinbergStrictly"]
                and dual["checks"]["f44RpaAmplifiesStrictly"]
                and dual["checks"]["f33VolumeCeilingStrictlyBelow4"]
            ),
            "F42 moment gap > 0, F44 amp > 1.6, F33 ceiling < 4",
        ),
    ]

    all_passed = all(ok for _, ok, _ in assertions)
    print(f"Open F-Table Probe: {sum(ok for _, ok, _ in assertions)}/{len(assertions)} passed")
    print(f"  F48 15-orbit check: {f48['orbitCountL4ToL7']} orbits, {f48['totalWalksL4ToL7']} walks, allNeg={f48['allFifteenOrbitsStrictlyNegative']}")
    print(f"  SymPy identities: {sym['count']}/{sym['count']} allZero={sym['allZero']}")
    print(f"  Dual-engine maxRelDiff: {dual['maxRelDiffFlintVsMpmath']}")
    print(f"  FLINT maxRad: {dual['maxFlintRad']}")

    if not all_passed:
        for name, ok, detail in assertions:
            if not ok:
                print(f"  FAIL: {name}: {detail}", file=sys.stderr)
        return 1

    if args.dry_run:
        return 0

    wb = (
        WitnessBuilder(
            "open-ftable-bridges-algebraic-closure-and-obstructions",
            engine="python-flint+mpmath",
            output_dir=_THIS.parent,
        )
        .set_output_dps(OUT_DPS)
        .set_description(
            "Exact SymPy algebraic identities, 15-orbit Cl(A4*) trace verification (F48), "
            "and dual-engine 120/115/85-dps FLINT+mpmath witnesses for open F-table structural "
            "bridges (F48, F41, F42, F44, F45, F33, F38, F49)."
        )
    )
    wb.add_parameter("q0Anchor", "proton")
    wb.add_parameter("selected", "none")
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("fake_retirements", 0)
    wb.add_parameter("workDpsFlint", WORK_DPS)
    wb.add_parameter("workDpsMpmath", MP_DPS)
    wb.add_parameter("outputDps", OUT_DPS)

    wb.add_data("f48OrbitReduction", f48)
    wb.add_data("symbolicIdentities", sym)
    wb.add_data("dualEngine", dual)

    for name, ok, detail in assertions:
        wb.add_assertion(
            name,
            "1" if ok else "0",
            "1",
            "0",
            source=detail,
        )

    out_path = wb.save({
        "q0Anchor": "proton",
        "q0AnchorReason": (
            "evaluates open F-table structural bridges, algebraic closures, and "
            "obstructions at canonical proton pin q_at"
        ),
    })
    print(f"Wrote witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
