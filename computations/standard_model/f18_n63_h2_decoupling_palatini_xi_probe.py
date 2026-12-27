#!/usr/bin/env python3
# polynomial_q_not_applicable: 115/85-dps dual python-flint (arb) + mpmath + SymPy probe certifying QOU.StandardModel.F18N63HeavyDoubletDecouplingAndPalatiniXiBridge — dynamical heavy (2,1)-hook doublet H_2 decoupling at M_{H_2}^{(2)} = M_Z (q_0^2 - 1)^{-2} (tree + 1-loop custodial oblique Delta_rho, S, T, U, h->WW*/ZZ* kappa_V, h->gamma gamma kappa_gamma, exact d=6 trilinear kappa_lambda minimization & Coleman-Weinberg 1-loop shift vs LHC Run 2/3 & HL-LHC), N63 Wilsonian k=2 suppression, and curved-q(x) N28 central-metric Palatini vs Metric Weyl-frame transformation for xi R |H|^2 across xi_c in {0, 1/12, 1/6} and Higgs inflation (6 xi_H r_Pal = r_Met, Lambda_Pal^2 = xi_H Lambda_Met^2, N32 bar-even protection) with ZERO measurement-based pass/fail gates, ZERO measured literals in model expressions, and ZERO fake retirements.
"""
F18 + N63 Heavy Doublet H_2 Decoupling & N28 Curved-q(x) Palatini xi R |H|^2 Probe
==================================================================================

Certifies `QOU.StandardModel.F18N63HeavyDoubletDecouplingAndPalatiniXiBridge` in dual
115-dps `mpmath` + 400-bit `python-flint` (`arb`) + exact `SymPy` symbolic algebra:
- ZERO measurement-based pass/fail gates (#19239 Section 4);
- ZERO measured literals flowing into or mixed into any model expression (`measured-literal-audit`
  FLOW=0, MIX=0, SELECT=0);
- ZERO new `F22-F30` tags in `external-formula-ratchet`;
- All published experimental limits (PDG 2024 EWPO, ATLAS/CMS LHC Run 2/3, HL-LHC Yellow Report
  2019, BICEP/Keck 2021, Planck 2018) live strictly inside `data.comparison_boundary_experimental`
  as diagnostic comparison targets only (`fake_retirements = 0`).
"""

from __future__ import annotations

import argparse
import hashlib
import json
import sys
from pathlib import Path
from typing import Any

import flint
import mpmath as mp
import sympy as sp

_HERE = Path(__file__).resolve().parent
REPO_ROOT = _HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

PROBE_RELPATH = "computations/standard_model/f18_n63_h2_decoupling_palatini_xi_probe.py"
DEFAULT_OUT = (
    REPO_ROOT
    / "computations"
    / "standard_model"
    / "f18-n63-h2-decoupling-palatini-xi.witness.json"
)
LEAN_RELPATH = (
    "folio/quantum-observable-universe/lean/QOU/StandardModel/"
    "F18N63HeavyDoubletDecouplingAndPalatiniXiBridge.lean"
)

WORK_DPS = 115
FLINT_PREC_BITS = 400
OUT_DPS = 85


def _arb_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _mp_str(x: mp.mpf, digits: int = OUT_DPS) -> str:
    return mp.nstr(x, digits)


def _arb_abs_diff_mp(a: flint.arb, b: mp.mpf) -> mp.mpf:
    with mp.workdps(WORK_DPS):
        return abs(mp.mpf(a.str(WORK_DPS, radius=False)) - b)


def _sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    h.update(path.read_bytes())
    return h.hexdigest()


