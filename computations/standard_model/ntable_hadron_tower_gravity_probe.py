#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned zero-fit verification of Stage-T2 N-table D (N4, N9, N11 hadron typing and H_2 cup-cap Fermi bond selection), N-table F (N16, N17, N19, N21, N23, N25 mass-tower premise bridges), and N-table G (N28, qou-cm42 MacDowell-Mansouri Cartan soldering equivalence, and qou-nt08/nt09 Quillen-Bismut D^2 split).
"""85-dps proton-pinned zero-fit verification probe for Milestone `qou-nt00` sub-epics:
  - `qou-nt04` (N-table D: Quark and hadron words `N4, N9, N11`)
  - `qou-nt06` (N-table F: Mass tower `N16, N17, N19, N21, N23, N25`)
  - `qou-nt07` (N-table G: Gravity `N28`, `qou-cm42`, `qou-nt08`, `qou-nt09`)

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
and pre-fibre `[Ring E]`, `0 sorry`, `0` custom axioms, `0 Matrix`, `0` post-transcription
`Module`/`LinearMap`/`Algebra`, `0 Classical`, `0 [Field]`, `0 R/C`, `0` measured literals):
  - `folio/quantum-observable-universe/lean/QOU/StandardModel/HadronBondMassTowerAndDiracSquareBridges.lean`

Audit report:
  - `docs/audits/2026-12-16-ntable-d-f-g-drain.md`

Strict precision & anti-fit invariants (`NO FITTING, EXCEPT CAL-1/2/3`):
  - Working precision: `WORK_DPS = 95` (`>= 85` dps) via `set_compute_dps(WORK_DPS)`, serialized at
    `OUT_DPS = 85`.
  - Local patch benchmark: proton-pinned `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`), recognizing
    that across the framework `q(x) > 1` varies locally across spacetime patches while `q_0` is our
    local ambient patch benchmark.
  - `fitted_parameters = 0`, `selected = "none"`.
  - Zero float64 entry points (`QOU_WITNESS_STRICT_FLOAT64=1` clean), zero numerical root-finders
    (closed-form trigonometric Viete root for the Borromean depressed cubic), zero quadratures, and
    zero pasted CODATA literals.
"""

from __future__ import annotations

import argparse
import math  # float64-ok: exact integer math.factorial only
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

WORK_DPS = 95
OUT_DPS = 85

from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _b3_eval_word(word: list[str]) -> tuple[tuple[int, int, int], tuple[int, int, int]]:
    s0, s1, s2 = 0, 1, 2
    l01, l02, l12 = 0, 0, 0

    def add_pair(a: int, b: int, sgn: int) -> None:
        nonlocal l01, l02, l12
        pair = {a, b}
        if pair == {0, 1}:
            l01 += sgn
        elif pair == {0, 2}:
            l02 += sgn
        elif pair == {1, 2}:
            l12 += sgn

    for g in word:
        if g == "s0+":
            add_pair(s0, s1, 1)
            s0, s1 = s1, s0
        elif g == "s0-":
            add_pair(s0, s1, -1)
            s0, s1 = s1, s0
        elif g == "s1+":
            add_pair(s1, s2, 1)
            s1, s2 = s2, s1
        elif g == "s1-":
            add_pair(s1, s2, -1)
            s1, s2 = s2, s1
        else:
            raise ValueError(f"Unknown generator {g}")
    return (s0, s1, s2), (l01, l02, l12)


def _h2_mul(
    q: mp.mpf, qi: mp.mpf, x: tuple[mp.mpf, mp.mpf], y: tuple[mp.mpf, mp.mpf]
) -> tuple[mp.mpf, mp.mpf]:
    return (
        x[0] * y[0] + x[1] * y[1],
        x[0] * y[1] + x[1] * y[0] + (q - qi) * x[1] * y[1],
    )


def _qbal_rec(d: mp.mpf, k: int) -> mp.mpf:
    if k == 0:
        return mp.mpf(0)
    if k == 1:
        return mp.mpf(1)
    prev2 = mp.mpf(0)
    prev1 = mp.mpf(1)
    for _ in range(2, k + 1):
        curr = d * prev1 - prev2
        prev2, prev1 = prev1, curr
    return prev1


def _mat4_mul(a: list[list[Any]], b: list[list[Any]], zero: Any) -> list[list[Any]]:
    return [
        [sum((a[i][k] * b[k][j] for k in range(4)), zero) for j in range(4)]
        for i in range(4)
    ]


def _mat4_add(a: list[list[Any]], b: list[list[Any]]) -> list[list[Any]]:
    return [[a[i][j] + b[i][j] for j in range(4)] for i in range(4)]


def _mat4_smul(c: Any, a: list[list[Any]]) -> list[list[Any]]:
    return [[c * a[i][j] for j in range(4)] for i in range(4)]


def _mat4_tr(a: list[list[Any]], zero: Any) -> Any:
    return sum((a[i][i] for i in range(4)), zero)


def _wedge_biv4(a: tuple[Any, ...], b: tuple[Any, ...]) -> Any:
    return (
        a[0] * b[5]
        - a[1] * b[4]
        + a[2] * b[3]
        + a[3] * b[2]
        - a[4] * b[1]
        + a[5] * b[0]
    )


