#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned zero-fit evaluation of cleared sl_N/N=3 Casimir-beta0 invariants, symbolic + 85-dps Fano 7=1+3+3bar colour-volume & Jimbo coproduct intertwining, and q-Chebyshev O(h_0^2) second-order GMO and decuplet curvature discriminators against PDG 2024 light-hadron multiplets.
"""85-dps proton-pinned zero-fit probe for the Eightfold Way derivation-gap drain
(`qou-0wfc`, `qou-cb3r`, `qou-8pl2` under Epic `qou-8lxd`).

Companion Stage-T2 Lean 4 modules (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 Matrix`, `0 Classical`, `0 [Field]`, `0 R/C`):
  1. `folio/quantum-observable-universe/lean/QOU/EightfoldWay/CasimirBetaZeroAndFanoColourBridge.lean`
  2. `folio/quantum-observable-universe/lean/QOU/EightfoldWay/CrossingEnergySecondOrderDiscriminator.lean`

Strict precision & anti-fit discipline (`NO FITTING, EXCEPT CAL-1/2/3`):
  - Working precision: `WORK_DPS = 95`, serialized at `OUT_DPS = 85` (`set_compute_dps(95)` at import).
  - Anchor: proton-pinned `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`).
  - `fitted_parameters = 0`, `selected = "none"`.
  - All PDG 2024 validation masses read directly from `qou_substrate.library` (`entry="pdg-2024"`),
    recorded at their exact quoted significant digits (`0` short-decimal binary padding, `0` float64).
  - Honest scope-(a) reporting where single-coupling / equal-coupling candidates miss in sign or ratio.
"""
from __future__ import annotations

import argparse
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

WORK_DPS = 95
OUT_DPS = 85

from qou_substrate.precision import fmt, fmt_datum, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

import _path_bridge  # noqa: E402, F401
import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate import library  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _qcheb(k: int, q: mp.mpf) -> mp.mpf:
    """Balanced q-Chebyshev ladder [k]_q via exact recurrence [0]=0, [1]=1, [k+2]=d*[k+1]-[k]."""
    if k == 0:
        return mp.mpf(0)
    if k == 1:
        return mp.mpf(1)
    d = q + mp.mpf(1) / q
    prev2 = mp.mpf(0)
    prev1 = mp.mpf(1)
    for _ in range(2, k + 1):
        curr = d * prev1 - prev2
        prev2, prev1 = prev1, curr
    return prev1


def _sig_count(num_str: str) -> int:
    """Count significant decimal digits in an exact library decimal string."""
    cleaned = num_str.strip().lstrip("+-")
    if "e" in cleaned.lower():
        cleaned = cleaned.lower().split("e")[0]
    digits = cleaned.replace(".", "").lstrip("0")
    return max(len(digits), 1)


def _fmt_exp_combo(val: mp.mpf, sig: int = 9) -> str:
    """Format a pure experimental mass combination at honest measurement precision (zero fake 85-dps padding)."""
    return fmt_datum(val, sig)