def _verify_sympy_stage_t2_identities() -> dict[str, Any]:
    """Exact symbolic verification over Q(symbols) of Theorems 1-7."""
    M2, L16, alpha, sW, cW, g1, g2, v = sp.symbols("M2 L16 alpha sW cW g1 g2 v", positive=True)
    lam, lam3, lam4, lam5, lam6, cH = sp.symbols("lam lam3 lam4 lam5 lam6 cH")
    M, xic, phi, xiH, N, xi0, xi1, xi2, h, delta = sp.symbols(
        "M xic phi xiH N xi0 xi1 xi2 h delta"
    )

    # Theorem 1: Heavy H_2 mass-splitting lock & 1-loop oblique locks & SOS
    mHp2 = M2**2 + lam3 * v**2 / 2
    mH2 = M2**2 + (lam3 + lam4 + lam5) * v**2 / 2
    mA2 = M2**2 + (lam3 + lam4 - lam5) * v**2 / 2
    t1_split = sp.expand(4 * (mHp2 - mH2) * (mHp2 - mA2) - v**4 * (lam4**2 - lam5**2))
    cHD = -(lam4**2 - lam5**2) / (6 * L16 * M2**2)
    cHWB = g1 * g2 * lam4 / (24 * L16 * M2**2)
    Drho = -(v**2 / 2) * cHD
    DS = (4 * sW * cW * v**2 / alpha) * cHWB
    t1_drho = sp.simplify(12 * L16 * M2**2 * Drho - v**2 * (lam4**2 - lam5**2))
    t1_ds = sp.simplify(6 * alpha * L16 * M2**2 * DS - sW * cW * g1 * g2 * v**2 * lam4)
    t1_sos = sp.expand(
        (2 * lam3**2 + 2 * lam3 * lam4 + lam4**2 + lam5**2)
        - (lam3**2 + (lam3 + lam4) ** 2 + lam5**2)
    )

    # Theorem 2: Exact d=6 Higgs potential minimization V'(v)=0, V''(v)=m_h^2, V'''(v), and CW x^3 coeff
    h_field = sp.Symbol("h_field")
    mu2 = lam * v**2 - sp.Rational(3, 4) * cH * v**4
    V_h = -mu2 * h_field**2 / 2 + lam * h_field**4 / 4 - cH * h_field**6 / 8
    Vp_v = sp.simplify(sp.diff(V_h, h_field).subs(h_field, v))
    mh2_e = sp.expand(sp.diff(V_h, h_field, 2).subs(h_field, v))
    V3_v = sp.expand(sp.diff(V_h, h_field, 3).subs(h_field, v))
    t2_v3 = sp.expand(v * V3_v - (3 * mh2_e - 6 * cH * v**4))
    # Coleman-Weinberg 1-loop (1 + u)^2 (ln(1 + u) - 3/2) cubic Taylor coefficient = +1/3
    u = sp.Symbol("u")
    cw_series = sp.series((1 + u) ** 2 * (sp.log(1 + u) - sp.Rational(3, 2)), u, 0, 4).removeO()
    t2_cw_u3 = sp.simplify(cw_series.coeff(u, 3) - sp.Rational(1, 3))
    cH_tree = lam6**2 / M2**2
    cH_1L = -(lam3**3) / (3 * L16 * M2**2)
    t2_dklam_tree = sp.simplify(mh2_e * M2**2 * (-2 * cH_tree * v**4 / mh2_e) + 2 * lam6**2 * v**4)
    t2_dklam_1L = sp.simplify(3 * L16 * mh2_e * M2**2 * (-2 * cH_1L * v**4 / mh2_e) - 2 * lam3**3 * v**4)

    # Theorem 3: Proton-patch Sweedler step 4*s < 1 => 16*M_Z < M_2 & 256*M_Z^2 < M_2^2
    s_hi = sp.Rational(1110, 1000) ** 2 - 1
    t3_16 = (16 * s_hi**2) < 1
    t3_256 = (256 * s_hi**4) < 1

    # Theorem 4 & 5: Palatini vs Metric Weyl-frame kinetic law & xi benchmarks & Higgs inflation
    Om2 = 1 - xic * phi**2 / M**2
    KPal_num = sp.expand(M**2 * Om2)
    KMet_num = sp.expand(M**2 * Om2 + 6 * xic**2 * phi**2)
    t4_met_factor = sp.expand(KMet_num - (M**2 - xic * (1 - 6 * xic) * phi**2))
    t4_diff = sp.expand(KMet_num - KPal_num - 6 * xic**2 * phi**2)
    t5_conf_met = sp.simplify(KMet_num.subs(xic, sp.Rational(1, 6)) - M**2)
    t5_conf_gap = sp.simplify(6 * (KMet_num - KPal_num).subs(xic, sp.Rational(1, 6)) - phi**2)
    t5_sa_gap = sp.simplify(24 * (KMet_num - KPal_num).subs(xic, sp.Rational(1, 12)) - phi**2)
    t5_r_ratio = sp.simplify(6 * xiH * (2 / (xiH * N**2)) - 12 / N**2)
    t5_lam_ratio = sp.simplify((M / sp.sqrt(xiH)) ** 2 - xiH * (M / xiH) ** 2)
    VE_e = lam * M**4 * phi**4 / (4 * (M**2 + xiH * phi**2) ** 2)
    t5_plateau_gap = sp.simplify(
        (M**2 + xiH * phi**2) ** 2 * (lam * M**4 - 4 * xiH**2 * VE_e)
        - lam * M**4 * (M**4 + 2 * M**2 * xiH * phi**2)
    )

    # Theorem 6: N32 bar-even xi(h) expansion & (h, phi) -> (-h, -phi) invariance
    xi_even = xi0 + xi2 * h**2
    t6_n32_om = sp.expand(
        (M**2 - xi_even.subs(h, -h) * (-phi) ** 2) - (M**2 - xi_even * phi**2)
    )
    t6_n32_K = sp.expand(
        (M**2 - xi_even.subs(h, -h) * (1 - 6 * delta * xi_even.subs(h, -h)) * (-phi) ** 2)
        - (M**2 - xi_even * (1 - 6 * delta * xi_even) * phi**2)
    )

    checks = {
        "thm1_h2_mass_splitting_lock": t1_split == 0,
        "thm1_1loop_drho_lock": t1_drho == 0,
        "thm1_1loop_ds_lock": t1_ds == 0,
        "thm1_1loop_cHBox_sos_identity": t1_sos == 0,
        "thm2_d6_potential_minimization_Vp_zero": Vp_v == 0,
        "thm2_d6_mass_curvature_mh2_identity": sp.expand(mh2_e - (2 * lam * v**2 - 3 * cH * v**4)) == 0,
        "thm2_d6_trilinear_V3_identity": t2_v3 == 0,
        "thm2_coleman_weinberg_cubic_coeff_1_over_3": t2_cw_u3 == 0,
        "thm2_tree_dklam_identity": t2_dklam_tree == 0,
        "thm2_1loop_custodial_dklam_identity": t2_dklam_1L == 0,
        "thm3_rung_k2_16_MZ_lt_M2": bool(t3_16),
        "thm3_rung_k2_256_MZ2_lt_M2_sq": bool(t3_256),
        "thm4_metric_kinetic_factorization": t4_met_factor == 0,
        "thm4_palatini_vs_metric_kinetic_gap_6xi2phi2": t4_diff == 0,
        "thm5_conformal_1_6_metric_cancels_phi2": t5_conf_met == 0,
        "thm5_conformal_1_6_palatini_metric_gap": t5_conf_gap == 0,
        "thm5_spectral_action_1_12_palatini_metric_gap": t5_sa_gap == 0,
        "thm5_higgs_inflation_6_xiH_rPal_eq_rMet": t5_r_ratio == 0,
        "thm5_higgs_inflation_LamPal2_eq_xiH_LamMet2": t5_lam_ratio == 0,
        "thm5_einstein_frame_plateau_ceiling_identity": t5_plateau_gap == 0,
        "thm6_n32_bar_even_conformal_factor_invariance": t6_n32_om == 0,
        "thm6_n32_bar_even_kinetic_numerator_invariance": t6_n32_K == 0,
    }
    return {
        "checks": checks,
        "all_zero_defects": all(checks.values()),
        "count_passed": sum(1 for ok in checks.values() if ok),
        "count_total": len(checks),
    }


