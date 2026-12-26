#!/usr/bin/env python3
# polynomial_q_not_applicable: 105-dps working / 85-dps output python-flint arb ball-arithmetic + mpmath cross-checked verification of N43 zero-fit Dirac-Walecka RMF nuclear magic numbers (M*/M_N = 0.534101, W_SO = 796.48 MeV, C_SO^RMF = 0.069375, 7/7 magic closures [2, 8, 20, 28, 50, 82, 126] with 0 false positives up to cum <= 184) and falsification of soft RMF models (Exp, Guichon QMC, ZM1) and non-relativistic Thomas spin-orbit.
"""
rmf_magic_numbers_n43_probe.py — Certified 105-dps working / 85-dps output
python-flint (`flint.arb`) ball-arithmetic evaluator backing Stage-T2 Lean module
`QOU/Nuclear/RelativisticMeanFieldMagicNumbers.lean` (`N43` Zero-Fit `7/7` Magic Numbers).

Zero-free-parameter calibration discipline (`0` fitted parameters beyond `(Cal_e, Cal_q, Cal_pi)`):
  - `q(x) > 1` varies locally across spacetime patches; `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`)
    is solely our local ambient patch benchmark.
  - Saturation density `rho_0^FCC = sqrt(2) / d_FCC^3` and Fermi momentum
    `k_F = (3 pi^2 rho_0^FCC / 2)^(1/3)` follow directly from `N47` (`d_FCC = (3/2) hbar c / m_pi`).
  - Bulk symmetric nuclear matter saturation binding energy `B_sat^QOU = 16.624881... MeV` follows
    directly from QOU's zero-fit infinite `L1_0`-ordered FCC lattice (`state_keyed_tl46_fcc_2548_binding`,
    PR #18906) with degree `12`, port cap `c = 3/12 = 1/4`, and `s_e = z_m / q_0^2`:
      `B_sat^QOU = s_e (4 b_pn + 2 b_like) + 2 w_face + (1/2) w_tet + (3/2) w_hinge + (1/4) w_oct`.
  - Exact Relativistic Mean-Field (Walecka 1974 / Serot-Walecka 1986 QHD-I) self-consistency
    at `(rho_0^FCC, B_sat^QOU)` is solved via rigorous `flint.arb` certified monotone interval
    enclosures (width `< 1e-92`, zero heuristic root-finders, zero float64 literals,
    `QOU_WITNESS_STRICT_FLOAT64=1` clean, `nonexact-compute-audit.py` clean).
  - Certifies:
      1. Zero-fit Walecka QHD-I (`M* = M_N - g_S sigma`): `M*/M_N = 0.534101...`,
         `W_SO = 796.48 MeV` (`796.49 MeV` at CODATA `M_N`), `C_SO^RMF = 0.069375...`,
         strictly inside `InZeroFPSevenMagicGapChamber`, `7/7` magic gaps with `0` false positives
         across all 30 subshells up to `cum <= 184`.
      2. Cross-check with QOU's independent zero-fit Kenyon-Reeb coupling `C_K(q_0) = 0.067107...`
         (`+3.38%` agreement, both strictly inside the `7/7` zero-FP chamber).
      3. Complete falsification of non-relativistic Thomas (`M* = M_N`) and soft RMF models
         (`Exp`, `Guichon QMC` at touching nucleon radius `R_B = d_FCC/2`, `ZM1`), all yielding
         `M*/M_N in [0.80, 0.85]`, `W_SO <= 316 MeV`, `W_SO/M* <= 1.38`, `C_SO <= 0.019`, and only
         `3/7` magic hits (`4` false positives).
"""
from __future__ import annotations

from fractions import Fraction
import os
from pathlib import Path
import sys
import time
from typing import Any, Callable

os.environ.setdefault("QOU_COMPUTE_DPS", "105")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations/nuclear",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from _precision import fmt, set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from simplicial_regime_topological_splice_probe import CHAMBER_ORDERED_SUBSHELLS_30  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 105
OUT_DPS = 85

MAGIC_NUMBERS: tuple[int, ...] = (2, 8, 20, 28, 50, 82, 126)
MAGIC_CUT_INDICES: tuple[int, ...] = (0, 2, 5, 6, 10, 15, 21)
ORBITAL_LETTERS: tuple[str, ...] = ("s", "p", "d", "f", "g", "h", "i", "j", "k")


def _arb(val: Any) -> flint.arb:
    if isinstance(val, flint.arb):
        return val
    if isinstance(val, mp.mpf):
        return flint.arb(mp.nstr(val, WORK_DPS + 5))
    return flint.arb(str(val))


def _fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def _arb_asinh(x: flint.arb) -> flint.arb:
    return (x + (x * x + flint.arb(1)).sqrt()).log()


def _arb_cbrt(x: flint.arb) -> flint.arb:
    return x ** (flint.arb(1) / flint.arb(3))


def _exact_hbar_c_arb() -> flint.arb:
    """Exact 105-dps hbar * c in MeV * fm from the 3 exact SI defining rationals (h, c, e)."""
    h_frac = Fraction(codata("Planck constant").value_str)
    c_frac = Fraction(codata("speed of light in vacuum").value_str)
    e_frac = Fraction(codata("elementary charge").value_str)
    hc_rat = (h_frac * c_frac * Fraction(10 ** 9, 1)) / e_frac
    hc_arb = flint.arb(hc_rat.numerator) / flint.arb(hc_rat.denominator)
    return hc_arb / (flint.arb(2) * flint.arb.pi())


def _subshell_label(n_osc: int, ell: int, aligned: bool) -> str:
    n_rad = (n_osc - ell) // 2 + 1
    two_j = 1 if ell == 0 else (2 * ell + 1 if aligned else 2 * ell - 1)
    orb = ORBITAL_LETTERS[ell] if ell < len(ORBITAL_LETTERS) else f"l{ell}"
    return f"{n_rad}{orb}_{two_j}/2"


def _subshell_degeneracy(ell: int, aligned: bool) -> int:
    if ell == 0:
        return 2
    return (2 * ell + 2) if aligned else (2 * ell)