def _audit_casimir_and_beta0() -> dict[str, Any]:
    """Symbolic & integer verification of qou-0wfc theorems in CasimirBetaZeroAndFanoColourBridge.lean."""
    n_sym, nf_sym, gwp_sym = sp.symbols("N N_f g_GWP")
    six_choose_3 = n_sym * (n_sym - 1) * (n_sym - 2)
    vol_factor_residual = sp.expand(six_choose_3 - 6 - (n_sym - 3) * (n_sym**2 + 2))

    sl_dim = n_sym**2 - 1
    two_n_cf = n_sym**2 - 1
    c_a = n_sym
    univ_ratio_residual = sp.expand(n_sym * two_n_cf - sl_dim * c_a)

    n_c2_sym2 = (n_sym - 1) * (n_sym + 2)
    n_c2_alt2 = (n_sym + 1) * (n_sym - 2)
    alt2_duality_residual = sp.expand(2 * n_c2_alt2 - two_n_cf - (n_sym - 3) * (n_sym + 1))

    three_b0_general = gwp_sym * c_a - 2 * 1 * nf_sym
    three_b0_su3 = sp.expand(three_b0_general.subs({n_sym: 3, gwp_sym: 11}))
    six_ew_vev_b0_su3 = sp.expand(-22 * 3 + 2 * (2 * nf_sym) + 0)
    ew_vev_sign_bridge_residual = sp.expand(six_ew_vev_b0_su3 + 2 * three_b0_su3)

    nf_table = {str(nf): int(33 - 2 * nf) for nf in (0, 3, 4, 5, 6, 16, 17)}
    af_holds_0_to_16 = all((33 - 2 * nf) > 0 for nf in range(0, 17))
    af_fails_at_17 = (33 - 2 * 17) < 0

    all_exact = (
        vol_factor_residual == 0
        and univ_ratio_residual == 0
        and alt2_duality_residual == 0
        and ew_vev_sign_bridge_residual == 0
        and int(n_c2_sym2.subs(n_sym, 3)) == 10
        and int(n_c2_alt2.subs(n_sym, 3)) == 4
        and nf_table["6"] == 21
        and af_holds_0_to_16
        and af_fails_at_17
    )

    return {
        "n34_volume_factorization_exact": vol_factor_residual == 0,
        "universal_casimir_ratio_2N2_CF_eq_N2m1_CA_exact": univ_ratio_residual == 0,
        "two_strand_alt2_matches_fund_iff_N_eq_3_exact": alt2_duality_residual == 0,
        "n3_invariants_cleared": {
            "dim_sl3": 8,
            "two_N_CF": 8,
            "three_CF": 4,
            "C_A": 3,
            "two_T_F": 1,
            "three_C2_Sym2_6": int(n_c2_sym2.subs(n_sym, 3)),
            "three_C2_Alt2_3bar": int(n_c2_alt2.subs(n_sym, 3)),
        },
        "three_beta0_table_by_Nf": nf_table,
        "ewVevGaps_six_b0_at_Nf6": int(six_ew_vev_b0_su3.subs(nf_sym, 6)),
        "ewVevGaps_six_b0_su2_sm": int(-22 * 2 + 2 * 12 + 1),
        "asymptotic_freedom_exact_window_Nf_0_to_16": af_holds_0_to_16 and af_fails_at_17,
        "provenance_split": {
            "derived_from_N34_and_2strand_representation": [
                "N = 3 (from N(N-1)(N-2) = 6)",
                "dim(sl_3) = 8",
                "3 * C_F = 4 (C_F = 4/3)",
                "C_A = 3 (from (N^2 - 1) C_A = 2 N^2 C_F)",
                "2 * T_F = 1 (T_F = 1/2)",
            ],
            "imported_4d_qft_premise": "g_GWP = 11 in 3*b_0 = 11*C_A - 4*T_F*N_f (Gross-Wilczek-Politzer 1973 4D gauge loop)",
        },
        "all_exact": all_exact,
    }


def _fano_cross_sym(u: list[Any], v: list[Any]) -> list[Any]:
    """7D Baez cyclic Fano cross product matching CasimirBetaZeroAndFanoColourBridge.fanoCross."""
    return [
        (u[1] * v[3] - u[3] * v[1]) + (u[4] * v[5] - u[5] * v[4]) + (u[2] * v[6] - u[6] * v[2]),
        (u[3] * v[0] - u[0] * v[3]) + (u[2] * v[4] - u[4] * v[2]) + (u[5] * v[6] - u[6] * v[5]),
        (u[4] * v[1] - u[1] * v[4]) + (u[3] * v[5] - u[5] * v[3]) + (u[6] * v[0] - u[0] * v[6]),
        (u[0] * v[1] - u[1] * v[0]) + (u[5] * v[2] - u[2] * v[5]) + (u[4] * v[6] - u[6] * v[4]),
        (u[1] * v[2] - u[2] * v[1]) + (u[6] * v[3] - u[3] * v[6]) + (u[5] * v[0] - u[0] * v[5]),
        (u[2] * v[3] - u[3] * v[2]) + (u[0] * v[4] - u[4] * v[0]) + (u[6] * v[1] - u[1] * v[6]),
        (u[3] * v[4] - u[4] * v[3]) + (u[1] * v[5] - u[5] * v[1]) + (u[0] * v[2] - u[2] * v[0]),
    ]


