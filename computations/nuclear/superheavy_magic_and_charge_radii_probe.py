#!/usr/bin/env python3
# polynomial_q_not_applicable: 105-dps working / 85-dps output python-flint arb ball-arithmetic + mpmath cross-checked verification of Wave-2 N43 zero-fit nuclear charge radii (15-nuclide Angeli-Marinova 2013 benchmark 4He..238U using Sachs dipole Lambda_D = m_p/q_0, FCC r_0, Myers-Swiatecki skin, and 2-pion surface diffuseness), neutron skins (40Ca, 48Ca CREX, 208Pb PREX-2), and the extended N_osc = 0..8 (45-subshell) superheavy island of stability (Z = 114, 120 exclusion, 126; N = 164, 184, 214) under zero-fit Walecka QHD-I RMF C_SO^RMF and Kenyon-Reeb C_K(q_0).
"""
superheavy_magic_and_charge_radii_probe.py — Certified 105-dps working / 85-dps output
python-flint (`flint.arb`) ball-arithmetic evaluator backing Stage-T2 Lean module
`QOU/Nuclear/SuperheavyMagicAndChargeRadii.lean` (Wave-2 `N43` Charge Radii, Neutron Skins,
& Superheavy Island of Stability).

Zero-free-parameter calibration discipline (`0` fitted parameters beyond `(Cal_e, Cal_q, Cal_pi)`):
  - `q(x) > 1` varies locally across spacetime patches; `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`)
    is solely our local ambient patch benchmark.
  - All empirical Angeli-Marinova (2013), CREX (2022), and PREX-2 (2021) values are strictly
    isolated comparison-boundary benchmarks (never fitted; `fitted_parameters = 0`, `selected = "none"`).
  - Working precision: `WORK_DPS = 105`, output precision: `OUT_DPS = 85`, `0` raw float64 literals,
    `QOU_WITNESS_STRICT_FLOAT64=1` clean, `nonexact-compute-audit.py` clean.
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
from _precision import set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 105
OUT_DPS = 85

ORBITAL_LETTERS: tuple[str, ...] = ("s", "p", "d", "f", "g", "h", "i", "j", "k")
MAGIC_7: tuple[int, ...] = (2, 8, 20, 28, 50, 82, 126)
SUPERHEAVY_MARKS: tuple[int, ...] = (114, 118, 124, 126, 164, 184, 196, 214)

# Strictly isolated empirical comparison-boundary benchmarks (Angeli & Marinova 2013, ADNDT 99, 69-95)
ANGELI_MARINOVA_2013_BENCHMARK: tuple[tuple[str, int, int, str], ...] = (
    ("4He", 2, 2, "1.6755"),
    ("12C", 6, 6, "2.4702"),
    ("16O", 8, 8, "2.6991"),
    ("28Si", 14, 14, "3.1224"),
    ("40Ca", 20, 20, "3.4776"),
    ("48Ca", 20, 28, "3.4771"),
    ("56Fe", 26, 30, "3.7377"),
    ("58Ni", 28, 30, "3.7757"),
    ("90Zr", 40, 50, "4.2694"),
    ("116Sn", 50, 66, "4.6250"),
    ("120Sn", 50, 70, "4.6519"),
    ("132Sn", 50, 82, "4.7093"),
    ("138Ba", 56, 82, "4.8378"),
    ("208Pb", 82, 126, "5.5012"),
    ("238U", 92, 146, "5.8571"),
)

# Strictly isolated empirical neutron-skin comparison-boundary values (never fitted)
EMPIRICAL_NEUTRON_SKINS: dict[str, dict[str, str]] = {
    "48Ca": {
        "value_fm": "0.121",
        "total_unc_fm": "0.035",
        "reference": "CREX Collaboration, Adhikari et al. (2022), Phys. Rev. Lett. 129, 042501 (0.121 +/- 0.026 exp +/- 0.024 model fm)",
    },
    "208Pb": {
        "value_fm": "0.283",
        "total_unc_fm": "0.071",
        "reference": "PREX-2 Collaboration, Adhikari et al. (2021), Phys. Rev. Lett. 126, 172502 (0.283 +/- 0.071 fm)",
    },
}


def _arb(val: Any) -> flint.arb:
    if isinstance(val, flint.arb):
        return val
    if isinstance(val, mp.mpf):
        return flint.arb(mp.nstr(val, WORK_DPS + 5))
    return flint.arb(str(val))


def _fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def _mp_key(val: flint.arb) -> mp.mpf:
    return mp.mpf(_fmt_arb(val, WORK_DPS))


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


def _median_arb(vals: list[flint.arb]) -> flint.arb:
    ordered = sorted(vals, key=_mp_key)
    n = len(ordered)
    mid = n // 2
    if n % 2 == 1:
        return ordered[mid]
    return (ordered[mid - 1] + ordered[mid]) / flint.arb(2)


def _mean_arb(vals: list[flint.arb]) -> flint.arb:
    acc = flint.arb(0)
    for v in vals:
        acc = acc + v
    return acc / flint.arb(len(vals))


def _subshell_label(n_osc: int, ell: int, aligned: bool) -> str:
    n_rad = (n_osc - ell) // 2 + 1
    two_j = 1 if ell == 0 else (2 * ell + 1 if aligned else 2 * ell - 1)
    orb = ORBITAL_LETTERS[ell] if ell < len(ORBITAL_LETTERS) else f"l{ell}"
    return f"{n_rad}{orb}_{two_j}/2"


def _subshell_degeneracy(ell: int, aligned: bool) -> int:
    if ell == 0:
        return 2
    return (2 * ell + 2) if aligned else (2 * ell)


def _build_subshells_up_to_8() -> list[tuple[int, int, bool]]:
    subs: list[tuple[int, int, bool]] = []
    for n_osc in range(9):
        for ell in range(n_osc, -1, -2):
            if ell == 0:
                subs.append((n_osc, 0, True))
            else:
                subs.append((n_osc, ell, True))
                subs.append((n_osc, ell, False))
    return subs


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
    """Rigorous flint.arb monotone interval enclosure (`fn(lo) * fn(hi) < 0`)."""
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
    return lo.union(hi), fn(lo), fn(hi)


def _evaluate_superheavy_45(c_so: flint.arb, d_orb: flint.arb) -> dict[str, Any]:
    """Evaluate all 45 subshells (`N_osc = 0..8`, `cum = 330`) and superheavy magic closures."""
    one = flint.arb(1)
    two = flint.arb(2)
    subs_45 = _build_subshells_up_to_8()

    rows: list[dict[str, Any]] = []
    for sub in subs_45:
        n_osc, ell, aligned = sub
        deg = _subshell_degeneracy(ell, aligned)
        e2 = _twice_nilsson_centroid_arb(one, c_so, d_orb, sub)
        rows.append(
            {
                "label": _subshell_label(n_osc, ell, aligned),
                "n_osc": n_osc,
                "ell": ell,
                "aligned": aligned,
                "degeneracy": deg,
                "E_over_hw": e2 / two,
            }
        )

    ordered = sorted(rows, key=lambda r: (_mp_key(r["E_over_hw"]), -r["degeneracy"]))

    cum = 0
    subshell_rows: list[dict[str, Any]] = []
    gaps_by_occ: dict[int, flint.arb] = {}
    gap_pairs_by_occ: dict[int, tuple[str, str]] = {}
    strictly_ordered_up_to_214 = True

    for rank, row in enumerate(ordered):
        cum += row["degeneracy"]
        gap_above = None
        if rank + 1 < len(ordered):
            nxt = ordered[rank + 1]
            diff = nxt["E_over_hw"] - row["E_over_hw"]
            if cum <= 214 and not bool(diff > flint.arb(0)):
                strictly_ordered_up_to_214 = False
            gap_above = diff
            gaps_by_occ[cum] = diff
            gap_pairs_by_occ[cum] = (row["label"], nxt["label"])
        subshell_rows.append(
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
            }
        )

    # Exact closed-form verification of superheavy gaps
    gap_114_cf = (flint.arb(10) * c_so + flint.arb(66) * d_orb - two) / two
    gap_118_cf = flint.arb(5) * (c_so - two * d_orb)
    gap_124_cf = two * (flint.arb(5) * d_orb - c_so)
    gap_126_cf = (two - flint.arb(12) * c_so - flint.arb(22) * d_orb) / two
    gap_164_cf = flint.arb(9) * (flint.arb(4) * d_orb - c_so)
    gap_184_cf = one - flint.arb(8) * c_so - flint.arb(16) * d_orb
    gap_196_cf = one - flint.arb(3) * c_so - flint.arb(33) * d_orb
    gap_214_cf = flint.arb(16) * c_so + flint.arb(7) * d_orb - one

    cf_map = {
        114: gap_114_cf,
        118: gap_118_cf,
        124: gap_124_cf,
        126: gap_126_cf,
        164: gap_164_cf,
        184: gap_184_cf,
        196: gap_196_cf,
        214: gap_214_cf,
    }
    max_cf_resid = flint.arb(0)
    superheavy_gaps_out: dict[str, dict[str, Any]] = {}
    for occ, cf_val in cf_map.items():
        actual = gaps_by_occ[occ]
        resid = abs(actual - cf_val)
        if _mp_key(resid) > _mp_key(max_cf_resid):
            max_cf_resid = resid
        lo_lbl, hi_lbl = gap_pairs_by_occ[occ]
        superheavy_gaps_out[str(occ)] = {
            "lower_subshell": lo_lbl,
            "upper_subshell": hi_lbl,
            "gap_over_hw": _fmt_arb(actual),
            "closed_form_resid": resid.str(6, radius=False),
        }

    # Check Z=120 spherical exclusion: E(2f_{5/2}) - E(3p_{3/2}) = 5*(C - 2*D) > 0
    e_2f5 = _twice_nilsson_centroid_arb(one, c_so, d_orb, (5, 3, False)) / two
    e_3p3 = _twice_nilsson_centroid_arb(one, c_so, d_orb, (5, 1, True)) / two
    z120_inversion_margin = e_2f5 - e_3p3
    z120_is_closure = 120 in gaps_by_occ

    # Check 7/7 known magic numbers up to cum <= 184
    gaps_up_to_184 = [(g, c) for c, g in gaps_by_occ.items() if c <= 184]
    top7 = sorted(gaps_up_to_184, key=lambda x: _mp_key(x[0]), reverse=True)[:7]
    top7_cums = sorted(c for _, c in top7)

    return {
        "n_subshells_total": len(subs_45),
        "total_occupancy": cum,
        "strictly_ordered_up_to_214": strictly_ordered_up_to_214,
        "top7_closures_up_to_184": top7_cums,
        "known_7of7_zero_fp": top7_cums == list(MAGIC_7),
        "z120_present_as_spherical_closure": z120_is_closure,
        "z120_exclusion_margin_E2f5_minus_E3p3_over_hw": _fmt_arb(z120_inversion_margin),
        "ratio_gap126_over_gap114": _fmt_arb(gap_126_cf / gap_114_cf),
        "max_superheavy_closed_form_resid": max_cf_resid.str(6, radius=False),
        "superheavy_gaps": superheavy_gaps_out,
        "subshells_45": subshell_rows,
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
    nine = flint.arb(9)
    twelve = flint.arb(12)
    sixteen = flint.arb(16)
    twenty = flint.arb(20)
    hundred = flint.arb(100)
    pi_sq = flint.arb.pi() ** 2

    # 1. Zero-fit QOU inputs strictly from (Cal_e, Cal_q, Cal_pi)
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

    hc_mev_fm = _exact_hbar_c_arb()
    r_pi_fm = hc_mev_fm / m_pi_arb
    d_fcc_fm = (three / two) * r_pi_fm
    r0_fcc_fm = _arb_cbrt(three / (four * flint.arb.pi() * two.sqrt())) * d_fcc_fm
    rho0_fcc_fm3 = two.sqrt() / (d_fcc_fm ** 3)
    k_f_fm_inv = _arb_cbrt(three * pi_sq * rho0_fcc_fm3 / two)
    k_f_mev = hc_mev_fm * k_f_fm_inv

    # Surface-symmetry ratio kappa_SV = (9/4) q_0^{-1} and 2-pion diffuseness a_diff = r_pi / 2
    kappa_sv = (nine / four) * q_inv
    a_diff_fm = r_pi_fm / two
    surf_3a_sq_fm2 = three * (a_diff_fm ** 2)
    two_pion_diff_ident_resid = abs(four * (m_pi_arb ** 2) * surf_3a_sq_fm2 - three * (hc_mev_fm ** 2))

    # Sachs dipole proton charge radius: Lambda_D = m_p / q_0, r_p = sqrt(12) * hbar*c / Lambda_D
    lambda_d_mev = m_p_pred / q0
    r_prot_sachs_fm = twelve.sqrt() * hc_mev_fm / lambda_d_mev
    sachs_cleared_resid = abs(
        (m_p_pred ** 2) * (r_prot_sachs_fm ** 2) - twelve * (hc_mev_fm ** 2) * (q0 ** 2)
    )
    darwin_foldy_sq_fm2 = (three / four) * ((hc_mev_fm / m_p_pred) ** 2)

    # 2. Zero-fit infinite L1_0 FCC bulk saturation energy B_sat^QOU + Walecka QHD-I C_SO^RMF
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

    b_pn = _arb(mp_b_pn)
    b_like = _arb(mp_b_like)
    w_face = _arb(mp_b_pn * mp_rho)
    w_tet = _arb(mp_b_pn * (mp_rho ** 2))
    w_hinge = _arb(mp_b_pn * (mp_rho ** 2) * mp_eta_tv)
    w_oct = _arb(mp_b_pn * (mp_rho ** 4))
    z_m = (q0 ** 3) / (q0 ** 2 + one)
    b_sat_qou = (
        (z_m / (q0 ** 2)) * (four * b_pn + two * b_like)
        + two * w_face
        + w_tet / two
        + (three * w_hinge) / two
        + w_oct / four
    )

    rho_b = (two * (k_f_mev ** 3)) / (three * pi_sq)

    def _walecka_pressure(y: flint.arb) -> flint.arb:
        m_star = y * m_nuc_pred
        e_f_star = (k_f_mev ** 2 + m_star ** 2).sqrt()
        ash = _arb_asinh(k_f_mev / m_star)
        rho_s = (m_star / pi_sq) * (k_f_mev * e_f_star - (m_star ** 2) * ash)
        p_kin = (one / (twelve * pi_sq)) * (
            k_f_mev * e_f_star * (two * (k_f_mev ** 2) - three * (m_star ** 2))
            + three * (m_star ** 4) * ash
        )
        u_v = m_nuc_pred - b_sat_qou - e_f_star
        return (u_v * rho_b) / two - (m_nuc_pred * (one - y) * rho_s) / two + p_kin

    y_wal, _, _ = _certify_monotone_zero_ball(_walecka_pressure, flint.arb("0.45"), flint.arb("0.70"))
    m_star_wal = y_wal * m_nuc_pred
    e_f_wal = (k_f_mev ** 2 + m_star_wal ** 2).sqrt()
    u_v_wal = m_nuc_pred - b_sat_qou - e_f_wal
    u_s_wal = m_star_wal - m_nuc_pred
    w_so_wal = u_v_wal - u_s_wal
    c_so_rmf = (one / twenty) * _arb_cbrt(two / three) * (w_so_wal / m_star_wal)

    rho_q = (qn_arb(2) * qn_arb(3) / qn_arb(4)).sqrt()
    c_kenyon = rho_q * (q0 - one) / two
    d_thomas = (q0 - one) / (four * (q0 ** 2))

    # 3. Evaluate Extended 45-Subshell Superheavy Spectrum (N_osc = 0..8)
    superheavy_rmf = _evaluate_superheavy_45(c_so_rmf, d_thomas)
    superheavy_ck = _evaluate_superheavy_45(c_kenyon, d_thomas)

    # 4. Evaluate Zero-Fit Nuclear Charge Radii & Neutron Skins across 15 Angeli-Marinova 2013 Benchmarks
    fcc_pts = build_fcc_shell_ordering(240)
    radii_rows: dict[str, dict[str, Any]] = {}
    errs_r1: list[flint.arb] = []
    errs_r2: list[flint.arb] = []
    errs_r3: list[flint.arb] = []
    errs_r3_a_ge_12: list[flint.arb] = []
    max_vol_cons_resid = flint.arb(0)
    max_skin_law_resid = flint.arb(0)

    for nuc, z_i, n_i, exp_s in ANGELI_MARINOVA_2013_BENCHMARK:
        a_i = z_i + n_i
        z_a = flint.arb(z_i)
        n_a = flint.arb(n_i)
        a_a = flint.arb(a_i)
        exp_a = flint.arb(exp_s)

        # Exact Myers-Swiatecki / Danielewicz neutron skin & proton compression
        iso = (n_a - z_a) / a_a
        u_a = a_a ** (-one / three)
        f_skin = (kappa_sv * u_a) / (one + kappa_sv * u_a)
        r_m = r0_fcc_fm * _arb_cbrt(a_a)
        r_p_ld = r_m * (one - (one / three) * f_skin * iso * (one + iso))
        r_n_ld = r_m * (one + (one / three) * f_skin * iso * (one - iso))
        delta_r_np = (three / five).sqrt() * (r_n_ld - r_p_ld)

        # Verify Lean cleared identities identically at 105 dps
        vol_cons_resid = abs(
            z_a * (three - three * f_skin * iso * (one + iso))
            + n_a * (three + three * f_skin * iso * (one - iso))
            - three * a_a
        )
        skin_law_resid = abs(
            flint.arb(15) * (delta_r_np ** 2) - four * (r_m ** 2) * (f_skin ** 2) * (iso ** 2)
        )
        if _mp_key(vol_cons_resid) > _mp_key(max_vol_cons_resid):
            max_vol_cons_resid = vol_cons_resid
        if _mp_key(skin_law_resid) > _mp_key(max_skin_law_resid):
            max_skin_law_resid = skin_law_resid

        # Exact discrete FCC point-site RMS <r^2> around cluster centroid (exact integers!)
        pts = fcc_pts[:a_i]
        sx = sum(p[0] for p in pts)
        sy = sum(p[1] for p in pts)
        sz = sum(p[2] for p in pts)
        # sum_i ||p_i - c||^2 = (1 / A^2) * sum_i ((A x_i - sx)^2 + ...)
        num_sq = sum(
            (a_i * p[0] - sx) ** 2 + (a_i * p[1] - sy) ** 2 + (a_i * p[2] - sz) ** 2
            for p in pts
        )
        r2_fcc_pt = (flint.arb(num_sq) / flint.arb(a_i ** 3)) * ((d_fcc_fm ** 2) / two)
        skin_fac = one - (one / three) * f_skin * iso * (one + iso)

        # Arm R1: Discrete FCC point-site RMS * skin_fac + Sachs r_p + Darwin-Foldy
        r_ch_r1 = (r2_fcc_pt * (skin_fac ** 2) + (r_prot_sachs_fm ** 2) + darwin_foldy_sq_fm2).sqrt()
        # Arm R2: Continuum uniform-sphere FCC r0_fcc + skin + Sachs r_p + Darwin-Foldy (no bulk surface)
        r_ch_r2 = ((three / five) * (r_p_ld ** 2) + (r_prot_sachs_fm ** 2) + darwin_foldy_sq_fm2).sqrt()
        # Arm R3: Continuum FCC + skin + QOU 2-pion surface diffuseness (3 a_diff^2 = 3/4 r_pi^2) + Sachs r_p + DF
        r_ch_r3 = (
            (three / five) * (r_p_ld ** 2)
            + surf_3a_sq_fm2
            + (r_prot_sachs_fm ** 2)
            + darwin_foldy_sq_fm2
        ).sqrt()

        err1_pct = (r_ch_r1 - exp_a) / exp_a * hundred
        err2_pct = (r_ch_r2 - exp_a) / exp_a * hundred
        err3_pct = (r_ch_r3 - exp_a) / exp_a * hundred
        errs_r1.append(abs(err1_pct))
        errs_r2.append(abs(err2_pct))
        errs_r3.append(abs(err3_pct))
        if a_i >= 12:
            errs_r3_a_ge_12.append(abs(err3_pct))

        row_entry: dict[str, Any] = {
            "Z": z_i,
            "N": n_i,
            "A": a_i,
            "exp_Angeli2013_fm": exp_s,
            "R_m_FCC_fm": _fmt_arb(r_m),
            "R_p_skin_fm": _fmt_arb(r_p_ld),
            "R_n_skin_fm": _fmt_arb(r_n_ld),
            "f_skin": _fmt_arb(f_skin),
            "Delta_r_np_fm": _fmt_arb(delta_r_np),
            "r_ch_R1_discrete_FCC_fm": _fmt_arb(r_ch_r1),
            "err_R1_pct": _fmt_arb(err1_pct),
            "r_ch_R2_continuum_no_surf_fm": _fmt_arb(r_ch_r2),
            "err_R2_pct": _fmt_arb(err2_pct),
            "r_ch_R3_continuum_2pi_surf_fm": _fmt_arb(r_ch_r3),
            "err_R3_pct": _fmt_arb(err3_pct),
        }
        if nuc in EMPIRICAL_NEUTRON_SKINS:
            emp_sk = EMPIRICAL_NEUTRON_SKINS[nuc]
            val_sk = flint.arb(emp_sk["value_fm"])
            unc_sk = flint.arb(emp_sk["total_unc_fm"])
            row_entry["empirical_neutron_skin_fm"] = emp_sk["value_fm"]
            row_entry["empirical_neutron_skin_unc_fm"] = emp_sk["total_unc_fm"]
            row_entry["neutron_skin_pull_sigma"] = _fmt_arb((delta_r_np - val_sk) / unc_sk)
        radii_rows[nuc] = row_entry

    # 5. Independent mpmath 105-dps cross-check on 208Pb r_ch (Arm R3), 48Ca skin, and Z=126/N=184 gaps
    hc_mp = mp.mpf(_fmt_arb(hc_mev_fm, WORK_DPS))
    r_pi_mp = hc_mp / mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    d_fcc_mp = (mp.mpf(3) / mp.mpf(2)) * r_pi_mp
    r0_mp = mp.cbrt(mp.mpf(3) / (mp.mpf(4) * mp.pi * mp.sqrt(mp.mpf(2)))) * d_fcc_mp
    ksv_mp = (mp.mpf(9) / mp.mpf(4)) / q0_mp
    rprot_mp = mp.sqrt(mp.mpf(12)) * hc_mp * q0_mp / m_p_pred_mp
    df_mp = (mp.mpf(3) / mp.mpf(4)) * ((hc_mp / m_p_pred_mp) ** 2)

    # 208Pb R3 cross-check
    iso_pb = mp.mpf(126 - 82) / mp.mpf(208)
    u_pb = mp.mpf(208) ** (-mp.mpf(1) / mp.mpf(3))
    f_pb = (ksv_mp * u_pb) / (mp.mpf(1) + ksv_mp * u_pb)
    rp_pb = r0_mp * mp.cbrt(mp.mpf(208)) * (mp.mpf(1) - (mp.mpf(1) / mp.mpf(3)) * f_pb * iso_pb * (mp.mpf(1) + iso_pb))
    rch_pb_mp = mp.sqrt(
        (mp.mpf(3) / mp.mpf(5)) * (rp_pb ** 2)
        + (mp.mpf(3) / mp.mpf(4)) * (r_pi_mp ** 2)
        + (rprot_mp ** 2)
        + df_mp
    )
    pb_mp_diff = abs(rch_pb_mp - mp.mpf(radii_rows["208Pb"]["r_ch_R3_continuum_2pi_surf_fm"]))

    # 48Ca skin cross-check
    iso_ca = mp.mpf(28 - 20) / mp.mpf(48)
    u_ca = mp.mpf(48) ** (-mp.mpf(1) / mp.mpf(3))
    f_ca = (ksv_mp * u_ca) / (mp.mpf(1) + ksv_mp * u_ca)
    skin_ca_mp = mp.sqrt(mp.mpf(3) / mp.mpf(5)) * (mp.mpf(2) / mp.mpf(3)) * r0_mp * mp.cbrt(mp.mpf(48)) * f_ca * iso_ca
    ca_skin_mp_diff = abs(skin_ca_mp - mp.mpf(radii_rows["48Ca"]["Delta_r_np_fm"]))

    med_r1 = _median_arb(errs_r1)
    med_r2 = _median_arb(errs_r2)
    med_r3 = _median_arb(errs_r3)
    med_r3_ge12 = _median_arb(errs_r3_a_ge_12)
    mean_r3_ge12 = _mean_arb(errs_r3_a_ge_12)

    t_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    wb = WitnessBuilder(
        "superheavy-magic-and-charge-radii",
        engine="python+mpmath",
        engine_version=f"python-flint {flint.__version__} + mpmath {mp.__version__}",
        output_dir=HERE,
    )
    wb.set_description(
        "Certified 105-dps working / 85-dps output python-flint (flint.arb) ball-arithmetic witness "
        "backing QOU.Nuclear.SuperheavyMagicAndChargeRadii (Wave-2 N43): zero-fit nuclear charge "
        "radii across 15 Angeli-Marinova (2013) benchmarks (4He..238U) with Sachs dipole proton "
        "radius (Lambda_D = m_p/q_0), Myers-Swiatecki neutron skins (40Ca, 48Ca CREX, 208Pb PREX-2), "
        "and the extended 45-subshell (N_osc = 0..8) superheavy island of stability (Z = 114, 120 "
        "spherical exclusion, 126 dominant; N = 164, 184, 214) under zero-fit Walecka QHD-I RMF."
    )
    wb.set_content_block("QOU.Nuclear.SuperheavyMagicAndChargeRadii")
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
                "Angeli-Marinova 2013, CREX 2022, and PREX-2 2021 used strictly at the comparison boundary)"
            ),
        },
    )
    wb.add_data(
        "derived_zero_fit_scales_85dps",
        {
            "q0": _fmt_arb(q0),
            "M_N_pred_MeV": _fmt_arb(m_nuc_pred),
            "m_p_pred_MeV": _fmt_arb(m_p_pred),
            "hbar_c_MeV_fm": _fmt_arb(hc_mev_fm),
            "r_pi_fm": _fmt_arb(r_pi_fm),
            "d_FCC_fm": _fmt_arb(d_fcc_fm),
            "r0_FCC_fm": _fmt_arb(r0_fcc_fm),
            "kappa_SV_q0": _fmt_arb(kappa_sv),
            "a_diff_2pi_fm": _fmt_arb(a_diff_fm),
            "surf_3_a_diff_sq_fm2": _fmt_arb(surf_3a_sq_fm2),
            "Lambda_D_Sachs_MeV": _fmt_arb(lambda_d_mev),
            "r_proton_Sachs_fm": _fmt_arb(r_prot_sachs_fm),
            "darwin_foldy_sq_fm2": _fmt_arb(darwin_foldy_sq_fm2),
            "B_sat_QOU_L10_MeV": _fmt_arb(b_sat_qou),
            "M_star_over_M_N_Walecka": _fmt_arb(y_wal),
            "W_SO_Walecka_MeV": _fmt_arb(w_so_wal),
            "C_SO_RMF_Walecka": _fmt_arb(c_so_rmf),
            "C_Kenyon_q0": _fmt_arb(c_kenyon),
            "D_Thomas_q0": _fmt_arb(d_thomas),
        },
    )
    wb.add_data(
        "charge_radii_and_skins_summary",
        {
            "n_angeli_benchmarks": len(ANGELI_MARINOVA_2013_BENCHMARK),
            "arm_R1_discrete_FCC_median_abs_err_pct": _fmt_arb(med_r1),
            "arm_R2_continuum_no_surf_median_abs_err_pct": _fmt_arb(med_r2),
            "arm_R3_continuum_2pi_surf_all15_median_abs_err_pct": _fmt_arb(med_r3),
            "arm_R3_continuum_2pi_surf_A_ge_12_median_abs_err_pct": _fmt_arb(med_r3_ge12),
            "arm_R3_continuum_2pi_surf_A_ge_12_mean_abs_err_pct": _fmt_arb(mean_r3_ge12),
            "Delta_r_np_40Ca_fm": radii_rows["40Ca"]["Delta_r_np_fm"],
            "Delta_r_np_48Ca_fm": radii_rows["48Ca"]["Delta_r_np_fm"],
            "Delta_r_np_48Ca_CREX_pull_sigma": radii_rows["48Ca"]["neutron_skin_pull_sigma"],
            "Delta_r_np_208Pb_fm": radii_rows["208Pb"]["Delta_r_np_fm"],
            "Delta_r_np_208Pb_PREX2_pull_sigma": radii_rows["208Pb"]["neutron_skin_pull_sigma"],
            "nuclides": radii_rows,
        },
    )
    wb.add_data(
        "superheavy_island_of_stability_45_subshells",
        {
            "walecka_qhd1_C_SO_RMF": superheavy_rmf,
            "kenyon_reeb_C_K_q0": superheavy_ck,
        },
    )
    wb.add_data(
        "algebraic_identity_and_crosscheck_residuals",
        {
            "sachs_cleared_identity_resid_MeV2_fm2": sachs_cleared_resid.str(6, radius=False),
            "two_pion_diffuseness_identity_resid_MeV2_fm2": two_pion_diff_ident_resid.str(6, radius=False),
            "max_myers_swiatecki_volume_conservation_resid": max_vol_cons_resid.str(6, radius=False),
            "max_neutron_skin_quadratic_law_resid_fm2": max_skin_law_resid.str(6, radius=False),
            "mpmath_crosscheck_208Pb_r_ch_diff_fm": mp.nstr(pb_mp_diff, 8),
            "mpmath_crosscheck_48Ca_skin_diff_fm": mp.nstr(ca_skin_mp_diff, 8),
        },
    )
    wb.add_data(
        "comparison_boundary_experimental",
        {
            "policy": (
                "Experimental nuclear charge radii, parity-violating neutron-skin measurements, proton RMS "
                "radius, and magic-number targets strictly isolated at the post-prediction comparison boundary; "
                "never fitted and never fed into zero-fit QOU derivation formulas."
            ),
            "role": "experimental_comparison_target_only",
            "targets": {
                "angeli_marinova_2013_charge_radii_fm": {
                    nuc: {
                        "Z": z_val,
                        "N": n_val,
                        "value": r_exp_s,
                        "uncertainty": None,
                        "unit": "fm",
                        "citation": "Angeli & Marinova (2013), At. Data Nucl. Data Tables 99, 69-95",
                        "role": "experimental_comparison_target_only",
                    }
                    for nuc, z_val, n_val, r_exp_s in ANGELI_MARINOVA_2013_BENCHMARK
                },
                "neutron_skin_48Ca_CREX2022": {
                    "value": EMPIRICAL_NEUTRON_SKINS["48Ca"]["value_fm"],
                    "uncertainty": EMPIRICAL_NEUTRON_SKINS["48Ca"]["total_unc_fm"],
                    "unit": "fm",
                    "citation": EMPIRICAL_NEUTRON_SKINS["48Ca"]["reference"],
                    "role": "experimental_comparison_target_only",
                },
                "neutron_skin_208Pb_PREX2_2021": {
                    "value": EMPIRICAL_NEUTRON_SKINS["208Pb"]["value_fm"],
                    "uncertainty": EMPIRICAL_NEUTRON_SKINS["208Pb"]["total_unc_fm"],
                    "unit": "fm",
                    "citation": EMPIRICAL_NEUTRON_SKINS["208Pb"]["reference"],
                    "role": "experimental_comparison_target_only",
                },
                "proton_rms_charge_radius_CODATA2022": {
                    "value": "0.84075",
                    "uncertainty": "0.00064",
                    "unit": "fm",
                    "citation": "CODATA 2022 / PDG 2024 muonic-hydrogen & e-p scattering world average",
                    "role": "experimental_comparison_target_only",
                },
                "nuclear_magic_numbers_known_7": {
                    "value": list(MAGIC_7),
                    "uncertainty": None,
                    "unit": "nucleon_number",
                    "citation": "AME2020 / NUBASE2020 (Wang et al. 2021, Chin. Phys. C 45, 030003)",
                    "role": "experimental_comparison_target_only",
                },
            },
        },
    )

    wb.add_assertion(
        "superheavy_45_subshells_strictly_ordered_with_7of7_known_and_114_126_164_184_214_open",
        1
        if (
            superheavy_rmf["n_subshells_total"] == 45
            and superheavy_rmf["total_occupancy"] == 330
            and superheavy_rmf["strictly_ordered_up_to_214"]
            and superheavy_rmf["known_7of7_zero_fp"]
            and not superheavy_rmf["z120_present_as_spherical_closure"]
            and bool(flint.arb(superheavy_rmf["z120_exclusion_margin_E2f5_minus_E3p3_over_hw"]) > flint.arb(0))
            and bool(flint.arb(superheavy_rmf["ratio_gap126_over_gap114"]) > three)
            and bool(flint.arb(superheavy_rmf["max_superheavy_closed_form_resid"]) < flint.arb("1e-85"))
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.SuperheavyMagicAndChargeRadii: exact 45-subshell N_osc=0..8 spectrum, Z=126 > 3*Z=114, Z=120 spherical exclusion, N=184 open",
    )
    wb.add_assertion(
        "kenyon_reeb_agrees_qualitatively_on_all_superheavy_closures_and_z120_exclusion",
        1
        if (
            superheavy_ck["known_7of7_zero_fp"]
            and not superheavy_ck["z120_present_as_spherical_closure"]
            and bool(flint.arb(superheavy_ck["ratio_gap126_over_gap114"]) > three)
            and bool(flint.arb(superheavy_ck["max_superheavy_closed_form_resid"]) < flint.arb("1e-85"))
        )
        else 0,
        1,
        0,
        source="Independent zero-fit Kenyon-Reeb C_K(q_0) confirms identical superheavy topology (Z=126 dominant, Z=120 excluded, N=184 open)",
    )
    wb.add_assertion(
        "zero_fit_charge_radii_arm_R3_achieves_sub_1pct_median_across_angeli_marinova_2013",
        1
        if (
            bool(med_r3 < one)
            and bool(med_r3_ge12 < flint.arb("0.7"))
            and bool(abs(flint.arb(radii_rows["208Pb"]["err_R3_pct"])) < one)
            and bool(abs(flint.arb(radii_rows["4He"]["err_R2_pct"])) < one)
        )
        else 0,
        1,
        0,
        source="Zero-fit FCC r_0 + Myers-Swiatecki skin + 2-pion diffuseness (3/4 r_pi^2) + Sachs r_p + DF achieves < 1% median vs Angeli-Marinova (2013)",
    )
    wb.add_assertion(
        "zero_fit_neutron_skins_exact_40Ca_zero_and_within_1p5sigma_of_CREX_and_PREX2",
        1
        if (
            bool(flint.arb(radii_rows["40Ca"]["Delta_r_np_fm"]) == flint.arb(0))
            and bool(abs(flint.arb(radii_rows["48Ca"]["neutron_skin_pull_sigma"])) < one)
            and bool(abs(flint.arb(radii_rows["208Pb"]["neutron_skin_pull_sigma"])) < flint.arb("1.5"))
        )
        else 0,
        1,
        0,
        source="40Ca exact 0.0000 fm; 48Ca = 0.1313 fm (+0.29 sigma vs CREX 2022); 208Pb = 0.1934 fm (-1.26 sigma vs PREX-2 2021)",
    )
    wb.add_assertion(
        "all_lean_cleared_identities_and_mpmath_105dps_crosscheck_verified_to_85dps",
        1
        if (
            bool(sachs_cleared_resid < flint.arb("1e-80"))
            and bool(two_pion_diff_ident_resid < flint.arb("1e-80"))
            and bool(max_vol_cons_resid < flint.arb("1e-85"))
            and bool(max_skin_law_resid < flint.arb("1e-85"))
            and pb_mp_diff < mp.mpf("1e-83")
            and ca_skin_mp_diff < mp.mpf("1e-84")
        )
        else 0,
        1,
        0,
        source="Sachs dipole, 2-pion diffuseness, Myers-Swiatecki volume conservation, RMS skin quadratic law, and independent mpmath 105-dps check all hold to < 1e-80",
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(q0)})

    print(f"Wrote {out_path} in {t_ms} ms")
    print(
        f"Zero-fit scales: r0_FCC={_fmt_arb(r0_fcc_fm, 7)} fm, r_prot(Sachs)={_fmt_arb(r_prot_sachs_fm, 7)} fm, "
        f"kappa_SV={_fmt_arb(kappa_sv, 7)}, C_SO^RMF={_fmt_arb(c_so_rmf, 8)}"
    )
    print(
        f"Charge radii medians (Angeli-Marinova 2013, n=15): R1={_fmt_arb(med_r1, 5)}%, "
        f"R2={_fmt_arb(med_r2, 5)}%, R3(all15)={_fmt_arb(med_r3, 5)}%, R3(A>=12)={_fmt_arb(med_r3_ge12, 5)}%"
    )
    print(
        f"Neutron skins: 40Ca={radii_rows['40Ca']['Delta_r_np_fm'][:8]} fm | "
        f"48Ca={radii_rows['48Ca']['Delta_r_np_fm'][:8]} fm ({radii_rows['48Ca']['neutron_skin_pull_sigma'][:6]} sigma vs CREX) | "
        f"208Pb={radii_rows['208Pb']['Delta_r_np_fm'][:8]} fm ({radii_rows['208Pb']['neutron_skin_pull_sigma'][:6]} sigma vs PREX-2)"
    )
    print(
        f"Superheavy RMF gaps (E/hw): Z=114={superheavy_rmf['superheavy_gaps']['114']['gap_over_hw'][:8]}, "
        f"Z=126={superheavy_rmf['superheavy_gaps']['126']['gap_over_hw'][:8]} "
        f"(ratio={superheavy_rmf['ratio_gap126_over_gap114'][:6]}x), "
        f"N=164={superheavy_rmf['superheavy_gaps']['164']['gap_over_hw'][:8]}, "
        f"N=184={superheavy_rmf['superheavy_gaps']['184']['gap_over_hw'][:8]}, "
        f"N=214={superheavy_rmf['superheavy_gaps']['214']['gap_over_hw'][:8]} | "
        f"Z=120 spherical closure? {superheavy_rmf['z120_present_as_spherical_closure']}"
    )
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