def _twice_nilsson_centroid_arb(
    omega: flint.arb, c_so: flint.arb, d_orb: flint.arb, sub: tuple[int, int, bool]
) -> flint.arb:
    n_osc, ell, aligned = sub
    base = (
        flint.arb(2 * n_osc) * omega
        - flint.arb(2 * ell * (ell + 1) - n_osc * (n_osc + 3)) * d_orb
    )
    if ell == 0:
        return base
    if aligned:
        return base - flint.arb(2 * ell) * c_so
    return base + flint.arb(2 * (ell + 1)) * c_so


def _certify_monotone_zero_ball(
    fn: Callable[[flint.arb], flint.arb],
    lo_init: flint.arb,
    hi_init: flint.arb,
    steps: int = 330,
) -> tuple[flint.arb, flint.arb, flint.arb]:
    """Rigorous flint.arb monotone interval enclosure (`fn(lo) * fn(hi) < 0`).

    Narrows an exact ball bracket `[lo, hi]` by exact midpoint refinement without calling any
    floating-point heuristic solver, then returns `(y_ball, f_at_lo, f_at_hi)` certified by
    strict opposite signs at the bracket endpoints.
    """
    two = flint.arb(2)
    lo = lo_init.mid()
    hi = hi_init.mid()
    f_lo = fn(lo)
    f_hi = fn(hi)
    dec = bool(f_lo > flint.arb(0) and f_hi < flint.arb(0))
    inc = bool(f_lo < flint.arb(0) and f_hi > flint.arb(0))
    if not (dec or inc):
        raise ValueError("Initial bracket endpoints do not certify a sign change.")
    for _ in range(steps):
        mid = ((lo + hi) / two).mid()
        if mid <= lo or mid >= hi:
            break
        f_mid = fn(mid)
        if dec:
            if f_mid > flint.arb(0):
                lo = mid
            elif f_mid < flint.arb(0):
                hi = mid
            else:
                lo = mid
                hi = mid
                break
        else:
            if f_mid < flint.arb(0):
                lo = mid
            elif f_mid > flint.arb(0):
                hi = mid
            else:
                lo = mid
                hi = mid
                break
    f_lo_end = fn(lo)
    f_hi_end = fn(hi)
    y_ball = lo.union(hi)
    return y_ball, f_lo_end, f_hi_end


def _evaluate_rmf_arm(
    arm_name: str,
    x_df_fn: Callable[[flint.arb], flint.arb],
    m_nuc: flint.arb,
    k_f_mev: flint.arb,
    b_sat_mev: flint.arb,
    hc_mev_fm: flint.arb,
    r0_fcc_fm: flint.arb,
    hw_unit_mev: flint.arb,
    d_thomas: flint.arb,
    lo_y: flint.arb,
    hi_y: flint.arb,
) -> dict[str, Any]:
    """Certify a relativistic mean-field model at QOU saturation `(rho_0^FCC, B_sat^QOU)`."""
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    twelve = flint.arb(12)
    sixteen = flint.arb(16)
    twenty = flint.arb(20)
    pi_sq = flint.arb.pi() ** 2

    rho_b = (two * (k_f_mev ** 3)) / (three * pi_sq)

    def pressure_residual(y: flint.arb) -> flint.arb:
        m_star = y * m_nuc
        e_f_star = (k_f_mev ** 2 + m_star ** 2).sqrt()
        ash = _arb_asinh(k_f_mev / m_star)
        rho_s = (m_star / pi_sq) * (k_f_mev * e_f_star - (m_star ** 2) * ash)
        p_kin = (one / (twelve * pi_sq)) * (
            k_f_mev * e_f_star * (two * (k_f_mev ** 2) - three * (m_star ** 2))
            + three * (m_star ** 4) * ash
        )
        u_v = m_nuc - b_sat_mev - e_f_star
        return (u_v * rho_b) / two - (m_nuc * x_df_fn(y) * rho_s) / two + p_kin

    y_ball, p_lo, p_hi = _certify_monotone_zero_ball(pressure_residual, lo_y, hi_y)
    p_at_ball = pressure_residual(y_ball)

    m_star = y_ball * m_nuc
    e_f_star = (k_f_mev ** 2 + m_star ** 2).sqrt()
    ash = _arb_asinh(k_f_mev / m_star)
    rho_s = (m_star / pi_sq) * (k_f_mev * e_f_star - (m_star ** 2) * ash)
    eps_kin = (one / (flint.arb(4) * pi_sq)) * (
        k_f_mev * e_f_star * (two * (k_f_mev ** 2) + m_star ** 2) - (m_star ** 4) * ash
    )
    u_v = m_nuc - b_sat_mev - e_f_star
    u_s = m_star - m_nuc
    w_so = u_v - u_s
    u_cent = u_v + u_s
    eps_tot = (u_v * rho_b) / two + (m_nuc * x_df_fn(y_ball) * rho_s) / two + eps_kin
    hvh_energy_resid = eps_tot / rho_b - (m_nuc - b_sat_mev)

    c_so = (w_so / (sixteen * m_nuc * m_star)) * ((hc_mev_fm / r0_fcc_fm) ** 2) / hw_unit_mev
    c_so_cancelled = (one / twenty) * _arb_cbrt(two / three) * (w_so / m_star)
    cubic_resid = flint.arb(12000) * (m_star ** 3) * (c_so ** 3) - (w_so ** 3)
    wso_over_mstar = w_so / m_star

    # Scalar and vector dimensionless Walecka couplings C_S^2 = (g_S M_N / m_S)^2, C_V^2 = (g_V M_N / m_V)^2
    c_v_sq = (u_v / rho_b) * (m_nuc ** 2)
    c_s_sq_eff = (m_nuc - m_star) / rho_s * (m_nuc ** 2)

    spectrum = _evaluate_spectrum_30(c_so, d_thomas)

    return {
        "arm_name": arm_name,
        "M_star_over_M_N": _fmt_arb(y_ball),
        "M_star_over_M_N_ball_radius": y_ball.rad().str(6, radius=False),
        "M_star_MeV": _fmt_arb(m_star),
        "E_F_star_MeV": _fmt_arb(e_f_star),
        "U_S_MeV": _fmt_arb(u_s),
        "U_V_MeV": _fmt_arb(u_v),
        "U_cent_MeV": _fmt_arb(u_cent),
        "W_SO_MeV": _fmt_arb(w_so),
        "W_SO_over_M_star": _fmt_arb(wso_over_mstar),
        "C_SO_RMF": _fmt_arb(c_so),
        "C_SO_cancelled_formula_diff": abs(c_so - c_so_cancelled).str(6, radius=False),
        "cubic_polynomial_law_resid_MeV3": abs(cubic_resid).str(6, radius=False),
        "C_S_sq_eff": _fmt_arb(c_s_sq_eff),
        "C_V_sq": _fmt_arb(c_v_sq),
        "pressure_bracket_sign_certified": bool(
            (p_lo > flint.arb(0) and p_hi < flint.arb(0))
            or (p_lo < flint.arb(0) and p_hi > flint.arb(0))
        ),
        "pressure_ball_contains_zero": bool(flint.arb(0) in p_at_ball),
        "hvh_saturation_energy_resid_MeV": abs(hvh_energy_resid).str(6, radius=False),
        "spectrum": spectrum,
    }