def _audit_fano_and_jimbo_bridge(q0: mp.mpf) -> dict[str, Any]:
    """Symbolic & 85-dps verification of qou-cb3r theorems in CasimirBetaZeroAndFanoColourBridge.lean."""
    u_vars = [sp.Integer(0)] + list(sp.symbols("u1:7"))
    v_vars = [sp.Integer(0)] + list(sp.symbols("v1:7"))
    w_vars = [sp.Integer(0)] + list(sp.symbols("w1:7"))
    e0 = [sp.Integer(1)] + [sp.Integer(0)] * 6
    im = sp.I

    j0_u = _fano_cross_sym(e0, u_vars)
    j0_sq_u = _fano_cross_sym(e0, j0_u)
    j0_sq_minus_id_exact = all(sp.expand(j0_sq_u[k] + u_vars[k]) == 0 for k in range(1, 7)) and (
        sp.expand(j0_u[0]) == 0
    )

    def holo(vec: list[Any]) -> list[Any]:
        return [vec[1] + im * vec[3], vec[2] + im * vec[6], vec[4] + im * vec[5]]

    def antiholo(vec: list[Any]) -> list[Any]:
        return [vec[1] - im * vec[3], vec[2] - im * vec[6], vec[4] - im * vec[5]]

    holo_eigen_exact = all(
        sp.expand(holo(j0_u)[c] - im * holo(u_vars)[c]) == 0 for c in range(3)
    )
    antiholo_eigen_exact = all(
        sp.expand(antiholo(j0_u)[c] + im * antiholo(u_vars)[c]) == 0 for c in range(3)
    )

    uv_cross = _fano_cross_sym(u_vars, v_vars)
    h_uv = holo(uv_cross)
    ah_u = antiholo(u_vars)
    ah_v = antiholo(v_vars)
    ah_w = antiholo(w_vars)

    ext_cross = [
        ah_u[1] * ah_v[2] - ah_u[2] * ah_v[1],
        ah_u[2] * ah_v[0] - ah_u[0] * ah_v[2],
        ah_u[0] * ah_v[1] - ah_u[1] * ah_v[0],
    ]
    residual_cross_exact = all(sp.expand(h_uv[c] - ext_cross[c]) == 0 for c in range(3))

    det3_wuv = (
        ah_w[0] * (ah_u[1] * ah_v[2] - ah_u[2] * ah_v[1])
        - ah_w[1] * (ah_u[0] * ah_v[2] - ah_u[2] * ah_v[0])
        + ah_w[2] * (ah_u[0] * ah_v[1] - ah_u[1] * ah_v[0])
    )
    pairing_w_uv = ah_w[0] * h_uv[0] + ah_w[1] * h_uv[1] + ah_w[2] * h_uv[2]
    det3_volume_exact = sp.expand(pairing_w_uv - det3_wuv) == 0

    # Lie variation of det3 under generic 3x3 symbolic kernel A_{a,b}
    a_syms = [[sp.Symbol(f"A_{r}_{c}") for c in range(3)] for r in range(3)]
    x_s = list(sp.symbols("x0:3"))
    y_s = list(sp.symbols("y0:3"))
    z_s = list(sp.symbols("z0:3"))

    def apply_a(vec: list[Any]) -> list[Any]:
        return [sum(a_syms[r][c] * vec[c] for c in range(3)) for r in range(3)]

    def det3_fn(p1: list[Any], p2: list[Any], p3: list[Any]) -> Any:
        return (
            p1[0] * (p2[1] * p3[2] - p2[2] * p3[1])
            - p1[1] * (p2[0] * p3[2] - p2[2] * p3[0])
            + p1[2] * (p2[0] * p3[1] - p2[1] * p3[0])
        )

    tr_a = a_syms[0][0] + a_syms[1][1] + a_syms[2][2]
    lie_var_residual = sp.expand(
        det3_fn(apply_a(x_s), y_s, z_s)
        + det3_fn(x_s, apply_a(y_s), z_s)
        + det3_fn(x_s, y_s, apply_a(z_s))
        - tr_a * det3_fn(x_s, y_s, z_s)
    )
    lie_trace_exact = lie_var_residual == 0

    # 85-dps two-strand crossing commutator check at q0: primitive vs Jimbo deformed coproduct
    qi = mp.mpf(1) / q0
    pairs = [(a, b) for a in range(3) for b in range(3)]

    def r_entry(p: tuple[int, int], r: tuple[int, int]) -> mp.mpf:
        if p[0] == p[1]:
            return q0 if r == p else mp.mpf(0)
        if p[0] < p[1]:
            if r == p:
                return q0 - qi
            if r == (p[1], p[0]):
                return mp.mpf(1)
            return mp.mpf(0)
        return mp.mpf(1) if r == (p[1], p[0]) else mp.mpf(0)

    def prim_e0(p: tuple[int, int], r: tuple[int, int]) -> mp.mpf:
        t1 = mp.mpf(1) if (p[1] == r[1] and p[0] == 0 and r[0] == 1) else mp.mpf(0)
        t2 = mp.mpf(1) if (p[0] == r[0] and p[1] == 0 and r[1] == 1) else mp.mpf(0)
        return t1 + t2

    def jimbo_e(idx: int, p: tuple[int, int], r: tuple[int, int]) -> mp.mpf:
        t1 = mp.mpf(1) if (p[1] == r[1] and p[0] == idx and r[0] == idx + 1) else mp.mpf(0)
        k_diag = mp.mpf(0)
        if p[0] == r[0]:
            if p[0] == idx:
                k_diag = q0
            elif p[0] == idx + 1:
                k_diag = qi
            else:
                k_diag = mp.mpf(1)
        e2 = mp.mpf(1) if (p[1] == idx and r[1] == idx + 1) else mp.mpf(0)
        return t1 + k_diag * e2

    def max_comm_norm(op_fn: Any) -> mp.mpf:
        best = mp.mpf(0)
        for p in pairs:
            for r in pairs:
                lhs = mp.fsum(r_entry(p, m) * op_fn(m, r) for m in pairs)
                rhs = mp.fsum(op_fn(p, m) * r_entry(m, r) for m in pairs)
                diff = abs(lhs - rhs)
                if diff > best:
                    best = diff
        return best

    prim_comm_max = max_comm_norm(prim_e0)
    prim_obstruction_match = abs(prim_comm_max - (q0 - mp.mpf(1)))
    jimbo_e0_comm_max = max_comm_norm(lambda p, r: jimbo_e(0, p, r))
    jimbo_e1_comm_max = max_comm_norm(lambda p, r: jimbo_e(1, p, r))
    jimbo_max = max(jimbo_e0_comm_max, jimbo_e1_comm_max)

    return {
        "axis0_lines": [0, 4, 6],
        "residual_four_lines": [1, 2, 3, 5],
        "oriented_fano_pairs": [[1, 3], [2, 6], [4, 5]],
        "j0_sq_eq_minus_id_on_transverse_6": j0_sq_minus_id_exact,
        "holo_and_antiholo_j0_eigenspaces_exact": holo_eigen_exact and antiholo_eigen_exact,
        "four_residual_fano_lines_equal_exterior_cross3_exact": residual_cross_exact,
        "fano_associative_3form_equals_georgi_glashow_colourVol3_exact": det3_volume_exact,
        "lie_variation_of_colourVol3_equals_trace_mul_det3_exact": lie_trace_exact,
        "primitive_coproduct_commutator_max_norm_85dps": fmt(prim_comm_max, OUT_DPS),
        "primitive_obstruction_minus_q0_sub_1_residual_85dps": fmt(prim_obstruction_match, OUT_DPS),
        "jimbo_deformed_coproduct_commutator_max_norm_85dps": fmt(jimbo_max, OUT_DPS),
        "isolated_conj_sm_colour_stabilizer_premises": [
            "Coproduct deformation: two-strand tower colour intertwining requires Jimbo's q-deformed coproduct (Delta_q E_i = E_i x 1 + K_i x E_i); undeformed primitive Lie coproducts fail by exact norm |q_0 - 1|.",
            "Galois sign bit: selecting +i (level-1 triplet) vs -i (level-2 anti-triplet) in 6_R -> 3 + 3bar is an orientation identification not fixed by J_0^2 = -id alone.",
        ],
        "all_exact": (
            j0_sq_minus_id_exact
            and holo_eigen_exact
            and antiholo_eigen_exact
            and residual_cross_exact
            and det3_volume_exact
            and lie_trace_exact
            and prim_obstruction_match < mp.mpf("1e-88")
            and jimbo_max < mp.mpf("1e-88")
        ),
    }


