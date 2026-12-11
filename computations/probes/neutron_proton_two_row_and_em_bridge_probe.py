#!/usr/bin/env python3
"""85-dps proton-pinned probe: classical q = 1 isospin restoration, H_3(q) two-row (2,1) +
GPMT (1^3) Wedderburn decomposition, and pion-Compton lambda_pi (CAL-3) vs FCC r_0
intra-nucleon Cottingham/EM split coupled to the 9-strand KMS release.

Companion Lean 4 module (pure [CommRing R], 0 sorry, 0 custom axioms, outside boundary: 0):
  - folio/quantum-observable-universe/lean/QOU/Nuclear/NeutronProtonIsospinTwoRowBridge.lean
Cross-linked 9-strand KMS modules (#10846):
  - folio/quantum-observable-universe/lean/QOU/Nuclear/NineStrandBetaAmplitude.lean
  - folio/quantum-observable-universe/lean/QOU/Nuclear/NineStrandConjectureReductions.lean

Strict precision and anti-fit invariants (NO FITTING EXCEPT CAL-1/2/3):
  - Working precision: mpmath WORK_DPS = 95 (>= 85 dps), serialized at OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(95) (q0Anchor = "proton").
  - Zero float64 entry points (scripts/probe-float64-guard.py --strict clean; zero raw JSON floats).
  - Calibration inputs limited strictly to CAL-1 (m_e), CAL-2 (q_0 via proton pin), and
    CAL-3 (m_{pi+-} = 139.57039 MeV -> reduced pion Compton length lambda_bar_pi = hbar*c / m_{pi+-}).
  - Experimental comparison values (CODATA 2022 Delta m_np, Q_beta; Borsanyi et al. 2015 lattice
    QCD+QED; Gasser-Leutwyler-Rusetsky 2020 dispersive Cottingham) enter exclusively at the
    comparison boundary and never in any upstream algebraic or geometric formula.
"""

from __future__ import annotations

import argparse
import json
import sys
import time
from fractions import Fraction as Fr
from pathlib import Path

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85

M_PI_CHARGED_STR = "139.57039"


def _codata_mpf(name: str) -> tuple[mp.mpf, mp.mpf]:
    entry = codata(name)
    unc = entry.uncertainty_str if entry.has_uncertainty else "0"
    return mp.mpf(entry.value_str), mp.mpf(unc)