def _evaluate_spectrum_30(c_so: flint.arb, d_orb: flint.arb) -> dict[str, Any]:
    """Evaluate all 30 subshells up to cum <= 184 (and 30th subshell 2h_{11/2} at cum=196)."""
    one = flint.arb(1)
    two = flint.arb(2)

    # Chamber facet margins for InZeroFPSevenMagicGapChamber(1, C, D)
    facets = {
        "facet_1_12C_5D_lt_1": one - (flint.arb(12) * c_so + flint.arb(5) * d_orb),
        "facet_2_8C_18D_lt_1": one - (flint.arb(8) * c_so + flint.arb(18) * d_orb),
        "facet_3_neg3C_47D_lt_1": one - (flint.arb(-3) * c_so + flint.arb(47) * d_orb),
        "facet_4_1_lt_14C_6D": (flint.arb(14) * c_so + flint.arb(6) * d_orb) - one,
        "facet_5_1_lt_8C_23D": (flint.arb(8) * c_so + flint.arb(23) * d_orb) - one,
        "facet_6_1_lt_5C_33D": (flint.arb(5) * c_so + flint.arb(33) * d_orb) - one,
    }
    in_zero_fp_chamber = all(bool(v > flint.arb(0)) for v in facets.values())

    # Evaluate all 30 subshells in twiceNilssonCentroidEnergy(1, C, D) / 2 units
    raw_rows: list[dict[str, Any]] = []
    for canon_idx, sub in enumerate(CHAMBER_ORDERED_SUBSHELLS_30):
        n_osc, ell, aligned = sub
        deg = _subshell_degeneracy(ell, aligned)
        e2 = _twice_nilsson_centroid_arb(one, c_so, d_orb, sub)
        e1 = e2 / two
        raw_rows.append(
            {
                "canonical_idx": canon_idx,
                "label": _subshell_label(n_osc, ell, aligned),
                "n_osc": n_osc,
                "ell": ell,
                "aligned": aligned,
                "degeneracy": deg,
                "E_over_hw": e1,
                "twice_E_over_hw": e2,
            }
        )

    def _mp_key(val: flint.arb) -> mp.mpf:
        return mp.mpf(_fmt_arb(val, WORK_DPS))

    # Sort strictly by 105-dps midpoint (zero float64 path)
    ordered = sorted(raw_rows, key=lambda r: (_mp_key(r["E_over_hw"]), -r["degeneracy"]))

    # Verify adjacent strict ordering and compute all gaps up to cum <= 184
    cum = 0
    gaps_up_to_184: list[tuple[flint.arb, int, str, str]] = []
    subshell_table: list[dict[str, Any]] = []
    strictly_ordered_30 = True
    matches_canonical_30_order = True

    for rank, row in enumerate(ordered):
        cum += row["degeneracy"]
        if row["canonical_idx"] != rank:
            matches_canonical_30_order = False
        gap_above = None
        if rank + 1 < len(ordered):
            nxt = ordered[rank + 1]
            diff = nxt["E_over_hw"] - row["E_over_hw"]
            if not bool(diff > flint.arb(0)):
                strictly_ordered_30 = False
            gap_above = diff
            if cum <= 184:
                gaps_up_to_184.append((diff, cum, row["label"], nxt["label"]))
        subshell_table.append(
            {
                "rank": rank,
                "label": row["label"],
                "n_osc": row["n_osc"],
                "ell": row["ell"],
                "aligned": row["aligned"],
                "degeneracy": row["degeneracy"],
                "cumulative_occupancy": cum,
                "E_over_hw": _fmt_arb(row["E_over_hw"]),
                "gap_above_over_hw": _fmt_arb(gap_above) if gap_above is not None else None,
                "is_magic_closure": cum in MAGIC_NUMBERS,
            }
        )

    top7 = sorted(gaps_up_to_184, key=lambda g: _mp_key(g[0]), reverse=True)[:7]
    top7_closures = sorted(g[1] for g in top7)
    magic_set = set(MAGIC_NUMBERS)
    magic_hits = len(set(top7_closures) & magic_set)
    false_positives = len(set(top7_closures) - magic_set)

    magic_gaps_dict: dict[str, str] = {}
    nonmagic_gaps_list: list[tuple[flint.arb, int]] = []
    magic_gaps_vals: list[flint.arb] = []
    for diff, c_occ, l_lo, l_hi in gaps_up_to_184:
        if c_occ in magic_set:
            magic_gaps_dict[str(c_occ)] = _fmt_arb(diff)
            magic_gaps_vals.append(diff)
        else:
            nonmagic_gaps_list.append((diff, c_occ))

    min_magic_gap = min(magic_gaps_vals, key=_mp_key) if magic_gaps_vals else flint.arb(0)
    max_nonmagic_pair = max(nonmagic_gaps_list, key=lambda g: _mp_key(g[0]))
    max_nonmagic_gap, max_nonmagic_occ = max_nonmagic_pair
    strict_gap_dominance = (
        len(magic_gaps_vals) == 7
        and all(bool(mg > ng) for mg in magic_gaps_vals for ng, _ in nonmagic_gaps_list)
    )

    # Check 1i_{13/2} intruder plunge below 3p_{1/2} and 3p_{3/2}
    e_i13 = _twice_nilsson_centroid_arb(one, c_so, d_orb, (6, 6, True)) / two
    e_3p3 = _twice_nilsson_centroid_arb(one, c_so, d_orb, (5, 1, True)) / two
    e_3p1 = _twice_nilsson_centroid_arb(one, c_so, d_orb, (5, 1, False)) / two

    return {
        "in_zero_fp_seven_magic_gap_chamber": in_zero_fp_chamber,
        "chamber_facet_margins": {k: _fmt_arb(v) for k, v in facets.items()},
        "strictly_ordered_30": strictly_ordered_30,
        "matches_canonical_30_order": matches_canonical_30_order,
        "magic_hits_out_of_7": magic_hits,
        "false_positives_up_to_184": false_positives,
        "top7_closures_up_to_184": top7_closures,
        "strict_all_7_magic_dominate_all_22_nonmagic": strict_gap_dominance,
        "magic_gaps_over_hw": magic_gaps_dict,
        "min_magic_gap_over_hw": _fmt_arb(min_magic_gap),
        "max_nonmagic_gap_over_hw": _fmt_arb(max_nonmagic_gap),
        "max_nonmagic_gap_occupancy": max_nonmagic_occ,
        "gap_dominance_margin_over_hw": _fmt_arb(min_magic_gap - max_nonmagic_gap),
        "intruder_1i13_below_3p3_margin_over_hw": _fmt_arb(e_3p3 - e_i13),
        "intruder_1i13_below_3p1_margin_over_hw": _fmt_arb(e_3p1 - e_i13),
        "subshells_30": subshell_table,
    }