def _audit_second_order_gmo_and_decuplet(q0: mp.mpf) -> dict[str, Any]:
    """85-dps evaluation of qou-8pl2 second-order discriminators against PDG 2024 hadron masses."""
    qi = mp.mpf(1) / q0
    h0 = q0 - qi
    d0 = q0 + qi
    h0_sq = h0**2
    d0_sub_2 = d0 - mp.mpf(2)

    # Verify universal unit-step and two-step q-Chebyshev curvature identities at 95 dps
    max_unit_curv_res = mp.mpf(0)
    max_twostep_curv_res = mp.mpf(0)
    for k in range(0, 7):
        res_u = abs(
            _qcheb(k + 2, q0) - mp.mpf(2) * _qcheb(k + 1, q0) + _qcheb(k, q0)
            - d0_sub_2 * _qcheb(k + 1, q0)
        )
        res_t = abs(
            _qcheb(k + 4, q0) - mp.mpf(2) * _qcheb(k + 2, q0) + _qcheb(k, q0)
            - h0_sq * _qcheb(k + 2, q0)
        )
        if res_u > max_unit_curv_res:
            max_unit_curv_res = res_u
        if res_t > max_twostep_curv_res:
            max_twostep_curv_res = res_t

    # Load PDG 2024 validation masses strictly from qou_substrate.library ("pdg-2024")
    pdg_slugs = {
        "pi_pm": "pi-pm-mass",
        "pi_0": "pi0-mass",
        "k_pm": "k-pm-mass",
        "k_0": "k0-mass",
        "eta": "eta-mass",
        "eta_prime": "eta-958-mass",
        "p": "p-mass-mev",
        "n": "n-mass-mev",
        "lambda": "lambda-mass",
        "sigma_plus": "sigma-plus-mass",
        "sigma_0": "sigma0-mass",
        "sigma_minus": "sigma-minus-mass",
        "xi_0": "xi0-mass",
        "xi_minus": "xi-minus-mass",
        "sigma_1385_plus": "sigma-1385-plus-mass",
        "sigma_1385_0": "sigma-1385-0-mass",
        "sigma_1385_minus": "sigma-1385-minus-mass",
        "xi_1530_0": "xi-1530-0-mass",
        "xi_1530_minus": "xi-1530-minus-mass",
        "omega_minus": "omega-minus-mass",
    }
    raw_pdg_strings: dict[str, str] = {
        key: library.exact(slug, entry="pdg-2024") for key, slug in pdg_slugs.items()
    }
    pdg_mpf: dict[str, mp.mpf] = {
        key: library.mpf(slug, entry="pdg-2024") for key, slug in pdg_slugs.items()
    }

    # Delta(1232) Breit-Wigner mass range from PDG 2024 B033M ("1230 TO 1232 TO 1234")
    delta_rec = library.record("mixed-charges-b033m", entry="pdg-2024")
    delta_display = str(delta_rec["display"])
    delta_parts = [s.strip() for s in delta_display.split("TO")]
    if len(delta_parts) != 3:
        raise ValueError(f"Unexpected B033M display format: {delta_display!r}")
    raw_pdg_strings["delta_1232_low_mid_high"] = delta_display
    m_delta_low = mp.mpf(delta_parts[0])
    m_delta_mid = mp.mpf(delta_parts[1])
    m_delta_high = mp.mpf(delta_parts[2])

    # 1. Meson octet squared-mass GMO analysis (isospin-averaged pi and K)
    m_pi_sq_iso = (mp.mpf(2) * pdg_mpf["pi_pm"] ** 2 + pdg_mpf["pi_0"] ** 2) / mp.mpf(3)
    m_k_sq_iso = (pdg_mpf["k_pm"] ** 2 + pdg_mpf["k_0"] ** 2) / mp.mpf(2)
    m_eta_sq = pdg_mpf["eta"] ** 2
    m_etap_sq = pdg_mpf["eta_prime"] ** 2

    gmo_meson_obs_sq = mp.mpf(4) * m_k_sq_iso - mp.mpf(3) * m_eta_sq - m_pi_sq_iso
    denom_4_kpi_sq = mp.mpf(4) * (m_k_sq_iso - m_pi_sq_iso)
    rel_gmo_meson_obs = gmo_meson_obs_sq / denom_4_kpi_sq

    # Zero-fit two-step q-Chebyshev unmixed-octet prediction (r = 0, c = 0):
    # (4 M_K^2 - 3 M_{eta8}^2 - M_pi^2) / (4 (M_K^2 - M_pi^2)) = -h_0^2 / 2
    rel_gmo_qcheb_unmixed_pred = -h0_sq / mp.mpf(2)
    gmo_qcheb_unmixed_sq = rel_gmo_qcheb_unmixed_pred * denom_4_kpi_sq

    # Implied eta8-eta0 U(1)_A singlet level-repulsion shift M_eta^2 = M_{eta8}^2 - delta_mix_sq
    # from 4 M_K^2 - 3 M_eta^2 - M_pi^2 = gmo_qcheb_unmixed_sq + 3 * delta_mix_sq
    delta_mix_sq_implied = (gmo_meson_obs_sq - gmo_qcheb_unmixed_sq) / mp.mpf(3)
    m_eta8_sq_qcheb = m_eta_sq + delta_mix_sq_implied
    m_eta8_mev_qcheb = mp.sqrt(m_eta8_sq_qcheb)
    tan_sq_theta_p = delta_mix_sq_implied / (m_etap_sq - m_eta8_sq_qcheb)
    theta_p_deg_mag = mp.atan(mp.sqrt(tan_sq_theta_p)) * mp.mpf(180) / mp.pi

    # 2. Baryon octet linear-mass GMO analysis (zero U(1)_A axial-anomaly singlet complication)
    m_n_iso = (pdg_mpf["p"] + pdg_mpf["n"]) / mp.mpf(2)
    m_lam = pdg_mpf["lambda"]
    m_sig_iso = (
        pdg_mpf["sigma_plus"] + pdg_mpf["sigma_0"] + pdg_mpf["sigma_minus"]
    ) / mp.mpf(3)
    m_xi_iso = (pdg_mpf["xi_0"] + pdg_mpf["xi_minus"]) / mp.mpf(2)
    gmo_baryon_obs = mp.mpf(2) * (m_n_iso + m_xi_iso) - mp.mpf(3) * m_lam - m_sig_iso

    # 3. Baryon decuplet equal-spacing second differences & parameter-free curvature ratios
    m_sig_star_iso = (
        pdg_mpf["sigma_1385_plus"] + pdg_mpf["sigma_1385_0"] + pdg_mpf["sigma_1385_minus"]
    ) / mp.mpf(3)
    m_xi_star_iso = (pdg_mpf["xi_1530_0"] + pdg_mpf["xi_1530_minus"]) / mp.mpf(2)
    m_omega = pdg_mpf["omega_minus"]

    d2_high_obs = m_omega - mp.mpf(2) * m_xi_star_iso + m_sig_star_iso
    d2_low_at_low = m_xi_star_iso - mp.mpf(2) * m_sig_star_iso + m_delta_low
    d2_low_at_mid = m_xi_star_iso - mp.mpf(2) * m_sig_star_iso + m_delta_mid
    d2_low_at_high = m_xi_star_iso - mp.mpf(2) * m_sig_star_iso + m_delta_high

    ratio_obs_at_1230 = d2_high_obs / d2_low_at_low
    ratio_obs_at_1232 = d2_high_obs / d2_low_at_mid
    ratio_obs_at_1234 = d2_high_obs / d2_low_at_high

    # Zero-parameter q-Chebyshev cross-rung ratio predictions at q_0:
    # - Unit-step r=0: [2]_{q0} / [1]_{q0} = d_0
    # - Two-step r=0:  [4]_{q0} / [2]_{q0} = h_0^2 + 2
    # - Unit-step r=1: [3]_{q0} / [2]_{q0} = (h_0^2 + 3) / d_0
    # - Rational q-Casimir reference (BaryonOctetDiquarkGmoDerivation): q_0 / (q_0^2 + q_0 + 1) = 1 / (d_0 + 1)
    pred_ratio_unit_r0 = d0
    pred_ratio_twostep_r0 = h0_sq + mp.mpf(2)
    pred_ratio_unit_r1 = (h0_sq + mp.mpf(3)) / d0
    pred_ratio_rational_qcasimir = mp.mpf(1) / (d0 + mp.mpf(1))

    # Delta mass implied by exact d2_high / d2_low = ratio_pred given PDG (Sigma*, Xi*, Omega-)
    m_delta_implied_unit_r0 = mp.mpf(2) * m_sig_star_iso - m_xi_star_iso + d2_high_obs / pred_ratio_unit_r0
    m_delta_implied_twostep_r0 = mp.mpf(2) * m_sig_star_iso - m_xi_star_iso + d2_high_obs / pred_ratio_twostep_r0

    # Cross-multiplet baryon ratio GMO(8) / d2_low(10) (exact shared-kappa prediction = 2)
    cross_multiplet_ratio_at_1230 = gmo_baryon_obs / d2_low_at_low
    cross_multiplet_ratio_at_1232 = gmo_baryon_obs / d2_low_at_mid

    unit_r0_in_pdg_delta_band = ratio_obs_at_1230 <= pred_ratio_unit_r0 <= ratio_obs_at_1234
    twostep_r0_in_pdg_delta_band = ratio_obs_at_1230 <= pred_ratio_twostep_r0 <= ratio_obs_at_1234

    return {
        "q0_chebyshev_invariants_85dps": {
            "q0": fmt(q0, OUT_DPS),
            "q0_inv": fmt(qi, OUT_DPS),
            "h0_eq_q0_minus_qi": fmt(h0, OUT_DPS),
            "d0_eq_q0_plus_qi": fmt(d0, OUT_DPS),
            "h0_sq": fmt(h0_sq, OUT_DPS),
            "d0_minus_2": fmt(d0_sub_2, OUT_DPS),
            "qCheb_3_eq_h0_sq_plus_3": fmt(_qcheb(3, q0), OUT_DPS),
            "qCheb_4_eq_d0_mul_h0_sq_plus_2": fmt(_qcheb(4, q0), OUT_DPS),
            "max_unit_second_diff_identity_residual": fmt(max_unit_curv_res, OUT_DPS),
            "max_twostep_second_diff_identity_residual": fmt(max_twostep_curv_res, OUT_DPS),
        },
        "pdg_2024_quoted_inputs_mev": raw_pdg_strings,
        "meson_octet_squared_mass_audit": {
            "gmo_obs_4MK2_minus_3Meta2_minus_Mpi2_MeV2": _fmt_exp_combo(gmo_meson_obs_sq, 8),
            "rel_gmo_obs_over_4_MK2_minus_Mpi2": _fmt_exp_combo(rel_gmo_meson_obs, 7),
            "rel_gmo_qcheb_unmixed_eta8_pred_minus_half_h0_sq_85dps": fmt(rel_gmo_qcheb_unmixed_pred, OUT_DPS),
            "unmixed_magnitude_ratio_obs_over_half_h0_sq": _fmt_exp_combo(
                rel_gmo_meson_obs / abs(rel_gmo_qcheb_unmixed_pred), 7
            ),
            "unmixed_only_sign_verdict": (
                f"scope-(a) negative without singlet mixing: bare upward q-Chebyshev ladder [2s]_{{q0}} "
                f"predicts negative defect -h_0^2/2 = {_fmt_exp_combo(rel_gmo_qcheb_unmixed_pred * mp.mpf(100), 5)}% "
                f"(M_{{eta8}} heavier than first-order GMO), whereas physical eta(548) exhibits "
                f"+{_fmt_exp_combo(rel_gmo_meson_obs * mp.mpf(100), 5)}% positive defect due to downward "
                f"eta_8-eta_0 U(1)_A level repulsion from eta'(958)."
            ),
            "implied_eta8_mass_with_qcheb_second_order_MeV": _fmt_exp_combo(m_eta8_mev_qcheb, 7),
            "implied_pseudoscalar_mixing_angle_deg_mag": _fmt_exp_combo(theta_p_deg_mag, 6),
        },
        "baryon_octet_and_decuplet_audit": {
            "baryon_octet_gmo_obs_2MN_plus_2MXi_minus_3MLam_minus_MSig_MeV": _fmt_exp_combo(gmo_baryon_obs, 7),
            "decuplet_d2_high_obs_Omega_minus_2XiStar_plus_SigmaStar_MeV": _fmt_exp_combo(d2_high_obs, 6),
            "decuplet_d2_low_obs_at_Delta_1230_1232_1234_MeV": {
                "at_1230": _fmt_exp_combo(d2_low_at_low, 5),
                "at_1232": _fmt_exp_combo(d2_low_at_mid, 5),
                "at_1234": _fmt_exp_combo(d2_low_at_high, 5),
            },
            "decuplet_curvature_ratio_d2_high_over_d2_low_obs_window": {
                "at_Delta_1230": _fmt_exp_combo(ratio_obs_at_1230, 5),
                "at_Delta_1232": _fmt_exp_combo(ratio_obs_at_1232, 5),
                "at_Delta_1234": _fmt_exp_combo(ratio_obs_at_1234, 5),
            },
            "zero_parameter_qcheb_decuplet_ratio_predictions_85dps": {
                "unit_step_r0_eq_d0": fmt(pred_ratio_unit_r0, OUT_DPS),
                "two_step_r0_eq_h0_sq_plus_2": fmt(pred_ratio_twostep_r0, OUT_DPS),
                "unit_step_r1_eq_qCheb3_over_d0": fmt(pred_ratio_unit_r1, OUT_DPS),
                "rational_qCasimir_eq_1_over_d0_plus_1": fmt(pred_ratio_rational_qcasimir, OUT_DPS),
            },
            "implied_Delta_mass_from_SigmaStar_XiStar_Omega_MeV": {
                "unit_step_r0": _fmt_exp_combo(m_delta_implied_unit_r0, 7),
                "two_step_r0": _fmt_exp_combo(m_delta_implied_twostep_r0, 7),
            },
            "unit_and_twostep_r0_ratios_inside_pdg_Delta_1230_1234_window": (
                unit_r0_in_pdg_delta_band and twostep_r0_in_pdg_delta_band
            ),
            "cross_multiplet_baryon_ratio_GMO8_over_d2_low10": {
                "shared_kappa_exact_prediction": "2",
                "obs_at_Delta_1230": _fmt_exp_combo(cross_multiplet_ratio_at_1230, 5),
                "obs_at_Delta_1232": _fmt_exp_combo(cross_multiplet_ratio_at_1232, 5),
                "verdict": (
                    "Same negative curvature sign (GMO_8 < 0 and d2_low < 0 when second-order crossing-screening "
                    "kappa < 0 acts atop first-order hypercharge breaking b*Y), while single-term b_10 = 0 (kappa > 0) "
                    "is falsified in sign, and observed |GMO_8 / d2_low| = 4.48..6.87 vs shared-kappa 2 demonstrates "
                    "spin-dependent octet-vs-decuplet hyperfine coupling (kappa_8 != kappa_10)."
                ),
            },
        },
        "curv_identities_exact": (
            max_unit_curv_res < mp.mpf("1e-85") and max_twostep_curv_res < mp.mpf("1e-85")
        ),
        "delta_window_consistency": unit_r0_in_pdg_delta_band and twostep_r0_in_pdg_delta_band,
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    q0 = q_at(WORK_DPS)
    casimir_beta0 = _audit_casimir_and_beta0()
    fano_jimbo = _audit_fano_and_jimbo_bridge(q0)
    gmo_second_order = _audit_second_order_gmo_and_decuplet(q0)

    data = {
        "calibration_and_anchor": {
            "q0Anchor": "proton",
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "q0_85dps": fmt(q0, OUT_DPS),
            "fitted_parameters": 0,
            "selected": "none",
        },
        "qou_0wfc_casimir_and_beta0_bridge": casimir_beta0,
        "qou_cb3r_fano_stabilizer_and_jimbo_colour_bridge": fano_jimbo,
        "qou_8pl2_crossing_energy_second_order_discriminators": gmo_second_order,
    }

    assertions = [
        {
            "name": "qou_0wfc_n34_casimir_and_beta0_identities_exact",
            "computed": "1" if casimir_beta0["all_exact"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "QOU.EightfoldWay.CasimirBetaZeroAndFanoColourBridge.betaZero_provenance_factorization",
            "passed": bool(casimir_beta0["all_exact"]),
        },
        {
            "name": "qou_cb3r_fano_residual_lines_recover_colourVol3_and_jimbo_intertwining",
            "computed": "1" if fano_jimbo["all_exact"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "QOU.EightfoldWay.CasimirBetaZeroAndFanoColourBridge.fano_four_residual_lines_recover_colourVol3",
            "passed": bool(fano_jimbo["all_exact"]),
        },
        {
            "name": "qou_8pl2_qcheb_unit_and_twostep_second_diff_identities_85dps",
            "computed": "1" if gmo_second_order["curv_identities_exact"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "QOU.EightfoldWay.CrossingEnergySecondOrderDiscriminator.qCheb_two_step_second_diff",
            "passed": bool(gmo_second_order["curv_identities_exact"]),
        },
        {
            "name": "qou_8pl2_zero_param_decuplet_ratio_within_pdg_delta1232_band",
            "computed": "1" if gmo_second_order["delta_window_consistency"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "QOU.EightfoldWay.CrossingEnergySecondOrderDiscriminator.two_step_baryon_decuplet_and_octet_h_sq_discriminators",
            "passed": bool(gmo_second_order["delta_window_consistency"]),
        },
    ]
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run calculations and checks without writing witness JSON",
    )
    args = parser.parse_args()

    t0_ns = time.monotonic_ns()
    data, assertions = run_probe()
    dur_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    if not all(bool(a["passed"]) for a in assertions):
        raise RuntimeError(f"Probe assertions failed: {assertions}")

    q_inv = data["qou_8pl2_crossing_energy_second_order_discriminators"]["q0_chebyshev_invariants_85dps"]
    m_aud = data["qou_8pl2_crossing_energy_second_order_discriminators"]["meson_octet_squared_mass_audit"]
    b_aud = data["qou_8pl2_crossing_energy_second_order_discriminators"]["baryon_octet_and_decuplet_audit"]

    print(f"q0 (proton, 85 dps)               : {q_inv['q0'][:30]}...")
    print(f"h0^2 = (q0 - q0^-1)^2             : {q_inv['h0_sq'][:30]}...")
    print(f"Meson rel GMO obs vs -h0^2/2      : obs={m_aud['rel_gmo_obs_over_4_MK2_minus_Mpi2']}  unmixed_pred={m_aud['rel_gmo_qcheb_unmixed_eta8_pred_minus_half_h0_sq_85dps'][:12]}")
    print(f"Implied M(eta_8) & |theta_P|      : {m_aud['implied_eta8_mass_with_qcheb_second_order_MeV']} MeV, {m_aud['implied_pseudoscalar_mixing_angle_deg_mag']} deg")
    print(f"Baryon GMO(8) & Decuplet d2_high  : GMO8={b_aud['baryon_octet_gmo_obs_2MN_plus_2MXi_minus_3MLam_minus_MSig_MeV']} MeV, d2_high={b_aud['decuplet_d2_high_obs_Omega_minus_2XiStar_plus_SigmaStar_MeV']} MeV")
    print(f"Decuplet ratio obs [1230..1234]   : {b_aud['decuplet_curvature_ratio_d2_high_over_d2_low_obs_window']}")
    print(f"Zero-param pred d0 / (h0^2 + 2)   : d0={b_aud['zero_parameter_qcheb_decuplet_ratio_predictions_85dps']['unit_step_r0_eq_d0'][:10]}, h0^2+2={b_aud['zero_parameter_qcheb_decuplet_ratio_predictions_85dps']['two_step_r0_eq_h0_sq_plus_2'][:10]}")
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        q0_85_str = fmt(mp.mpf(data["calibration_and_anchor"]["q0_85dps"]), OUT_DPS)
        wb = WitnessBuilder(
            "eightfold-casimir-gmo-second-order",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "eightfold_way",
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "85-dps proton-pinned zero-fit probe draining Eightfold Way derivation-gap beans qou-0wfc "
            "(sl_N/N=3 cleared Casimirs & 1-loop beta_0 provenance split), qou-cb3r (Fano 7=1+3+3bar "
            "stabilizer recovery of Georgi-Glashow Lambda^3 W colour volume & Jimbo q-coproduct "
            "intertwining vs primitive q=1 obstruction), and qou-8pl2 (balanced q-Chebyshev O(h_0^2) "
            "second-order GMO and decuplet curvature discriminators against PDG 2024 light hadrons)."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0", q0_85_str)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                str(a["name"]),
                computed=str(a["computed"]),
                expected=str(a["expected"]),
                tolerance=str(a["tolerance"]),
                source=str(a["source"]),
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = Path(wb.save({"q0Anchor": "proton", "q0Value": q0_85_str}))
        out_path.chmod(0o644)
        print(f"Wrote witness: {out_path.relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