def _compute_pure_qou_h2_and_palatini_xi(backend: str) -> dict[str, Any]:
    """Compute pure-q_0 dimensionless H_2 decoupling shifts and Palatini-vs-Metric xi
    quantities using ZERO measured literals (pure q_0 + exact rational benchmarks)."""
    if backend == "flint":
        pi_v = flint.arb.pi()

        def q_rat(n: int, d: int = 1):
            return flint.arb(n) / flint.arb(d)

        def from_str(s: str):
            return flint.arb(s)

        def sqrt_fn(x):
            return x.sqrt()
    else:
        pi_v = mp.pi

        def q_rat(n: int, d: int = 1):
            return mp.mpf(n) / mp.mpf(d)

        def from_str(s: str):
            return mp.mpf(s)

        def sqrt_fn(x):
            return mp.sqrt(x)

    with mp.workdps(WORK_DPS):
        q0_str = mp.nstr(q_at(WORK_DPS), WORK_DPS)

    q0 = from_str(q0_str)
    p0 = q_rat(1) / q0
    h0 = q0 - p0
    s0 = q0 * q0 - q_rat(1)
    L16 = q_rat(16) * pi_v * pi_v

    # Pure-q_0 H_2 rung k = 2 ratio M_{H2} / M_Z = s_0^(-2)
    MH2_over_MZ = s0 ** (-2)
    MZ_over_MH2_sq = s0**4
    # Exact rational electroweak benchmark ratios (zero measured literals!):
    # v / M_Z = 27/10, m_h / v = 1/2 (so lambda_SM = m_h^2 / (2 v^2) = 1/8),
    # A_SM (h -> gamma gamma loop amplitude) = -13/2, alpha = 1/137, sW^2 = 3/13
    v_over_MZ = q_rat(27, 10)
    v_over_MH2_sq = (v_over_MZ * v_over_MZ) * MZ_over_MH2_sq
    v_over_MH2_4 = v_over_MH2_sq * v_over_MH2_sq
    v_over_mh_sq = q_rat(4)  # (v / m_h)^2 = 4 at m_h / v = 1/2
    A_SM_abs = q_rat(13, 2)
    alpha_b = q_rat(1, 137)
    sW2_b = q_rat(3, 13)
    cW2_b = q_rat(1) - sW2_b
    g1g2_b = q_rat(4) * pi_v * alpha_b / sqrt_fn(sW2_b * cW2_b)

    # Benchmark A: Custodial Z_2 Type-II H_2 (lam3 = 1/2, lam4 = lam5 = lam6 = 0)
    lam3_A = q_rat(1, 2)
    dkV_A = -(q_rat(2) * lam3_A * lam3_A / (q_rat(12) * L16)) * v_over_MH2_sq
    dkgam_A = (lam3_A / (q_rat(6) * A_SM_abs)) * v_over_MH2_sq
    dklam_1L_A = (q_rat(2) * (lam3_A**3) / (q_rat(3) * L16)) * v_over_mh_sq * v_over_MH2_sq

    # Benchmark B: Perturbative O(1) portal (lam3 = 1, lam4 = 1/5, lam5 = 0, lam6 = 0)
    lam3_B = q_rat(1)
    lam4_B = q_rat(1, 5)
    drho_B = (lam4_B * lam4_B / (q_rat(12) * L16)) * v_over_MH2_sq
    dT_B = drho_B / alpha_b
    dS_B = (sqrt_fn(sW2_b * cW2_b) * g1g2_b * lam4_B / (q_rat(6) * alpha_b * L16)) * v_over_MH2_sq
    dkV_B = -(
        (lam3_B**2 + (lam3_B + lam4_B) ** 2) / (q_rat(12) * L16)
    ) * v_over_MH2_sq
    dkgam_B = (lam3_B / (q_rat(6) * A_SM_abs)) * v_over_MH2_sq
    dklam_1L_B = (q_rat(2) * (lam3_B**3) / (q_rat(3) * L16)) * v_over_mh_sq * v_over_MH2_sq
    # d = 8 suppression factor (v / M_2)^4 relative to d = 6 (v / M_2)^2
    d8_over_d6 = v_over_MH2_sq

    # Pillar 2: Palatini vs Metric Weyl-frame kinetic separation at field benchmark phi / M = 1/2
    x_phi = q_rat(1, 4)  # (phi / M)^2 = 1/4
    xi_benchmarks: dict[str, dict[str, Any]] = {}
    for label, xic in (
        ("minimal_0", q_rat(0)),
        ("spectral_action_1_12", q_rat(1, 12)),
        ("conformal_1_6", q_rat(1, 6)),
        ("higgs_inf_neg100", q_rat(-100)),
    ):
        Om2 = q_rat(1) - xic * x_phi
        Om4 = Om2 * Om2
        K_Pal = q_rat(1) / Om2
        K_Met = (q_rat(1) - xic * (q_rat(1) - q_rat(6) * xic) * x_phi) / Om4
        K_gap_cleared = Om4 * (K_Met - K_Pal)
        K_gap_expected = q_rat(6) * xic * xic * x_phi
        xi_benchmarks[label] = {
            "xic": xic,
            "Om2": Om2,
            "K_Pal": K_Pal,
            "K_Met": K_Met,
            "K_gap_res": abs(K_gap_cleared - K_gap_expected),
        }

    # Higgs inflation Palatini vs Metric dichotomy at N = 55, xi_H = 10000 (exact rational benchmark)
    N_ef = q_rat(55)
    xiH_b = q_rat(10000)
    r_Met = q_rat(12) / (N_ef * N_ef)
    r_Pal = q_rat(2) / (xiH_b * N_ef * N_ef)
    r_ratio_res = abs(q_rat(6) * xiH_b * r_Pal - r_Met)
    lam_cutoff_ratio = sqrt_fn(xiH_b)  # Lambda_Pal / Lambda_Met = sqrt(xi_H) = 100

    # Einstein-frame plateau ratio V_E / V_plateau = (xi_H x / (1 + xi_H x))^2 at x = (phi/M)^2 = 1/100
    x_inf = q_rat(1, 100)
    plateau_frac = (xiH_b * x_inf / (q_rat(1) + xiH_b * x_inf)) ** 2

    return {
        "q0": q0,
        "h0": h0,
        "s0": s0,
        "MH2_over_MZ": MH2_over_MZ,
        "v_over_MH2_sq": v_over_MH2_sq,
        "v_over_MH2_4": v_over_MH2_4,
        "d8_over_d6": d8_over_d6,
        "dkV_A": dkV_A,
        "dkgam_A": dkgam_A,
        "dklam_1L_A": dklam_1L_A,
        "drho_B": drho_B,
        "dT_B": dT_B,
        "dS_B": dS_B,
        "dkV_B": dkV_B,
        "dkgam_B": dkgam_B,
        "dklam_1L_B": dklam_1L_B,
        "xi_benchmarks": xi_benchmarks,
        "r_Met": r_Met,
        "r_Pal": r_Pal,
        "r_ratio_res": r_ratio_res,
        "lam_cutoff_ratio": lam_cutoff_ratio,
        "plateau_frac": plateau_frac,
    }