def main() -> int:
    t0_ns = time.monotonic_ns()
    flint.ctx.dps = WORK_DPS
    set_compute_dps(WORK_DPS)

    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    five = flint.arb(5)
    sixteen = flint.arb(16)

    # 1. Zero-fit calibration inputs strictly from (Cal_e, Cal_q, Cal_pi)
    q0_mp = q_at(WORK_DPS)
    q0 = _arb(q0_mp)
    q_inv = one / q0
    h_skein = q0 - q_inv

    def qn_arb(k: int) -> flint.arb:
        return (q0 ** k - q0 ** (-k)) / h_skein

    m_e_mp = mp.mpf(str(M_E_MEV))
    m_pi_arb = flint.arb(str(M_PI_PM_MEV_VALIDATION))
    m_p_pred_mp, m_n_pred_mp = proton_neutron_mass_mev()
    set_compute_dps(WORK_DPS)
    m_p_pred = _arb(m_p_pred_mp)
    m_n_pred = _arb(m_n_pred_mp)
    m_nuc_pred = (m_p_pred + m_n_pred) / two

    # Strictly isolated empirical comparison-boundary CODATA nucleon average (never fitted)
    m_p_cod = _arb(codata("proton mass energy equivalent in mev").value_str)
    m_n_cod = _arb(codata("neutron mass energy equivalent in mev").value_str)
    m_nuc_cod = (m_p_cod + m_n_cod) / two

    hc_mev_fm = _exact_hbar_c_arb()
    r_pi_fm = hc_mev_fm / m_pi_arb
    d_fcc_fm = (three / two) * r_pi_fm
    r0_fcc_fm = _arb_cbrt(three / (four * flint.arb.pi() * two.sqrt())) * d_fcc_fm
    rho0_fcc_fm3 = two.sqrt() / (d_fcc_fm ** 3)
    k_f_fm_inv = _arb_cbrt(three * (flint.arb.pi() ** 2) * rho0_fcc_fm3 / two)
    k_f_mev = hc_mev_fm * k_f_fm_inv

    hw_unit_mN = (five / four) * (hc_mev_fm ** 2) / (m_nuc_pred * (r0_fcc_fm ** 2)) * _arb_cbrt(three / two)
    hw_unit_mN_cod = (five / four) * (hc_mev_fm ** 2) / (m_nuc_cod * (r0_fcc_fm ** 2)) * _arb_cbrt(three / two)
    hw_unit_mp = (five / four) * (hc_mev_fm ** 2) / (m_p_pred * (r0_fcc_fm ** 2)) * _arb_cbrt(three / two)

    # 2. Zero-fit infinite L1_0 FCC bulk saturation binding energy B_sat^QOU (from state_keyed_tl46_fcc_2548_binding)
    mp_one = mp.mpf(1)
    mp_qi = mp_one / q0_mp
    mp_h0 = q0_mp - mp_qi
    mp_zm = (q0_mp ** 3) / (q0_mp ** 2 + mp_one)

    def qn_mp(k: int) -> mp.mpf:
        return (q0_mp ** k - q0_mp ** (-k)) / mp_h0

    mp_n2, mp_n3, mp_n4 = qn_mp(2), qn_mp(3), qn_mp(4)
    mp_rho = mp.sqrt(mp_n2 * mp_n3 / mp_n4)
    mp_eta_tv = (mp_n2 ** 2) / ((mp_n3 ** 2) * mp_n4)
    mp_mu_minus = (q0_mp - mp_zm) / mp_n2
    mp_mu_plus = (mp_zm + mp_qi) / mp_n2
    mp_f_n21 = (q0_mp ** 2) * (q0_mp ** 2 - mp_one) / (q0_mp ** 4 + mp_one)
    mp_u_n21 = m_e_mp / mp_f_n21
    mp_f1 = -li_2_q(-mp_one, q0_mp)
    mp_b_pn = mp_u_n21 * (mp_f1 + li_2_q(-mp_mu_minus, q0_mp))
    mp_b_like = mp_u_n21 * (mp_f1 + li_2_q(-mp_mu_plus, q0_mp))
    mp_w_face = mp_b_pn * mp_rho
    mp_w_tet = mp_b_pn * (mp_rho ** 2)
    mp_w_hinge = mp_w_tet * mp_eta_tv
    mp_w_oct = mp_b_pn * (mp_rho ** 4)

    b_pn = _arb(mp_b_pn)
    b_like = _arb(mp_b_like)
    w_face = _arb(mp_w_face)
    w_tet = _arb(mp_w_tet)
    w_hinge = _arb(mp_w_hinge)
    w_oct = _arb(mp_w_oct)
    z_m = (q0 ** 3) / (q0 ** 2 + one)
    s_edge_bulk = z_m / (q0 ** 2)

    b_sat_qou = (
        s_edge_bulk * (four * b_pn + two * b_like)
        + two * w_face
        + w_tet / two
        + (three * w_hinge) / two
        + w_oct / four
    )

    # 3. Zero-fit Nilsson D_Thomas(q_0) and Kenyon-Reeb C_K(q_0)
    rho_q = (qn_arb(2) * qn_arb(3) / qn_arb(4)).sqrt()
    c_kenyon = rho_q * (q0 - one) / two
    d_thomas = (q0 - one) / (four * (q0 ** 2))

    # 4. Evaluate ALL RMF models at exact QOU saturation (rho_0^FCC, B_sat^QOU)
    arm_walecka_qou = _evaluate_rmf_arm(
        "walecka_qhd1_linear_qou_mN",
        lambda y: one - y,
        m_nuc_pred,
        k_f_mev,
        b_sat_qou,
        hc_mev_fm,
        r0_fcc_fm,
        hw_unit_mN,
        d_thomas,
        flint.arb("0.45"),
        flint.arb("0.70"),
    )

    # Empirical-M_N comparison boundary check (reproducing W_SO = 796.49 MeV & PR #18911 C_SO)
    arm_walecka_codata = _evaluate_rmf_arm(
        "walecka_qhd1_linear_codata_mN_comparison",
        lambda y: one - y,
        m_nuc_cod,
        k_f_mev,
        b_sat_qou,
        hc_mev_fm,
        r0_fcc_fm,
        hw_unit_mN_cod,
        d_thomas,
        flint.arb("0.45"),
        flint.arb("0.70"),
    )

    # PR #18911 cross-reference normalization (using m_p_pred in hw_unit & M_N denominator)
    w_so_wal = flint.arb(arm_walecka_qou["W_SO_MeV"])
    m_star_wal = flint.arb(arm_walecka_qou["M_star_MeV"])
    y_wal = flint.arb(arm_walecka_qou["M_star_over_M_N"])
    c_so_wal = flint.arb(arm_walecka_qou["C_SO_RMF"])
    c_so_pr18911_mp_norm = (
        (flint.arb(arm_walecka_codata["W_SO_MeV"]) / (sixteen * m_p_pred * (y_wal * m_p_pred)))
        * ((hc_mev_fm / r0_fcc_fm) ** 2)
        / hw_unit_mp
    )

    # Falsified Soft RMF Arm B: Exponential scalar coupling M*(x) = M_N exp(-x)
    arm_exp_soft = _evaluate_rmf_arm(
        "soft_rmf_exponential_falsified",
        lambda y: -y * y.log(),
        m_nuc_pred,
        k_f_mev,
        b_sat_qou,
        hc_mev_fm,
        r0_fcc_fm,
        hw_unit_mN,
        d_thomas,
        flint.arb("0.70"),
        flint.arb("0.92"),
    )

    # Falsified Soft RMF Arm C: Guichon QMC at zero-fit touching nucleon bag radius R_B = d_FCC / 2
    r_bag_touch_fm = d_fcc_fm / two
    alpha_qmc = (flint.arb(18) / flint.arb(100)) * r_bag_touch_fm * m_nuc_pred / hc_mev_fm

    def _qmc_xdf(y: flint.arb) -> flint.arb:
        s_val = (one - two * alpha_qmc * (one - y)).sqrt()
        return ((one - s_val) / alpha_qmc) * s_val

    arm_qmc_soft = _evaluate_rmf_arm(
        "soft_rmf_guichon_qmc_touching_radius_falsified",
        _qmc_xdf,
        m_nuc_pred,
        k_f_mev,
        b_sat_qou,
        hc_mev_fm,
        r0_fcc_fm,
        hw_unit_mN,
        d_thomas,
        flint.arb("0.72"),
        flint.arb("0.92"),
    )

    # Falsified Soft RMF Arm D: Zimanyi-Moszkowski ZM1 M*(x) = M_N / (1 + x)
    arm_zm1_soft = _evaluate_rmf_arm(
        "soft_rmf_zm1_falsified",
        lambda y: y * (one - y),
        m_nuc_pred,
        k_f_mev,
        b_sat_qou,
        hc_mev_fm,
        r0_fcc_fm,
        hw_unit_mN,
        d_thomas,
        flint.arb("0.75"),
        flint.arb("0.95"),
    )

    # Falsified Non-Relativistic Thomas Arm (same Walecka W_SO = 796.48 MeV, M* = M_N)
    c_so_nonrel = (w_so_wal / (sixteen * (m_nuc_pred ** 2))) * ((hc_mev_fm / r0_fcc_fm) ** 2) / hw_unit_mN
    spec_nonrel = _evaluate_spectrum_30(c_so_nonrel, d_thomas)

    # Independent QOU Kenyon-Reeb cross-check arm
    spec_kenyon = _evaluate_spectrum_30(c_kenyon, d_thomas)
    rel_diff_rmf_vs_kenyon_pct = (c_so_wal - c_kenyon) / c_kenyon * flint.arb(100)

    # 5. Independent mpmath cross-check of Walecka QHD-I saturation pressure & C_SO^RMF
    y_mp_val = mp.mpf(arm_walecka_qou["M_star_over_M_N"])
    m_nuc_mp = (m_p_pred_mp + m_n_pred_mp) / mp.mpf(2)
    hc_mp = mp.mpf(_fmt_arb(hc_mev_fm, WORK_DPS))
    kf_mp = mp.mpf(_fmt_arb(k_f_mev, WORK_DPS))
    bsat_mp = mp.mpf(_fmt_arb(b_sat_qou, WORK_DPS))
    ms_mp = y_mp_val * m_nuc_mp
    ef_mp = mp.sqrt(kf_mp ** 2 + ms_mp ** 2)
    ash_mp = mp.asinh(kf_mp / ms_mp)
    rhob_mp = mp.mpf(2) * (kf_mp ** 3) / (mp.mpf(3) * (mp.pi ** 2))
    rhos_mp = (ms_mp / (mp.pi ** 2)) * (kf_mp * ef_mp - (ms_mp ** 2) * ash_mp)
    pkin_mp = (mp.mpf(1) / (mp.mpf(12) * (mp.pi ** 2))) * (
        kf_mp * ef_mp * (mp.mpf(2) * (kf_mp ** 2) - mp.mpf(3) * (ms_mp ** 2))
        + mp.mpf(3) * (ms_mp ** 4) * ash_mp
    )
    uv_mp = m_nuc_mp - bsat_mp - ef_mp
    p_resid_mp = abs(uv_mp * rhob_mp / mp.mpf(2) - (m_nuc_mp - ms_mp) * rhos_mp / mp.mpf(2) + pkin_mp)
    wso_mp = uv_mp - (ms_mp - m_nuc_mp)
    cso_mp = (mp.mpf(1) / mp.mpf(20)) * mp.cbrt(mp.mpf(2) / mp.mpf(3)) * (wso_mp / ms_mp)
    cso_flint_vs_mp_diff = abs(cso_mp - mp.mpf(arm_walecka_qou["C_SO_RMF"]))

    # 6. Check all Lean Stage-T2 hypotheses explicitly on the 85-dps certified values
    lean_d_slice_ok = bool(
        flint.arb(223) < flint.arb(10000) * d_thomas
        and flint.arb(10000) * d_thomas < flint.arb(224)
    )
    lean_c_window_rmf_ok = bool(
        flint.arb(31) < flint.arb(500) * c_so_wal
        and flint.arb(2000) * c_so_wal < flint.arb(147)
    )
    lean_c_window_ck_ok = bool(
        flint.arb(31) < flint.arb(500) * c_kenyon
        and flint.arb(2000) * c_kenyon < flint.arb(147)
    )
    wso_over_mstar_wal = flint.arb(arm_walecka_qou["W_SO_over_M_star"])
    lean_cubic_ratio_ok = bool(
        flint.arb(142) < flint.arb(100) * wso_over_mstar_wal
        and flint.arb(100) * wso_over_mstar_wal < flint.arb(168)
    )
    soft_arms_all_excluded = all(
        (
            not arm["spectrum"]["in_zero_fp_seven_magic_gap_chamber"]
            and arm["spectrum"]["magic_hits_out_of_7"] == 3
            and arm["spectrum"]["false_positives_up_to_184"] == 4
            and bool(flint.arb(arm["W_SO_MeV"]) <= flint.arb(316))
            and bool(flint.arb(100) * flint.arb(arm["W_SO_over_M_star"]) <= flint.arb(138))
            and bool(flint.arb(1000) * flint.arb(arm["C_SO_RMF"]) <= flint.arb(19))
        )
        for arm in (arm_exp_soft, arm_qmc_soft, arm_zm1_soft)
    )
    nonrel_excluded = (
        not spec_nonrel["in_zero_fp_seven_magic_gap_chamber"]
        and bool(flint.arb(100) * (w_so_wal / m_nuc_pred) <= flint.arb(138))
        and bool(c_so_nonrel < c_so_wal)
    )

    t_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    wb = WitnessBuilder(
        "rmf-magic-numbers-n43",
        engine="python+mpmath",
        engine_version=f"python-flint {flint.__version__} + mpmath {mp.__version__}",
        output_dir=HERE,
    )
    wb.set_description(
        "Certified 105-dps working / 85-dps output python-flint (flint.arb) ball-arithmetic witness "
        "backing QOU.Nuclear.RelativisticMeanFieldMagicNumbers (N43 Zero-Fit 7/7 Nuclear Magic "
        "Numbers): solves exact Dirac-Walecka QHD-I RMF self-consistency at QOU's own zero-fit "
        "L1_0 FCC saturation point (rho_0^FCC = 0.148273 fm^-3, B_sat^QOU = 16.624881 MeV), "
        "yielding M*/M_N = 0.534101, W_SO = 796.48 MeV (796.49 MeV at CODATA M_N), "
        "C_SO^RMF = 0.069375, and ALL 7/7 magic numbers [2, 8, 20, 28, 50, 82, 126] with 0 false "
        "positives up to cum <= 184, while falsifying non-relativistic Thomas and soft RMF models "
        "(Exp, Guichon QMC, ZM1)."
    )
    wb.set_content_block("QOU.Nuclear.RelativisticMeanFieldMagicNumbers")
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("flint_version", flint.__version__)
    wb.add_parameter("duration_ms", t_ms)

    wb.add_data(
        "anti_fit_protocol",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "calibration_policy": (
                "Zero-free-parameter three-calibration discipline "
                "(Cal_e = m_e, Cal_q = m_p/m_e -> q_0, Cal_pi = m_{pi^+-}; 0 nuclear fits; "
                "saturation point (rho_0^FCC, B_sat^QOU) derived entirely from QOU FCC N47 + "
                "infinite L1_0 state-keyed H_2/TL_4/TL_6 bulk lattice)"
            ),
        },
    )
    wb.add_data(
        "zero_fit_qou_saturation_inputs_85dps",
        {
            "q0": _fmt_arb(q0),
            "m_p_pred_MeV": _fmt_arb(m_p_pred),
            "m_n_pred_MeV": _fmt_arb(m_n_pred),
            "M_N_pred_MeV": _fmt_arb(m_nuc_pred),
            "M_N_codata_comparison_MeV": _fmt_arb(m_nuc_cod),
            "hbar_c_MeV_fm": _fmt_arb(hc_mev_fm),
            "m_pi_MeV": _fmt_arb(m_pi_arb),
            "r_pi_fm": _fmt_arb(r_pi_fm),
            "d_FCC_fm": _fmt_arb(d_fcc_fm),
            "r0_FCC_fm": _fmt_arb(r0_fcc_fm),
            "rho0_FCC_fm_inv3": _fmt_arb(rho0_fcc_fm3),
            "k_F_FCC_fm_inv": _fmt_arb(k_f_fm_inv),
            "hbar_c_k_F_MeV": _fmt_arb(k_f_mev),
            "hw_unit_mN_MeV": _fmt_arb(hw_unit_mN),
            "B_sat_QOU_L10_bulk_MeV": _fmt_arb(b_sat_qou),
            "B_sat_L10_components_MeV": {
                "edges_4pn_2like": _fmt_arb(s_edge_bulk * (four * b_pn + two * b_like)),
                "faces_8_times_cap": _fmt_arb(two * w_face),
                "tets_2_times_cap": _fmt_arb(w_tet / two),
                "hinges_6_times_cap": _fmt_arb((three * w_hinge) / two),
                "octs_1_times_cap": _fmt_arb(w_oct / four),
            },
            "D_Thomas_q0": _fmt_arb(d_thomas),
            "C_Kenyon_q0": _fmt_arb(c_kenyon),
            "C_SO_RMF_vs_C_Kenyon_rel_diff_pct": _fmt_arb(rel_diff_rmf_vs_kenyon_pct),
            "C_SO_RMF_pr18911_mp_norm": _fmt_arb(c_so_pr18911_mp_norm),
            "qmc_touching_bag_radius_fm": _fmt_arb(r_bag_touch_fm),
            "qmc_polarizability_alpha": _fmt_arb(alpha_qmc),
        },
    )
    wb.add_data(
        "rmf_arms",
        {
            "walecka_qhd1_zero_fit_qou": arm_walecka_qou,
            "walecka_qhd1_codata_mN_comparison": arm_walecka_codata,
            "soft_rmf_exponential_falsified": arm_exp_soft,
            "soft_rmf_guichon_qmc_falsified": arm_qmc_soft,
            "soft_rmf_zm1_falsified": arm_zm1_soft,
        },
    )
    wb.add_data(
        "nonrelativistic_and_kenyon_comparison",
        {
            "nonrelativistic_thomas_same_W_SO_falsified": {
                "C_SO_nonrel": _fmt_arb(c_so_nonrel),
                "W_SO_over_M_N": _fmt_arb(w_so_wal / m_nuc_pred),
                "amplification_factor_M_N_over_M_star": _fmt_arb(m_nuc_pred / m_star_wal),
                "spectrum": spec_nonrel,
            },
            "kenyon_reeb_C_K_q0_crosscheck": {
                "C_K_q0": _fmt_arb(c_kenyon),
                "spectrum": spec_kenyon,
            },
        },
    )
    wb.add_data(
        "lean_stage_t2_hypothesis_checks",
        {
            "D_Thomas_in_223_224_slice": lean_d_slice_ok,
            "C_SO_RMF_in_31over500_147over2000_window": lean_c_window_rmf_ok,
            "C_K_q0_in_31over500_147over2000_window": lean_c_window_ck_ok,
            "W_SO_over_M_star_in_142_168_cubic_window": lean_cubic_ratio_ok,
            "flint_vs_mpmath_pressure_resid_MeV4": mp.nstr(p_resid_mp, 8),
            "flint_vs_mpmath_C_SO_diff": mp.nstr(cso_flint_vs_mp_diff, 8),
        },
    )
    wb.add_data(
        "comparison_boundary_experimental",
        {
            "policy": (
                "Experimental and evaluated nuclear benchmarks strictly isolated at the post-prediction "
                "comparison boundary; never fitted and never fed into zero-fit QOU Walecka RMF equations."
            ),
            "role": "experimental_comparison_target_only",
            "targets": {
                "nuclear_magic_numbers_known_7": {
                    "value": [2, 8, 20, 28, 50, 82, 126],
                    "uncertainty": None,
                    "unit": "nucleon_number",
                    "citation": "Goeppert-Mayer (1949), Phys. Rev. 75, 1969; Haxel, Jensen & Suess (1949), Phys. Rev. 75, 1766; AME2020 / NUBASE2020",
                    "role": "experimental_comparison_target_only",
                },
                "symmetric_nuclear_matter_rho0_empirical": {
                    "value": "0.155",
                    "uncertainty": "0.005",
                    "unit": "fm^-3",
                    "citation": "Bender, Heenen & Reinhard (2003), Rev. Mod. Phys. 75, 121 (empirical saturation window [0.148, 0.160] fm^-3)",
                    "role": "experimental_comparison_target_only",
                },
                "symmetric_nuclear_matter_B_sat_empirical": {
                    "value": "16.0",
                    "uncertainty": "0.3",
                    "unit": "MeV",
                    "citation": "AME2020 (Wang et al. 2021, Chin. Phys. C 45, 030003) / Bethe-Weizsacker bulk volume binding [15.8, 16.3] MeV",
                    "role": "experimental_comparison_target_only",
                },
                "codata2022_nucleon_mass_avg": {
                    "value": "938.91875569",
                    "uncertainty": "0.00000028",
                    "unit": "MeV",
                    "citation": "CODATA 2022 average of m_p = 938.27208943(29) MeV and m_n = 939.56542194(48) MeV (comparison-only arm)",
                    "role": "experimental_comparison_target_only",
                },
                "dirac_effective_mass_rmf_phenomenological_window": {
                    "value": "[0.55, 0.65]",
                    "uncertainty": None,
                    "unit": "M*/M_N",
                    "citation": "Serot & Walecka (1986), Adv. Nucl. Phys. 16, 1; Furnstahl, Rusnak & Serot (1998), Nucl. Phys. A 632, 607",
                    "role": "experimental_comparison_target_only",
                },
            },
        },
    )

    wb.add_assertion(
        "walecka_qhd1_ball_certified_zero_pressure_and_hvh_saturation",
        1
        if (
            arm_walecka_qou["pressure_bracket_sign_certified"]
            and arm_walecka_qou["pressure_ball_contains_zero"]
            and bool(flint.arb(arm_walecka_qou["hvh_saturation_energy_resid_MeV"]) < flint.arb("1e-85"))
            and bool(flint.arb(arm_walecka_qou["cubic_polynomial_law_resid_MeV3"]) < flint.arb("1e-80"))
        )
        else 0,
        1,
        0,
        source="flint.arb 105-dps certified saturation root + Hugenholtz-Van Hove energy + exact cubic scale-cancellation law 12000 (M*)^3 C^3 = W_SO^3",
    )
    wb.add_assertion(
        "walecka_qhd1_yields_all_7of7_magic_numbers_zero_fp_up_to_184",
        1
        if (
            arm_walecka_qou["spectrum"]["in_zero_fp_seven_magic_gap_chamber"]
            and arm_walecka_qou["spectrum"]["strictly_ordered_30"]
            and arm_walecka_qou["spectrum"]["matches_canonical_30_order"]
            and arm_walecka_qou["spectrum"]["magic_hits_out_of_7"] == 7
            and arm_walecka_qou["spectrum"]["false_positives_up_to_184"] == 0
            and arm_walecka_qou["spectrum"]["strict_all_7_magic_dominate_all_22_nonmagic"]
            and arm_walecka_qou["spectrum"]["top7_closures_up_to_184"] == list(MAGIC_NUMBERS)
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.RelativisticMeanFieldMagicNumbers: 7/7 magic closures [2, 8, 20, 28, 50, 82, 126] strictly dominating all 22 non-magic gaps up to cum <= 184",
    )
    wb.add_assertion(
        "lean_stage_t2_cubic_window_and_kenyon_crosscheck_both_hold",
        1
        if (
            lean_d_slice_ok
            and lean_c_window_rmf_ok
            and lean_c_window_ck_ok
            and lean_cubic_ratio_ok
            and spec_kenyon["magic_hits_out_of_7"] == 7
            and spec_kenyon["false_positives_up_to_184"] == 0
        )
        else 0,
        1,
        0,
        source="Both C_SO^RMF and C_K(q_0) satisfy all Lean rmf_cubic_window_implies_seven_of_seven_magic hypotheses with 0 fitted parameters",
    )
    wb.add_assertion(
        "all_soft_rmf_models_exp_qmc_zm1_falsified_3of7_4fp_and_excluded_by_lean",
        1 if soft_arms_all_excluded else 0,
        1,
        0,
        source="Exp, Guichon QMC (R_B = d_FCC/2), and ZM1 all have W_SO <= 316 MeV, W_SO/M* <= 1.38, C_SO <= 0.019, 3/7 magic hits, 4 FP",
    )
    wb.add_assertion(
        "nonrelativistic_thomas_same_wso_fails_without_mstar_enhancement",
        1 if nonrel_excluded else 0,
        1,
        0,
        source="QOU.Nuclear.RelativisticMeanFieldMagicNumbers.soft_rmf_wso_mstar_obstruction: M* = M_N fails even at W_SO = 796.48 MeV",
    )
    wb.add_assertion(
        "independent_mpmath_105dps_crosscheck_agrees_to_85dps",
        1 if (p_resid_mp < mp.mpf("1e-70") and cso_flint_vs_mp_diff < mp.mpf("1e-84")) else 0,
        1,
        0,
        source="Independent mpmath 105-dps evaluation confirms flint.arb ball enclosure of Walecka QHD-I root and C_SO^RMF",
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(q0)})

    print(f"Wrote {out_path} in {t_ms} ms")
    print(
        f"Saturation point (zero-fit QOU): rho0={_fmt_arb(rho0_fcc_fm3, 8)} fm^-3, "
        f"kF={_fmt_arb(k_f_fm_inv, 8)} fm^-1, B_sat={_fmt_arb(b_sat_qou, 9)} MeV, "
        f"D_Thomas={_fmt_arb(d_thomas, 8)}"
    )
    for arm in (arm_walecka_qou, arm_walecka_codata, arm_exp_soft, arm_qmc_soft, arm_zm1_soft):
        sp = arm["spectrum"]
        print(
            f"  {arm['arm_name']:46s} | M*/M_N={arm['M_star_over_M_N'][:8]} | "
            f"W_SO={arm['W_SO_MeV'][:7]} MeV | W/M*={arm['W_SO_over_M_star'][:7]} | "
            f"C_SO={arm['C_SO_RMF'][:8]} | hits={sp['magic_hits_out_of_7']}/7 FP={sp['false_positives_up_to_184']} "
            f"| top7={sp['top7_closures_up_to_184']}"
        )
    print(
        f"  {'nonrel_thomas_same_W_SO':46s} | M*/M_N=1.000000 | "
        f"W_SO={arm_walecka_qou['W_SO_MeV'][:7]} MeV | W/M*={_fmt_arb(w_so_wal/m_nuc_pred, 7)} | "
        f"C_SO={_fmt_arb(c_so_nonrel, 8)} | hits={spec_nonrel['magic_hits_out_of_7']}/7 FP={spec_nonrel['false_positives_up_to_184']} "
        f"| top7={spec_nonrel['top7_closures_up_to_184']}"
    )
    print(
        f"  {'kenyon_reeb_C_K_q0':46s} | C_K={_fmt_arb(c_kenyon, 8)} "
        f"(RMF vs CK = {_fmt_arb(rel_diff_rmf_vs_kenyon_pct, 5)}%) | "
        f"hits={spec_kenyon['magic_hits_out_of_7']}/7 FP={spec_kenyon['false_positives_up_to_184']} "
        f"| top7={spec_kenyon['top7_closures_up_to_184']}"
    )
    print("Walecka QHD-I 7 magic gaps (E/hw):", {k: v[:10] for k, v in arm_walecka_qou["spectrum"]["magic_gaps_over_hw"].items()})
    print(
        f"Min magic gap = {arm_walecka_qou['spectrum']['min_magic_gap_over_hw'][:10]} vs "
        f"Max non-magic gap ({arm_walecka_qou['spectrum']['max_nonmagic_gap_occupancy']}) = "
        f"{arm_walecka_qou['spectrum']['max_nonmagic_gap_over_hw'][:10]} "
        f"(margin = {arm_walecka_qou['spectrum']['gap_dominance_margin_over_hw'][:10]})"
    )
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