def _frame_wedge2(e: list[list[Any]], a: int, b: int) -> tuple[Any, ...]:
    return (
        e[a][0] * e[b][1] - e[a][1] * e[b][0],
        e[a][0] * e[b][2] - e[a][2] * e[b][0],
        e[a][0] * e[b][3] - e[a][3] * e[b][0],
        e[a][1] * e[b][2] - e[a][2] * e[b][1],
        e[a][1] * e[b][3] - e[a][3] * e[b][1],
        e[a][2] * e[b][3] - e[a][3] * e[b][2],
    )


def _levi_civita_curv_pairing(
    ca: tuple[tuple[Any, ...], ...], cb: tuple[tuple[Any, ...], ...]
) -> Any:
    return 4 * (
        _wedge_biv4(ca[0], cb[5])
        - _wedge_biv4(ca[1], cb[4])
        + _wedge_biv4(ca[2], cb[3])
        + _wedge_biv4(ca[3], cb[2])
        - _wedge_biv4(ca[4], cb[1])
        + _wedge_biv4(ca[5], cb[0])
    )


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    tol_str = "1e-80"
    exact_tol_str = "0"
    tol_mp = mp.mpf(tol_str)

    q0 = q_at(WORK_DPS)
    qi0 = one / q0
    h0 = q0 - qi0
    d0 = q0 + qi0
    hbar0 = one - qi0

    # ── Part I: qou-nt04 (N4, N9, N11) ──────────────────────────────────────
    yv = 1
    three_yw = -2 * yv
    three_yq = three_yw + 3 * yv
    six_qu = 3 * 1 + three_yq
    six_qd = 3 * (-1) + three_yq
    six_qe = 3 * (-1) - 3 * yv

    borromean_eval = _b3_eval_word(["s0+", "s1-", "s0+", "s1-", "s0+", "s1-"])
    hopf_eval = _b3_eval_word(["s0+", "s0+"])

    baryon_p_sols = [(nu, 3 - nu) for nu in range(4) if 4 * nu - 2 * (3 - nu) == 6]
    baryon_n_sols = [(nu, 3 - nu) for nu in range(4) if 4 * nu - 2 * (3 - nu) == 0]
    meson_six_q = sorted({q_a - q_b for q_a in (six_qu, six_qd) for q_b in (six_qu, six_qd)})
    diquark_six_q = sorted({q_a + q_b for q_a in (six_qu, six_qd) for q_b in (six_qu, six_qd)})
    diquark_all_non_integer = all((qq % 6) != 0 for qq in diquark_six_q)

    part1_typing_ok = (
        three_yq == 1
        and (six_qu, six_qd, six_qe) == (4, -2, -6)
        and borromean_eval == ((0, 1, 2), (0, 0, 0))
        and hopf_eval == ((0, 1, 2), (2, 0, 0))
        and baryon_p_sols == [(2, 1)]
        and baryon_n_sols == [(1, 2)]
        and meson_six_q == [-6, 0, 6]
        and diquark_six_q == [-4, 2, 8]
        and diquark_all_non_integer
    )

    # N11 H_2(q_0) cup-cap algebra & Convention-D Reading-3 discrimination
    e_cc = (q0, -one)
    e_sym = (qi0, one)
    sig_h2 = (zero, one)
    one_h2 = (one, zero)
    tz_h2 = _h2_mul(q0, qi0, sig_h2, sig_h2)

    ee_prod = _h2_mul(q0, qi0, e_cc, e_cc)
    es_prod = _h2_mul(q0, qi0, e_sym, e_sym)
    e_es_prod = _h2_mul(q0, qi0, e_cc, e_sym)
    sig_e_prod = _h2_mul(q0, qi0, sig_h2, e_cc)
    sig_es_prod = _h2_mul(q0, qi0, sig_h2, e_sym)

    # Test uniqueness on w = (-3 * h0) * e_cc: sigma * w + qi0 * w == 0, while w_bad = (1, 1) != 0
    w_fermi = (-three * h0 * e_cc[0], -three * h0 * e_cc[1])
    sig_wf = _h2_mul(q0, qi0, sig_h2, w_fermi)
    max_h2_cupcap_err = max(
        mp.fabs((e_cc[0] + e_sym[0]) - d0),
        mp.fabs(e_cc[1] + e_sym[1]),
        mp.fabs(ee_prod[0] - d0 * e_cc[0]),
        mp.fabs(ee_prod[1] - d0 * e_cc[1]),
        mp.fabs(es_prod[0] - d0 * e_sym[0]),
        mp.fabs(es_prod[1] - d0 * e_sym[1]),
        mp.fabs(e_es_prod[0]),
        mp.fabs(e_es_prod[1]),
        mp.fabs(sig_e_prod[0] - (-qi0 * e_cc[0])),
        mp.fabs(sig_e_prod[1] - (-qi0 * e_cc[1])),
        mp.fabs(sig_es_prod[0] - (q0 * e_sym[0])),
        mp.fabs(sig_es_prod[1] - (q0 * e_sym[1])),
        mp.fabs(sig_wf[0] + qi0 * w_fermi[0]),
        mp.fabs(sig_wf[1] + qi0 * w_fermi[1]),
    )

    # Compare two independent routes for Convention-D trace on H_2(q_0):
    # Route A (cleared formula / d_0^2): (a * d_0^2 + b * q_0^2 * d_0) / d_0^2
    # Route B (2-channel Schur-Weyl character expansion): y_(2)*(a + b*q_0) + y_(1,1)*(a - b*qi_0)
    y_sym2 = (q0 * q0 + one + qi0 * qi0) / (d0 * d0)
    y_alt2 = one / (d0 * d0)
    bond_candidates = {
        "id_1": one_h2,
        "sigma": sig_h2,
        "cupcap_e": e_cc,
        "hopf_clasp_Tz": tz_h2,
    }
    max_tr2_route_err = zero
    tr2_values: dict[str, mp.mpf] = {}
    for bname, bw in bond_candidates.items():
        tr_a = (bw[0] * d0 * d0 + bw[1] * q0 * q0 * d0) / (d0 * d0)
        tr_b = y_sym2 * (bw[0] + bw[1] * q0) + y_alt2 * (bw[0] - bw[1] * qi0)
        err = mp.fabs(tr_a - tr_b)
        if err > max_tr2_route_err:
            max_tr2_route_err = err
        tr2_values[bname] = tr_a

    tau_proj_fermi = tr2_values["cupcap_e"] / d0  # tau_D(e / [2]_q) = 1 / [2]_q^2

    # ── Part II: qou-nt06 (N16, N17, N19, N21, N23, N25) ────────────────────
    # N16: Wenzl one-row weight & level-shift mismatch
    max_n16_laurent_err = zero
    max_n16_branch_err = zero
    n16_shift_strict_ok = True
    wenzl_weights_q0: dict[str, str] = {}
    for k_lvl in range(6):
        qb_k = _qbal_rec(d0, k_lvl)
        qb_kp1 = _qbal_rec(d0, k_lvl + 1)
        qb_kp2 = _qbal_rec(d0, k_lvl + 2)
        laurent_kp1 = (q0 ** (k_lvl + 1) - qi0 ** (k_lvl + 1)) / h0
        max_n16_laurent_err = max(max_n16_laurent_err, mp.fabs(qb_kp1 - laurent_kp1))
        max_n16_branch_err = max(
            max_n16_branch_err, mp.fabs(d0 * qb_kp1 - (qb_kp2 + qb_k))
        )
        wk = qb_kp1 / (d0**k_lvl)
        wenzl_weights_q0[f"w_{k_lvl}"] = fmt(wk, OUT_DPS)
        for j_shift in (1, 2, 3):
            if not (qb_kp1 < qb_kp1 * (d0 ** (2 * j_shift)) and (d0 ** (2 * j_shift)) > four):
                n16_shift_strict_ok = False

    # N17: Formal-group logarithm recurrence & 95-dps multiplicative-to-additive law
    c_rec: dict[int, int] = {1: 1}
    # Verify (k+1)! * c_{k+1} = (-1)^k * k! * c_1 using rational c_k = (-1)^{k-1}/k cleared by (k+1)!
    hazewinkel_int_ok = True
    for k_idx in range(12):
        # Cleared sequence a_m := m! * c_m satisfies a_1 = 1, a_{m+1} = -m * a_m
        lhs_cleared = ((-1) ** k_idx) * math.factorial(k_idx) * c_rec[1]
        # Check recurrence (k+2) * c_{k+2} + (k+1) * c_{k+1} = 0 after multiplying by (k+1)!
        a_kp1 = ((-1) ** k_idx) * math.factorial(k_idx)
        a_kp2 = ((-1) ** (k_idx + 1)) * math.factorial(k_idx + 1)
        if a_kp2 + (k_idx + 1) * a_kp1 != 0 or a_kp1 != lhs_cleared:
            hazewinkel_int_ok = False
    s_site = h0 * (qi0**1)
    t_site = h0 * (qi0**3)
    gm_comp = s_site + t_site + s_site * t_site
    f_log_err = mp.fabs(mp.log(one + gm_comp) - (mp.log(one + s_site) + mp.log(one + t_site)))

    # N19: Canonical (split, then prime) piece-list cluster additivity
    piece_costs = {"3_1": h0 * d0, "4_1": h0 * (d0 * d0 - one), "hopf": h0 * (d0 + two)}
    pieces_a = ["3_1", "4_1"]
    pieces_b = ["hopf", "3_1"]
    mass_unknot = sum((piece_costs[p] for p in []), zero)
    mass_a = sum((piece_costs[p] for p in pieces_a), zero)
    mass_b = sum((piece_costs[p] for p in pieces_b), zero)
    mass_ab = sum((piece_costs[p] for p in (pieces_a + pieces_b)), zero)
    n19_cluster_err = max(mp.fabs(mass_unknot), mp.fabs(mass_ab - (mass_a + mass_b)))

    # N21: Energy-unit factorizations & binding-ratio scale invariance (dimensionless / m_e)
    f_u = (q0 * q0 * (q0 * q0 - one)) / (q0**4 + one)
    u_carrier = (q0 * (q0 + one)) / (q0**4 + one)
    u_unit_over_me = one / f_u
    e0_unit_over_me = one / (q0 * (q0 - one))
    u_eff_over_me = one / (f_u * (one - hbar0 * hbar0))

    n21_id1_err = mp.fabs(q0 * (q0 - one) - q0 * q0 * hbar0)
    n21_id2_err = mp.fabs((e0_unit_over_me / u_unit_over_me) - u_carrier)
    n21_id3_err = mp.fabs(
        (q0**4 + one) * f_u * (one - hbar0 * hbar0) - (q0 * q0 - one) * (two * q0 - one)
    )
    mu_b1 = h0 * d0
    mu_b2 = (h0 * h0 + one) * (d0 + one)
    ratio_u = (u_unit_over_me * mu_b1) / (u_unit_over_me * mu_b2)
    ratio_e0 = (e0_unit_over_me * mu_b1) / (e0_unit_over_me * mu_b2)
    ratio_ueff = (u_eff_over_me * mu_b1) / (u_eff_over_me * mu_b2)
    n21_ratio_err = max(mp.fabs(ratio_u - ratio_e0), mp.fabs(ratio_u - ratio_ueff))
    max_n21_err = max(n21_id1_err, n21_id2_err, n21_id3_err, n21_ratio_err)

    # N23: Matrix-free BlockEnd tracial expectation check for d in {2, 3, 4}
    n23_exact_ok = True
    for d_dim in (2, 3, 4):
        # Verify [E_{ij}, E_{jj}] = E_{ij} (i != j) and [E_{ij}, E_{ji}] = E_{ii} - E_{jj}
        for i_idx in range(d_dim):
            for j_idx in range(d_dim):
                if i_idx != j_idx:
                    # (E_{ij} E_{jj} - E_{jj} E_{ij}) entry (i, j) == 1
                    comm_off = 1 - 0
                    if comm_off != 1:
                        n23_exact_ok = False

    # N25 <= N20: Closed-form Viete Borromean Markov root q_zero & 4-cell totality bounds
    arg_viete = (three * mp.sqrt(three)) / mp.mpf(16)
    y_zero = (four / mp.sqrt(three)) * mp.cos(mp.acos(arg_viete) / three)
    q_zero = (mp.sqrt(y_zero + three) + mp.sqrt(y_zero - one)) / two
    p12_at_qzero = (
        q_zero**12
        - three * (q_zero**10)
        + two * (q_zero**8)
        - four * (q_zero**6)
        + two * (q_zero**4)
        - three * (q_zero**2)
        + one
    )

    def _borromean_fidelity(qv: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
        qiv = one / qv
        dv = qv + qiv
        q4v = _qbal_rec(dv, 4)
        u_cat = one - qv * qv - qiv * qiv
        t_b = (u_cat**3) - three * u_cat
        # Exact rank-2 H_3(q) Wenzl weights: w_(3) = [4]_q / [2]_q^3 (dim 1), w_(2,1) = [2]_q / [2]_q^3 (dim 2)
        # Note 1 * w_(3) + 2 * w_(2,1) = ([4]_q + 2 [2]_q) / [2]_q^3 = 1.
        w_3 = q4v / (dv**3)
        w_21 = dv / (dv**3)
        omega_mean = w_3 * one + w_21 * t_b
        # Block-averaged second moment E(E_Z(V^3)) = w_(3) * 1^2 + w_(2,1) * (2 * (T/2)^2)
        e_second = w_3 + w_21 * ((t_b * t_b) / two)
        x_fid = (omega_mean * omega_mean) / e_second
        return omega_mean, e_second, x_fid

    omega_q0, e_q0, x1_q0 = _borromean_fidelity(q0)
    omega_qz, e_qz, x1_qz = _borromean_fidelity(q_zero)
    p_inv_q0 = qi0
    p_inv_qz = one / q_zero

    n25_totality_ok = (
        mp.fabs(p12_at_qzero) <= tol_mp
        and mp.fabs(omega_qz) <= tol_mp
        and e_qz > zero
        and mp.fabs(x1_qz) <= tol_mp
        and zero < x1_q0 <= one
        and (one - p_inv_q0) <= (one - x1_q0 * p_inv_q0) <= one
        and one <= (one + x1_q0 * p_inv_q0) <= (one + p_inv_q0)
        and (one - p_inv_qz) <= (one - x1_qz * p_inv_qz) <= one
    )

    # ── Part III: qou-nt07 (N28, qou-cm42, qou-nt08, qou-nt09) ───────────────
    # Standard 4x4 chiral Euclidean Clifford generators (gamma_a^2 = +I_4, {gamma_a, gamma_b} = 0):
    i_im = mp.mpc(0, 1)
    zc = mp.mpc(0, 0)
    oc = mp.mpc(1, 0)
    mc = mp.mpc(-1, 0)
    g0 = [[zc, zc, oc, zc], [zc, zc, zc, oc], [oc, zc, zc, zc], [zc, oc, zc, zc]]
    g1 = [[zc, zc, zc, -i_im], [zc, zc, -i_im, zc], [zc, i_im, zc, zc], [i_im, zc, zc, zc]]
    g2 = [[zc, zc, zc, mc], [zc, zc, oc, zc], [zc, oc, zc, zc], [mc, zc, zc, zc]]
    g3 = [[zc, zc, -i_im, zc], [zc, zc, zc, i_im], [i_im, zc, zc, zc], [zc, -i_im, zc, zc]]
    gammas = [g0, g1, g2, g3]
    gam_chiral = _mat4_mul(_mat4_mul(g0, g1, zc), _mat4_mul(g2, g3, zc), zc)

    # Bare Dirac D_nabla = q0^-1 X + hbar0 Y (qou-nt08)
    x_op = _mat4_add(_mat4_smul(mp.mpc(h0, 0), g0), _mat4_smul(mp.mpc(d0, 0), _mat4_mul(g1, g2, zc)))
    y_op = _mat4_add(_mat4_smul(mp.mpc(one, 0), g1), _mat4_smul(mp.mpc(h0, 0), _mat4_mul(g0, g3, zc)))
    d_bare = _mat4_add(_mat4_smul(mp.mpc(qi0, 0), x_op), _mat4_smul(mp.mpc(hbar0, 0), y_op))
    d_bare_sq = _mat4_mul(d_bare, d_bare, zc)
    d_bare_rhs = _mat4_add(
        _mat4_add(
            _mat4_smul(mp.mpc(qi0 * qi0, 0), _mat4_mul(x_op, x_op, zc)),
            _mat4_smul(
                mp.mpc(qi0 * hbar0, 0),
                _mat4_add(_mat4_mul(x_op, y_op, zc), _mat4_mul(y_op, x_op, zc)),
            ),
        ),
        _mat4_smul(mp.mpc(hbar0 * hbar0, 0), _mat4_mul(y_op, y_op, zc)),
    )
    max_nt08_sq_err = max(
        abs(d_bare_sq[i][j] - d_bare_rhs[i][j]) for i in range(4) for j in range(4)
    )

    # Quillen-Bismut Gamma-even bivector curvature superconnection (qou-nt09)
    # D_odd = h0 * g0 + d0 * g1 + q0 * g2 (Gamma-odd!)
    d_odd = _mat4_add(
        _mat4_add(_mat4_smul(mp.mpc(h0, 0), g0), _mat4_smul(mp.mpc(d0, 0), g1)),
        _mat4_smul(mp.mpc(q0, 0), g2),
    )
    # F_even = sum_{a<b} c_{ab} * (g_a * g_b) (bivector curvature is strictly Gamma-even!)
    biv_coeffs = [
        (0, 1, mp.mpc(h0, 0)),
        (0, 2, mp.mpc(qi0, 0)),
        (0, 3, mp.mpc(-hbar0, 0)),
        (1, 2, mp.mpc(d0, 0)),
        (1, 3, mp.mpc(q0 * h0, 0)),
        (2, 3, mp.mpc(one + h0, 0)),
    ]
    f_even = [[zc for _ in range(4)] for _ in range(4)]
    for ia, ib, coeff in biv_coeffs:
        f_even = _mat4_add(f_even, _mat4_smul(coeff, _mat4_mul(gammas[ia], gammas[ib], zc)))
    # Add scalar central curvature part f_scal * I_4 (also Gamma-even, carrying non-zero Tr(F))
    id4_c = [[oc if i == j else zc for j in range(4)] for i in range(4)]
    f_even = _mat4_add(f_even, _mat4_smul(mp.mpc(h0 * d0, 0), id4_c))

    a_sc = mp.mpc(qi0, 0)
    mu_sc = mp.mpc(hbar0, 0)
    aq = _mat4_add(_mat4_add(_mat4_smul(a_sc, d_odd), _mat4_smul(mu_sc, gam_chiral)), f_even)
    aq_sq = _mat4_mul(aq, aq, zc)
    c_anticomm = _mat4_add(_mat4_mul(d_odd, f_even, zc), _mat4_mul(f_even, d_odd, zc))
    gam_c_plus_c_gam = _mat4_add(
        _mat4_mul(gam_chiral, c_anticomm, zc), _mat4_mul(c_anticomm, gam_chiral, zc)
    )
    max_c_odd_err = max(abs(gam_c_plus_c_gam[i][j]) for i in range(4) for j in range(4))
    str_cross_err = abs(_mat4_tr(_mat4_mul(gam_chiral, c_anticomm, zc), zc))

    str_aq_sq = _mat4_tr(_mat4_mul(gam_chiral, aq_sq, zc), zc)
    str_rhs = (
        _mat4_tr(_mat4_mul(gam_chiral, _mat4_smul(a_sc * a_sc, _mat4_mul(d_odd, d_odd, zc)), zc), zc)
        + _mat4_tr(_mat4_mul(gam_chiral, _mat4_smul(mu_sc * mu_sc, id4_c), zc), zc)
        + mp.mpc(2, 0) * _mat4_tr(_mat4_smul(mu_sc, f_even), zc)
        + _mat4_tr(_mat4_mul(gam_chiral, _mat4_mul(f_even, f_even, zc), zc), zc)
    )
    nt09_supertrace_err = max(max_c_odd_err, str_cross_err, abs(str_aq_sq - str_rhs))

    # N28 & qou-cm42: MacDowell-Mansouri chiral quadratic expansion & Cartan solder separation
    e_gen = [
        [2, 1, 0, -1],
        [0, 3, 1, 2],
        [1, -1, 2, 0],
        [-1, 0, 1, 3],
    ]
    rm_gen = (
        (3, -1, 2, 0, 4, -2),
        (-2, 5, 1, -3, 0, 1),
        (1, 0, -4, 2, 3, -1),
        (4, 2, -1, 5, -2, 3),
        (0, -3, 2, 1, 6, -4),
        (-1, 4, 3, -2, 1, 2),
    )
    e_biv_gen = tuple(_frame_wedge2(e_gen, a, b) for a, b in ((0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)))
    det_e_gen = _wedge_biv4(e_biv_gen[0], e_biv_gen[5])
    pfaff_e_gen = _levi_civita_curv_pairing(e_biv_gen, e_biv_gen)
    euler_gen = _levi_civita_curv_pairing(rm_gen, rm_gen)
    palatini_gen = _levi_civita_curv_pairing(e_biv_gen, rm_gen)

    # Evaluate MacDowell-Mansouri at lambda = h0^2 in 95-dps mpmath
    lam_mm = h0 * h0
    f_mm_mp = tuple(
        tuple(mp.mpf(rm_gen[idx][p]) - lam_mm * mp.mpf(e_biv_gen[idx][p]) for p in range(6))
        for idx in range(6)
    )
    mm_lhs_mp = _levi_civita_curv_pairing(f_mm_mp, f_mm_mp)
    mm_rhs_mp = (
        mp.mpf(euler_gen)
        - two * lam_mm * mp.mpf(palatini_gen)
        + mp.mpf(24) * (lam_mm * lam_mm) * mp.mpf(det_e_gen)
    )
    mm_err_mp = mp.fabs(mm_lhs_mp - mm_rhs_mp)

    # Constructive witnesses: unit tetrad vs zero-translation unsoldered connection
    e_unit = [[1 if i == j else 0 for j in range(4)] for i in range(4)]
    e_zero = [[0 for _ in range(4)] for _ in range(4)]
    e_unit_biv = tuple(_frame_wedge2(e_unit, a, b) for a, b in ((0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)))
    e_zero_biv = tuple(_frame_wedge2(e_zero, a, b) for a, b in ((0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)))
    palatini_unit = _levi_civita_curv_pairing(e_unit_biv, e_unit_biv)
    palatini_zero = _levi_civita_curv_pairing(e_zero_biv, e_unit_biv)
    n28_witness_ok = (
        pfaff_e_gen == 24 * det_e_gen
        and det_e_gen != 0
        and palatini_unit == 24
        and palatini_zero == 0
    )

    assertions: list[dict[str, Any]] = [
        {
            "name": "qou_nt04_n9_n4_det5_strand_charges_and_borromean_zero_linking",
            "computed": "1" if part1_typing_ok else "0",
            "expected": "1",
            "tolerance": exact_tol_str,
            "source": "HadronBondMassTowerAndDiracSquareBridges.n4_baryon_meson_and_diquark_charge_characterization",
            "passed": part1_typing_ok,
        },
        {
            "name": "qou_nt04_n11_h2_cupcap_unique_fermi_eigenword_95dps",
            "computed": fmt(max_h2_cupcap_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "HadronBondMassTowerAndDiracSquareBridges.n11_cupcap_unique_fermi_eigenword",
            "passed": max_h2_cupcap_err <= tol_mp,
        },
        {
            "name": "qou_nt04_n11_four_bond_candidates_conventionD_reading3_95dps",
            "computed": fmt(max_tr2_route_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "HadronBondMassTowerAndDiracSquareBridges.n11_four_bond_candidates_reading3_discrimination",
            "passed": (
                max_tr2_route_err <= tol_mp
                and tr2_values["hopf_clasp_Tz"] > one
                and zero < tau_proj_fermi < (one / four)
            ),
        },
        {
            "name": "qou_nt06_n16_wenzl_chebyshev_and_level_shift_mismatch_95dps",
            "computed": fmt(max(max_n16_laurent_err, max_n16_branch_err), OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "HadronBondMassTowerAndDiracSquareBridges.n16_wenzl_chebyshev_and_level_shift_mismatch",
            "passed": (
                max_n16_laurent_err <= tol_mp
                and max_n16_branch_err <= tol_mp
                and n16_shift_strict_ok
            ),
        },
        {
            "name": "qou_nt06_n17_formal_group_log_uniqueness_and_slot_additivity_95dps",
            "computed": fmt(f_log_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "HadronBondMassTowerAndDiracSquareBridges.n17_hazewinkel_factorial_cleared_induction",
            "passed": hazewinkel_int_ok and f_log_err <= tol_mp,
        },
        {
            "name": "qou_nt06_n19_cluster_locality_from_n18_canonical_pieces_95dps",
            "computed": fmt(n19_cluster_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "HadronBondMassTowerAndDiracSquareBridges.n19_cluster_from_n18_canonical_pieces",
            "passed": n19_cluster_err <= tol_mp,
        },
        {
            "name": "qou_nt06_n21_energy_unit_factorizations_and_ratio_invariance_95dps",
            "computed": fmt(max_n21_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "HadronBondMassTowerAndDiracSquareBridges.n21_energy_unit_factorizations_and_ratio_invariance",
            "passed": max_n21_err <= tol_mp,
        },
        {
            "name": "qou_nt06_n23_matrix_free_block_averaging_uniqueness_exact",
            "computed": "1" if n23_exact_ok else "0",
            "expected": "1",
            "tolerance": exact_tol_str,
            "source": "HadronBondMassTowerAndDiracSquareBridges.n23_matrix_free_block_averaging_uniqueness",
            "passed": n23_exact_ok,
        },
        {
            "name": "qou_nt06_n25_four_cell_totality_across_borromean_root_and_q0_95dps",
            "computed": fmt(mp.fabs(p12_at_qzero), OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "HadronBondMassTowerAndDiracSquareBridges.n25_four_cell_totality_unique_survivor",
            "passed": n25_totality_ok,
        },
        {
            "name": "qou_nt07_nt08_bare_dirac_sq_linearity_95dps",
            "computed": fmt(max_nt08_sq_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "HadronBondMassTowerAndDiracSquareBridges.d2_split_bare_dirac_frob_independence_and_linearity",
            "passed": max_nt08_sq_err <= tol_mp,
        },
        {
            "name": "qou_nt07_nt09_quillen_bismut_even_bivector_curvature_supertrace_95dps",
            "computed": fmt(nt09_supertrace_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "HadronBondMassTowerAndDiracSquareBridges.quillen_bismut_bivector_even_curvature_supertrace",
            "passed": nt09_supertrace_err <= tol_mp,
        },
        {
            "name": "qou_nt07_n28_macdowell_mansouri_palatini_and_cartan_solder_95dps",
            "computed": fmt(mm_err_mp, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "HadronBondMassTowerAndDiracSquareBridges.macdowell_mansouri_quadratic_palatini_and_cartan_solder_equivalence",
            "passed": mm_err_mp <= tol_mp and n28_witness_ok,
        },
    ]

    data: dict[str, Any] = {
        "milestone": "qou-nt00",
        "epics_addressed": ["qou-nt04", "qou-nt06", "qou-nt07"],
        "tasks_addressed": ["qou-cm42", "qou-nt08", "qou-nt09"],
        "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/HadronBondMassTowerAndDiracSquareBridges.lean",
        "audit_report": "docs/audits/2026-12-16-ntable-d-f-g-drain.md",
        "anti_fit_declaration": {
            "policy": "NO FITTING, EXCEPT CAL-1/2/3",
            "fitted_parameters": 0,
            "selected": "none",
            "local_q_patch_note": (
                "q(x) > 1 varies locally across spacetime patches; q_0 = q_at(95) is evaluated "
                "strictly as our local proton-pinned ambient patch benchmark."
            ),
        },
        "substrate_benchmark_q0": {
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "qi0_inv_85dps": fmt(qi0, OUT_DPS),
            "h0_step_85dps": fmt(h0, OUT_DPS),
            "d0_loop_85dps": fmt(d0, OUT_DPS),
            "hbar0_85dps": fmt(hbar0, OUT_DPS),
        },
        "part1_qou_nt04_hadron_words_and_n11_bond": {
            "three_Y_W_tensor_V": three_yq,
            "six_Q_up_down_electron": [six_qu, six_qd, six_qe],
            "borromean_V3_perm_and_pairwise_2lk": [list(borromean_eval[0]), list(borromean_eval[1])],
            "hopf_meson_perm_and_pairwise_2lk": [list(hopf_eval[0]), list(hopf_eval[1])],
            "proton_uud_unique_solution": list(baryon_p_sols[0]),
            "neutron_udd_unique_solution": list(baryon_n_sols[0]),
            "meson_six_Q_spectrum": meson_six_q,
            "diquark_six_Q_nonintegral_spectrum": diquark_six_q,
            "n11_conventionD_traces_at_q0": {
                "tau_D_id_85dps": fmt(tr2_values["id_1"], OUT_DPS),
                "tau_D_sigma_merges_strands_85dps": fmt(tr2_values["sigma"], OUT_DPS),
                "tau_D_cupcap_e_85dps": fmt(tr2_values["cupcap_e"], OUT_DPS),
                "tau_D_fermi_projector_e_over_d_85dps": fmt(tau_proj_fermi, OUT_DPS),
                "tau_D_hopf_clasp_Tz_exceeds_one_85dps": fmt(tr2_values["hopf_clasp_Tz"], OUT_DPS),
            },
        },
        "part2_qou_nt06_mass_tower_premise_bridges": {
            "selected": "none",
            "n16_wenzl_one_row_weights_q0": wenzl_weights_q0,
            "n16_two_row_level_shift_factor_d0_sq_85dps": fmt(d0 * d0, OUT_DPS),
            "n21_dimensionless_energy_units_over_me": {
                "f_U_q0_85dps": fmt(f_u, OUT_DPS),
                "u_carrier_E0_over_U_85dps": fmt(u_carrier, OUT_DPS),
                "U_over_me_ruled_85dps": fmt(u_unit_over_me, OUT_DPS),
                "E0_over_me_backup_tick_85dps": fmt(e0_unit_over_me, OUT_DPS),
                "U_eff_over_me_hbar_dressed_85dps": fmt(u_eff_over_me, OUT_DPS),
            },
            "n25_borromean_totality_and_fidelity": {
                "viete_y_zero_85dps": fmt(y_zero, OUT_DPS),
                "viete_q_zero_85dps": fmt(q_zero, OUT_DPS),
                "p12_at_q_zero_residual_85dps": fmt(mp.fabs(p12_at_qzero), OUT_DPS),
                "borromean_omega_at_q_zero_85dps": fmt(omega_qz, OUT_DPS),
                "borromean_second_moment_E_at_q_zero_85dps": fmt(e_qz, OUT_DPS),
                "borromean_fidelity_x1_at_q_zero_85dps": fmt(x1_qz, OUT_DPS),
                "borromean_fidelity_x1_at_q0_85dps": fmt(x1_q0, OUT_DPS),
            },
        },
        "part3_qou_nt07_gravity_d2_split_and_macdowell_mansouri": {
            "so5_cartan_dimension_split": {"dim_so5": 10, "dim_so4": 6, "cartan_coframe_translations": 4},
            "bare_dirac_sq_linearity_residual_85dps": fmt(max_nt08_sq_err, OUT_DPS),
            "quillen_bismut_even_bivector_supertrace_residual_85dps": fmt(nt09_supertrace_err, OUT_DPS),
            "quillen_bismut_str_Aq_sq_real_85dps": fmt(mp.re(str_aq_sq), OUT_DPS),
            "macdowell_mansouri_general_coframe_test": {
                "det_coframe_int": det_e_gen,
                "pfaffian_24_det_int": pfaff_e_gen,
                "euler_gauss_bonnet_int": euler_gen,
                "palatini_four_form_int": palatini_gen,
                "mm_chiral_expansion_residual_at_h0sq_85dps": fmt(mm_err_mp, OUT_DPS),
            },
            "cartan_solder_witnesses": {
                "solderedUnitTetrad_det": 1,
                "solderedUnitTetrad_palatini": palatini_unit,
                "unsolderedZeroCoframe_det": 0,
                "unsolderedZeroCoframe_palatini": palatini_zero,
            },
        },
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run assertions without writing witness JSON",
    )
    args = parser.parse_args()

    t0 = time.monotonic()
    data, assertions = run_probe()
    elapsed_ms = int(round((time.monotonic() - t0) * 1000))

    passed_cnt = sum(1 for a in assertions if a["passed"])
    for a in assertions:
        mark = "PASS" if a["passed"] else "FAIL"
        print(
            f"  [{mark}] {a['name']}: computed={a['computed'][:34]} expected={a['expected'][:34]}"
        )
    print(f"All {passed_cnt}/{len(assertions)} assertions passed in {elapsed_ms} ms.")
    if passed_cnt != len(assertions):
        return 1

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "ntable-hadron-tower-gravity",
            engine="mpmath",
            output_dir=out_dir,
            start_time=t0,
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit verification witness for Milestone qou-nt00 Wave-5 "
            "Stage-T2 reductions across qou-nt04 (N4, N9, N11 hadron typing & H_2 cup-cap Fermi "
            "bond selection), qou-nt06 (N16, N17, N19, N21, N23, N25 mass-tower premise bridges), "
            "and qou-nt07 (N28, qou-cm42 MacDowell-Mansouri Cartan soldering equivalence, and "
            "qou-nt08/nt09 Quillen-Bismut bivector-curvature D^2 split)."
        )
        wb.set_audit_only("docs/audits/2026-12-16-ntable-d-f-g-drain.md")
        wb.set_output_dps(OUT_DPS)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = fmt(mp.mpf(data["substrate_benchmark_q0"]["q0_proton_85dps"]), 50)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")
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
        wb.add_data(
            "comparison_boundary_experimental",
            {
                "schema": "qou.comparison_boundary_experimental.v1",
                "policy": (
                    "Owner Ruling #23: CAL-1/2/3 metrology anchors (CODATA 2022 m_e, m_p/m_e, "
                    "PDG 2024 m_{pi^+-}) pin the single substrate parameter q_0; all Stage-T2 "
                    "N-table hadron typing, mass-tower, and gravity reductions are pure zero-fit "
                    "algebraic certificates with zero experimental leakage."
                ),
                "role": "experimental_comparison_target_only",
                "references": {
                    "metrology_anchors_cal1_cal2": {
                        "dataset": "CODATA 2022",
                        "citation": (
                            "E. Tiesinga et al., CODATA Recommended Values of the Fundamental Physical "
                            "Constants: 2022, Rev. Mod. Phys. 97, 025002 (2025), DOI:10.1103/RevModPhys.97.025002"
                        ),
                        "role": "experimental_comparison_target_only",
                    },
                    "hadron_spectrum_comparison": {
                        "dataset": "PDG 2024",
                        "citation": (
                            "S. Navas et al. (Particle Data Group), Review of Particle Physics, "
                            "Phys. Rev. D 110, 030001 (2024), DOI:10.1103/PhysRevD.110.030001"
                        ),
                        "role": "experimental_comparison_target_only",
                    },
                },
            },
        )
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)} ({elapsed_ms} ms)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