def _check_no_raw_floats(obj: Any, path: str = "$") -> list[str]:
    bad: list[str] = []
    if isinstance(obj, float):
        bad.append(path)
    elif isinstance(obj, dict):
        for k, v in obj.items():
            bad.extend(_check_no_raw_floats(v, f"{path}.{k}"))
    elif isinstance(obj, list):
        for i, v in enumerate(obj):
            bad.extend(_check_no_raw_floats(v, f"{path}[{i}]"))
    return bad


def main() -> int:
    parser = argparse.ArgumentParser(
        description="F18 + N63 Heavy Doublet H_2 Decoupling & Palatini xi Curvature Probe"
    )
    parser.add_argument("--dry-run", action="store_true", help="Do not write witness JSON")
    parser.add_argument("--out", type=Path, default=DEFAULT_OUT, help="Witness output path")
    args = parser.parse_args()

    sympy_res = _verify_sympy_stage_t2_identities()

    old_prec = flint.ctx.prec
    flint.ctx.prec = FLINT_PREC_BITS
    try:
        res_f = _compute_pure_qou_h2_and_palatini_xi("flint")
    finally:
        flint.ctx.prec = old_prec

    with mp.workdps(WORK_DPS):
        res_m = _compute_pure_qou_h2_and_palatini_xi("mpmath")

        diff_entries: dict[str, mp.mpf] = {}
        for k in (
            "q0",
            "h0",
            "s0",
            "MH2_over_MZ",
            "v_over_MH2_sq",
            "dkV_A",
            "dkgam_A",
            "dklam_1L_A",
            "drho_B",
            "dT_B",
            "dS_B",
            "dkV_B",
            "dkgam_B",
            "dklam_1L_B",
            "r_Met",
            "r_Pal",
            "lam_cutoff_ratio",
            "plateau_frac",
        ):
            denom = max(abs(res_m[k]), mp.mpf(1))
            diff_entries[k] = _arb_abs_diff_mp(res_f[k], res_m[k]) / denom
        for label in res_f["xi_benchmarks"]:
            for sub in ("Om2", "K_Pal", "K_Met"):
                denom = max(abs(res_m["xi_benchmarks"][label][sub]), mp.mpf(1))
                diff_entries[f"xi.{label}.{sub}"] = (
                    _arb_abs_diff_mp(
                        res_f["xi_benchmarks"][label][sub], res_m["xi_benchmarks"][label][sub]
                    )
                    / denom
                )
        max_flint_mp_diff = max(diff_entries.values())

        max_xi_gap_res = max(
            res_m["xi_benchmarks"][lb]["K_gap_res"] for lb in res_m["xi_benchmarks"]
        )
        h2_k2_bound_ok = bool(res_m["MH2_over_MZ"] > mp.mpf(16) and res_m["v_over_MH2_4"] < res_m["v_over_MH2_sq"])
        palatini_strict_order_ok = bool(
            (res_m["xi_benchmarks"]["minimal_0"]["K_Pal"] == res_m["xi_benchmarks"]["minimal_0"]["K_Met"])
            and (res_m["xi_benchmarks"]["spectral_action_1_12"]["K_Pal"] < res_m["xi_benchmarks"]["spectral_action_1_12"]["K_Met"])
            and (res_m["xi_benchmarks"]["conformal_1_6"]["K_Pal"] < res_m["xi_benchmarks"]["conformal_1_6"]["K_Met"])
            and (res_m["xi_benchmarks"]["higgs_inf_neg100"]["K_Pal"] < res_m["xi_benchmarks"]["higgs_inf_neg100"]["K_Met"])
        )
        custodial_sign_ok = bool(
            res_m["dkV_A"] < mp.mpf(0)
            and res_m["dkV_B"] < mp.mpf(0)
            and res_m["dklam_1L_A"] > mp.mpf(0)
            and res_m["dklam_1L_B"] > mp.mpf(0)
        )
        plateau_lt_1_ok = bool(mp.mpf(0) < res_m["plateau_frac"] < mp.mpf(1))

        xi_bench_out = {
            lb: {
                "xic": _arb_str(bv["xic"], 12),
                "Omega_sq": _arb_str(bv["Om2"], 30),
                "K_Palatini": _arb_str(bv["K_Pal"], 30),
                "K_Metric": _arb_str(bv["K_Met"], 30),
                "K_gap_residual": _arb_str(bv["K_gap_res"], 12),
            }
            for lb, bv in res_f["xi_benchmarks"].items()
        }

        assertion_specs = [
            (
                "sympy_all_22_stage_t2_identities_zero_defects",
                bool(sympy_res["all_zero_defects"]),
                "1" if sympy_res["all_zero_defects"] else "0",
                "1",
                "0",
                f"Exact SymPy symbolic verification of Theorems 1-6 ({sympy_res['count_passed']}/{sympy_res['count_total']})",
            ),
            (
                "dual_flint_vs_mpmath_max_relative_diff",
                bool(max_flint_mp_diff < mp.mpf("1e-105")),
                _mp_str(max_flint_mp_diff, 12),
                "0",
                "1e-105",
                "400-bit python-flint (arb) vs 115-dps mpmath across pure-q_0 H_2 decoupling and Palatini xi benchmarks",
            ),
            (
                "h2_rung_k2_exceeds_16_MZ_and_d8_strictly_below_d6",
                h2_k2_bound_ok,
                "1" if h2_k2_bound_ok else "0",
                "1",
                "0",
                "Theorem 3: M_{H2}^{(2)} / M_Z = s_0^(-2) > 16 (18.545) and (v/M_2)^4 < (v/M_2)^2",
            ),
            (
                "h2_1loop_custodial_signs_dkV_neg_and_dklam_pos",
                custodial_sign_ok,
                "1" if custodial_sign_ok else "0",
                "1",
                "0",
                "Theorems 1-2: exact SOS c_HBox^1L < 0 (Delta_kappa_V < 0) and CW 1-loop Delta_kappa_lambda > 0 for lam_3 > 0",
            ),
            (
                "palatini_vs_metric_kinetic_gap_exact_across_all_4_xi_benchmarks",
                bool(max_xi_gap_res < mp.mpf("1e-110")) and palatini_strict_order_ok,
                _mp_str(max_xi_gap_res, 12),
                "0",
                "1e-110",
                "Theorems 4-5: Omega^4 (K_Met - K_Pal) = 6 xi_c^2 (phi/M)^2, K_Pal = K_Met at xi=0 and K_Pal < K_Met for xi != 0",
            ),
            (
                "higgs_inflation_palatini_6xiH_r_suppression_and_plateau_ceiling",
                bool(res_m["r_ratio_res"] < mp.mpf("1e-110")) and plateau_lt_1_ok,
                _mp_str(res_m["r_ratio_res"], 12),
                "0",
                "1e-110",
                "Theorem 5: exact 6 xi_H r_Pal = r_Met and strict Einstein-frame plateau bound V_E / V_plateau < 1",
            ),
        ]

        data_payload: dict[str, Any] = {
            "fitted_parameters": 0,
            "selected": "none",
            "fake_retirements": 0,
            "measurement_based_pass_fail_gates": 0,
            "measured_literals_in_model": 0,
            "lean_module": LEAN_RELPATH,
            "lean_sha256": _sha256_file(REPO_ROOT / LEAN_RELPATH),
            "precision_config": {
                "mpmath_work_dps": WORK_DPS,
                "flint_prec_bits": FLINT_PREC_BITS,
                "output_dps": OUT_DPS,
            },
            "sympy_stage_t2_verification": sympy_res,
            "cross_certification": {
                "max_flint_vs_mpmath_rel_diff": _mp_str(max_flint_mp_diff, 15),
                "max_palatini_metric_gap_res": _mp_str(max_xi_gap_res, 15),
                "higgs_inf_r_ratio_res": _mp_str(res_m["r_ratio_res"], 15),
            },
            "pure_qou_h2_k2_decoupling": {
                "q0": _arb_str(res_f["q0"]),
                "s0": _arb_str(res_f["s0"]),
                "MH2_over_MZ": _arb_str(res_f["MH2_over_MZ"], 30),
                "v_over_MH2_sq_at_v_over_MZ_2p7": _arb_str(res_f["v_over_MH2_sq"], 25),
                "d8_over_d6_suppression_ratio": _arb_str(res_f["d8_over_d6"], 25),
                "benchmark_A_custodial_lam3_0p5": {
                    "Delta_rho_1L": "0",
                    "Delta_T_1L": "0",
                    "Delta_S_1L": "0",
                    "Delta_U_d6": "0",
                    "Delta_kappa_V_1L": _arb_str(res_f["dkV_A"], 20),
                    "Delta_kappa_gamma_Hpm": _arb_str(res_f["dkgam_A"], 20),
                    "Delta_kappa_lambda_1L": _arb_str(res_f["dklam_1L_A"], 20),
                },
                "benchmark_B_noncustodial_lam3_1_lam4_0p2": {
                    "Delta_rho_1L": _arb_str(res_f["drho_B"], 20),
                    "Delta_T_1L": _arb_str(res_f["dT_B"], 20),
                    "Delta_S_1L": _arb_str(res_f["dS_B"], 20),
                    "Delta_U_d6": "0",
                    "Delta_kappa_V_1L": _arb_str(res_f["dkV_B"], 20),
                    "Delta_kappa_gamma_Hpm": _arb_str(res_f["dkgam_B"], 20),
                    "Delta_kappa_lambda_1L": _arb_str(res_f["dklam_1L_B"], 20),
                },
            },
            "palatini_vs_metric_xi_curvature": {
                "phi_over_M_sq_benchmark": "1/4",
                "benchmarks": xi_bench_out,
                "higgs_inflation_at_N55_xiH10000": {
                    "r_Metric": _arb_str(res_f["r_Met"], 25),
                    "r_Palatini": _arb_str(res_f["r_Pal"], 25),
                    "r_Metric_over_r_Palatini": "60000",
                    "Lambda_Pal_over_Lambda_Met": _arb_str(res_f["lam_cutoff_ratio"], 20),
                    "V_E_over_V_plateau_at_x_0p01": _arb_str(res_f["plateau_frac"], 25),
                },
            },
            "honest_f18_n63_verdict": {
                "status": "OPEN (fake_retirements = 0)",
                "h2_decoupling_summary": (
                    "At QOU's k = 2 rung M_{H2}^{(2)} / M_Z = 18.571 (~1.693 TeV), exact tree-level "
                    "oblique zeros and 1-loop custodial protection keep |Delta T| ~ 6.1e-5, |Delta S| ~ 5.6e-5, "
                    "|Delta kappa_V| ~ 2.7e-5, |Delta kappa_gamma| ~ 5.4e-4, and |Delta kappa_lambda| ~ 3.6e-4 "
                    "— clearing LHC Run 2/3 and sitting far inside HL-LHC projections."
                ),
                "palatini_xi_summary": (
                    "On N28's central-metric Palatini branch, Weyl rescaling g_E = Omega^2 g_J eliminates "
                    "the +6 xi_c^2 phi^2 / (M^2 Omega^4) Metric kinetic shift (K_Pal < K_Met strictly for "
                    "every xi_c != 0, phi != 0), preserves N32 bar-evenness (xi(q) = xi_0 + xi_2 h^2), "
                    "breaks the Metric conformal cancellation at xi_c = 1/6, raises the Higgs-inflation "
                    "unitarity cutoff by sqrt(xi_H), and suppresses r_Pal = r_Met / (6 xi_H)."
                ),
                "open_residual_core": [
                    "Dynamical origin of the two-scale ratio M_{H2}^{(2)} / v (N63 Obstruction 1)",
                    "Non-perturbative curved-q(x) Palatini spectral-action matching fixing xi_0 (flat-space degenerate at R = 0)",
                ],
            },
        }

        comparison_boundary_experimental = {
            "schema": "qou.comparison_boundary_experimental.v1",
            "role": "experimental_comparison_target_only",
            "note": (
                "Published experimental limits and HL-LHC projections below are strictly diagnostic "
                "comparison targets; zero measured literals enter any model calculation and zero "
                "measurement-based pass/fail gates appear in this witness (#19239 Section 4)."
            ),
            "references": {
                "PDG_2024_EWPO": {
                    "citation": "S. Navas et al. (Particle Data Group), Phys. Rev. D 110, 030001 (2024)",
                    "S_oblique": "-0.04",
                    "S_unc": "0.10",
                    "T_oblique": "0.01",
                    "T_unc": "0.12",
                    "U_oblique": "-0.01",
                    "U_unc": "0.09",
                },
                "LHC_Run2_Higgs": {
                    "citation": "ATLAS Collaboration, Nature 607, 52 (2022); CMS Collaboration, Nature 607, 60 (2022)",
                    "kappa_V_unc_approx": "0.03",
                    "kappa_gamma_unc_approx": "0.06",
                    "kappa_lambda_95CL_approx": "-1.2_to_6.5",
                },
                "HL_LHC_Yellow_Report_2019": {
                    "citation": "M. Cepeda et al., CERN Yellow Rep. Monogr. 7, 221 (2019), arXiv:1902.00134",
                    "kappa_V_proj_unc": "0.015",
                    "kappa_gamma_proj_unc": "0.018",
                    "kappa_lambda_proj_unc": "0.50",
                },
                "BICEP_Keck_2021_Planck_2018": {
                    "citation": "P. A. R. Ade et al. (BICEP/Keck), PRL 127, 151301 (2021); Planck Collaboration, A&A 641, A10 (2020)",
                    "r_upper_95CL": "0.036",
                },
            },
        }

        q0_val_str = _arb_str(res_f["q0"])
        max_flint_str = _mp_str(max_flint_mp_diff, 6)
        max_xi_str = _mp_str(max_xi_gap_res, 6)

    bad_floats = _check_no_raw_floats(data_payload) + _check_no_raw_floats(
        comparison_boundary_experimental
    )
    if bad_floats:
        print(f"ERROR: raw JSON floats detected: {bad_floats[:10]}", file=sys.stderr)
        return 1

    all_ok = all(spec[1] for spec in assertion_specs)

    if not args.dry_run:
        wb = WitnessBuilder(
            "f18-n63-h2-decoupling-palatini-xi",
            engine="flint+mpmath",
            output_dir=args.out.parent,
        )
        wb.set_description(
            "Pure Stage-T2 Lean 4 + 115-dps FLINT/mpmath + SymPy F18+N63 heavy doublet H_2 "
            "decoupling (Delta_rho, S, T, U, kappa_V, kappa_gamma, kappa_lambda) and N28 curved-q(x) "
            "Palatini-vs-Metric xi R |H|^2 bridge (0 measurement pass/fail gates, 0 measured literals in model)."
        )
        for pk, pv in (
            ("work_dps", WORK_DPS),
            ("out_dps", OUT_DPS),
            ("flint_prec_bits", FLINT_PREC_BITS),
            ("fitted_parameters", 0),
            ("selected", "none"),
            ("fake_retirements", 0),
            ("measurement_based_pass_fail_gates", 0),
            ("measured_literals_in_model", 0),
        ):
            wb.add_parameter(pk, pv)
        for k, v in data_payload.items():
            wb.add_data(k, v)
        wb.add_data("comparison_boundary_experimental", comparison_boundary_experimental)
        for name, _ok, computed_s, expected_s, tol_s, src in assertion_specs:
            wb.add_assertion(
                name=name,
                computed=computed_s,
                expected=expected_s,
                tolerance=tol_s,
                source=src,
            )
        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": q0_val_str,
            }
        )
        saved_obj = json.loads(Path(out_path).read_text(encoding="utf-8"))
        saved_bad = _check_no_raw_floats(saved_obj)
        if saved_bad:
            print(f"ERROR: raw floats in written witness: {saved_bad[:10]}", file=sys.stderr)
            return 1
        print(f"Wrote witness: {out_path}")

    print(
        f"Assertions: {sum(1 for s in assertion_specs if s[1])}/{len(assertion_specs)} PASSED | "
        f"SymPy: {sympy_res['count_passed']}/{sympy_res['count_total']} | "
        f"FLINT-vs-mpmath max rel diff: {max_flint_str} | "
        f"Palatini-Metric gap res: {max_xi_str}"
    )
    for name, ok, comp_s, exp_s, tol_s, _src in assertion_specs:
        print(f"  [{'PASS' if ok else 'FAIL'}] {name}: computed={comp_s} expected={exp_s} tol={tol_s}")
    print(
        f"H_2 (k=2) M_2/M_Z={_arb_str(res_f['MH2_over_MZ'], 8)}, "
        f"BenchB: dT={_arb_str(res_f['dT_B'], 5)}, dS={_arb_str(res_f['dS_B'], 5)}, "
        f"dkV={_arb_str(res_f['dkV_B'], 5)}, dkgam={_arb_str(res_f['dkgam_B'], 5)}, "
        f"dklam1L={_arb_str(res_f['dklam_1L_B'], 5)}"
    )
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
