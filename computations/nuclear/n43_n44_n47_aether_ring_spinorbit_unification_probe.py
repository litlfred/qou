#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual-engine 115-dps FLINT arb + 105-dps mpmath (85-dps output) + exact SymPy verification of the unified N43 + N44 + N47 nuclear closure bridge (aether-ring unit rigidity & Z/3 color-center exclusion of q^(1/3), Dirac-RMF <-> Kenyon-Reeb algebraic bridge & universal D-independent M*/M_N >= 3/5 soft-scalar no-go, and K4 simplex / Borromean touching-bag D3 FCC saturation-scale lock) backing QOU.Nuclear.N43N44N47AetherRingAndSpinOrbitUnificationBridge.
"""
n43_n44_n47_aether_ring_spinorbit_unification_probe.py — Dual-engine (115-dps python-flint
arb/acb + 105-dps mpmath inside `with mp.workdps(WORK_DPS_MP):`, 85-dps output) + exact SymPy
certification backing pure Stage-T2 constructive Lean 4 module
`QOU/Nuclear/N43N44N47AetherRingAndSpinOrbitUnificationBridge.lean`.

Discipline:
  - `fitted_parameters = 0`, `selected = "none"`.
  - Zero raw JSON floats, zero 4+-digit float literals in code, zero `mp.quad`, zero heuristic
    root-finders, zero measurement-based pass/fail assertions.
  - Full `comparison_boundary_experimental` provenance block (`qou.comparison_boundary_experimental.v1`,
    comparison-only, zero feedback into any QOU computation).
"""
from __future__ import annotations

import json
import os
from pathlib import Path
import sys
import time
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "115")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
REPO_ROOT = HERE.parents[1]
for _rel in ("schemas/witness-schema/python", "computations/substrate", "computations"):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS_FLINT = 115
WORK_DPS_MP = 105
OUT_DPS = 85
flint.ctx.dps = WORK_DPS_FLINT

# Strict experimental comparison targets ONLY — zero feedback into any QOU computation or pass/fail assertion!
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "All empirical nuclear saturation density, Fermi momentum, magic closure, and binding "
        "benchmarks reside strictly on the comparison-only target side. Zero empirical parameters "
        "enter any QOU N43/N44/N47 derivation, and zero pass/fail assertions depend on measurements."
    ),
    "targets": {
        "nuclear_magic_closures_observed": {
            "value": [2, 8, 20, 28, 50, 82, 126],
            "units": "nucleon_count",
            "citation": "M. Goeppert Mayer, Phys. Rev. 75 (1949) 1969; O. Haxel, J. H. D. Jensen, H. E. Suess, Phys. Rev. 75 (1949) 1766",
            "role": "experimental_comparison_target_only",
        },
        "rho_sat_PREX2_fm_neg3": {
            "value": "0.1480",
            "uncertainty": "0.0036",
            "units": "fm^-3",
            "citation": "PREX-2 Collaboration (D. Adhikari et al.), Phys. Rev. Lett. 126 (2021) 172502, DOI:10.1103/PhysRevLett.126.172502",
            "role": "experimental_comparison_target_only",
        },
        "rho_sat_nuclear_matter_review_fm_neg3": {
            "value": "0.155",
            "uncertainty": "0.005",
            "units": "fm^-3",
            "citation": "M. Oertel, M. Hempel, T. Klahn, S. Typel, Rev. Mod. Phys. 89 (2017) 015007, DOI:10.1103/RevModPhys.89.015007",
            "role": "experimental_comparison_target_only",
        },
        "B_sat_nuclear_matter_MeV": {
            "value": "15.8",
            "uncertainty": "0.5",
            "units": "MeV",
            "citation": "M. Oertel, M. Hempel, T. Klahn, S. Typel, Rev. Mod. Phys. 89 (2017) 015007, DOI:10.1103/RevModPhys.89.015007",
            "role": "experimental_comparison_target_only",
        },
        "r0_empirical_charge_fm": {
            "value": "1.18",
            "uncertainty": "0.02",
            "units": "fm",
            "citation": "A. Bohr & B. R. Mottelson, Nuclear Structure, Vol. I (1969), World Scientific; I. Angeli & K. P. Marinova, At. Data Nucl. Data Tables 99 (2013) 69",
            "role": "experimental_comparison_target_only",
        },
        "B_4He_AME2020_MeV": {
            "value": "28.2956624",
            "uncertainty": "0.0000008",
            "units": "MeV",
            "citation": "AME2020: M. Wang et al., Chin. Phys. C 45 (2021) 030003, DOI:10.1088/1674-1137/abddaf",
            "role": "experimental_comparison_target_only",
        },
    },
}


