#!/usr/bin/env python3
"""General-Tower Pillar T23: d-Dimensional Casimir Vacuum Energy (d = 1..7),
Exact Bernoulli-Zeta Reflection (zeta(1 - 2m) = -B_{2m}/(2m)), and Universal
Luscher Flux-Tube Zero-Point Term (-(d - 1)*pi/(24*R)) — Dual-Engine
160/150/120-dps Certification Probe.

Companion Stage-T2 Lean v4.35.0 module:
  folio/quantum-observable-universe/lean/QOU/Foundations/GeneralTowerCasimirVacuumBernoulliZetaAndLuscherStringBridge.lean

Precision & Hygiene Contract:
  - FLINT_DPS = 160 (python-flint arb), WORK_DPS = 150 (mpmath inside `with mp.workdps(150):`),
    OUT_DPS = 120 (guard_digits = 40 / 30).
  - Zero numerical quadrature calls (`0` quad calls): exact Gamma((d+1)/2)*zeta(d+1)/(4*pi)^((d+1)/2)
    cross-checked against exact Bernoulli/pi rational forms (odd d) and odd-zeta rational forms (even d).
  - Zero AST float literals, zero raw JSON floats, zero `import math`, zero fitted parameters
    (`fitted_parameters = 0`), `selected = "none"`, `fake_retirements = 0`, `q0Anchor = "proton"`.
"""

from __future__ import annotations