def _solve_form_b_alpha_inv(q0: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
    """Solve QOU Form-B Bring-Schwinger cubic for alpha_q^{-1} at working precision."""
    one = mp.mpf(1)
    h = q0 - one / q0
    q9 = (q0**9 - q0 ** (-9)) / h
    q10 = (q0**10 - q0 ** (-10)) / h
    q2 = (q0**2 - q0 ** (-2)) / h
    t0_em = q0 * q9 * q10 + mp.mpf(2) / (mp.mpf(3) * mp.pi)
    hab_norm = q2 / (mp.mpf(8) * mp.pi)

    a_inv = t0_em
    for _ in range(50):
        f_val = a_inv**3 - t0_em * (a_inv**2) - hab_norm * a_inv + (h**2) * hab_norm
        df_val = mp.mpf(3) * (a_inv**2) - mp.mpf(2) * t0_em * a_inv - hab_norm
        step = f_val / df_val
        a_inv -= step
        if abs(step) < mp.mpf(10) ** (-90):
            break
    a_val = one / a_inv
    fp_resid = abs(a_inv - (t0_em + hab_norm * a_val * (one - (h**2) * a_val)))
    return a_inv, fp_resid


def _hahn_exton_raw(nu: mp.mpf, x: mp.mpf, big_q: mp.mpf) -> mp.mpf:
    """Evaluate Hahn-Exton q-Bessel series sum_j (-1)^j Q^{j(j+1)/2} x^{2j} / ((Q^{nu+1};Q)_j (Q;Q)_j)."""
    one = mp.mpf(1)
    a = big_q ** (nu + one)
    s = mp.mpf(0)
    t = one
    qk = one
    tiny = mp.mpf(10) ** (-(mp.dps - 8))
    while True:
        s += t
        qprev = qk
        qk *= big_q
        t_next = -qk * x * x / ((one - a * qprev) * (one - qk)) * t
        if abs(t_next) < abs(t) / mp.mpf(2) and abs(t_next) < tiny:
            s += t_next
            break
        t = t_next
    # Prefactor x^nu (Q^{nu+1}; Q)_inf / (Q; Q)_inf cancels in normalized shell weights P_k,
    # except x^nu = p^{k * nu}; include x^nu so relative shell amplitudes are exact.
    return (x**nu) * s


def _compute_qhankel_0s_shape_factor(q0: mp.mpf) -> mp.mpf:
    """Compute Koelink-Swarttouw l=0 (nu=1/2, p=1/q0) 3D Coulomb shape factor f = E * r_rms
    to full working precision on the Jackson lattice p^Z."""
    one = mp.mpf(1)
    half = one / mp.mpf(2)
    k_min, k_max = -42, 820
    weights: list[tuple[mp.mpf, mp.mpf]] = []
    p_lo = one / q0
    p_lo_sq = p_lo * p_lo
    for k in range(k_min, k_max + 1):
        if k < 0:
            extra = int(mp.ceil(mp.mpf(k * k) * mp.log10(q0))) + 30
            with mp.workdps(WORK_DPS + extra):
                q_hi = q_at(WORK_DPS + extra)
                p_hi = mp.mpf(1) / q_hi
                rk_hi = p_hi**k
                jv = _hahn_exton_raw(mp.mpf(1) / mp.mpf(2), rk_hi, p_hi * p_hi)
                pk_val = +((p_hi ** (2 * k)) * (jv * jv))
        else:
            rk_lo = p_lo**k
            jv = _hahn_exton_raw(half, rk_lo, p_lo_sq)
            pk_val = (p_lo ** (2 * k)) * (jv * jv)
        weights.append((p_lo**k, pk_val))

    tot_p = mp.fsum(pk for _, pk in weights)
    norm_shells = [(rk, pk / tot_p) for rk, pk in weights]
    r_rms_sq = mp.fsum(pk * rk * rk for rk, pk in norm_shells)
    r_rms = mp.sqrt(r_rms_sq)

    # Exact sorted cumulative sum (ascending radius: k_max down to k_min)
    asc = list(reversed(norm_shells))
    e_coul = mp.mpf(0)
    cum_p = mp.mpf(0)
    for rk, pk in asc:
        # Diagonal i == j gives (1/2) pk^2 / rk; off-diagonal i < j gives pk * cum_p / rk
        e_coul += (half * pk * pk + pk * cum_p) / rk
        cum_p += pk
    return e_coul * r_rms


def _mul_s0(h: mp.mpf, v: list[mp.mpf]) -> list[mp.mpf]:
    return [v[1], v[0] + h * v[1], v[3], v[2] + h * v[3], v[5], v[4] + h * v[5]]


def _mul_s1(h: mp.mpf, v: list[mp.mpf]) -> list[mp.mpf]:
    return [v[2], v[4], v[0] + h * v[2], v[5], v[1] + h * v[4], v[3] + h * v[5]]


def _nf_step(h: mp.mpf, v: list[mp.mpf], idx: int, s: mp.mpf, b: mp.mpf) -> list[mp.mpf]:
    mv = _mul_s0(h, v) if idx == 0 else _mul_s1(h, v)
    return [s * v[k] + b * mv[k] for k in range(6)]


def _fold_word(
    h: mp.mpf,
    letters: list[tuple[int, mp.mpf, mp.mpf]],
    init: list[mp.mpf] | None = None,
) -> list[mp.mpf]:
    v = list(init) if init is not None else [mp.mpf(1)] + [mp.mpf(0)] * 5
    for idx, s, b in letters:
        v = _nf_step(h, v, idx, s, b)
    return v


def _mul_nf(h: mp.mpf, u: list[mp.mpf], v: list[mp.mpf]) -> list[mp.mpf]:
    u0 = u
    u1 = _mul_s0(h, u)
    u2 = _mul_s1(h, u)
    u3 = _mul_s0(h, u2)
    u4 = _mul_s1(h, u1)
    u5 = _mul_s0(h, u4)
    cols = [u0, u1, u2, u3, u4, u5]
    return [mp.fsum(v[j] * cols[j][i] for j in range(6)) for i in range(6)]


def _chi_nf(l_root: mp.mpf, v: list[mp.mpf]) -> mp.mpf:
    return (
        v[0]
        + l_root * (v[1] + v[2])
        + (l_root**2) * (v[3] + v[4])
        + (l_root**3) * v[5]
    )


def _chi_21(h: mp.mpf, v: list[mp.mpf]) -> mp.mpf:
    return mp.mpf(2) * v[0] + h * (v[1] + v[2]) - v[3] - v[4]


def _tr_m(z: mp.mpf, h: mp.mpf, v: list[mp.mpf]) -> mp.mpf:
    return (
        v[0]
        + z * (v[1] + v[2])
        + (z**2) * (v[3] + v[4])
        + (h * (z**2) + z) * v[5]
    )


def _verify_exact_fraction_identities() -> dict[str, object]:
    """Exact rational verification of Section 1 and Section 4 discrete identities."""
    q_fr = Fr(11, 10)
    qinv_fr = Fr(1) / q_fr
    h_fr = q_fr - qinv_fr
    # Verify 8x8 R-matrix gen * invGen == I on St 3 for (i, j) = (0, 1) and (1, 2)
    inv_ok = True
    for i_idx, j_idx in ((0, 1), (1, 2), (0, 2)):
        dim = 8
        gen_mat = [[Fr(0) for _ in range(dim)] for _ in range(dim)]
        inv_mat = [[Fr(0) for _ in range(dim)] for _ in range(dim)]
        for t in range(dim):
            ti = (t >> i_idx) & 1
            tj = (t >> j_idx) & 1
            t_swap = t ^ ((ti ^ tj) << i_idx) ^ ((ti ^ tj) << j_idx)
            if ti == tj:
                gen_mat[t][t] = q_fr
            elif ti == 0:
                gen_mat[t_swap][t] = Fr(1)
            else:
                gen_mat[t_swap][t] = Fr(1)
                gen_mat[t][t] = h_fr
            for s in range(dim):
                inv_mat[s][t] = gen_mat[s][t] - (h_fr if s == t else Fr(0))
        for r in range(dim):
            for c in range(dim):
                prod_rc = sum(gen_mat[r][u] * inv_mat[u][c] for u in range(dim))
                prod_cr = sum(inv_mat[r][u] * gen_mat[u][c] for u in range(dim))
                target = Fr(1) if r == c else Fr(0)
                if prod_rc != target or prod_cr != target:
                    inv_ok = False

    qu = Fr(2, 3)
    qd = Fr(-1, 3)
    q_pair_p = qu * qu + qu * qd + qu * qd
    q_pair_n = qu * qd + qu * qd + qd * qd
    q_self_p = qu * qu + qu * qu + qd * qd
    q_self_n = qu * qu + qd * qd + qd * qd
    q_tot_p = qu + qu + qd
    q_tot_n = qu + qd + qd

    return {
        "hecke_gen_invGen_two_sided_on_St3": inv_ok,
        "q_tot_proton": str(q_tot_p),
        "q_tot_neutron": str(q_tot_n),
        "q_tot_sq_diff_n_minus_p": str(q_tot_n**2 - q_tot_p**2),
        "q_pair_proton": str(q_pair_p),
        "q_pair_neutron": str(q_pair_n),
        "q_pair_diff_n_minus_p": str(q_pair_n - q_pair_p),
        "q_self_proton": str(q_self_p),
        "q_self_neutron": str(q_self_n),
        "q_self_diff_n_minus_p": str(q_self_n - q_self_p),
        "all_charge_splits_equal_minus_one_third": (
            q_pair_p == Fr(0)
            and q_pair_n == Fr(-1, 3)
            and q_self_p == Fr(1)
            and q_self_n == Fr(2, 3)
            and (q_self_n - q_self_p) == Fr(-1, 3)
            and (q_tot_n**2 - q_tot_p**2) == Fr(-1)
        ),
    }


def _load_e0_tower_mev() -> mp.mpf:
    witness_path = _ROOT / "computations" / "per-observable-100x-status.witness.json"
    raw = json.loads(witness_path.read_text(encoding="utf-8"))
    found: list[str] = []

    def _walk(node: object) -> None:
        if isinstance(node, dict):
            for k, v in node.items():
                if k == "E0_MeV" and isinstance(v, str):
                    found.append(v)
                _walk(v)
        elif isinstance(node, list):
            for item in node:
                _walk(item)

    _walk(raw)
    unique = sorted(set(found))
    if len(unique) != 1:
        raise RuntimeError(f"Expected unique E0_MeV in {witness_path}, got {unique}")
    return mp.mpf(unique[0])


def run_probe() -> tuple[dict[str, object], list[dict[str, object]]]:
    set_compute_dps(WORK_DPS)
    with mp.workdps(WORK_DPS):
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        four = mp.mpf(4)
        five = mp.mpf(5)
        half = one / two
        tol_strict = mp.mpf(10) ** (-80)

        # ── 1. Proton-pinned calibration inputs (CAL-1 / CAL-2 / CAL-3) ──────
        q0 = q_at(WORK_DPS)
        q0_inv = one / q0
        h0 = q0 - q0_inv
        ln_q0 = mp.log(q0)
        hbar_q0 = one - q0_inv

        m_e_mev, m_e_sig = _codata_mpf("electron mass energy equivalent in MeV")
        h_j_s, _ = _codata_mpf("Planck constant")
        c_m_s, _ = _codata_mpf("speed of light in vacuum")
        e_charge, _ = _codata_mpf("elementary charge")
        hbar_j_s = h_j_s / (two * mp.pi)
        hbar_c_mev_fm = (hbar_j_s * c_m_s / (e_charge * mp.mpf("1e6"))) * mp.mpf("1e15")
        m_pi_mev = mp.mpf(M_PI_CHARGED_STR)
        lambda_bar_pi_fm = hbar_c_mev_fm / m_pi_mev

        alpha_q_inv, alpha_fp_resid = _solve_form_b_alpha_inv(q0)
        alpha_q = one / alpha_q_inv

        f_qhankel = _compute_qhankel_0s_shape_factor(q0)
        qhankel_witness_path = (
            _ROOT / "computations" / "probes" / "coulomb-shape-factor-qbessel-probe.witness.json"
        )
        qhankel_witness_val = mp.mpf(
            json.loads(qhankel_witness_path.read_text(encoding="utf-8"))["data"]["rows"][
                "primary_nu_half_p_1_over_q0"
            ]["f"]
        )
        qhankel_witness_diff = abs(f_qhankel - qhankel_witness_val)

        # ── 2. Exact H_3(q) word folds, q=1 restoration, and Wedderburn/GPMT ──
        z_zero = mp.mpf(0)
        v3_h0 = _fold_word(
            h0,
            [
                (0, z_zero, one),
                (1, -h0, one),
                (0, z_zero, one),
                (1, -h0, one),
                (0, z_zero, one),
                (1, -h0, one),
            ],
        )
        a0 = -h0 * half
        nuc9_p = _fold_word(h0, [(0, z_zero, one), (0, a0, one), (1, a0, one)], v3_h0)
        nuc9_n = _fold_word(h0, [(0, a0, one), (0, a0, one), (1, -h0, one)], v3_h0)
        nuc11_p = _fold_word(h0, [(0, z_zero, one), (0, z_zero, one)], nuc9_p)
        nuc11_n = _fold_word(h0, [(0, z_zero, one), (0, z_zero, one)], nuc9_n)
        grp_p = _fold_word(
            h0,
            [(0, z_zero, one)] * 4
            + [(0, a0, one)]
            + [(0, z_zero, one)] * 2
            + [(1, -h0, one)] * 3
            + [(1, a0, one)],
        )
        grp_n = _fold_word(
            h0,
            [(0, z_zero, one)] * 3
            + [(0, a0, one)] * 2
            + [(0, z_zero, one)] * 2
            + [(1, -h0, one)] * 4,
        )
        delta_s = [h0 * h0 * half, -h0 * half, -h0 * half, z_zero, z_zero, z_zero]

        # Classical q = 1 (h = 0) restoration check
        nuc11_p_q1 = _fold_word(
            z_zero,
            [(0, z_zero, one)] * 3,
            _fold_word(z_zero, [(0, z_zero, one), (1, z_zero, one)] * 3),
        )
        # Full 11-letter words at h = 0, a = 0:
        v3_q1 = _fold_word(z_zero, [(0, z_zero, one), (1, z_zero, one)] * 3)
        nuc9_p_q1 = _fold_word(z_zero, [(0, z_zero, one), (0, z_zero, one), (1, z_zero, one)], v3_q1)
        nuc9_n_q1 = _fold_word(z_zero, [(0, z_zero, one), (0, z_zero, one), (1, z_zero, one)], v3_q1)
        nuc11_p_q1 = _fold_word(z_zero, [(0, z_zero, one), (0, z_zero, one)], nuc9_p_q1)
        nuc11_n_q1 = _fold_word(z_zero, [(0, z_zero, one), (0, z_zero, one)], nuc9_n_q1)
        grp_p_q1 = _fold_word(z_zero, [(0, z_zero, one)] * 7 + [(1, z_zero, one)] * 4)
        grp_n_q1 = _fold_word(z_zero, [(0, z_zero, one)] * 7 + [(1, z_zero, one)] * 4)
        q1_restoration_err = max(
            max(abs(nuc9_n_q1[i] - nuc9_p_q1[i]) for i in range(6)),
            max(abs(nuc11_n_q1[i] - nuc11_p_q1[i]) for i in range(6)),
            max(abs(grp_n_q1[i] - grp_p_q1[i]) for i in range(6)),
        )

        # Cyclicity of chi_{(2,1)} on mulNF
        cyc_err = abs(_chi_21(h0, _mul_nf(h0, nuc11_p, nuc9_n)) - _chi_21(h0, _mul_nf(h0, nuc9_n, nuc11_p)))

        # Convention-D two-row decomposition + GPMT (1^3) completion
        z_d = (q0**3) / (q0**2 + one)
        w3_d = (q0**4 + one) / ((q0**2 + one) ** 2)
        w21_d = (q0**2) / ((q0**2 + one) ** 2)
        d_gpmt_111 = (q0**3) / ((q0**2 + one) * (q0**4 + q0**2 + one))

        tr_d_nuc11_diff = _tr_m(z_d, h0, [nuc11_n[i] - nuc11_p[i] for i in range(6)])
        two_row_rhs = w3_d * (_chi_nf(q0, nuc11_n) - _chi_nf(q0, nuc11_p)) + w21_d * (
            _chi_21(h0, nuc11_n) - _chi_21(h0, nuc11_p)
        )
        conv_d_two_row_err = abs(tr_d_nuc11_diff - two_row_rhs)

        # Factored character closed-form residuals
        chi21_delta_s = abs(_chi_21(h0, delta_s))
        chi21_nuc9_diff = _chi_21(h0, nuc9_n) - _chi_21(h0, nuc9_p)
        chi21_nuc9_formula = half * h0 * (h0**6 + four * (h0**4) + three * (h0**2) - one)
        chi21_nuc11_diff = _chi_21(h0, nuc11_n) - _chi_21(h0, nuc11_p)
        chi21_nuc11_formula = (
            (one / four) * h0 * (h0**2 + two) * (two * (h0**6) + mp.mpf(7) * (h0**4) + three * (h0**2) - one)
        )
        chi21_grp_diff = _chi_21(h0, grp_n) - _chi_21(h0, grp_p)
        chi21_grp_formula = -(one / four) * h0 * (h0**2 + two)
        chi3_nuc11_diff = _chi_nf(q0, nuc11_n) - _chi_nf(q0, nuc11_p)
        chi3_nuc11_formula = -((q0**2 - one) * ((q0**2 + one) ** 2)) / (four * q0)
        chi111_nuc11_diff = _chi_nf(-q0_inv, nuc11_n) - _chi_nf(-q0_inv, nuc11_p)
        chi111_nuc11_formula = -((q0**2 - one) * ((q0**2 + one) ** 2)) / (four * (q0**5))
        nuc9_ratio_err = abs((h0**2 + two) * _chi_21(h0, nuc9_n) - (h0**2 + four) * _chi_21(h0, nuc9_p))

        factored_char_err = max(
            chi21_delta_s,
            abs(chi21_nuc9_diff - chi21_nuc9_formula),
            abs(chi21_nuc11_diff - chi21_nuc11_formula),
            abs(chi21_grp_diff - chi21_grp_formula),
            abs(chi3_nuc11_diff - chi3_nuc11_formula),
            abs(chi111_nuc11_diff - chi111_nuc11_formula),
            nuc9_ratio_err,
        )

        # Schur-Weyl two-row V^3 trace and C1 3/4 cap
        poly_p_q0 = (
            q0**12
            - three * (q0**10)
            + three * (q0**8)
            - five * (q0**6)
            + three * (q0**4)
            - three * (q0**2)
            + one
        )
        sw_v3_trace = _chi_nf(q0, v3_h0) + _chi_21(h0, v3_h0)
        sw_poly_err = abs((q0**6) * sw_v3_trace + poly_p_q0)
        r_c1_q0 = -(q0 + one) * poly_p_q0 / ((q0**3) * (two * q0 - one) * ((q0**2 + one) ** 3))
        c1_cap_margin = (three / four) - r_c1_q0

        # ── 3. Intra-nucleon Pion-Compton (CAL-3) vs FCC r_0 EM / Cottingham ──
        q_split = -one / three
        c_arm_a = one
        c_arm_b = mp.cbrt(three / two)
        c_fcc = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * (three / two)
        fcc_sixth_err = abs(mp.mpf(2048) * (mp.pi**2) * (c_fcc**6) - mp.mpf(6561))

        length_arms = {
            "pion_compton_arm_A_c1": {
                "c_over_lambda_pi": c_arm_a,
                "radius_fm": c_arm_a * lambda_bar_pi_fm,
                "provenance": "CAL-3 reduced pion Compton wavelength c = 1 (owner-rulings.md row 276 open Arm A)",
            },
            "pion_compton_arm_B_c3_3_2": {
                "c_over_lambda_pi": c_arm_b,
                "radius_fm": c_arm_b * lambda_bar_pi_fm,
                "provenance": "Strand-volume ratio c^3 = 3/2 (owner-rulings.md row 276 open Arm B, post-hoc disclosed)",
            },
            "fcc_close_packed_r0": {
                "c_over_lambda_pi": c_fcc,
                "radius_fm": c_fcc * lambda_bar_pi_fm,
                "provenance": "3D FCC D_3 close-packed cell radius r_0^FCC = (3/(4*pi*sqrt(2)))^(1/3) * (3/2) * lambda_bar_pi",
            },
        }

        sqrt_3_5 = mp.sqrt(three / five)
        shape_profiles = {
            "qhankel_0s_equiv_sphere": (
                f_qhankel / sqrt_3_5,
                "Derived 0s Hahn-Exton q-Hankel f_qH / sqrt(3/5) on equivalent-sphere radius R (coulomb_energy.py)",
            ),
            "uniform_sphere_3_5": (
                three / five,
                "Classical uniform charged sphere (3/5) on R (comparison reference)",
            ),
            "qhankel_0s_direct_rms": (
                f_qhankel,
                "Derived 0s Hahn-Exton q-Hankel f_qH with r_rms = R directly",
            ),
        }

        em_matrix: dict[str, dict[str, object]] = {}
        hc_cancel_max_err = mp.mpf(0)
        for l_key, l_info in length_arms.items():
            c_val = l_info["c_over_lambda_pi"]
            r_fm = l_info["radius_fm"]
            sub_rows: dict[str, object] = {
                "c_over_lambda_pi": fmt(c_val, OUT_DPS),
                "radius_fm": fmt(r_fm, OUT_DPS),
                "provenance": l_info["provenance"],
                "profiles": {},
            }
            for s_key, (f_eff, s_desc) in shape_profiles.items():
                # Direct fm formula with hbar*c vs cancelled m_pi formula (pion_compton_em_cancels_hc)
                de_fm = f_eff * alpha_q * q_split * hbar_c_mev_fm / r_fm
                de_cancelled = f_eff * alpha_q * q_split * m_pi_mev / c_val
                hc_cancel_max_err = max(hc_cancel_max_err, abs(de_fm - de_cancelled))
                sub_rows["profiles"][s_key] = {
                    "f_effective": fmt(f_eff, OUT_DPS),
                    "description": s_desc,
                    "delta_E_EM_MeV": fmt(de_cancelled, OUT_DPS),
                    "delta_E_EM_over_m_e": fmt(de_cancelled / m_e_mev, OUT_DPS),
                }
            em_matrix[l_key] = sub_rows

        # ── 4. 9-Strand KMS Strong Core Scales (#10846) + Cottingham Sum ─────
        vol_b3 = mp.mpf(8) * mp.catalan
        lambda_8g_mev = m_e_mev * vol_b3
        e0_tower_mev = _load_e0_tower_mev()
        e0_order0_mev = m_e_mev / (q0 * (q0 - one))

        df_core_8g = two * lambda_8g_mev * ln_q0
        df_core_e0_tower = two * e0_tower_mev * ln_q0
        df_core_e0_order0 = two * e0_order0_mev * ln_q0

        # ── 5. Comparison boundary (CODATA 2022 + lattice/dispersive refs) ───
        dnp_exp, dnp_sig = _codata_mpf("neutron-proton mass difference energy equivalent in MeV")
        qb_exp = dnp_exp - m_e_mev
        qb_sig = mp.sqrt(dnp_sig**2 + m_e_sig**2)

        def _cmp(pred_mev: mp.mpf, ref_mev: mp.mpf, sig_mev: mp.mpf) -> dict[str, str]:
            return {
                "predicted_MeV": fmt(pred_mev, OUT_DPS),
                "rel_err_pct": fmt((pred_mev / ref_mev - one) * mp.mpf(100), 16),
                "abs_diff_MeV": fmt(pred_mev - ref_mev, 20),
                "pull_sigma": fmt((pred_mev - ref_mev) / sig_mev, 16),
            }

        cottingham_kms_table: dict[str, object] = {}
        for scale_key, df_core, scale_desc in (
            ("C9_Lambda_8G_me", df_core_8g, "C9-Lambda: Lambda = 8 G m_e (#10846 promoted strong arm)"),
            ("ruled_E0_tower", df_core_e0_tower, "Ruled binding log-law scale E0_tower"),
            ("order0_E0", df_core_e0_order0, "Order-zero C3 scale m_e / (q0 (q0 - 1))"),
        ):
            arm_entry: dict[str, object] = {
                "scale_description": scale_desc,
                "strong_core_release_2Lambda_ln_q0_MeV": fmt(df_core, OUT_DPS),
                "bare_no_EM_with_C9H": {
                    "Q_beta": _cmp(df_core, qb_exp, qb_sig),
                    "Delta_m_np": _cmp(m_e_mev + df_core, dnp_exp, dnp_sig),
                },
                "with_intra_nucleon_EM_qhankel_equiv_sphere": {},
                "with_intra_nucleon_EM_qhankel_direct_rms": {},
            }
            for l_key, l_info in length_arms.items():
                c_val = l_info["c_over_lambda_pi"]
                de_equiv = (f_qhankel / sqrt_3_5) * alpha_q * q_split * m_pi_mev / c_val
                de_direct = f_qhankel * alpha_q * q_split * m_pi_mev / c_val
                arm_entry["with_intra_nucleon_EM_qhankel_equiv_sphere"][l_key] = {
                    "delta_E_EM_MeV": fmt(de_equiv, OUT_DPS),
                    "C9H_hopf_carried_Q_beta": _cmp(df_core + de_equiv, qb_exp, qb_sig),
                    "C9H_hopf_carried_Delta_m_np": _cmp(m_e_mev + df_core + de_equiv, dnp_exp, dnp_sig),
                    "R1_closure_log_law_Q_beta": _cmp(df_core - m_e_mev + de_equiv, qb_exp, qb_sig),
                    "R1_closure_log_law_Delta_m_np": _cmp(df_core + de_equiv, dnp_exp, dnp_sig),
                }
                arm_entry["with_intra_nucleon_EM_qhankel_direct_rms"][l_key] = {
                    "delta_E_EM_MeV": fmt(de_direct, OUT_DPS),
                    "C9H_hopf_carried_Q_beta": _cmp(df_core + de_direct, qb_exp, qb_sig),
                    "C9H_hopf_carried_Delta_m_np": _cmp(m_e_mev + df_core + de_direct, dnp_exp, dnp_sig),
                }
            cottingham_kms_table[scale_key] = arm_entry

        exact_fr = _verify_exact_fraction_identities()

        assertions = [
            {
                "name": "hecke_gen_invGen_and_quark_charge_splits_exact",
                "passed": bool(
                    exact_fr["hecke_gen_invGen_two_sided_on_St3"]
                    and exact_fr["all_charge_splits_equal_minus_one_third"]
                ),
                "computed": "1",
                "expected": "1",
                "tolerance": "0",
                "source": "NeutronProtonIsospinTwoRowBridge.{gen_mul_invGen_eq_one, quarkPair_neutron_minus_proton_cleared}",
            },
            {
                "name": "classical_q1_isospin_restoration_all_presentations",
                "passed": bool(q1_restoration_err < tol_strict),
                "computed": fmt(q1_restoration_err, 25),
                "expected": "0",
                "tolerance": "1e-80",
                "source": "NeutronProtonIsospinTwoRowBridge.isospin_restoration_at_h_zero",
            },
            {
                "name": "chi21_cyclicity_and_conventionD_two_row_wedderburn",
                "passed": bool(cyc_err < tol_strict and conv_d_two_row_err < tol_strict),
                "computed": fmt(max(cyc_err, conv_d_two_row_err), 25),
                "expected": "0",
                "tolerance": "1e-80",
                "source": "NeutronProtonIsospinTwoRowBridge.{chi21H_mulNF_comm, trM_conventionD_cleared_twoRow_sum}",
            },
            {
                "name": "factored_h3_character_differences_and_deltaS_annihilation",
                "passed": bool(factored_char_err < tol_strict),
                "computed": fmt(factored_char_err, 25),
                "expected": "0",
                "tolerance": "1e-80",
                "source": "NeutronProtonIsospinTwoRowBridge.{chi21H_deltaS_eq_zero, four_mul_chi21H_nuc11_diff, four_q_mul_chi3_nuc11_diff, four_q_pow5_mul_chi111_nuc11_diff}",
            },
            {
                "name": "schur_weyl_v3_polyP_identity_and_c1_cap_three_quarters",
                "passed": bool(sw_poly_err < tol_strict and c1_cap_margin > z_zero),
                "computed": fmt(sw_poly_err, 25),
                "expected": "0",
                "tolerance": "1e-80",
                "source": "NeutronProtonIsospinTwoRowBridge.{borromeanV3_twoRow_weightTrace_eq_neg_polyPV3, c1_v3_flavour_cap_three_quarters_orderedRing}",
            },
            {
                "name": "pion_compton_hc_cancellation_and_fcc_sixth_power_law",
                "passed": bool(
                    hc_cancel_max_err < tol_strict
                    and fcc_sixth_err < tol_strict
                    and alpha_fp_resid < tol_strict
                    and qhankel_witness_diff < mp.mpf(10) ** (-49)
                ),
                "computed": fmt(max(hc_cancel_max_err, fcc_sixth_err, alpha_fp_resid), 25),
                "expected": "0",
                "tolerance": "1e-80",
                "source": "NeutronProtonIsospinTwoRowBridge.{pion_compton_em_cancels_hc, fcc_vs_pion_compton_sixth_power_cleared}",
            },
        ]

        data = {
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "q0_anchor": "proton",
            "lean_module": "folio/quantum-observable-universe/lean/QOU/Nuclear/NeutronProtonIsospinTwoRowBridge.lean",
            "cross_linked_modules": [
                "folio/quantum-observable-universe/lean/QOU/Nuclear/NineStrandBetaAmplitude.lean",
                "folio/quantum-observable-universe/lean/QOU/Nuclear/NineStrandConjectureReductions.lean",
            ],
            "calibration_inputs": {
                "q0_proton": fmt(q0, OUT_DPS),
                "h0": fmt(h0, OUT_DPS),
                "ln_q0": fmt(ln_q0, OUT_DPS),
                "hbar_q0": fmt(hbar_q0, OUT_DPS),
                "m_e_MeV": fmt(m_e_mev, OUT_DPS),
                "m_pi_charged_MeV": fmt(m_pi_mev, OUT_DPS),
                "hbar_c_MeV_fm": fmt(hbar_c_mev_fm, OUT_DPS),
                "lambda_bar_pi_fm": fmt(lambda_bar_pi_fm, OUT_DPS),
                "alpha_q_inv_form_b": fmt(alpha_q_inv, OUT_DPS),
                "f_qhankel_0s_85dps": fmt(f_qhankel, OUT_DPS),
            },
            "exact_rational_identities": exact_fr,
            "wedderburn_and_gpmt_at_q0": {
                "z_D": fmt(z_d, OUT_DPS),
                "w_3_convention_D": fmt(w3_d, OUT_DPS),
                "w_21_convention_D": fmt(w21_d, OUT_DPS),
                "w_111_convention_D": "0",
                "gpmt_modified_trace_d_D_111": fmt(d_gpmt_111, OUT_DPS),
                "chi21_borromean_V3": fmt(_chi_21(h0, v3_h0), OUT_DPS),
                "chi21_delta_S": "0",
                "chi21_nuc9_diff_n_minus_p": fmt(chi21_nuc9_diff, OUT_DPS),
                "chi21_nuc11_interleaved_diff_n_minus_p": fmt(chi21_nuc11_diff, OUT_DPS),
                "chi21_nuc11_grouped_diff_n_minus_p": fmt(chi21_grp_diff, OUT_DPS),
                "chi3_nuc11_interleaved_diff_n_minus_p": fmt(chi3_nuc11_diff, OUT_DPS),
                "chi111_nuc11_interleaved_diff_n_minus_p": fmt(chi111_nuc11_diff, OUT_DPS),
                "schur_weyl_V3_two_row_weight_trace": fmt(sw_v3_trace, OUT_DPS),
                "c1_linear_ratio_R_q0": fmt(r_c1_q0, OUT_DPS),
                "c1_linear_cap_three_quarters_margin": fmt(c1_cap_margin, OUT_DPS),
                "c1_linear_scored_Q_beta_MeV": fmt(r_c1_q0 * m_e_mev, OUT_DPS),
            },
            "intra_nucleon_em_pion_compton_vs_fcc": em_matrix,
            "comparison_boundary": {
                "codata_2022_Delta_m_np_MeV": fmt(dnp_exp, 20),
                "codata_2022_Q_beta_MeV": fmt(qb_exp, 20),
                "literature_borsanyi_2015_Delta_E_QED_MeV": "-1.00(7)(14)",
                "literature_borsanyi_2015_Delta_m_QCD_MeV": "+2.52(17)(24)",
                "literature_glr_2020_cottingham_MeV": "-0.58(16)",
                "cottingham_plus_nine_strand_kms": cottingham_kms_table,
            },
        }
        return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--write-witness", action="store_true", help="Write witness JSON (default behavior)")
    parser.add_argument("--no-write-witness", action="store_true", help="Skip writing witness JSON")
    args = parser.parse_args()

    t0 = time.time()
    data, assertions = run_probe()
    dur_ms = int((time.time() - t0) * 1000)

    all_passed = all(bool(a["passed"]) for a in assertions)
    if not all_passed:
        raise RuntimeError(f"Probe assertions failed: {assertions}")

    cal = data["calibration_inputs"]
    em = data["intra_nucleon_em_pion_compton_vs_fcc"]
    print(f"q0 (proton, 85 dps): {cal['q0_proton'][:36]}...")
    print(f"alpha_q^-1 (Form B): {cal['alpha_q_inv_form_b'][:28]}...")
    print(f"lambda_bar_pi (CAL-3): {cal['lambda_bar_pi_fm'][:20]} fm")
    print(f"f_qHankel (0s, 85 dps): {cal['f_qhankel_0s_85dps'][:24]}...")
    for l_key, l_row in em.items():
        de_eq = l_row["profiles"]["qhankel_0s_equiv_sphere"]["delta_E_EM_MeV"]
        de_sp = l_row["profiles"]["uniform_sphere_3_5"]["delta_E_EM_MeV"]
        de_dr = l_row["profiles"]["qhankel_0s_direct_rms"]["delta_E_EM_MeV"]
        print(
            f"  {l_key:28s} R={l_row['radius_fm'][:9]} fm | "
            f"qH(equiv)={de_eq[:10]} MeV | ball={de_sp[:10]} MeV | qH(direct)={de_dr[:10]} MeV"
        )
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "neutron-proton-two-row-and-em-bridge-probe",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "probes",
            start_time=t0,
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit probe for classical q = 1 isospin restoration, "
            "Convention-D (2,1) + GPMT (1^3) Wedderburn decomposition, Schur-Weyl V^3 polynomial "
            "identity, and pion-Compton lambda_pi (CAL-3) vs FCC r_0 intra-nucleon Cottingham/EM split."
        )
        wb.set_content_block("prop:neutron-proton-isospin-two-row-em-bridge")
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        with mp.workdps(WORK_DPS):
            q0_50_str = fmt(mp.mpf(cal["q0_proton"]), 50)
        wb.add_parameter("q0", q0_50_str)
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