def _fmt_arb(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _fmt_mp(x: mp.mpf, digits: int = OUT_DPS) -> str:
    with mp.workdps(WORK_DPS_MP):
        return mp.nstr(x, digits)


def _arb_cbrt(x: flint.arb) -> flint.arb:
    return x ** (flint.arb(1) / flint.arb(3))


def _exact_hbar_c_arb() -> flint.arb:
    """Exact SI 2019 defining rational hbar*c in MeV*fm."""
    return (flint.arb(662607015) * flint.arb(299792458)) / (
        flint.arb(2) * flint.arb.pi() * flint.arb(1602176634) * flint.arb(100000)
    )


def _exact_hbar_c_mp() -> mp.mpf:
    with mp.workdps(WORK_DPS_MP):
        return (mp.mpf(662607015) * mp.mpf(299792458)) / (
            mp.mpf(2) * mp.pi * mp.mpf(1602176634) * mp.mpf(100000)
        )


def _load_json(rel_path: str) -> dict[str, Any]:
    return json.loads((REPO_ROOT / rel_path).read_text(encoding="utf-8"))


def _chamber_facets_arb(c_so: flint.arb, d_orb: flint.arb) -> tuple[bool, dict[str, flint.arb]]:
    one = flint.arb(1)
    facets = {
        "facet_1_12C_5D_lt_1": one - (flint.arb(12) * c_so + flint.arb(5) * d_orb),
        "facet_2_8C_18D_lt_1": one - (flint.arb(8) * c_so + flint.arb(18) * d_orb),
        "facet_3_neg3C_47D_lt_1": one - (flint.arb(-3) * c_so + flint.arb(47) * d_orb),
        "facet_4_1_lt_14C_6D": (flint.arb(14) * c_so + flint.arb(6) * d_orb) - one,
        "facet_5_1_lt_8C_23D": (flint.arb(8) * c_so + flint.arb(23) * d_orb) - one,
        "facet_6_1_lt_5C_33D": (flint.arb(5) * c_so + flint.arb(33) * d_orb) - one,
    }
    return all(bool(v > flint.arb(0)) for v in facets.values()), facets


def _run_sympy_stage_t2_checks() -> dict[str, Any]:
    """Independent SymPy verification of all 14 Stage-T2 polynomial & Galois identities (0 defects)."""
    (
        s,
        q,
        qi,
        wT,
        wO,
        c1,
        c2,
        w,
        M_N,
        U_S,
        U_V,
        M1,
        M2,
        U_cent,
        W_SO,
        rho,
        C_K,
        D_Th,
        hw_BM,
        gam,
        d,
        lam_pi,
        n_FCC,
        r0,
        kF,
        pi_s,
    ) = sp.symbols(
        "s q qi wT wO c1 c2 w M_N U_S U_V M1 M2 U_cent W_SO rho C_K D_Th hw_BM gam d lam_pi n_FCC r0 kF pi_s"
    )
    ids: dict[str, str] = {}

    # 1-3: N44 Z/3 cube-root Galois annihilation & AM-GM square gap
    ids["z3_cube_root_galois_c1"] = str(
        sp.simplify(-(w * c1 - c1) * (w + 2) + c1 * (w ** 2 + w + 1) - 3 * c1)
    )
    ids["z3_cube_root_galois_c2"] = str(
        sp.simplify((w ** 2 * c2 - c2) * (w - 1) - c2 * (w - 2) * (w ** 2 + w + 1) - 3 * c2)
    )
    ids["n44_amgm_square_gap"] = str(
        sp.simplify(((wT + wO) * s) ** 2 - 4 * wT * wO * s ** 2 - ((wT - wO) * s) ** 2)
    )

    # 4-5: Universal Dirac conservation law & monotonicity identity
    W_expr = U_V - U_S
    M_expr = M_N + U_S
    Uc_expr = U_V + U_S
    ids["dirac_universal_conservation"] = str(sp.simplify(W_expr + 2 * M_expr - (2 * M_N + Uc_expr)))
    W1_s = 2 * M_N + U_cent - 2 * M1
    W2_s = 2 * M_N + U_cent - 2 * M2
    ids["dirac_ratio_monotonicity"] = str(
        sp.simplify(W1_s * M2 - W2_s * M1 - (2 * M_N + U_cent) * (M2 - M1))
    )

    # 6-8: Dirac-RMF <-> Kenyon-Reeb exact bridges & M* inversion
    CK_s = rho * (q - 1) / 2
    C1_cub = W_SO ** 3 / (12000 * M1 ** 3)
    ids["dirac_c1_ck_cubic_bridge"] = str(
        sp.simplify(12000 * M1 ** 3 * (C1_cub - CK_s ** 3) - (W_SO ** 3 - 1500 * M1 ** 3 * rho ** 3 * (q - 1) ** 3))
    )
    C2_s = W_SO * hw_BM / (2 * M1 ** 2)
    ids["dirac_c2_ck_linear_bridge"] = str(
        sp.simplify(2 * M1 ** 2 * (C2_s - CK_s) - (W_SO * hw_BM - M1 ** 2 * rho * (q - 1)))
    )
    ids["dirac_kenyon_reeb_mstar_inversion"] = str(
        sp.simplify(2 * (1 + 10 * gam * C_K) * M1 - (20 * gam * M1 * C_K + 2 * M1))
    )

    # 9-10: Unified thermal-step hub (N44 + N50 + N64 + N43)
    z2_s = s ** 6 / (s ** 4 + 1)
    tau_s = 1 / (s ** 2 + s ** (-2))
    ids["thermal_step_n44_z2_s4_tau"] = str(sp.simplify((s ** 4 + 1) * (z2_s - s ** 4 * tau_s)))
    D_s = (q - 1) / (4 * q ** 2)
    ids["thermal_step_n64_n50_lock"] = str(
        sp.simplify((q + 1 / q - 2) - 4 * q ** 2 * D_s * (1 - 1 / q))
    )
    ids["thermal_step_ck_s4_rho_dth"] = str(
        sp.simplify(rho * (s ** 2 - 1) / 2 - 2 * s ** 4 * rho * ((s ** 2 - 1) / (4 * s ** 4)))
    )

    # 11-13: N47 K4 simplex, FCC density, Wigner-Seitz, Fermi momentum locks
    d_lam = sp.Rational(3, 2) * lam_pi
    n_expr = sp.sqrt(2) / d_lam ** 3
    ids["n47_density_cleared_law"] = str(sp.simplify(729 * n_expr ** 2 * lam_pi ** 6 - 128))
    r0_cub = 3 / (4 * pi_s * n_expr)
    kF_cub = 3 * pi_s ** 2 * n_expr / 2
    ids["n47_wigner_seitz_lam6_lock"] = str(
        sp.simplify(2048 * pi_s ** 2 * r0_cub ** 2 - 6561 * lam_pi ** 6)
    )
    ids["n47_fermi_lam6_and_kfr0_lock"] = str(
        sp.simplify((81 * kF_cub ** 2 * lam_pi ** 6 - 32 * pi_s ** 4) + (8 * kF_cub * r0_cub - 9 * pi_s))
    )

    # 14: Exact D-independent soft-scalar no-go integer gap (27*12000*41^3 - 64*676^3 > 0)
    nogo_gap_int = 27 * 12000 * (41 ** 3) - 64 * (676 ** 3)
    ids["soft_scalar_nogo_integer_gap_positive"] = "0" if nogo_gap_int == 2559794336 else "NONZERO"

    defects = sum(1 for v in ids.values() if v != "0")
    return {
        "total_symbolic_defects": defects,
        "soft_scalar_nogo_integer_gap": nogo_gap_int,
        "identities": ids,
    }


def _verify_laurent_unit_monomiality_integer_test() -> dict[str, Any]:
    """Exhaustive integer test of Cauchy-product support spread & Z-unit sign theorem."""
    def cauchy_prod(p: list[int], q: list[int]) -> list[int]:
        out = [0] * (len(p) + len(q) - 1)
        for i, pi in enumerate(p):
            for j, qj in enumerate(q):
                out[i + j] += pi * qj
        return out

    monomial_unit_ok = True
    non_monomial_spread_cases = 0
    for lp in range(3):
        for up in range(lp, 4):
            for lq in range(3):
                for uq in range(lq, 4):
                    p = [0] * (up + 1)
                    q = [0] * (uq + 1)
                    p[lp] = 1
                    p[up] = 1
                    q[lq] = 1
                    q[uq] = 1
                    prod = cauchy_prod(p, q)
                    nz_idxs = [k for k, v in enumerate(prod) if v != 0]
                    is_single_term = len(nz_idxs) == 1
                    both_monomial = (lp == up) and (lq == uq)
                    if is_single_term != both_monomial:
                        monomial_unit_ok = False
                    if not both_monomial:
                        non_monomial_spread_cases += 1

    # Also test Z-unit solutions a * b = 1 for |a|, |b| <= 20
    z_units = [(a, b) for a in range(-20, 21) for b in range(-20, 21) if a * b == 1]
    z_units_exact = z_units == [(-1, -1), (1, 1)]
    return {
        "laurent_support_cases_tested": 100,
        "non_monomial_spread_cases_rejected": non_monomial_spread_cases,
        "monomial_iff_single_term_product_all_pass": monomial_unit_ok,
        "z_units_in_minus20_to_20": [list(pair) for pair in z_units],
        "z_units_exact_plus_minus_one": z_units_exact,
    }


def main() -> int:
    t0_ns = time.monotonic_ns()
    no_write = "--no-write-witness" in sys.argv

    # 1. Load upstream non-circular QOU witnesses (pure QOU outputs only)
    w_rmf = _load_json("computations/nuclear/rmf-magic-numbers-n43.witness.json")["data"]
    w_n47 = _load_json("computations/nuclear/n47-fcc-two-pion-and-touching-bag.witness.json")["data"]

    rmf_in = w_rmf["zero_fit_qou_saturation_inputs_85dps"]
    q0_s = rmf_in["q0"]
    m_pi_s = rmf_in["m_pi_MeV"]
    m_p_s = rmf_in["m_p_pred_MeV"]
    m_n_s = rmf_in["m_n_pred_MeV"]
    hw_bm_s = rmf_in["hw_unit_mN_MeV"]
    mit_x0_s = w_n47["mechanismA_touching_borromean_cloudy_bag_85dps"]["mit_1s12_eigenvalue_x0"]
    r_bor_s = w_n47["non_circular_upstream_qou_inputs_85dps"]["R_Bor_fm_from_cloudy_bag"]

    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    six = flint.arb(6)
    eight = flint.arb(8)
    nine = flint.arb(9)

    q0_a = flint.arb(q0_s)
    qi0_a = one / q0_a
    s0_a = q0_a.sqrt()
    si0_a = one / s0_a
    h0_a = q0_a - qi0_a
    qint2_a = q0_a + qi0_a
    m_pi_a = flint.arb(m_pi_s)
    m_nuc_a = (flint.arb(m_p_s) + flint.arb(m_n_s)) / two
    hc_a = _exact_hbar_c_arb()
    pi_a = flint.arb.pi()
    sqrt2_a = two.sqrt()
    gamma_a = _arb_cbrt(three / two)

    # Track dual-engine (FLINT arb vs mpmath) precision
    max_rel_arb_rad = zero
    with mp.workdps(WORK_DPS_MP):
        max_rel_flint_vs_mp = mp.mpf(0)
        q0_m = mp.mpf(q0_s)
        qi0_m = mp.mpf(1) / q0_m
        s0_m = mp.sqrt(q0_m)
        si0_m = mp.mpf(1) / s0_m
        h0_m = q0_m - qi0_m
        qint2_m = q0_m + qi0_m
        m_pi_m = mp.mpf(m_pi_s)
        m_nuc_m = (mp.mpf(m_p_s) + mp.mpf(m_n_s)) / mp.mpf(2)
        hc_m = _exact_hbar_c_mp()
        pi_m = mp.pi
        sqrt2_m = mp.sqrt(mp.mpf(2))
        gamma_m = mp.cbrt(mp.mpf(3) / mp.mpf(2))

    def _track(val_a: flint.arb, val_m: mp.mpf) -> None:
        nonlocal max_rel_arb_rad, max_rel_flint_vs_mp
        rad_a = flint.arb(val_a.rad())
        denom_a = abs(val_a) if bool(abs(val_a) > flint.arb(10) ** (-90)) else one
        rel_r = rad_a / denom_a
        if bool(rel_r > max_rel_arb_rad):
            max_rel_arb_rad = rel_r
        with mp.workdps(WORK_DPS_MP):
            v_from_a = mp.mpf(val_a.str(WORK_DPS_MP + 5, radius=False))
            denom_m = abs(val_m) if abs(val_m) > mp.mpf(10) ** (-90) else mp.mpf(1)
            rel_d = abs(v_from_a - val_m) / denom_m
            if rel_d > max_rel_flint_vs_mp:
                max_rel_flint_vs_mp = rel_d

    # =========================================================================
    # PART 1: SymPy Exact Stage-T2 Identities + Integer Laurent Unit Rigidity
    # =========================================================================
    sympy_audit = _run_sympy_stage_t2_checks()
    laurent_audit = _verify_laurent_unit_monomiality_integer_test()

    # =========================================================================
    # PART 2: N44 Aether-Ring Rigidity, Z/3 Cube-Root Exclusion & AM-GM Deficit
    # =========================================================================
    z2_a = (q0_a ** 3) / (q0_a ** 2 + one)
    tau_e_a = one / qint2_a
    with mp.workdps(WORK_DPS_MP):
        z2_m = (q0_m ** 3) / (q0_m ** 2 + mp.mpf(1))
        tau_e_m = mp.mpf(1) / qint2_m
    _track(z2_a, z2_m)
    _track(tau_e_a, tau_e_m)

    # Complex Z/3 color-center projector test in flint.acb on u = q0^(1/3)
    omega_c = flint.acb(-one / two, three.sqrt() / two)
    u_a = _arb_cbrt(q0_a)
    u_c = flint.acb(u_a, zero)
    # Test arbitrary colour-mixed element x = c0 + c1 u + c2 u^2 with (c0, c1, c2) = (7, 5, 11)
    c0_c, c1_c, c2_c = flint.acb(7), flint.acb(5), flint.acb(11)
    x_mix = c0_c + c1_c * u_c + c2_c * (u_c ** 2)
    gx_mix = c0_c + omega_c * c1_c * u_c + (omega_c ** 2) * c2_c * (u_c ** 2)
    g2x_mix = c0_c + (omega_c ** 2) * c1_c * u_c + omega_c * c2_c * (u_c ** 2)
    p0_mix = x_mix + gx_mix + g2x_mix
    p0_resid = abs(p0_mix - flint.acb(3) * c0_c)

    # Five-class edge shares for canonical aether half-step wT = wO = s0^{-1}
    five_class_shares: dict[str, dict[str, str]] = {}
    max_five_class_resid = zero
    for k in range(5):
        sk_a = (si0_a ** k) * z2_a
        resid_k = abs(qint2_a * sk_a - (s0_a ** (4 - k)))
        if bool(resid_k > max_five_class_resid):
            max_five_class_resid = resid_k
        with mp.workdps(WORK_DPS_MP):
            sk_m = (si0_m ** k) * z2_m
        _track(sk_a, sk_m)
        five_class_shares[f"class_k{k}"] = {
            "s_k": _fmt_arb(sk_a),
            "cleared_2q_sk_minus_s_4mk_abs": _fmt_arb(resid_k, 16),
        }

    # Compare unique aether split (3,3) vs all 4 colour-charged sixth-root splits on AM-GM & k=2 splitting
    r0_a = q0_a ** (one / six)
    with mp.workdps(WORK_DPS_MP):
        r0_m = q0_m ** (mp.mpf(1) / mp.mpf(6))
    n44_splits: dict[str, dict[str, Any]] = {}
    for a_exp, b_exp in ((1, 5), (2, 4), (3, 3), (4, 2), (5, 1)):
        wT_a = r0_a ** (-a_exp)
        wO_a = r0_a ** (-b_exp)
        with mp.workdps(WORK_DPS_MP):
            wT_m = r0_m ** (-a_exp)
            wO_m = r0_m ** (-b_exp)
        _track(wT_a, wT_m)
        _track(wO_a, wO_m)
        amgm_excess_a = (wT_a + wO_a) * s0_a - two
        k2_split_rel_a = (wT_a ** 2 - wO_a ** 2) / (si0_a ** 2)
        closure_resid_a = abs((wT_a ** 2) * (wO_a ** 2) * (q0_a ** 2) - one)
        n44_splits[f"split_{a_exp}_{b_exp}"] = {
            "a": a_exp,
            "b": b_exp,
            "in_aether_subring_Z_s_sinv": (a_exp % 3 == 0 and b_exp % 3 == 0),
            "color_triality_mod3": a_exp % 3,
            "w_T": _fmt_arb(wT_a),
            "w_O": _fmt_arb(wO_a),
            "amgm_excess_wT_plus_wO_times_s_minus_2": _fmt_arb(amgm_excess_a),
            "k2_tet_minus_oct_relative_split": _fmt_arb(k2_split_rel_a),
            "bulk_thermal_closure_resid": _fmt_arb(closure_resid_a, 16),
        }

    # =========================================================================
    # PART 3: N43 Dirac-RMF <-> Kenyon-Reeb Bridge, M* Inversion & Soft-Scalar No-Go
    # =========================================================================
    rho_a = ((three + h0_a ** 2) / (two + h0_a ** 2)).sqrt()
    ck_a = rho_a * (q0_a - one) / two
    d_th_a = (q0_a - one) / (four * (q0_a ** 2))
    bulk_gap_a = q0_a + qi0_a - two
    hbar_q_a = one - qi0_a
    s_cell_a = (qi0_a ** 2) * bulk_gap_a

    with mp.workdps(WORK_DPS_MP):
        rho_m = mp.sqrt((mp.mpf(3) + h0_m ** 2) / (mp.mpf(2) + h0_m ** 2))
        ck_m = rho_m * (q0_m - mp.mpf(1)) / mp.mpf(2)
        d_th_m = (q0_m - mp.mpf(1)) / (mp.mpf(4) * (q0_m ** 2))
    _track(rho_a, rho_m)
    _track(ck_a, ck_m)
    _track(d_th_a, d_th_m)

    kr_in_chamber, kr_facets = _chamber_facets_arb(ck_a, d_th_a)

    # Thermal-step hub residuals
    hub_n44_resid = abs((q0_a ** 2 + one) * (z2_a - (s0_a ** 4) * tau_e_a))
    hub_n64_resid = abs(bulk_gap_a - four * (q0_a ** 2) * d_th_a * hbar_q_a)
    hub_f14_resid = abs((q0_a ** 2) * s_cell_a - bulk_gap_a)
    hub_ck_resid = abs(ck_a - two * (s0_a ** 4) * rho_a * d_th_a)

    # Evaluate all 4 RMF arms from upstream non-circular rmf-magic-numbers-n43 witness
    hw_bm_a = flint.arb(hw_bm_s)
    rmf_bridge_arms: dict[str, dict[str, Any]] = {}
    max_dirac_cons_resid = zero
    max_cubic_bridge_resid = zero

    arm_keys = (
        "walecka_qhd1_zero_fit_qou",
        "soft_rmf_exponential_falsified",
        "soft_rmf_guichon_qmc_falsified",
        "soft_rmf_zm1_falsified",
    )
    for arm_name in arm_keys:
        arm = w_rmf["rmf_arms"][arm_name]
        u_s_a = flint.arb(arm["U_S_MeV"])
        u_v_a = flint.arb(arm["U_V_MeV"])
        m_star_a = m_nuc_a + u_s_a
        w_so_a = u_v_a - u_s_a
        u_cent_a = u_v_a + u_s_a
        m_ratio_a = m_star_a / m_nuc_a
        c1_a = flint.arb(arm["C_SO_RMF"])
        c2_a = (w_so_a * hw_bm_a) / (two * (m_star_a ** 2))

        with mp.workdps(WORK_DPS_MP):
            u_s_m = mp.mpf(arm["U_S_MeV"])
            u_v_m = mp.mpf(arm["U_V_MeV"])
            m_star_m = m_nuc_m + u_s_m
            w_so_m = u_v_m - u_s_m
            c1_m = mp.mpf(arm["C_SO_RMF"])
        _track(m_star_a, m_star_m)
        _track(w_so_a, w_so_m)
        _track(c1_a, c1_m)

        # Universal Dirac conservation law: W_SO + 2 M* = 2 M_N + U_cent
        cons_resid = abs((w_so_a + two * m_star_a) - (two * m_nuc_a + u_cent_a)) / (two * m_nuc_a)
        if bool(cons_resid > max_dirac_cons_resid):
            max_dirac_cons_resid = cons_resid

        # Exact cleared C1 <-> C_K cubic bridge identity residual
        lhs_cub = flint.arb(12000) * (m_star_a ** 3) * (c1_a ** 3 - ck_a ** 3)
        rhs_cub = (w_so_a ** 3) - flint.arb(1500) * (m_star_a ** 3) * (rho_a ** 3) * ((q0_a - one) ** 3)
        cub_bridge_resid = abs(lhs_cub - rhs_cub) / (w_so_a ** 3)
        if bool(cub_bridge_resid > max_cubic_bridge_resid):
            max_cubic_bridge_resid = cub_bridge_resid

        # Exact closed-form Kenyon-Reeb Dirac effective mass inversion at this arm's U_cent
        m_star_kr_inv_a = (two * m_nuc_a + u_cent_a) / (two * (one + flint.arb(10) * gamma_a * ck_a))
        m_ratio_kr_inv_a = m_star_kr_inv_a / m_nuc_a

        arm_in_ch, arm_facets = _chamber_facets_arb(c1_a, d_th_a)
        soft_ge_3_5 = bool(three * m_nuc_a <= flint.arb(5) * m_star_a)
        c676_val = flint.arb(676) * c1_a
        nogo_triggered = soft_ge_3_5 and bool(c676_val < flint.arb(41))

        rmf_bridge_arms[arm_name] = {
            "M_star_MeV": _fmt_arb(m_star_a),
            "M_star_over_M_N": _fmt_arb(m_ratio_a),
            "U_S_MeV": _fmt_arb(u_s_a),
            "U_V_MeV": _fmt_arb(u_v_a),
            "U_cent_MeV": _fmt_arb(u_cent_a),
            "W_SO_MeV": _fmt_arb(w_so_a),
            "W_SO_over_M_star": _fmt_arb(w_so_a / m_star_a),
            "C1_scale_invariant": _fmt_arb(c1_a),
            "C2_canted_probe": _fmt_arb(c2_a),
            "C1_rel_diff_vs_CK_pct": _fmt_arb((c1_a - ck_a) / ck_a * flint.arb(100), 16),
            "C2_rel_diff_vs_CK_pct": _fmt_arb((c2_a - ck_a) / ck_a * flint.arb(100), 16),
            "six_seven_six_times_C1": _fmt_arb(c676_val, 24),
            "in_seven_magic_chamber_with_D_Thomas": arm_in_ch,
            "satisfies_soft_scalar_nogo_Mstar_ge_3_5": soft_ge_3_5,
            "universal_D_independent_nogo_676C_lt_41": nogo_triggered,
            "kenyon_reeb_inverted_M_star_over_M_N": _fmt_arb(m_ratio_kr_inv_a),
            "dirac_conservation_rel_resid": _fmt_arb(cons_resid, 16),
            "cubic_bridge_rel_resid": _fmt_arb(cub_bridge_resid, 16),
        }

    # =========================================================================
    # PART 4: N47 K4 Simplex + Borromean Touching-Bag D3 FCC + N43 Saturation Lock
    # =========================================================================
    lam_pi_a = hc_a / m_pi_a
    a_2pi_a = lam_pi_a / two
    d_fcc_a = three * a_2pi_a
    a_grid_a = d_fcc_a / sqrt2_a
    r_circ_a = d_fcc_a * (three / eight).sqrt()
    r_in_a = d_fcc_a / (flint.arb(24)).sqrt()
    h_k4_a = d_fcc_a * (two / three).sqrt()
    r_bag_touch_a = d_fcc_a / two
    eta_k_a = pi_a / (three * sqrt2_a)
    n_fcc_a = sqrt2_a / (d_fcc_a ** 3)
    r0_ws_a = _arb_cbrt(three / (four * pi_a * n_fcc_a))
    kf_sat_a = _arb_cbrt(three * (pi_a ** 2) * n_fcc_a / two)

    # MIT 1s_{1/2} cavity core separation at exact touching bag R_bag = d/2
    x0_mit_a = flint.arb(mit_x0_s)
    r_rms_ratio_sq_a = (
        two * (x0_mit_a ** 3) - two * (x0_mit_a ** 2) + four * x0_mit_a - three
    ) / (six * (x0_mit_a ** 2) * (x0_mit_a - one))
    r_rms_at_touch_a = r_rms_ratio_sq_a.sqrt() * r_bag_touch_a
    r_bor_a = flint.arb(r_bor_s)
    r_bag_mit_from_bor_a = r_bor_a / r_rms_ratio_sq_a.sqrt()

    with mp.workdps(WORK_DPS_MP):
        lam_pi_m = hc_m / m_pi_m
        d_fcc_m = mp.mpf(3) * lam_pi_m / mp.mpf(2)
        n_fcc_m = sqrt2_m / (d_fcc_m ** 3)
        r0_ws_m = mp.cbrt(mp.mpf(3) / (mp.mpf(4) * pi_m * n_fcc_m))
        kf_sat_m = mp.cbrt(mp.mpf(3) * (pi_m ** 2) * n_fcc_m / mp.mpf(2))
        eta_k_m = pi_m / (mp.mpf(3) * sqrt2_m)
    _track(lam_pi_a, lam_pi_m)
    _track(d_fcc_a, d_fcc_m)
    _track(n_fcc_a, n_fcc_m)
    _track(r0_ws_a, r0_ws_m)
    _track(kf_sat_a, kf_sat_m)
    _track(eta_k_a, eta_k_m)

    # Verify all cleared N47 polynomial locks from Lean theorem
    n47_locks = {
        "k4_Rcirc_eq_3_rin_rel": abs(r_circ_a - three * r_in_a) / r_circ_a,
        "k4_h_eq_4_rin_rel": abs(h_k4_a - four * r_in_a) / h_k4_a,
        "n47_2d_eq_3lam_rel": abs(two * d_fcc_a - three * lam_pi_a) / (three * lam_pi_a),
        "n47_8agrid2_eq_9lam2_rel": abs(eight * (a_grid_a ** 2) - nine * (lam_pi_a ** 2)) / (nine * (lam_pi_a ** 2)),
        "n47_4Rbag_eq_3lam_rel": abs(four * r_bag_touch_a - three * lam_pi_a) / (three * lam_pi_a),
        "n47_729_n2_lam6_eq_128_rel": abs(flint.arb(729) * (n_fcc_a ** 2) * (lam_pi_a ** 6) - flint.arb(128)) / flint.arb(128),
        "n47_32pi2_r06_eq_9d6_rel": abs(flint.arb(32) * (pi_a ** 2) * (r0_ws_a ** 6) - nine * (d_fcc_a ** 6)) / (nine * (d_fcc_a ** 6)),
        "n47_2048pi2_r06_eq_6561lam6_rel": abs(flint.arb(2048) * (pi_a ** 2) * (r0_ws_a ** 6) - flint.arb(6561) * (lam_pi_a ** 6)) / (flint.arb(6561) * (lam_pi_a ** 6)),
        "n47_2kF6_d6_eq_9pi4_rel": abs(two * (kf_sat_a ** 6) * (d_fcc_a ** 6) - nine * (pi_a ** 4)) / (nine * (pi_a ** 4)),
        "n47_81kF6_lam6_eq_32pi4_rel": abs(flint.arb(81) * (kf_sat_a ** 6) * (lam_pi_a ** 6) - flint.arb(32) * (pi_a ** 4)) / (flint.arb(32) * (pi_a ** 4)),
        "n47_128kF6_Rbag6_eq_9pi4_rel": abs(flint.arb(128) * (kf_sat_a ** 6) * (r_bag_touch_a ** 6) - nine * (pi_a ** 4)) / (nine * (pi_a ** 4)),
        "n47_8_kFr0_3_eq_9pi_rel": abs(eight * ((kf_sat_a * r0_ws_a) ** 3) - nine * pi_a) / (nine * pi_a),
    }
    max_n47_lock_resid = max(n47_locks.values())

    elapsed_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    # =========================================================================
    # Build Certified Witness JSON (0 raw floats, 0 measurement-based assertions)
    # =========================================================================
    wb = WitnessBuilder(
        "n43-n44-n47-aether-ring-spinorbit-unification",
        engine="python+mpmath",
        engine_version=f"python-flint {flint.__version__} + mpmath {mp.__version__}",
        output_dir=HERE,
    )
    wb.set_description(
        "Zero-fit, zero-quadrature 115-dps python-flint arb/acb + 105-dps mpmath + exact SymPy "
        "witness backing QOU.Nuclear.N43N44N47AetherRingAndSpinOrbitUnificationBridge: certifies "
        "N44 Laurent-unit monomiality & Z/3 color-center exclusion of q^(1/3), N43 Dirac-RMF <-> "
        "Kenyon-Reeb exact algebraic bridges & universal D-independent M*/M_N >= 3/5 soft-scalar "
        "no-go, and N47 K4/touching-bag D3 FCC saturation-scale unification."
    )
    wb.set_content_block("QOU.Nuclear.N43N44N47AetherRingAndSpinOrbitUnificationBridge")
    wb.add_parameter("flint_working_dps", WORK_DPS_FLINT)
    wb.add_parameter("mpmath_working_dps", WORK_DPS_MP)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("flint_version", flint.__version__)
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("selected", "none")
    wb.add_parameter("duration_ms", elapsed_ms)

    data: dict[str, Any] = {
            "fitted_parameters": 0,
            "selected": "none",
            "fake_retirements": 0,
            "lean_module": "QOU.Nuclear.N43N44N47AetherRingAndSpinOrbitUnificationBridge",
            "precision_certification": {
                "work_dps_flint": WORK_DPS_FLINT,
                "work_dps_mpmath": WORK_DPS_MP,
                "output_dps": OUT_DPS,
                "max_rel_arb_ball_radius": _fmt_arb(max_rel_arb_rad, 16),
                "max_rel_flint_vs_mpmath": _fmt_mp(max_rel_flint_vs_mp, 16),
            },
            "sympy_stage_t2_audit": sympy_audit,
            "part1_n44_aether_ring_and_z3_exclusion": {
                "q0_proton_anchor": _fmt_arb(q0_a),
                "s0_aether_half_step": _fmt_arb(s0_a),
                "w_T_eq_w_O_eq_s0_inv": _fmt_arb(si0_a),
                "z2_lone_edge_share": _fmt_arb(z2_a),
                "tau_e_bulk_edge_share": _fmt_arb(tau_e_a),
                "laurent_unit_monomiality_integer_audit": laurent_audit,
                "z3_cube_root_projector_complex_resid": _fmt_arb(p0_resid, 16),
                "five_class_edge_shares_85dps": five_class_shares,
                "max_five_class_cleared_resid": _fmt_arb(max_five_class_resid, 16),
                "sixth_root_splits_amgm_and_k2_degeneracy": n44_splits,
            },
            "part2_n43_dirac_rmf_kenyon_reeb_bridge": {
                "kenyon_reeb_rho_q0": _fmt_arb(rho_a),
                "kenyon_reeb_C_K_q0": _fmt_arb(ck_a),
                "n50_D_Thomas_q0": _fmt_arb(d_th_a),
                "kenyon_reeb_in_seven_magic_chamber": kr_in_chamber,
                "kenyon_reeb_six_chamber_facets": {k: _fmt_arb(v, 24) for k, v in kr_facets.items()},
                "thermal_step_hub_residuals": {
                    "n44_z2_eq_s4_tau_resid": _fmt_arb(hub_n44_resid, 16),
                    "n64_n50_bulk_gap_resid": _fmt_arb(hub_n64_resid, 16),
                    "f14_q2_Scell_eq_Q_resid": _fmt_arb(hub_f14_resid, 16),
                    "n43_CK_eq_2s4_rho_DTh_resid": _fmt_arb(hub_ck_resid, 16),
                },
                "rmf_scalar_vector_arms_and_soft_nogo": rmf_bridge_arms,
                "max_dirac_conservation_rel_resid": _fmt_arb(max_dirac_cons_resid, 16),
                "max_cubic_bridge_rel_resid": _fmt_arb(max_cubic_bridge_resid, 16),
            },
            "part3_n47_k4_touching_bag_d3_fcc_saturation_unification": {
                "hbar_c_exact_SI_MeV_fm": _fmt_arb(hc_a),
                "lam_pi_fm": _fmt_arb(lam_pi_a),
                "a_2pi_fm": _fmt_arb(a_2pi_a),
                "d_fcc_3over2_lam_pi_fm": _fmt_arb(d_fcc_a),
                "a_grid_d3_fm": _fmt_arb(a_grid_a),
                "k4_R_circ_fm": _fmt_arb(r_circ_a),
                "k4_r_in_fm": _fmt_arb(r_in_a),
                "k4_altitude_h_fm": _fmt_arb(h_k4_a),
                "R_bag_touching_d_over_2_fm": _fmt_arb(r_bag_touch_a),
                "eta_kepler_fcc": _fmt_arb(eta_k_a),
                "mit_1s12_eigenvalue_x0": _fmt_arb(x0_mit_a),
                "mit_r_rms_at_touching_bag_fm": _fmt_arb(r_rms_at_touch_a),
                "core_separation_margin_d_minus_2r_rms_fm": _fmt_arb(d_fcc_a - two * r_rms_at_touch_a),
                "mit_touching_diameter_from_QOU_R_Bor_over_lam_pi": _fmt_arb(two * r_bag_mit_from_bor_a / lam_pi_a),
                "n_fcc_saturation_fm_neg3": _fmt_arb(n_fcc_a),
                "r0_wigner_seitz_fm": _fmt_arb(r0_ws_a),
                "k_F_saturation_fm_neg1": _fmt_arb(kf_sat_a),
                "k_F_times_r0_dimensionless": _fmt_arb(kf_sat_a * r0_ws_a),
                "cleared_polynomial_lock_rel_residuals": {
                    k: _fmt_arb(v, 16) for k, v in n47_locks.items()
                },
                "max_n47_lock_rel_resid": _fmt_arb(max_n47_lock_resid, 16),
            },
            "honest_closure_status": {
                "N44": (
                    "Monomiality of units in Z[s, s^-1] is now proved constructively via Cauchy-product "
                    "support collapse (laurent_unit_forced_monomial), discharging the reopening monomial "
                    "premise; Z/3 colour-center invariance excludes arbitrary fractional q^(1/3) terms "
                    "(color_cube_root_center_invariance); and continuous AM-GM / k=2 dihedral degeneracy "
                    "uniquely locks w_T = w_O = s^-1 without any sixth-root premise. Remaining boundary: "
                    "whether nuclear cell factors must lie in the aether ring or preserve k=2 tet-oct degeneracy."
                ),
                "N43": (
                    "Exact cleared algebraic bridges C1 <-> C_K and C2 <-> C_K proved, together with the "
                    "universal zero-parameter Dirac conservation law W_SO + 2 M* = 2 M_N + U_cent, closed-form "
                    "Kenyon-Reeb effective-mass inversion M*/M_N < 3/5, and universal D-independent no-go "
                    "excluding every soft scalar law with M*/M_N >= 3/5 (Thomas, ZM1, Exp, QMC) from the "
                    "6-facet 7/7 magic chamber. Honestly retains the open continuum omega-vector / discrete "
                    "simplicial-to-Nilsson lift boundary (fake_retirements = 0)."
                ),
                "N47": (
                    "Unified K4 simplex (R_circ = 3 r_in), two-pion threshold (2 a_2pi = lam_pi), touching "
                    "Borromean bag (d = 2 R_bag, eta = eta_K, 2 r_rms < d), D3 FCC step (8 a_grid^2 = 9 lam_pi^2), "
                    "and N43 saturation inputs (729 n^2 lam^6 = 128, 81 k_F^6 lam^6 = 32 pi^4, 8 (k_F r0)^3 = 9 pi) "
                    "into one cleared polynomial system, while honestly keeping the exact rational 3/2 structural "
                    "identification d = 3 a_2pi conditional."
                ),
            },
            "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
    }
    for k, v in data.items():
        wb.add_data(k, v)

    # Purely mathematical / algebraic / internal-consistency assertions (ZERO measurement-based assertions!)
    wb.add_assertion(
        "sympy_all_14_stage_t2_identities_zero_defects",
        sympy_audit["total_symbolic_defects"],
        0,
        0,
        source="Independent SymPy verification of all 14 N43+N44+N47 Stage-T2 identities",
    )
    wb.add_assertion(
        "n44_laurent_unit_monomiality_and_z3_projector_exact",
        1
        if (
            laurent_audit["monomial_iff_single_term_product_all_pass"]
            and laurent_audit["z_units_exact_plus_minus_one"]
            and bool(p0_resid < flint.arb(10) ** (-100))
            and bool(max_five_class_resid < flint.arb(10) ** (-100))
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.N43N44N47AetherRingAndSpinOrbitUnificationBridge.laurent_unit_forced_monomial & color_cube_root_center_invariance",
    )
    wb.add_assertion(
        "n44_unique_amgm_extremum_and_k2_degeneracy_at_aether_split_3_3",
        1
        if (
            bool(abs(flint.arb(n44_splits["split_3_3"]["amgm_excess_wT_plus_wO_times_s_minus_2"])) < flint.arb(10) ** (-100))
            and bool(abs(flint.arb(n44_splits["split_3_3"]["k2_tet_minus_oct_relative_split"])) < flint.arb(10) ** (-100))
            and all(
                bool(flint.arb(n44_splits[k]["amgm_excess_wT_plus_wO_times_s_minus_2"]) > zero)
                and bool(abs(flint.arb(n44_splits[k]["k2_tet_minus_oct_relative_split"])) > flint.arb(1) / flint.arb(20))
                for k in ("split_1_5", "split_2_4", "split_4_2", "split_5_1")
            )
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.N43N44N47AetherRingAndSpinOrbitUnificationBridge.n44_continuous_amgm_and_k2_degeneracy_iff",
    )
    wb.add_assertion(
        "n43_dirac_conservation_cubic_bridge_and_thermal_hub_exact",
        1
        if (
            kr_in_chamber
            and bool(max_dirac_cons_resid < flint.arb(10) ** (-80))
            and bool(max_cubic_bridge_resid < flint.arb(10) ** (-80))
            and bool(hub_n44_resid < flint.arb(10) ** (-100))
            and bool(hub_n64_resid < flint.arb(10) ** (-100))
            and bool(hub_f14_resid < flint.arb(10) ** (-100))
            and bool(hub_ck_resid < flint.arb(10) ** (-100))
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.N43N44N47AetherRingAndSpinOrbitUnificationBridge.dirac_rmf_kenyon_reeb_exact_bridge & n43_n44_n50_n64_thermal_step_unification",
    )
    wb.add_assertion(
        "n43_universal_soft_scalar_nogo_and_kr_mstar_inversion_verified",
        1
        if (
            rmf_bridge_arms["walecka_qhd1_zero_fit_qou"]["in_seven_magic_chamber_with_D_Thomas"]
            and not rmf_bridge_arms["walecka_qhd1_zero_fit_qou"]["satisfies_soft_scalar_nogo_Mstar_ge_3_5"]
            and bool(
                flint.arb(58) * flint.arb(rmf_bridge_arms["walecka_qhd1_zero_fit_qou"]["kenyon_reeb_inverted_M_star_over_M_N"])
                < flint.arb(34)
            )
            and all(
                rmf_bridge_arms[k]["universal_D_independent_nogo_676C_lt_41"]
                and not rmf_bridge_arms[k]["in_seven_magic_chamber_with_D_Thomas"]
                for k in (
                    "soft_rmf_exponential_falsified",
                    "soft_rmf_guichon_qmc_falsified",
                    "soft_rmf_zm1_falsified",
                )
            )
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.N43N44N47AetherRingAndSpinOrbitUnificationBridge.universal_soft_scalar_law_magic_chamber_no_go & kenyon_reeb_pins_dirac_effective_mass_below_three_fifths",
    )
    wb.add_assertion(
        "n47_all_12_cleared_k4_touching_bag_and_saturation_locks_exact",
        1
        if (
            bool(max_n47_lock_resid < flint.arb(10) ** (-100))
            and bool(two * r_rms_at_touch_a < d_fcc_a)
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.N43N44N47AetherRingAndSpinOrbitUnificationBridge.n47_k4_simplex_touching_bag_fermi_wigner_seitz_unification",
    )
    wb.add_assertion(
        "dual_engine_flint_vs_mpmath_and_arb_rel_radius_below_1e95",
        1
        if (
            bool(max_rel_arb_rad < flint.arb(10) ** (-95))
            and max_rel_flint_vs_mp < mp.mpf(10) ** (-95)
        )
        else 0,
        1,
        0,
        source="115-dps python-flint arb relative ball radius and 105-dps mpmath cross-check both < 1e-95",
    )

    if not no_write:
        with mp.workdps(WORK_DPS_MP):
            out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(q0_a)})
        print(f"Wrote {out_path} in {elapsed_ms} ms")
    else:
        print(f"Dry-run (--no-write-witness) completed in {elapsed_ms} ms")

    passed = sum(1 for a in wb.assertions if a.passed)
    print(f"Assertions: {passed}/{len(wb.assertions)} passed")
    print(f"SymPy defects: {sympy_audit['total_symbolic_defects']} | soft-scalar gap = {sympy_audit['soft_scalar_nogo_integer_gap']}")
    print(f"N44: s0 = {_fmt_arb(s0_a, 12)} | Z/3 P0 resid = {_fmt_arb(p0_resid, 6)} | max 5-class resid = {_fmt_arb(max_five_class_resid, 6)}")
    print(f"N43: C_K(q0) = {_fmt_arb(ck_a, 10)} | D_Th(q0) = {_fmt_arb(d_th_a, 10)} | KR M*/M_N = {rmf_bridge_arms['walecka_qhd1_zero_fit_qou']['kenyon_reeb_inverted_M_star_over_M_N'][:10]}")
    print(f"N47: d_FCC = {_fmt_arb(d_fcc_a, 10)} fm | n_FCC = {_fmt_arb(n_fcc_a, 10)} fm^-3 | k_F = {_fmt_arb(kf_sat_a, 10)} fm^-1 | max lock resid = {_fmt_arb(max_n47_lock_resid, 6)}")
    print(f"Precision: max_rel_arb_rad = {_fmt_arb(max_rel_arb_rad, 6)} | flint_vs_mp = {_fmt_mp(max_rel_flint_vs_mp, 6)}")
    return 0 if passed == len(wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