import json
import os
import sys
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "160")
os.environ.setdefault("QOU_OUTPUT_DPS", "120")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
ROOT = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
    "computations/standard_model",
):
    _p = str(ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402

from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 160
WORK_DPS = 150
OUT_DPS = 120
arb = flint.arb

# Exact SI 2019 defining constants for d=3 Casimir pressure benchmark at L = 1 um
H_SI = "6.62607015e-34"
C_SI = "299792458"


def s120(x: arb) -> str:
    return x.str(OUT_DPS, radius=False)


def s18(x: arb) -> str:
    return x.str(18, radius=False)


def s12(x: arb) -> str:
    return x.str(12, radius=False)


def verify_sympy_stage_t2() -> dict[str, str]:
    """Exact SymPy verification of odd-d & even-d Casimir, Bernoulli-Zeta, and Luscher identities."""
    pi = sp.pi
    defects: dict[str, str] = {}

    # 1. Odd d = 1, 3, 5, 7 exact scalar & EM rational checks
    odd_targets = {
        1: (-pi / 24, sp.Integer(0), sp.Integer(0)),
        3: (-pi ** 2 / 1440, -pi ** 2 / 720, -pi ** 2 / 240),
        5: (-pi ** 3 / 30240, -pi ** 3 / 7560, -pi ** 3 / 1512),
        7: (-pi ** 4 / 403200, -pi ** 4 / 67200, -pi ** 4 / 9600),
    }
    odd_err = sp.Integer(0)
    for d, (t_sc, t_em, t_p) in odd_targets.items():
        c_sc = -sp.gamma(sp.Rational(d + 1, 2)) * sp.zeta(d + 1) / ((4 * pi) ** sp.Rational(d + 1, 2))
        c_em = (d - 1) * c_sc
        c_p = d * c_em
        odd_err += sp.Abs(sp.simplify(c_sc - t_sc)) + sp.Abs(sp.simplify(c_em - t_em)) + sp.Abs(sp.simplify(c_p - t_p))
    defects["casimir_odd_d_1_3_5_7_rational_tower"] = str(sp.simplify(odd_err))

    # 2. Even d = 2, 4, 6 exact odd-zeta rational checks
    even_targets = {
        2: (-sp.zeta(3) / (16 * pi), -sp.zeta(3) / (16 * pi), -sp.zeta(3) / (8 * pi)),
        4: (-3 * sp.zeta(5) / (128 * pi ** 2), -9 * sp.zeta(5) / (128 * pi ** 2), -9 * sp.zeta(5) / (32 * pi ** 2)),
        6: (-15 * sp.zeta(7) / (1024 * pi ** 3), -75 * sp.zeta(7) / (1024 * pi ** 3), -225 * sp.zeta(7) / (512 * pi ** 3)),
    }
    even_err = sp.Integer(0)
    for d, (t_sc, t_em, t_p) in even_targets.items():
        c_sc = -sp.gamma(sp.Rational(d + 1, 2)) * sp.zeta(d + 1) / ((4 * pi) ** sp.Rational(d + 1, 2))
        c_em = (d - 1) * c_sc
        c_p = d * c_em
        even_err += sp.Abs(sp.simplify(c_sc - t_sc)) + sp.Abs(sp.simplify(c_em - t_em)) + sp.Abs(sp.simplify(c_p - t_p))
    defects["casimir_even_d_2_4_6_odd_zeta_tower"] = str(sp.simplify(even_err))

    # 3. Bernoulli-Zeta reflection & Euler even-zeta for m = 1, 2, 3, 4
    bz_err = sp.Integer(0)
    for m in range(1, 5):
        B2m = sp.bernoulli(2 * m)
        bz_err += sp.Abs(sp.simplify(sp.zeta(1 - 2 * m) + B2m / (2 * m)))
        bz_err += sp.Abs(
            sp.simplify(2 * sp.factorial(2 * m) * sp.zeta(2 * m) - ((-1) ** (m + 1)) * ((2 * pi) ** (2 * m)) * B2m)
        )
    defects["bernoulli_zeta_reflection_and_euler_m1_to_m4"] = str(sp.simplify(bz_err))

    # 4. Luscher flux-tube zero-point term from (d - 1) * E_1D_scalar
    d_sym, R_sym = sp.symbols("d_sym R_sym")
    defects["luscher_24R_identity"] = str(
        sp.expand(24 * R_sym * ((d_sym - 1) * (-pi / (24 * R_sym))) + (d_sym - 1) * pi)
    )
    return defects


def main() -> None:
    set_compute_dps(FLINT_DPS)
    flint.ctx.dps = FLINT_DPS

    sympy_defects = verify_sympy_stage_t2()
    sym_nonzero = sum(1 for v in sympy_defects.values() if v != "0")

    with mp.workdps(FLINT_DPS + 10):
        q0_str_160 = mp.nstr(q_at(FLINT_DPS), FLINT_DPS)
    q0_arb = arb(q0_str_160)

    # =========================================================================
    # ENGINE 1: python-flint (arb, 160 dps)
    # =========================================================================
    pi = arb.pi()
    h_arb = arb(H_SI)
    c_arb = arb(C_SI)
    hbar_c_arb = (h_arb / (arb(2) * pi)) * c_arb

    # Exact closed-form rational targets for cross-checking Gamma((d+1)/2)*zeta(d+1)/(4*pi)^((d+1)/2)
    z3_arb = arb.zeta(arb(3))
    z5_arb = arb.zeta(arb(5))
    z7_arb = arb.zeta(arb(7))
    exact_scalar_closed_arb: dict[int, arb] = {
        1: -pi / arb(24),
        2: -z3_arb / (arb(16) * pi),
        3: -(pi ** 2) / arb(1440),
        4: -(arb(3) * z5_arb) / (arb(128) * (pi ** 2)),
        5: -(pi ** 3) / arb(30240),
        6: -(arb(15) * z7_arb) / (arb(1024) * (pi ** 3)),
        7: -(pi ** 4) / arb(403200),
    }

    cas_arb: dict[int, dict[str, arb]] = {}
    max_closed_vs_gamma_res = arb(0)
    luscher_mono_ok = True
    prev_lus: arb | None = None

    for d in range(1, 8):
        # General-tower Gamma*zeta formula
        half_dp1 = arb(d + 1) / arb(2)
        c_sc_gz = -(half_dp1.gamma() * arb.zeta(arb(d + 1))) / ((arb(4) * pi) ** half_dp1)
        c_sc_closed = exact_scalar_closed_arb[d]
        rel_diff = abs(c_sc_gz - c_sc_closed) / abs(c_sc_closed)
        max_closed_vs_gamma_res = max(max_closed_vs_gamma_res, rel_diff)

        c_em = arb(d - 1) * c_sc_gz
        p_em = arb(d) * c_em
        lus_coeff = -arb(d - 1) * pi / arb(24)
        if prev_lus is not None:
            luscher_mono_ok = luscher_mono_ok and bool(lus_coeff < prev_lus)
        prev_lus = lus_coeff

        cas_arb[d] = {
            "c_sc_gz": c_sc_gz,
            "c_sc_closed": c_sc_closed,
            "rel_diff": rel_diff,
            "c_em": c_em,
            "p_em": p_em,
            "lus_coeff": lus_coeff,
        }

    # Exact SI d = 3 Casimir pressure at L = 1 micrometer (1e-6 m): P = -(pi^2/240) * hbar*c / L^4 [Pa]
    L_1um_arb = arb("1e-6")
    P3_1um_Pa_arb = cas_arb[3]["p_em"] * hbar_c_arb / (L_1um_arb ** 4)

    # Bernoulli-Zeta reflection exact numerical verification in FLINT arb (m = 1..4)
    bernoulli_rationals: dict[int, tuple[int, int]] = {
        1: (1, 6),
        2: (-1, 30),
        3: (1, 42),
        4: (-1, 30),
    }
    bz_arb: dict[int, dict[str, arb]] = {}
    max_bz_res = arb(0)
    for m, (num, den) in bernoulli_rationals.items():
        B2m = arb(num) / arb(den)
        z_neg_direct = arb.zeta(arb(1 - 2 * m))
        z_neg_refl = -B2m / arb(2 * m)
        res_neg = abs(z_neg_direct - z_neg_refl)
        # Euler even-zeta check
        fact_2m = 1
        for k in range(2, 2 * m + 1):
            fact_2m *= k
        z_pos_direct = arb.zeta(arb(2 * m))
        sign_mp1 = arb(1) if ((m + 1) % 2 == 0) else arb(-1)
        z_pos_euler = (sign_mp1 * ((arb(2) * pi) ** (2 * m)) * B2m) / (arb(2) * arb(fact_2m))
        res_pos = abs(z_pos_direct - z_pos_euler) / z_pos_direct
        max_bz_res = max(max_bz_res, res_neg, res_pos)
        bz_arb[m] = {
            "B2m": B2m,
            "zeta_neg": z_neg_direct,
            "zeta_pos": z_pos_direct,
            "res_neg": res_neg,
            "res_pos": res_pos,
        }

    # =========================================================================
    # ENGINE 2: independent mpmath (150 dps inside `with mp.workdps(WORK_DPS):`)
    # =========================================================================
    with mp.workdps(WORK_DPS):
        pi_mp = mp.pi
        h_mp = mp.mpf(H_SI)
        c_mp = mp.mpf(C_SI)
        hbar_c_mp = (h_mp / (2 * pi_mp)) * c_mp

        dual_pairs: list[tuple[str, arb, mp.mpf]] = []
        for d in range(1, 8):
            hdp1_mp = mp.mpf(d + 1) / 2
            csc_mp = -(mp.gamma(hdp1_mp) * mp.zeta(d + 1)) / ((4 * pi_mp) ** hdp1_mp)
            cem_mp = (d - 1) * csc_mp
            pem_mp = d * cem_mp
            lus_mp = -(d - 1) * pi_mp / 24
            dual_pairs.append((f"d{d}_Casimir_scalar", cas_arb[d]["c_sc_gz"], csc_mp))
            if d >= 2:
                dual_pairs.extend(
                    [
                        (f"d{d}_Casimir_EM_energy", cas_arb[d]["c_em"], cem_mp),
                        (f"d{d}_Casimir_EM_pressure", cas_arb[d]["p_em"], pem_mp),
                        (f"d{d}_Luscher_coeff", cas_arb[d]["lus_coeff"], lus_mp),
                    ]
                )
        P3_1um_mp = (-(pi_mp ** 2) / 240) * hbar_c_mp / (mp.mpf("1e-6") ** 4)
        dual_pairs.append(("d3_Casimir_pressure_1um_Pa", P3_1um_Pa_arb, P3_1um_mp))

        for m in range(1, 5):
            dual_pairs.append((f"m{m}_zeta_1_minus_2m", bz_arb[m]["zeta_neg"], mp.zeta(1 - 2 * m)))
            dual_pairs.append((f"m{m}_zeta_2m", bz_arb[m]["zeta_pos"], mp.zeta(2 * m)))

        dual_rel_diffs: dict[str, str] = {}
        max_rel_diff_mp = mp.mpf(0)
        worst_name = ""
        for name, a_val, m_val in dual_pairs:
            a_as_mp = mp.mpf(a_val.str(WORK_DPS, radius=False))
            denom = abs(m_val) if m_val != 0 else mp.mpf(1)
            rel = abs(a_as_mp - m_val) / denom
            dual_rel_diffs[name] = mp.nstr(rel, 6)
            if rel > max_rel_diff_mp:
                max_rel_diff_mp = rel
                worst_name = name
        max_rel_diff_str = mp.nstr(max_rel_diff_mp, 6)

    # =========================================================================
    # RIGOROUS ASSERTIONS (Zero fitted parameters, zero quadrature!)
    # =========================================================================
    attr_press_ok = bool(
        cas_arb[1]["c_em"] == arb(0)
        and cas_arb[1]["p_em"] == arb(0)
        and all(bool(cas_arb[d]["c_em"] < arb(0) and cas_arb[d]["p_em"] < arb(0)) for d in range(2, 8))
    )

    wb = WitnessBuilder(
        "general-tower-casimir-bernoulli-luscher",
        engine="python-flint",
        output_dir=str(HERE),
    )
    wb.set_output_dps(OUT_DPS)

    wb.add_assertion(
        name="sympy_all_four_stage_t2_identities_zero_defect",
        computed=str(sym_nonzero),
        expected="0",
        tolerance="0",
        source="Exact SymPy verification of odd-d Casimir, even-d odd-zeta Casimir, Bernoulli-Zeta reflection/Euler, and Luscher identities",
    )
    wb.add_assertion(
        name="casimir_gamma_zeta_vs_closed_forms_d1_to_d7_sub_1e150",
        computed=s12(max_closed_vs_gamma_res),
        expected="0",
        tolerance="1e-150",
        source="Exact agreement of -Gamma((d+1)/2)*zeta(d+1)/(4*pi)^((d+1)/2) vs Bernoulli/pi (odd d) and odd-zeta (even d) across d=1..7",
    )
    wb.add_assertion(
        name="bernoulli_zeta_reflection_and_euler_m1_to_m4_sub_1e150",
        computed=s12(max_bz_res),
        expected="0",
        tolerance="1e-150",
        source="Exact zeta(1 - 2m) = -B_{2m}/(2m) and Euler 2*(2m)!*zeta(2m) = (-1)^(m+1)*(2*pi)^(2m)*B_{2m} for m=1..4",
    )
    wb.add_assertion(
        name="casimir_attractive_pressure_and_luscher_monotonicity",
        computed="1" if (attr_press_ok and luscher_mono_ok) else "0",
        expected="1",
        tolerance="0",
        source="P_EM(1) = 0, P_EM(d) < 0 for d=2..7, and strictly decreasing Luscher coefficient -(d-1)*pi/24 across d=1..7",
    )
    wb.add_assertion(
        name="dual_engine_flint160_vs_mpmath150_parity_sub_1e140",
        computed=max_rel_diff_str,
        expected="0",
        tolerance="1e-140",
        source=f"Independent FLINT arb ({FLINT_DPS} dps) vs mpmath ({WORK_DPS} dps) across {len(dual_pairs)} quantities (worst={worst_name})",
    )

    cas_json: dict[str, dict[str, str | int]] = {}
    closed_labels_em = {
        1: "0 (no transverse photons)",
        2: "-zeta(3)/(16*pi)",
        3: "-pi^2/720",
        4: "-9*zeta(5)/(128*pi^2)",
        5: "-pi^3/7560",
        6: "-75*zeta(7)/(1024*pi^3)",
        7: "-pi^4/67200",
    }
    closed_labels_p = {
        1: "0",
        2: "-zeta(3)/(8*pi)",
        3: "-pi^2/240",
        4: "-9*zeta(5)/(32*pi^2)",
        5: "-pi^3/1512",
        6: "-225*zeta(7)/(512*pi^3)",
        7: "-pi^4/9600",
    }
    for d in range(1, 8):
        cas_json[f"d{d}"] = {
            "d_space": d,
            "n_pol_maxwell": d - 1,
            "scalar_energy_coeff_120dps": s120(cas_arb[d]["c_sc_gz"]),
            "EM_energy_closed_form": closed_labels_em[d],
            "EM_energy_coeff_120dps": s120(cas_arb[d]["c_em"]),
            "EM_pressure_closed_form": closed_labels_p[d],
            "EM_pressure_coeff_120dps": s120(cas_arb[d]["p_em"]),
            "gamma_vs_closed_rel_diff": s12(cas_arb[d]["rel_diff"]),
            "luscher_flux_tube_coeff_120dps": s120(cas_arb[d]["lus_coeff"]),
            "luscher_closed_form": f"-{d - 1}*pi/24" if d > 1 else "0",
        }

    bz_json: dict[str, dict[str, str | int]] = {}
    for m, (num, den) in bernoulli_rationals.items():
        bz_json[f"m{m}_2m_{2 * m}"] = {
            "m": m,
            "2m": 2 * m,
            "B_2m_exact": f"{num}/{den}",
            "zeta_1_minus_2m_exact": f"{-num // (2 if num % 2 == 0 else 1)}/{den * (2 * m) // (2 if num % 2 == 0 else 1)}",
            "zeta_1_minus_2m_120dps": s120(bz_arb[m]["zeta_neg"]),
            "zeta_2m_120dps": s120(bz_arb[m]["zeta_pos"]),
            "reflection_residual": s12(bz_arb[m]["res_neg"]),
            "euler_even_zeta_rel_residual": s12(bz_arb[m]["res_pos"]),
        }

    payload = {
        "q0Anchor": "proton",
        "q0Value": s120(q0_arb),
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "leanModule": "folio/quantum-observable-universe/lean/QOU/Foundations/GeneralTowerCasimirVacuumBernoulliZetaAndLuscherStringBridge.lean",
        "tier1_vs_tier2_boundary": {
            "tier1_exact_general_tower_derived": [
                "d-dimensional parallel-plate scalar & Maxwell EM Casimir vacuum energy and attractive pressure (d=1..7)",
                "Exact odd-d Bernoulli/pi rational tower (-pi/24, -pi^2/720, -pi^3/7560, -pi^4/67200) and even-d odd-zeta tower (-zeta(3)/(16*pi), -9*zeta(5)/(128*pi^2), -75*zeta(7)/(1024*pi^3))",
                "Exact Bernoulli-Zeta reflection zeta(1 - 2m) = -B_{2m}/(2m) and Euler even-zeta identities (m=1..4)",
                "Universal Luscher flux-tube zero-point term -(d - 1)*pi/(24*R) = (d - 1) copies of 1D scalar Casimir energy (-pi/(12*R) in d=3 QCD)",
            ],
            "tier2_quarantined_vacuum_boundary": [
                "ZetaRegBoyerSphereAndLatticeLuscherPremise: analytic zeta-regularization, Boyer (1968) repulsive 3D conducting sphere (+0.09235 hbar*c/(2R)), and lattice-QCD measurements of -pi/(12*R)",
            ],
        },
        "symbolic_stage_t2_verification": sympy_defects,
        "pillar1_d_dimensional_casimir_and_luscher_d1_to_d7": {
            "d3_EM_Casimir_pressure_at_1um_Pa_18sig": s18(P3_1um_Pa_arb),
            "max_gamma_zeta_vs_closed_form_rel_diff": s12(max_closed_vs_gamma_res),
            "per_dimension_d1_to_d7": cas_json,
        },
        "pillar2_bernoulli_zeta_reflection_m1_to_m4": {
            "max_reflection_and_euler_residual": s12(max_bz_res),
            "per_order_m1_to_m4": bz_json,
        },
        "dual_engine_cross_check_160_150_dps": {
            "engine_1": f"python-flint arb ({FLINT_DPS} dps)",
            "engine_2": f"mpmath ({WORK_DPS} dps, scoped with mp.workdps)",
            "quantities_checked": len(dual_pairs),
            "max_relative_difference": max_rel_diff_str,
            "worst_quantity": worst_name,
            "per_quantity_relative_differences": dual_rel_diffs,
        },
    }

    if "--write" in sys.argv:
        out_path = wb.save(payload)
        print(f"Wrote {out_path} (all_passed={all(a.passed for a in wb.assertions)})")
    else:
        out = {
            "allPassed": all(a.passed for a in wb.assertions),
            "assertions": [
                {"name": a.name, "passed": a.passed, "computed": a.computed, "tolerance": a.tolerance}
                for a in wb.assertions
            ],
            **payload,
        }
        print(json.dumps(out))


if __name__ == "__main__":
    main()
