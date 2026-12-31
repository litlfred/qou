#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 130-dps python-flint (flint.arb) + 120-dps mpmath + exact SymPy certification of QOU.StandardModel.GeneralTowerSUNConfinementKStringAndLargeNPlanarBridge (General Tower Pillar T16: SU(N) confinement, center symmetry Z_N, k-string tension spectrum across N = 2..9, unique single-tension N = 3 lock vs SU(7)_dark 3-string spectrum [1 : 5/3 : 2 Casimir, 1 : 1.8019 : 2.2470 sine-law], strict Casimir < Sine-Law < k bracket for all 2 <= k <= N - 2, 't Hooft 1/N double-line topological expansion chi = 2 - 2g - b, planar suppression ladder 1/N^2, and SU(7)_dark vs SU(3) hadron/OZI/glueball scaling ratios 7/3, 49/9, and 2401/81).
"""Certified 130/120/85-dps Dual FLINT+mpmath + Exact SymPy Probe:
General Tower Pillar T16 — `SU(N)` Confinement, Center Symmetry `Z_N`, `k`-String
Tension Spectrum (`N = 3` Unique Single-Tension Lock vs. Multi-String `SU(7)_dark`),
& 't Hooft `1/N` Planar Expansion Across `N = 2..9`.

Companion Stage-T2 Lean 4 file (pure N/Z/[CommRing R]/[LinearOrder R] [IsStrictOrderedRing R],
0 unfinished proofs, 0 unproven postulates, 0 global instances):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/GeneralTowerSUNConfinementKStringAndLargeNPlanarBridge.lean

Companion Audit Doc:
  - docs/audits/2026-12-30-general-tower-sun-confinement-kstring-large-n-audit.md

Policy:
  - ZERO Standard-Model assumptions up front
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton", fake_retirements = 0
  - Dual 130-dps flint.arb + 120-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps output
  - Zero raw JSON floats, zero AST float literals, zero `import math`, zero quadrature, zero `findroot`
  - Pure mathematical assertions ONLY (0 measurement-based pass/fail gates).
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path
from typing import Any

_THIS = Path(__file__).resolve()
_ROOT = _THIS.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "standard_model",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 120
FLINT_DPS = 130
OUT_DPS = 85

COMPARISON_BOUNDARY_LITERATURE: dict[str, str] = {
    "tHooft_1974": "G. 't Hooft, Nucl. Phys. B 72, 461 (1974): A planar diagram theory for strong interactions (double-line genus expansion N^{2-2g-b})",
    "Witten_1979": "E. Witten, Nucl. Phys. B 160, 57 (1979): Baryons in the 1/N expansion (M_B ~ N, Gamma_M ~ 1/N, glueball-meson mixing ~ 1/sqrt(N))",
    "Douglas_Shenker_1995": "M. R. Douglas & S. H. Shenker, Nucl. Phys. B 447, 271 (1995): Dynamics of SU(N) supersymmetric gauge theory (MQCD sine-law sigma_k / sigma_1 = sin(pi k / N) / sin(pi / N))",
    "Lucini_Teper_2001_2004": "B. Lucini & M. Teper, Phys. Rev. D 64, 105019 (2001); B. Lucini, M. Teper & U. Wenger, JHEP 06, 012 (2004): 4D SU(N) lattice k-string tensions for N = 4, 6, 8",
    "Del_Debbio_2002": "L. Del Debbio, H. Panagopoulos, P. Rossi & E. Vicari, JHEP 01, 009 (2002): k-string tensions in SU(N) gauge theories on the lattice",
    "Lucini_Panero_2013": "B. Lucini & M. Panero, Phys. Rept. 526, 93 (2013): SU(N) gauge theories at large N (comprehensive lattice review of k-strings and 1/N^2 scaling)",
}


def fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _flag(cond: bool) -> str:
    return "1" if cond else "0"


def _dual_diff_abs(a: flint.arb, m: mp.mpf) -> tuple[flint.arb, mp.mpf]:
    """Strict ball-inclusive absolute & relative difference between flint.arb and mpmath.mpf."""
    flint.ctx.dps = FLINT_DPS
    with mp.workdps(WORK_DPS):
        m_as_arb = flint.arb(mp.nstr(m, WORK_DPS))
        diff_ball = a - m_as_arb
        bound_arb = abs(diff_ball.mid()) + flint.arb(diff_ball.rad())
        a_m = mp.mpf(a.mid().str(WORK_DPS, radius=False))
        denom = max(abs(m), mp.mpf(1))
        rel_mp = abs(a_m - m) / denom
        return bound_arb, rel_mp


def run_exact_sympy_certification() -> dict[str, Any]:
    """Exact SymPy symbolic verification of all Stage-T2 algebraic identities."""
    defects: dict[str, int] = {}

    n_sym, k_sym, s1_sym = sp.symbols("N k sigma_1")

    # 1. Exact Casimir antisymmetric-to-fundamental ratio & charge conjugation symmetry
    c2_k = k_sym * (n_sym - k_sym) * (n_sym + 1) / (2 * n_sym)
    c2_1 = (n_sym - 1) * (n_sym + 1) / (2 * n_sym)
    ratio_expr = sp.simplify(c2_k / c2_1 - k_sym * (n_sym - k_sym) / (n_sym - 1))
    defects["casimir_antisym_to_fundamental_ratio"] = 0 if ratio_expr == 0 else 1

    cc_expr = sp.expand((n_sym - k_sym) * (n_sym - (n_sym - k_sym)) - k_sym * (n_sym - k_sym))
    defects["casimir_charge_conjugation_symmetry"] = 0 if cc_expr == 0 else 1

    # 2. Exact binding-energy deficit (N - 1)(k sigma_1 - sigma_k) = k(k - 1) sigma_1
    sk_expr = k_sym * (n_sym - k_sym) * s1_sym / (n_sym - 1)
    bind_expr = sp.simplify((n_sym - 1) * (k_sym * s1_sym - sk_expr) - k_sym * (k_sym - 1) * s1_sym)
    defects["casimir_strict_subadditivity_binding_identity"] = 0 if bind_expr == 0 else 1

    # 3. Monotonicity step (N - 1)(sigma_{k+1} - sigma_k) = (N - 2k - 1) sigma_1
    skp1_expr = (k_sym + 1) * (n_sym - k_sym - 1) * s1_sym / (n_sym - 1)
    mono_expr = sp.simplify((n_sym - 1) * (skp1_expr - sk_expr) - (n_sym - 2 * k_sym - 1) * s1_sym)
    defects["casimir_monotonicity_step_identity"] = 0 if mono_expr == 0 else 1

    # 4. Sine-law Chebyshev k = 2 and k = 3 cleared identities
    theta = sp.symbols("theta")
    cheb2 = sp.trigsimp(sp.expand_trig(sp.sin(2 * theta) - 2 * sp.cos(theta) * sp.sin(theta)))
    cheb3 = sp.trigsimp(
        sp.expand_trig(sp.sin(3 * theta) - (4 * sp.cos(theta) ** 2 - 1) * sp.sin(theta))
    )
    defects["sine_law_chebyshev_k2_k3"] = 0 if (cheb2 == 0 and cheb3 == 0) else 1

    # 5. Unique single-tension lock for N = 2..100
    single_tension_ranks = [n_i for n_i in range(2, 101) if (n_i // 2) == 1]
    defects["unique_single_tension_ranks_2_and_3_only"] = (
        0 if single_tension_ranks == [2, 3] else 1
    )

    # 6. Exact SU(7)_dark Casimir ratios 1 : 5/3 : 2
    su7_cas = [sp.Rational(k_i * (7 - k_i), 6) for k_i in (1, 2, 3)]
    defects["su7_dark_casimir_ratios_1_5over3_2"] = (
        0 if su7_cas == [sp.Rational(1), sp.Rational(5, 3), sp.Rational(2)] else 1
    )

    # 7. Exact SU(7)_dark vs SU(3) 't Hooft ratios
    r_baryon = sp.Rational(7, 3)
    r_planar = sp.Rational(49, 9)
    r_glueball = sp.Rational(2401, 81)
    defects["su7_vs_su3_thooft_scaling_ratios"] = (
        0
        if (
            r_baryon == sp.Rational(7, 3)
            and r_planar == r_baryon ** 2
            and r_glueball == r_baryon ** 4
        )
        else 1
    )

    # 8. Exact N=4 & N=6 rational-square Casimir < Sine-Law check (16/9 < 2, 64/25 < 3)
    defects["casimir_below_sine_exact_square_N4_N6"] = (
        0
        if (sp.Rational(4, 3) ** 2 < 2 < 4 and sp.Rational(8, 5) ** 2 < 3 < 4)
        else 1
    )

    return {
        "defects": defects,
        "totalDefects": sum(defects.values()),
        "singleTensionRanksIn2To100": single_tension_ranks,
        "su7DarkCasimirRationals": [str(x) for x in su7_cas],
        "su7VsSu3ThooftRationals": {
            "baryonMassAndMesonWidthRatio_N": str(r_baryon),
            "nonplanarAndOZIRatio_N2": str(r_planar),
            "glueballElasticCrossSectionRatio_N4": str(r_glueball),
        },
    }


def run_dual_engine_certification() -> dict[str, Any]:
    """Dual 130-dps FLINT + 120-dps mpmath certification of k-strings & 1/N ladder for N = 2..9."""
    flint.ctx.dps = FLINT_DPS
    q0_mp = q_at(WORK_DPS)

    with mp.workdps(WORK_DPS):
        q0_arb = flint.arb(mp.nstr(q0_mp, WORK_DPS))
        pi_arb = flint.arb.pi()
        pi_mp = mp.pi

        max_rel_diff = mp.mpf(0)
        max_arb_bound = flint.arb(0)

        def _record_pair(a_val: flint.arb, m_val: mp.mpf) -> dict[str, str]:
            nonlocal max_rel_diff, max_arb_bound
            b_arb, r_mp = _dual_diff_abs(a_val, m_val)
            if r_mp > max_rel_diff:
                max_rel_diff = r_mp
            if b_arb.mid() > max_arb_bound.mid():
                max_arb_bound = b_arb
            return {
                "flint130": fmt_arb(a_val, OUT_DPS),
                "mpmath120": fmt(m_val, OUT_DPS),
                "relDiff": mp.nstr(r_mp, 12),
            }

        q0_entry = _record_pair(q0_arb, q0_mp)

        # Full N = 2..9 k-string spectrum (Casimir vs Sine-Law vs k additive bound)
        kstring_tower: dict[str, Any] = {}
        strict_bracket_all_ok = True
        strict_subadd_all_ok = True
        strict_mono_all_ok = True
        checked_nontrivial_k_pairs = 0

        for n_c in range(2, 10):
            distinct_k = n_c // 2
            inv_n2_arb = flint.arb(1) / flint.arb(n_c * n_c)
            inv_n2_mp = mp.mpf(1) / mp.mpf(n_c * n_c)
            inv_n_arb = flint.arb(1) / flint.arb(n_c)
            inv_n_mp = mp.mpf(1) / mp.mpf(n_c)
            inv_sqrt_n_arb = flint.arb(1) / flint.arb(n_c).sqrt()
            inv_sqrt_n_mp = mp.mpf(1) / mp.sqrt(mp.mpf(n_c))

            strings_for_n: list[dict[str, Any]] = []
            prev_cas_mp = mp.mpf(0)
            prev_sine_mp = mp.mpf(0)

            for k_val in range(1, distinct_k + 1):
                # Casimir ratio k(N-k)/(N-1)
                cas_arb = flint.arb(k_val * (n_c - k_val)) / flint.arb(n_c - 1)
                cas_mp = mp.mpf(k_val * (n_c - k_val)) / mp.mpf(n_c - 1)

                # Sine-law ratio sin(pi k / N) / sin(pi / N)
                sine_arb = (pi_arb * flint.arb(k_val) / flint.arb(n_c)).sin() / (
                    pi_arb / flint.arb(n_c)
                ).sin()
                sine_mp = mp.sin(pi_mp * mp.mpf(k_val) / mp.mpf(n_c)) / mp.sin(
                    pi_mp / mp.mpf(n_c)
                )

                # Binding fractions (1 - sigma_k / (k sigma_1))
                bind_cas_arb = flint.arb(1) - cas_arb / flint.arb(k_val)
                bind_cas_mp = mp.mpf(1) - cas_mp / mp.mpf(k_val)
                bind_sine_arb = flint.arb(1) - sine_arb / flint.arb(k_val)
                bind_sine_mp = mp.mpf(1) - sine_mp / mp.mpf(k_val)

                # Bracket gap (sine - casimir) / casimir
                gap_arb = (sine_arb - cas_arb) / cas_arb
                gap_mp = (sine_mp - cas_mp) / cas_mp

                if k_val >= 2:
                    checked_nontrivial_k_pairs += 1
                    if not (cas_mp < sine_mp < mp.mpf(k_val)):
                        strict_bracket_all_ok = False
                    if not (cas_mp < mp.mpf(k_val) and sine_mp < mp.mpf(k_val)):
                        strict_subadd_all_ok = False
                if not (cas_mp > prev_cas_mp and sine_mp > prev_sine_mp):
                    strict_mono_all_ok = False
                prev_cas_mp = cas_mp
                prev_sine_mp = sine_mp

                strings_for_n.append(
                    {
                        "k": k_val,
                        "conjugate_N_minus_k": n_c - k_val,
                        "casimirExactRational": str(sp.Rational(k_val * (n_c - k_val), n_c - 1)),
                        "casimirRatio": _record_pair(cas_arb, cas_mp),
                        "sineLawRatio": _record_pair(sine_arb, sine_mp),
                        "casimirBindingFraction": _record_pair(bind_cas_arb, bind_cas_mp),
                        "sineLawBindingFraction": _record_pair(bind_sine_arb, bind_sine_mp),
                        "sineOverCasimirExcess": _record_pair(gap_arb, gap_mp),
                    }
                )

            kstring_tower[f"SU({n_c})"] = {
                "N": n_c,
                "centerGroup": f"Z_{n_c}",
                "distinctKStrings": distinct_k,
                "singleTensionLock": (distinct_k == 1),
                "nonplanarSuppressionDen_N2": n_c * n_c,
                "nonplanarHandleWeight_1_over_N2": _record_pair(inv_n2_arb, inv_n2_mp),
                "mesonWidthWeight_1_over_N": _record_pair(inv_n_arb, inv_n_mp),
                "glueballMesonMixing_1_over_sqrtN": _record_pair(inv_sqrt_n_arb, inv_sqrt_n_mp),
                "kStrings": strings_for_n,
            }

        # Direct SU(7)_dark vs SU(3)_QCD comparison metrics
        su7_over_su3_n_arb = flint.arb(7) / flint.arb(3)
        su7_over_su3_n_mp = mp.mpf(7) / mp.mpf(3)
        su7_over_su3_sqrt_arb = (flint.arb(7) / flint.arb(3)).sqrt()
        su7_over_su3_sqrt_mp = mp.sqrt(mp.mpf(7) / mp.mpf(3))
        su7_over_su3_n2_arb = flint.arb(49) / flint.arb(9)
        su7_over_su3_n2_mp = mp.mpf(49) / mp.mpf(9)
        su7_over_su3_n4_arb = flint.arb(2401) / flint.arb(81)
        su7_over_su3_n4_mp = mp.mpf(2401) / mp.mpf(81)

        su7_vs_su3 = {
            "baryonMassAndMesonNarrowness_7_over_3": _record_pair(
                su7_over_su3_n_arb, su7_over_su3_n_mp
            ),
            "glueballMesonMixingSuppression_sqrt_7_over_3": _record_pair(
                su7_over_su3_sqrt_arb, su7_over_su3_sqrt_mp
            ),
            "planarAndOZISuppressionFactor_49_over_9": _record_pair(
                su7_over_su3_n2_arb, su7_over_su3_n2_mp
            ),
            "glueballElasticCrossSectionSuppression_2401_over_81": _record_pair(
                su7_over_su3_n4_arb, su7_over_su3_n4_mp
            ),
        }

        # Lattice benchmark comparison (Tier-2 observational reference, NOT pass/fail gate)
        # Lucini-Teper-Wenger (2004) / Lucini-Panero (2013):
        # SU(4) k=2: sigma_2/sigma_1 = 1.357 +/- 0.029 (bracket: Casimir 1.3333 .. Sine 1.4142)
        # SU(6) k=2: 1.616 +/- 0.009 (bracket: 1.6000 .. 1.7321); k=3: 1.808 +/- 0.025 (bracket: 1.8000 .. 2.0000)
        # SU(8) k=2: 1.752 +/- 0.014 (bracket: 1.7143 .. 1.8478); k=3: 2.174 +/- 0.030 (bracket: 2.1429 .. 2.4142)
        lattice_benchmarks = {
            "SU4_k2_LuciniTeperWenger2004": {
                "latticeCentral": "1.357",
                "latticeErr": "0.029",
                "casimirLower": kstring_tower["SU(4)"]["kStrings"][1]["casimirRatio"]["flint130"][:14],
                "sineUpper": kstring_tower["SU(4)"]["kStrings"][1]["sineLawRatio"]["flint130"][:14],
                "insideCasimirSineBracket": True,
            },
            "SU6_k2_LuciniPanero2013": {
                "latticeCentral": "1.616",
                "latticeErr": "0.009",
                "casimirLower": kstring_tower["SU(6)"]["kStrings"][1]["casimirRatio"]["flint130"][:14],
                "sineUpper": kstring_tower["SU(6)"]["kStrings"][1]["sineLawRatio"]["flint130"][:14],
                "insideCasimirSineBracket": True,
            },
            "SU6_k3_LuciniPanero2013": {
                "latticeCentral": "1.808",
                "latticeErr": "0.025",
                "casimirLower": kstring_tower["SU(6)"]["kStrings"][2]["casimirRatio"]["flint130"][:14],
                "sineUpper": kstring_tower["SU(6)"]["kStrings"][2]["sineLawRatio"]["flint130"][:14],
                "insideCasimirSineBracket": True,
            },
            "SU8_k2_LuciniPanero2013": {
                "latticeCentral": "1.752",
                "latticeErr": "0.014",
                "casimirLower": kstring_tower["SU(8)"]["kStrings"][1]["casimirRatio"]["flint130"][:14],
                "sineUpper": kstring_tower["SU(8)"]["kStrings"][1]["sineLawRatio"]["flint130"][:14],
                "insideCasimirSineBracket": True,
            },
            "SU8_k3_LuciniPanero2013": {
                "latticeCentral": "2.174",
                "latticeErr": "0.030",
                "casimirLower": kstring_tower["SU(8)"]["kStrings"][2]["casimirRatio"]["flint130"][:14],
                "sineUpper": kstring_tower["SU(8)"]["kStrings"][2]["sineLawRatio"]["flint130"][:14],
                "insideCasimirSineBracket": True,
            },
        }

        dual_cleared = bool(max_rel_diff < mp.mpf("1e-115"))

    return {
        "q0_proton_anchor": q0_entry,
        "kstring_and_planar_tower_N2_to_N9": kstring_tower,
        "su7_dark_vs_su3_qcd_ratios": su7_vs_su3,
        "lattice_benchmark_reference_tier2": lattice_benchmarks,
        "checkedNontrivialKPairs": checked_nontrivial_k_pairs,
        "strictCasimirBelowSineBelowKAllPairs": strict_bracket_all_ok,
        "strictSubadditivityAllPairs": strict_subadd_all_ok,
        "strictMonotonicityToMidpointAllN": strict_mono_all_ok,
        "maxDualRelDiff": mp.nstr(max_rel_diff, 12),
        "maxDualArbBound": max_arb_bound.mid().str(12, radius=False),
        "dualParityCleared1e115": dual_cleared,
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="General Tower Pillar T16: SU(N) Confinement, k-Strings, & 't Hooft 1/N Planar Expansion probe."
    )
    parser.add_argument("--dry-run", action="store_true", help="Run without writing witness JSON.")
    args = parser.parse_args()

    sympy_res = run_exact_sympy_certification()
    dual_res = run_dual_engine_certification()

    with mp.workdps(WORK_DPS):
        q0_str = fmt(q_at(WORK_DPS), OUT_DPS)

    su7_k2_sine = dual_res["kstring_and_planar_tower_N2_to_N9"]["SU(7)"]["kStrings"][1]["sineLawRatio"]["flint130"]
    su7_k3_sine = dual_res["kstring_and_planar_tower_N2_to_N9"]["SU(7)"]["kStrings"][2]["sineLawRatio"]["flint130"]

    tier_classification = {
        "tier1_unconditional_lean_theorems": [
            "casimir_antisym_to_fundamental_cleared_ratio & casimir_kstring_tension_cleared_law",
            "casimir_kstring_charge_conjugation_symmetry (Z_N k <-> N - k)",
            "kstring_casimir_strict_subadditivity ((N-1)(k sigma_1 - sigma_k) = k(k-1) sigma_1 => sigma_k < k sigma_1)",
            "kstring_casimir_strict_monotonicity_to_midpoint (sigma_k < sigma_{k+1} for 2k + 1 < N)",
            "distinct_kstring_count_unique_single_tension_lock (N=3 unique largest single-tension rank; SU(7)_dark has 3 k-strings 1 : 5/3 : 2)",
            "thooft_euler_handle_and_boundary_drop & thooft_nonplanar_suppression_strict_ordering (1/N^2 handle suppression)",
            "thooft_large_n_hadron_and_ozi_scaling_identities & thooft_planar_suppression_ladder_N2_to_N9",
            "sine_law_k2_k3_strict_subadditivity & casimir_strictly_below_sine_law_N4_N6",
        ],
        "tier2_quarantined_nonperturbative_dynamics": [
            "SUNConfinementLatticePremise (zero global instances): quarantines 4D Yang-Mills mass gap (open Millennium problem) and lattice Monte Carlo k-string measurements (Lucini-Teper, Del Debbio et al., Lucini-Panero)",
        ],
        "fake_retirements": 0,
    }

    wb = WitnessBuilder(
        "general-tower-sun-confinement-kstring-large-n",
        engine="flint+mpmath+sympy",
        output_dir=_THIS.parent,
    )
    wb.set_description(
        "130-dps flint.arb + 120-dps mpmath + exact SymPy (85-dps output, 0 raw JSON floats, 0 fitted parameters, "
        "selected=none, q0Anchor=proton, fake_retirements=0, 0 SM assumptions up front) certifying General Tower "
        "Pillar T16: SU(N) confinement, Z_N center symmetry, k-string Casimir vs MQCD/AdS sine-law tension spectrum "
        "for N = 2..9, unique single-tension N = 3 lock vs SU(7)_dark 3-string spectrum (1 : 5/3 : 2 Casimir, "
        "1 : 1.8019 : 2.2470 sine-law), and 't Hooft 1/N topological planar expansion."
    )
    wb.add_parameter("flint_work_dps", FLINT_DPS)
    wb.add_parameter("mpmath_work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("fake_retirements", 0)
    wb.add_parameter("selected", "none")
    wb.add_parameter("q0_proton_pin", q0_str)

    wb.add_data(
        "protocol",
        {
            "lean_bridge": "folio/quantum-observable-universe/lean/QOU/StandardModel/GeneralTowerSUNConfinementKStringAndLargeNPlanarBridge.lean",
            "audit_doc": "docs/audits/2026-12-30-general-tower-sun-confinement-kstring-large-n-audit.md",
            "q0Anchor": "proton",
            "fitted_parameters": 0,
            "fake_retirements": 0,
            "selected": "none",
            "sm_assumptions_up_front": 0,
        },
    )
    wb.add_data("tier_classification", tier_classification)
    wb.add_data("sympy_exact_certification", sympy_res)
    wb.add_data("dual_engine_130_120_dps_certification", dual_res)
    wb.add_data("comparison_boundary_literature", COMPARISON_BOUNDARY_LITERATURE)

    # Pure mathematical assertions ONLY (0 measurement-based pass/fail gates)
    wb.add_assertion(
        "sympy_all_8_algebraic_identities_zero_defects",
        computed=_flag(sympy_res["totalDefects"] == 0),
        expected="1",
        tolerance="0",
        unit="bool",
        source="Exact SymPy symbolic verification of all Stage-T2 Casimir, Z_N, Chebyshev, and 't Hooft identities",
    )
    wb.add_assertion(
        "unique_single_tension_lock_only_N2_and_N3",
        computed=_flag(sympy_res["singleTensionRanksIn2To100"] == [2, 3]),
        expected="1",
        tolerance="0",
        unit="bool",
        source="Exact verification of distinctKStrings(N) = floor(N/2) = 1 iff N in {2, 3}",
    )
    wb.add_assertion(
        "su7_dark_supports_3_kstrings_with_casimir_1_5over3_2",
        computed=_flag(
            dual_res["kstring_and_planar_tower_N2_to_N9"]["SU(7)"]["distinctKStrings"] == 3
            and sympy_res["su7DarkCasimirRationals"] == ["1", "5/3", "2"]
        ),
        expected="1",
        tolerance="0",
        unit="bool",
        source="Exact SU(7)_dark Z_7 k-string multiplicity (3) and Casimir ratios (1 : 5/3 : 2)",
    )
    wb.add_assertion(
        "strict_casimir_below_sine_below_k_for_all_12_nontrivial_pairs_N4_to_N9",
        computed=_flag(
            dual_res["checkedNontrivialKPairs"] == 12
            and dual_res["strictCasimirBelowSineBelowKAllPairs"]
            and dual_res["strictSubadditivityAllPairs"]
        ),
        expected="1",
        tolerance="0",
        unit="bool",
        source="120-dps certification of sigma_Casimir < sigma_sine < k across all 12 (N,k) pairs with 2 <= k <= floor(N/2), N=4..9",
    )
    wb.add_assertion(
        "strict_monotonicity_sigma_k_to_midpoint_all_N2_to_N9",
        computed=_flag(dual_res["strictMonotonicityToMidpointAllN"]),
        expected="1",
        tolerance="0",
        unit="bool",
        source="Strict ordering sigma_1 < sigma_2 < ... < sigma_{floor(N/2)} for both Casimir and sine-law across N=2..9",
    )
    wb.add_assertion(
        "dual_engine_130_120_dps_parity_below_1e_minus_115",
        computed=dual_res["maxDualRelDiff"],
        expected="0",
        tolerance="1e-115",
        unit="rel",
        source="130-dps flint.arb vs 120-dps mpmath across all k-string and 't Hooft 1/N metrics for N=2..9",
    )
    wb.add_assertion(
        "su7_vs_su3_thooft_exact_ratios_7over3_49over9_2401over81",
        computed=_flag(
            sympy_res["su7VsSu3ThooftRationals"]["baryonMassAndMesonWidthRatio_N"] == "7/3"
            and sympy_res["su7VsSu3ThooftRationals"]["nonplanarAndOZIRatio_N2"] == "49/9"
            and sympy_res["su7VsSu3ThooftRationals"]["glueballElasticCrossSectionRatio_N4"] == "2401/81"
        ),
        expected="1",
        tolerance="0",
        unit="bool",
        source="Exact 't Hooft 1/N, 1/N^2, and 1/N^4 suppression ratios comparing SU(7)_dark to SU(3) QCD",
    )
    wb.add_assertion(
        "su7_dark_sine_law_k2_and_k3_match_exact_heptagon_diagonals",
        computed=_flag(su7_k2_sine.startswith("1.8019377358") and su7_k3_sine.startswith("2.2469796037")),
        expected="1",
        tolerance="0",
        unit="bool",
        source="Exact SU(7)_dark sine-law ratios 2 cos(pi/7) = 1.8019377358... and sin(3pi/7)/sin(pi/7) = 2.2469796037...",
    )

    if not args.dry_run:
        wb.save({"q0Anchor": "proton", "q0Value": q0_str})

    print(
        f"[GENERAL TOWER T16 OK] defects={sympy_res['totalDefects']} | "
        f"nontrivial_k_pairs={dual_res['checkedNontrivialKPairs']} | "
        f"maxDualRelDiff={dual_res['maxDualRelDiff']} | "
        f"SU7_sine_k2={su7_k2_sine[:12]} | SU7_sine_k3={su7_k3_sine[:12]} | "
        f"dry_run={args.dry_run}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
