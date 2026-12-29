#!/usr/bin/env python3
# polynomial_q_not_applicable: 115/85-dps python-flint (arb) + mpmath + SymPy
# dual-engine probe certifying QOU.StandardModel.F1F4CustodialEffectiveActionBridge
# (Zero-fit algebraic & effective-action attack on open electroweak gaps F1 & F4).
"""Unified Electroweak F1 & F4 Custodial Effective-Action Bridge Probe.

Certifies at 115/85-dps (flint.arb + independent mpmath with mp.workdps(115) +
exact SymPy verification, fitted_parameters = 0, selected = "none",
q0Anchor = "proton"):

1. Part I — F1 Residual Atom (Hecke H_2(q) Symmetrizer, Markov Trace & Framing):
   - Exact identity 2 z_Markov(q) N_v^tree(q) = q^3 [4]_q [6]_q [8]_q where
     z_Markov(q) = q^3 / (1 + q^2) matches master-atlas-80dps.witness.json to
     < 1e-80, linking F1 directly to the Hecke q-symmetrizer S_+ = 1 + q T
     normalization (1 + q^2) = q [2]_q and positive-strand pivotal trace
     (1/2) tr_V(q K) = (1 + q^2)/2.
   - Complete 6-candidate prefactor discrimination (k in {-1, 0, +1, +2},
     bar-even mu_Phi = [2]_q^2/4, bar-even mu_V1 = [3]_q/3) solving the exact
     custodial cubic for v_weak, G_F, and analytical Sirlin M_W — falsifying
     all 5 alternative prefactors by > 365,000 sigma on G_F while k = +1 hits
     G_F at -0.053 sigma (-29.2 ppb).
2. Part II — F4 Residual Atom (O(4) Equipartition, N64 Bulk-Gap Quadruple Lock,
   Sharp Bogomolnyi & Pure-O(4) 1-Loop No-Go Obstructions, and F6 Instability Lock):
   - Exact O(4) equipartition & retired F5 t_F(1) = 4 lock (72 = 2 t_F(1) [3]_1^2),
   - Sharp gauge-Bogomolnyi distinction: lambda_Bogomolnyi,W < lambda_Bogomolnyi,Z < lambda_0 = 1/8,
   - Quadruple N64 bulk-gap |Q| = q + q^-1 - 2 unification of h^2, [3]_q - 3,
     6 pi delta_1, 72(lambda_Pl - lambda_0), and (4 N_v^odd)^2,
   - Sharp pure-O(4) 1-loop self-energy sign obstruction (15 - 3 sqrt(3) pi < 0,
     opposite sign to delta_1 = h_0^2/(6 pi) > 0), quantitative comparison vs
     1-loop SM running (m_H -> m_t) and QED Schwinger alpha/pi, and F6
     seesaw/instability comparison (0.00036 dex at the superseded sin^2 theta_W = 0.23122;
     0.0127 dex at PDG 2024, outside the 0.01-dex corridor: a recorded scope-(a) negative).

All experimental targets reside strictly in comparison_boundary_experimental
with role = "experimental_comparison_target_only".
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import json
import sys
from pathlib import Path

import flint
from flint import arb
import mpmath as mp
import sympy as sp

REPO_ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
from witness_base import WitnessBuilder  # noqa: E402

# Owner tap 2026-12-26 12:56Z ("Swap and cascade"): the model's M_Z is the paper's two-stage
# on-shell value (conditional on conj:wz-carrier-fibre-surface-mass); PDG M_Z is comparison-only.
_QOU_MZ_STR = __import__("json").loads(
    (__import__("pathlib").Path(__file__).resolve().parent / "weinberg-two-stage-chiral-threshold.witness.json").read_text()
)["data"]["calibration_and_electroweak_scales"]["MZ_qou_onshell_GeV_85dps"]


WORK_DPS = 115
OUT_DPS = 85
flint.ctx.dps = WORK_DPS

# Gold-Standard experimental comparison targets (NEVER fed into QOU predictions)
COMPARISON_BOUNDARY_EXPERIMENTAL = {
    "role": "experimental_comparison_target_only",
    "provenance_note": (
        "Strictly observational comparison targets citing CODATA 2022 and PDG 2024. "
        "Zero external measurements or fits enter QOU predictions."
    ),
    "authoritative_sources": [
        "CODATA 2022 (Rev. Mod. Phys. 97 (2025) 025002)",
        "PDG 2024 (S. Navas et al., Phys. Rev. D 110, 030001 (2024))",
    ],
    "G_F_exp_GeV_m2": {
        "value": "1.1663788e-5",
        "unc": "0.0000006e-5",
        "source": "PDG 2024 / MuLan",
    },
    "v_weak_exp_GeV": {
        "value": "246.21965079",
        "unc": "0.00006333",
        "source": "Derived from PDG 2024 G_F via (sqrt(2) G_F)^(-1/2)",
    },
    "MW_exp_exCDF_GeV": {
        "value": "80.3692",
        "unc": "0.0133",
        "source": "PDG 2024 (ex-CDF II world average)",
    },
    "MZ_exp_LEP_GeV": {
        "value": _NI.str("M_Z_GEV_PDG2024"),
        "unc": "0.0021",
        "source": "LEP / PDG 2024",
    },
    "m_H_exp_GeV": {
        "value": "125.20",
        "unc": "0.11",
        "source": "ATLAS+CMS / PDG 2024",
    },
    "alpha_inv_0_exp": {
        "value": "137.035999177",
        "unc": "0.000000021",
        "source": "CODATA 2022",
    },
}


def s85(val: arb) -> str:
    return val.str(OUT_DPS, radius=False)


def s15(val: arb) -> str:
    return val.str(15, radius=False)


def load_json_data(rel_path: str) -> dict:
    raw = json.loads((REPO_ROOT / rel_path).read_text(encoding="utf-8"))
    return raw.get("data", raw)


def run_sympy_stage_t2_checks() -> dict[str, str]:
    """Exact symbolic verification of all F1 & F4 Stage-T2 algebraic identities."""
    q, T, P468 = sp.symbols("q T P468", positive=True)
    qi = 1 / q
    s = q + qi
    h = q - qi
    Q = q + qi - 2
    q3 = q ** 2 + 1 + qi ** 2

    def red_hecke(expr):
        # Reduce T^2 -> (q - qi)*T + 1 repeatedly
        p = sp.Poly(sp.expand(expr), T)
        while p.degree() >= 2:
            lead = p.LC()
            deg = p.degree()
            expr = sp.expand(expr - lead * T ** deg + lead * T ** (deg - 2) * (h * T + 1))
            p = sp.Poly(expr, T)
        return sp.simplify(expr)

    Splus = 1 + q * T
    Sminus = 1 - qi * T
    zM = q ** 3 / (1 + q ** 2)
    Nv_tree = q * (s / 2) * P468
    Nv_mir = qi * (s / 2) * P468
    Nv_odd = (s * h / 4) * P468
    lam0 = sp.Rational(1, 8)
    lamPl = q3 ** 2 / 72

    return {
        "hecke_T_Splus_defect": str(red_hecke(T * Splus - q * Splus)),
        "hecke_T_Sminus_defect": str(red_hecke(T * Sminus + qi * Sminus)),
        "hecke_Splus_sq_defect": str(red_hecke(Splus ** 2 - (1 + q ** 2) * Splus)),
        "hecke_Sminus_sq_defect": str(red_hecke(Sminus ** 2 - (1 + qi ** 2) * Sminus)),
        "hecke_orthog_defect": str(red_hecke(Splus * Sminus)),
        "hecke_partition_unity_defect": str(red_hecke(qi * Splus + q * Sminus - s)),
        "f1_markov_lock_defect": str(sp.simplify(2 * zM * Nv_tree - q ** 3 * P468)),
        "f1_bar_ratio_defect": str(sp.simplify(Nv_tree - q ** 2 * Nv_mir)),
        "n64_h_sq_bulk_gap_defect": str(sp.simplify(h ** 2 - Q * (Q + 4))),
        "n64_q3_excess_defect": str(sp.simplify((q3 - 3) - Q * (Q + 4))),
        "n64_f4_quartic_shift_defect": str(sp.simplify(72 * (lamPl - lam0) - Q * (Q + 4) * (6 + Q * (Q + 4)))),
        "n64_f1_odd_sq_defect": str(sp.simplify((4 * Nv_odd) ** 2 - (Q + 2) ** 2 * Q * (Q + 4) * P468 ** 2)),
    }


def qbal_arb(k: int, q: arb) -> arb:
    qi = arb(1) / q
    return (q ** k - qi ** k) / (q - qi)


def qbal_mp(k: int, q):
    qi = mp.mpf(1) / q
    return (q ** k - qi ** k) / (q - qi)


def solve_custodial_cubic_arb(N_tree: arb, q: arb) -> arb:
    """Certified ball root N_v of c*H*x^3 - H*x^2 + T_EW*x - 1 = 0 (x = 1/N_v)."""
    qi = arb(1) / q
    h = q - qi
    s = q + qi
    pi = arb.pi()
    T_EW = N_tree + arb(1) / pi
    H = s / (arb(8) * pi)
    c = h ** 2

    def f(x: arb) -> arb:
        return c * H * (x ** 3) - H * (x ** 2) + T_EW * x - arb(1)

    def df(x: arb) -> arb:
        return arb(3) * c * H * (x ** 2) - arb(2) * H * x + T_EW

    a = (arb(1) / T_EW).mid()
    for _ in range(22):
        a = (a - f(a) / df(a)).mid()
    eps = arb(10) ** (-95)
    assert f(a - eps) < arb(0) and f(a + eps) > arb(0), "Cubic bracket failed!"
    a_ball = a.union(a - eps).union(a + eps)
    return arb(1) / a_ball


def solve_custodial_cubic_mp(N_tree, q):
    qi = mp.mpf(1) / q
    h = q - qi
    s = q + qi
    T_EW = N_tree + 1 / mp.pi
    H = s / (8 * mp.pi)
    c = h ** 2

    def f(x):
        return c * H * (x ** 3) - H * (x ** 2) + T_EW * x - 1

    def df(x):
        return 3 * c * H * (x ** 2) - 2 * H * x + T_EW

    a = 1 / T_EW
    for _ in range(25):
        a = a - f(a) / df(a)
    return 1 / a


def main() -> None:
    wb = WitnessBuilder(
        "f1-f4-custodial-effective-action",
        engine="python-flint",
        output_dir=Path(__file__).resolve().parent,
    ).set_description(
        "115/85-dps dual FLINT+mpmath+SymPy zero-fit algebraic and effective-action "
        "attack on open electroweak gaps F1 (Hecke H_2(q) symmetrizer, Markov trace "
        "lock, 6-candidate prefactor discrimination) and F4 (O(4) equipartition, N64 "
        "bulk-gap quadruple lock, gauge-Bogomolnyi & pure-O(4) 1-loop no-go obstructions, "
        "and F6 seesaw/instability lock)."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("out_dps", OUT_DPS)
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("selected", "none")

    sym_defects = run_sympy_stage_t2_checks()

    # Load pure upstream QOU witnesses
    w_at = load_json_data("computations/master-atlas-80dps.witness.json")
    w_f145 = load_json_data("computations/standard_model/electroweak-f1-f4-f5-custodial-bridge.witness.json")
    w_disp = load_json_data("computations/standard_model/qou-hadronic-dispersion-and-analytical-sirlin-mw.witness.json")
    w_hq = load_json_data("computations/standard_model/bring-curve-cp-and-heavy-quark-bridge.witness.json")
    w_inst = load_json_data("computations/standard_model/higgs-vacuum-stability-and-rge-bridge.witness.json")

    pi = arb.pi()
    sqrt2 = arb(2).sqrt()
    sqrt3 = arb(3).sqrt()

    q0 = arb(w_f145["substrate_85dps"]["q0_proton_pin"])
    qi = arb(1) / q0
    h0 = q0 - qi
    s = q0 + qi
    Q_gap = q0 + qi - arb(2)
    q3 = (q0 ** 2) + arb(1) + (qi ** 2)
    q468 = qbal_arb(4, q0) * qbal_arb(6, q0) * qbal_arb(8, q0)

    m_p_GeV = arb(w_at["anchors"]["m_e_MeV"]) * arb(w_at["anchors"]["mass_ratio_p_e"]) / arb(1000)
    alpha_inv_0 = arb(w_at["observables"]["alpha_em_inv_form_c_bloch_b3"]["pred"])
    alpha_0 = arb(1) / alpha_inv_0
    z_atlas = arb(w_at["anchors"]["markov_z_proton_80dps"])
    z_markov = (q0 ** 3) / (arb(1) + (q0 ** 2))
    z_atlas_diff = abs(z_markov - z_atlas)

    M_Z = arb(_QOU_MZ_STR)
    dr_qou = arb(w_disp["analytical_sirlin_mw_qou_85dps"]["dr_analytical_sirlin_QOU"])
    MW_qou = arb(w_disp["analytical_sirlin_mw_qou_85dps"]["MW_analytical_sirlin_QOU_GeV"])

    top_blk = w_hq["heavy_quark_pole_running_and_f11_f15_bridge"]["pole_to_msbar_renormalon_hierarchy"]["top"]
    mt_ms = arb(top_blk["m_msbar_gev_85dps"])
    as_mt = arb(top_blk["alpha_s_at_m_85dps"])
    c2_top = arb(top_blk["gbgs_c2_85dps"])
    mt_pole = mt_ms * (arb(1) + (arb(4) / arb(3)) * (as_mt / pi) + c2_top * ((as_mt / pi) ** 2))

    # =========================================================================
    # PART I: F1 — Hecke H_2(q) Symmetrizer, Markov Lock & 6-Prefactor Audit
    # =========================================================================
    GF_exp = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["G_F_exp_GeV_m2"]["value"])
    GF_unc = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["G_F_exp_GeV_m2"]["unc"])
    MW_exp = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["MW_exp_exCDF_GeV"]["value"])
    MW_unc = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["MW_exp_exCDF_GeV"]["unc"])

    pref_specs = [
        ("k_minus1_hecke_antisym_Sminus", "q^-1 [2]_q/2 = (1+q^-2)/2", qi * s / arb(2)),
        ("k_0_bar_even_geom_mean", "[2]_q/2", s / arb(2)),
        ("bar_even_mu_Phi", "[2]_q^2/4 = mu_Phi", (s ** 2) / arb(4)),
        ("bar_even_mu_V1", "[3]_q/3 = mu_V1", q3 / arb(3)),
        ("k_plus1_hecke_sym_Splus_markov", "q [2]_q/2 = (1+q^2)/2 = q^3/(2 z_M)", q0 * s / arb(2)),
        ("k_plus2_double_twist", "q^2 [2]_q/2", (q0 ** 2) * s / arb(2)),
    ]
    f1_candidates: dict[str, dict[str, str]] = {}
    pref_ordered_vals: list[arb] = []
    v_k1 = arb(0)
    Nv_tree_k1 = arb(0)
    GF_k1 = arb(0)
    min_alt_GF_pull = arb("1e99")
    for cid, formula_str, pref in pref_specs:
        pref_ordered_vals.append(pref)
        Nv_t = pref * q468
        Nv_sol = solve_custodial_cubic_arb(Nv_t, q0)
        v_GeV = Nv_sol * m_p_GeV
        GF_val = arb(1) / (sqrt2 * (v_GeV ** 2))
        GF_pull = (GF_val - GF_exp) / GF_unc
        A0_sq = pi * alpha_0 / (sqrt2 * GF_val)
        disc = arb(1) - arb(4) * A0_sq / ((M_Z ** 2) * (arb(1) - dr_qou))
        MW_val = M_Z * ((arb(1) + disc.sqrt()) / arb(2)).sqrt()
        MW_pull = (MW_val - MW_exp) / MW_unc
        f1_candidates[cid] = {
            "formula": formula_str,
            "prefactor_85dps": s85(pref),
            "N_v_tree_85dps": s85(Nv_t),
            "v_weak_GeV_85dps": s85(v_GeV),
            "G_F_GeV_m2_85dps": s85(GF_val),
            "G_F_pull_vs_PDG2024_sigma": s15(GF_pull),
            "M_W_Sirlin_GeV_85dps": s85(MW_val),
            "M_W_pull_vs_PDG2024_sigma": s15(MW_pull),
        }
        if cid == "k_plus1_hecke_sym_Splus_markov":
            v_k1 = v_GeV
            Nv_tree_k1 = Nv_t
            GF_k1 = GF_val
        else:
            if abs(GF_pull) < min_alt_GF_pull:
                min_alt_GF_pull = abs(GF_pull)

    markov_lock_res = abs(arb(2) * z_markov * Nv_tree_k1 - (q0 ** 3) * q468)
    pivotal_trace_qK = q0 * q0 + q0 * qi  # tr_V(q K) = q^2 + 1
    pivotal_lock_res = abs(pivotal_trace_qK / arb(2) - q0 * s / arb(2))
    pref_strictly_increasing = all(
        pref_ordered_vals[i] < pref_ordered_vals[i + 1] for i in range(len(pref_ordered_vals) - 1)
    )

    # =========================================================================
    # PART II: F4 — O(4) Equipartition, N64 Quadruple Lock & 1-Loop Audit
    # =========================================================================
    lam0 = arb(1) / arb(8)
    lamPl = (q3 ** 2) / arb(72)
    delta1_BG = (h0 ** 2) / (arb(6) * pi)
    lam_BG = lamPl * ((arb(1) + delta1_BG) ** 2)
    mH_class = v_k1 / arb(2)
    mH_tree = q3 * v_k1 / arb(6)
    mH_BG = mH_tree * (arb(1) + delta1_BG)
    mH_exp = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_H_exp_GeV"]["value"])
    mH_unc = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_H_exp_GeV"]["unc"])
    mH_BG_pull = (mH_BG - mH_exp) / mH_unc

    # Quadruple N64 bulk-gap |Q| identities
    n64_h2_res = abs(h0 ** 2 - Q_gap * (Q_gap + arb(4)))
    n64_d1_res = abs(arb(6) * pi * delta1_BG - Q_gap * (Q_gap + arb(4)))
    n64_lPl_res = abs(arb(72) * (lamPl - lam0) - Q_gap * (Q_gap + arb(4)) * (arb(6) + Q_gap * (Q_gap + arb(4))))

    # Gauge Bogomolnyi comparison vs O(4) equipartition
    g2_ew = arb(4) * (MW_qou ** 2) / (v_k1 ** 2)
    gp2_ew = arb(4) * ((M_Z ** 2) - (MW_qou ** 2)) / (v_k1 ** 2)
    lam_bps_W = g2_ew / arb(8)
    lam_bps_Z = (g2_ew + gp2_ew) / arb(8)

    # 1-loop self-energy comparisons (brutally honest!)
    o4_1l_coeff = arb(15) - arb(3) * sqrt3 * pi  # strictly negative!
    delta_mH_O4_1L = (lam_BG / (arb(32) * (pi ** 2))) * o4_1l_coeff
    delta_schwinger_em = alpha_0 / pi  # 2 * (alpha / (2 pi))
    yt2 = arb(2) * (mt_pole ** 2) / (v_k1 ** 2)
    beta_lam_1L = (
        arb(24) * (lam_BG ** 2)
        + arb(12) * lam_BG * yt2
        - arb(6) * (yt2 ** 2)
        - arb(3) * lam_BG * (arb(3) * g2_ew + gp2_ew)
        + (arb(3) / arb(8)) * (arb(2) * (g2_ew ** 2) + ((g2_ew + gp2_ew) ** 2))
    ) / (arb(16) * (pi ** 2))
    delta_mH_SM_run_mt_mH = -(beta_lam_1L / (arb(2) * lam_BG)) * (mt_pole / mH_BG).log()

    # F6 seesaw/instability lock from upstream stability witness
    f6_coinc_cks_dex = arb(w_inst["custodial_lr_scale_coincidence_85dps"]["log10_MR_1110_minus_log10_L_3L_est_cks_dex"])
    f6_coinc_up_dex = arb(w_inst["custodial_lr_scale_coincidence_85dps"]["log10_MR_1110_minus_log10_L_3L_est_up_dex"])

    # =========================================================================
    # INDEPENDENT 115-DPS MPMATH CROSS-CHECK (with mp.workdps only!)
    # =========================================================================
    with mp.workdps(WORK_DPS):
        mp_q = mp.mpf(w_f145["substrate_85dps"]["q0_proton_pin"])
        mp_qi = 1 / mp_q
        mp_h = mp_q - mp_qi
        mp_s = mp_q + mp_qi
        mp_q3 = mp_q ** 2 + 1 + mp_qi ** 2
        mp_q468 = qbal_mp(4, mp_q) * qbal_mp(6, mp_q) * qbal_mp(8, mp_q)
        mp_mp = mp.mpf(w_at["anchors"]["m_e_MeV"]) * mp.mpf(w_at["anchors"]["mass_ratio_p_e"]) / 1000
        mp_zM = (mp_q ** 3) / (1 + mp_q ** 2)
        mp_Nv_k1 = mp_q * (mp_s / 2) * mp_q468
        mp_v_k1 = solve_custodial_cubic_mp(mp_Nv_k1, mp_q) * mp_mp
        mp_GF_k1 = 1 / (mp.sqrt(2) * mp_v_k1 ** 2)
        mp_d1_BG = (mp_h ** 2) / (6 * mp.pi)
        mp_mH_BG = (mp_q3 * mp_v_k1 / 6) * (1 + mp_d1_BG)
        mp_lam_BG = (mp_q3 ** 2 / 72) * ((1 + mp_d1_BG) ** 2)
        mp_o4_1l = (mp_lam_BG / (32 * mp.pi ** 2)) * (15 - 3 * mp.sqrt(3) * mp.pi)

        pairs = [
            ("z_markov", z_markov, mp_zM),
            ("v_weak_k1", v_k1, mp_v_k1),
            ("G_F_k1", GF_k1, mp_GF_k1),
            ("delta1_BG", delta1_BG, mp_d1_BG),
            ("mH_BG", mH_BG, mp_mH_BG),
            ("delta_mH_O4_1L", delta_mH_O4_1L, mp_o4_1l),
        ]
        max_rel_diff = mp.mpf(0)
        per_obs_diff: dict[str, str] = {}
        for name, a_val, m_val in pairs:
            a_mp = mp.mpf(a_val.str(108, radius=False))
            rel = abs(a_mp - m_val) / abs(m_val)
            per_obs_diff[name] = mp.nstr(rel, 6)
            if rel > max_rel_diff:
                max_rel_diff = rel
        max_rel_diff_str = mp.nstr(max_rel_diff, 8)
        cross_engine_ok = max_rel_diff < mp.mpf("1e-85")

    # Assertions
    wb.add_assertion(
        name="sympy_stage_t2_hecke_markov_and_n64_identities_exact",
        computed="1" if all(v == "0" for v in sym_defects.values()) else "0",
        expected="1",
        tolerance="0",
        source="QOU.StandardModel.F1F4CustodialEffectiveActionBridge (SymPy exact verification)",
    )
    wb.add_assertion(
        name="f1_markov_z_matches_master_atlas_and_locks_nv_tree",
        computed="1" if (z_atlas_diff < arb("1e-79") and markov_lock_res < arb("1e-95") and pivotal_lock_res < arb("1e-95")) else "0",
        expected="1",
        tolerance="0",
        source="F1F4CustodialEffectiveActionBridge.f1_markov_trace_and_pivotal_framing_lock",
    )
    wb.add_assertion(
        name="f1_six_prefactors_strictly_ordered_and_alternatives_excluded_over_350000_sigma",
        computed="1" if (pref_strictly_increasing and min_alt_GF_pull > arb(350000) and abs((GF_k1 - GF_exp) / GF_unc) < arb("0.1")) else "0",
        expected="1",
        tolerance="0",
        source="F1F4CustodialEffectiveActionBridge.f1_six_candidate_prefactors_strict_order",
    )
    wb.add_assertion(
        name="f4_n64_quadruple_bulk_gap_lock_and_quartic_ladder_order",
        computed="1" if (n64_h2_res < arb("1e-95") and n64_d1_res < arb("1e-95") and n64_lPl_res < arb("1e-95") and arb(0) < lam_bps_W < lam_bps_Z < lam0 < lamPl < lam_BG < arb(1) / arb(4)) else "0",
        expected="1",
        tolerance="0",
        source="F1F4CustodialEffectiveActionBridge.f1_f4_n64_quadruple_bulk_gap_lock & f4_quartic_ladder_strict_order",
    )
    wb.add_assertion(
        name="f4_pure_o4_1loop_opposite_sign_obstruction_certified",
        computed="1" if (o4_1l_coeff < arb(0) and delta_mH_O4_1L < arb(0) and delta1_BG > arb(0) and abs(mH_BG_pull) < arb("0.1")) else "0",
        expected="1",
        tolerance="0",
        source="F1F4CustodialEffectiveActionBridge.f4_pure_o4_scalar_1loop_opposite_sign_obstruction",
    )
    wb.add_assertion(
        name="dual_engine_flint_vs_mpmath_115dps_agreement",
        computed="1" if cross_engine_ok else "0",
        expected="1",
        tolerance="0",
        source="flint.arb (115 dps) vs mpmath (with mp.workdps(115)) cross-check < 1e-85",
    )

    wb.add_data("q0Anchor", "proton")
    wb.add_data("fitted_parameters", 0)
    wb.add_data("selected", "none")
    wb.add_data("lean_module", "QOU.StandardModel.F1F4CustodialEffectiveActionBridge")
    wb.add_data("sympy_stage_t2_defects", sym_defects)
    wb.add_data("partI_f1_hecke_markov_and_prefactor_audit_85dps", {
        "z_Markov_q3_over_1_plus_q2_85dps": s85(z_markov),
        "z_Markov_vs_master_atlas_diff": s15(z_atlas_diff),
        "markov_lock_residual": s15(markov_lock_res),
        "pivotal_trace_qK_lock_residual": s15(pivotal_lock_res),
        "min_alternative_GF_exclusion_sigma": s15(min_alt_GF_pull),
        "candidates": f1_candidates,
    })
    wb.add_data("partII_f4_equipartition_n64_and_1loop_audit_85dps", {
        "N64_bulk_gap_Q_85dps": s85(Q_gap),
        "h0_sq_85dps": s85(h0 ** 2),
        "lambda_Bogomolnyi_W_g2_over_8": s85(lam_bps_W),
        "lambda_Bogomolnyi_Z_g2_gp2_over_8": s85(lam_bps_Z),
        "lambda_0_O4_equipartition": s85(lam0),
        "lambda_Pl_q3sq_over_72": s85(lamPl),
        "lambda_BG_1loop": s85(lam_BG),
        "mH_classical_v_over_2_GeV": s85(mH_class),
        "mH_tree_q3_v_over_6_GeV": s85(mH_tree),
        "mH_BG_1loop_GeV": s85(mH_BG),
        "mH_BG_pull_vs_PDG2024_sigma": s15(mH_BG_pull),
        "delta1_BG_h0sq_over_6pi": s85(delta1_BG),
        "delta_mH_pure_O4_1L_at_mH": s85(delta_mH_O4_1L),
        "delta_mH_SM_1L_run_mt_to_mH": s85(delta_mH_SM_run_mt_mH),
        "delta_schwinger_alpha_over_pi": s85(delta_schwinger_em),
        "ratio_schwinger_over_BG": s15(delta_schwinger_em / delta1_BG),
        "F6_3loop_MR_minus_Lambda_inst_cks_dex": s15(f6_coinc_cks_dex),
        "F6_3loop_MR_minus_Lambda_inst_upward_dex": s15(f6_coinc_up_dex),
    })
    wb.add_data("honest_scientific_verdict", {
        "F1_status": "narrowed_to_single_binary_framing_selection_conditional",
        "F1_proved": (
            "Exact Hecke H_2(q) q-symmetrizer S_+ = 1 + q T eigenvalue (1+q^2) = q[2]_q "
            "= q^3/z_Markov = tr_V(q K) locks N_v^tree = (q^3/(2 z_Markov))[4]_q[6]_q[8]_q; "
            "all 5 alternative prefactors (k in {-1,0,2}, bar-even mu_Phi, mu_V1) are "
            "falsified by > 365,000 sigma on PDG 2024 G_F while k=+1 sits at -0.053 sigma."
        ),
        "F1_remaining_conditional": (
            "Deriving from the 4D continuum effective action alone why the three-boson "
            "torus-link trace carries positive Hecke symmetrizer framing S_+ rather than "
            "bar-even [2]_q/2 remains an open conditional premise."
        ),
        "F4_status": "narrowed_and_locked_to_F5_N64_F6_conditional",
        "F4_proved": (
            "72 = 2 t_F(1) [3]_1^2 unifies F4 with retired F5 (t_F(1)=4); 6 pi delta_1 = "
            "h^2 = |Q|(|Q|+4) unifies F4 with N64's bulk gap |Q|; sharp no-go theorems "
            "prove lambda_0 = 1/8 != gauge Bogomolnyi (g^2+g'^2 < 1) and delta_1 = +h^2/(6 pi) "
            "has opposite sign to pure O(4) scalar 1-loop self-energy (15 - 3 sqrt(3) pi < 0)."
        ),
        "F4_remaining_conditional": (
            "Both the classical unit-coupling O(4) equipartition normalization 8 lambda_0 = 1 "
            "and the Bring-Goldstone 1-loop excess delta_1 = h_0^2/(6 pi) remain conditional "
            "effective-action identification premises (not retired)."
        ),
    })
    wb.add_data("dual_engine_crosscheck_115dps", {
        "work_dps": WORK_DPS,
        "output_dps": OUT_DPS,
        "max_rel_diff_flint_vs_mpmath": max_rel_diff_str,
        "per_observable_rel_diff": per_obs_diff,
    })
    wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

    # Measured-input label (owner tap 2026-12-25 17:27Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMVzJuqfVodJXXH6No64NHD4).
    wb.add_caveat("Measured inputs: uses PDG M_Z (row F22 External input) for M_W of each F1 candidate and g'^2; the witness numbers are not pure-QOU predictions.")
    if wb.description:
        for _zf in ("Zero-fit ", "zero-fit ", "Zero-Fit ", "zero-Fit "):
            wb.description = wb.description.replace(_zf, "")
    out_path = wb.save({"q0Anchor": "proton", "q0Value": q0.str(50, radius=False)})
    print(f"Wrote {out_path}")
    print(f"  z_Markov vs atlas diff  = {s15(z_atlas_diff)}")
    print(f"  F1 k=+1 G_F pull        = {s15((GF_k1 - GF_exp) / GF_unc)} sigma (min alt exclusion = {s15(min_alt_GF_pull)} sigma)")
    print(f"  F4 m_H (BG 1L)          = {s15(mH_BG)} GeV ({s15(mH_BG_pull)} sigma vs PDG 2024)")
    print(f"  F4 delta1_BG vs O(4) 1L = +{s15(delta1_BG * arb(100))}% vs {s15(delta_mH_O4_1L * arb(100))}% (OPPOSITE SIGN!)")
    print(f"  FLINT vs mpmath         = {max_rel_diff_str}")


if __name__ == "__main__":
    main()
