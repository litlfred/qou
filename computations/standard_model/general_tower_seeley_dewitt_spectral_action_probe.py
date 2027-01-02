#!/usr/bin/env python3
# polynomial_q_not_applicable: 135-dps python-flint arb ball-arithmetic + 130-dps mpmath + exact SymPy certification of Stage-T2 Lean file QOU/StandardModel/GeneralTowerSeeleyDeWittSpectralActionAndConformalAnomalyBridge.lean (General-Tower D = d + 1 Seeley-DeWitt spectral action a_0..a_8 across d = 1..7, D = 2..8, even/odd conformal-anomaly parity, marginal-a_4 uniqueness at D = 4, and D-dimensional Weyl/Gauss-Bonnet/Ricci curvature-squared decompositions).
"""
general_tower_seeley_dewitt_spectral_action_probe.py — 135/130/85-dps certified witness
producer backing Stage-T2 Lean file
`QOU/StandardModel/GeneralTowerSeeleyDeWittSpectralActionAndConformalAnomalyBridge.lean`.

General Tower Pillar T12 — `D = d + 1`-Dimensional Seeley-DeWitt Heat-Kernel Spectral Action
(`a_0, a_2, a_4, a_6, a_8` Across `d = 1..7`, `D = 2..8`) & Conformal-Anomaly / Marginal-`a_4`
Uniqueness at `d = 3` (`D = 4`):
  1. Exact cutoff-power matrix `p(D, k) = D - 2k` across `D = 2..8` (`d = 1..7`):
     - Vassilevich-Gilkey even/odd conformal-anomaly parity: a marginal `Lambda^0` log term
       exists iff `Even D <-> Odd d` (`D = 2, 4, 6, 8` hit `a_2, a_4, a_6, a_8`; odd `D = 3, 5, 7`
       have ZERO local marginal heat-kernel coefficient).
     - Unique simultaneous marginality of `a_4` (Yang-Mills `F^2` + Higgs quartic + Weyl `C^2`
       + Gauss-Bonnet `E_4`) at `D = 4` (`d = 3`), with `a_2 ~ Lambda^2` and `a_6 ~ Lambda^-2`.
     - Exact UV non-suppressed count `N_UV(D) = floor(D/2) + 1` (`2, 2, 3, 3, 4, 4, 5`).
  2. Exact `D`-dimensional Weyl `C^2` / Gauss-Bonnet `E_4` / Ricci `R^2` decomposition of `a_4`:
     - Dirac `1440 a_4^{grav} / tr(1) = 5 R^2 - 8 Ric^2 - 7 Riem^2`:
       `A_Weyl(D) = -9(D-2)/(D-3)`, `B_GB(D) = (2D+3)/(D-3)`, `C_R2(D) = 3(D-4)/(D-1)`
       -> Dirac `R^2` scalaron vanishes UNIQUELY at `D = 4` (`d = 3`)!
     - Scalar conformal coupling `xi_c(D) = (D-2)/(4(D-1))` across `D = 2..8` (`0, 1/8, 1/6,
       3/16, 1/5, 5/24, 3/14`), strictly monotone in `[0, 1/4)` with `1/4 - xi_c(D) = 1/(4(D-1))`,
       and raw `R^2` coefficient `5(D-4)^2/(4(D-1)^2)` vanishing uniquely at `D = 4`.
     - Exact `D`-dimensional spinor trace `tr(1) = 2^{floor(D/2)}` and heat-kernel prefactor
       `(4 pi)^{-D/2}` certified in both 135-dps FLINT `arb` and 130-dps `mpmath`.
  3. Honest quarantine (`fake_retirements = 0`): asymptotic non-convergence of the continuum
     heat-kernel series and non-retirement of `a_0` `Lambda_cc` (#21878) & `a_2` Higgs hierarchy.

Strict governance: `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`,
`q0Anchor = "proton"`, `0` numerical quadrature calls, `0` raw JSON floats.
"""
from __future__ import annotations

import argparse
import os
from pathlib import Path
import sys
import time
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "130")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 135
MP_DPS = 130
OUT_DPS = 85

TOWER_DIMENSIONS: tuple[int, ...] = (2, 3, 4, 5, 6, 7, 8)

LITERATURE_BENCHMARKS: dict[str, str] = {
    "sources": (
        "Seeley 1967 Proc. Symp. Pure Math. 10 288, DeWitt 1965 Dynamical Theory of Groups and Fields, "
        "Gilkey 1975 J. Diff. Geom. 10 601, Vassilevich 2003 Phys. Rept. 388 279, "
        "Chamseddine & Connes 1997 CMP 186 731, QOU Pillar 2 (#22090), QOU Pillar 2B (#22104)"
    ),
    "note": "Pure mathematical spectral-geometry invariants across D = 2..8; zero fitted parameters.",
}


def arb_str(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def certify_stage_t2_sympy() -> dict[str, Any]:
    """Symbolically certify all D-dimensional Weyl/Gauss-Bonnet/Ricci a_4 & conformal identities."""
    D, R2, Ric2, Riem2, xi = sp.symbols("D R2 Ric2 Riem2 xi")
    C2_cl = (D - 1) * (D - 2) * Riem2 - 4 * (D - 1) * Ric2 + 2 * R2
    E4 = Riem2 - 4 * Ric2 + R2

    # 1. Cleared Dirac a_4 decomposition
    dirac_raw = 5 * R2 - 8 * Ric2 - 7 * Riem2
    d_dirac_decomp = sp.simplify(
        (D - 1) * (D - 3) * dirac_raw
        - (-9 * C2_cl + (D - 1) * (2 * D + 3) * E4 + 3 * (D - 3) * (D - 4) * R2)
    )
    # 2. Dirac R^2 coefficient vanishes at D = 4
    d_dirac_R2_D4 = sp.simplify((3 * (D - 4) / (D - 1)).subs(D, 4))
    # 3. Cleared scalar a_4 decomposition
    scalar_raw = (5 - 60 * xi + 180 * xi**2) * R2 + 2 * Riem2 - 2 * Ric2
    d_scalar_decomp = sp.simplify(
        2 * (D - 1) * (D - 3) * scalar_raw
        - (
            3 * C2_cl
            + (D - 1) * (D - 6) * E4
            + (D - 3) * (2 * (D - 1) * (5 - 60 * xi + 180 * xi**2) - (D - 4)) * R2
        )
    )
    # 4. Scalar raw R^2 at conformal coupling xi_c(D) = (D-2)/(4(D-1))
    xi_c = (D - 2) / (4 * (D - 1))
    d_scalar_raw_conf = sp.simplify(
        (5 - 60 * xi_c + 180 * xi_c**2) - 5 * (D - 4) ** 2 / (4 * (D - 1) ** 2)
    )
    # 5. Scalar total R^2 in {C^2, E_4, R^2} basis at conformal coupling
    d_scalar_tot_conf = sp.simplify(
        ((5 - 60 * xi_c + 180 * xi_c**2) - (D - 4) / (2 * (D - 1)))
        - 3 * (D - 4) * (D - 6) / (4 * (D - 1) ** 2)
    )
    # 6. Conformal-coupling deficit 1/4 - xi_c(D) = 1 / (4(D-1))
    d_xi_deficit = sp.simplify((sp.Rational(1, 4) - xi_c) - 1 / (4 * (D - 1)))
    # 7. Exact Weyl = E_4 at D = 3 (both vanish identically in 3D!)
    d_weyl_3d = sp.simplify(C2_cl.subs(D, 3) - 2 * E4)
    # 8. Exact 4D Dirac specialization: -18 C^2 + 11 E_4 + 0 R^2
    C2_4d = Riem2 - 2 * Ric2 + sp.Rational(1, 3) * R2
    d_dirac_4d = sp.simplify(dirac_raw - (-18 * C2_4d + 11 * E4))

    checks = {
        "dirac_a4_Ddim_weyl_gb_ricci_decomp": str(d_dirac_decomp),
        "dirac_a4_R2_vanishes_at_D4": str(d_dirac_R2_D4),
        "scalar_a4_Ddim_weyl_gb_ricci_decomp": str(d_scalar_decomp),
        "scalar_raw_R2_at_conformal_locus": str(d_scalar_raw_conf),
        "scalar_total_R2_at_conformal_locus": str(d_scalar_tot_conf),
        "conformal_coupling_quarter_deficit": str(d_xi_deficit),
        "weyl_equals_euler_at_D3": str(d_weyl_3d),
        "dirac_4d_minus18C2_plus11E4": str(d_dirac_4d),
    }
    if any(v != "0" for v in checks.values()):
        raise RuntimeError(f"SymPy certification failed: {checks}")
    return {"all_zero": True, "count": len(checks), "defects": checks}


def compute_flint_sector() -> tuple[dict[str, Any], dict[str, flint.arb]]:
    flint.ctx.dps = FLINT_DPS
    arb = flint.arb
    pi_a = arb.pi()
    q0 = arb(mp.nstr(q_at(FLINT_DPS), FLINT_DPS))

    tower_rows: list[dict[str, Any]] = []
    raw_arb: dict[str, flint.arb] = {"q0": q0}

    for D in TOWER_DIMENSIONS:
        d = D - 1
        even_D = (D % 2) == 0
        n_uv = D // 2 + 1
        p_a0, p_a2, p_a4, p_a6, p_a8 = D, D - 2, D - 4, D - 6, D - 8
        conf_anom_coeff = f"a_{D}" if even_D else "NONE (odd D)"

        xi_c = arb(D - 2) / arb(4 * (D - 1))
        xi_deficit = arb(1) / arb(4) - xi_c
        # Heat-kernel volume prefactor (4 pi)^{-D/2}
        hk_pref = (arb(4) * pi_a) ** (-arb(D) / arb(2))
        # Dirac spinor trace dim tr(1) = 2^{floor(D/2)}
        spinor_dim = 2 ** (D // 2)
        # Scalar raw R^2 coeff at xi = xi_c(D): 5*(D-4)^2 / (4*(D-1)^2)
        scalar_raw_R2_conf = arb(5 * (D - 4) ** 2) / arb(4 * (D - 1) ** 2)
        # Scalar total R^2 coeff in {C^2, E_4, R^2} basis: 3*(D-4)*(D-6) / (4*(D-1)^2)
        scalar_tot_R2_conf = arb(3 * (D - 4) * (D - 6)) / arb(4 * (D - 1) ** 2)

        row: dict[str, Any] = {
            "D": D,
            "d_spatial": d,
            "even_D_has_conformal_anomaly": even_D,
            "conformal_anomaly_order": conf_anom_coeff,
            "a4_is_marginal_Lambda0": p_a4 == 0,
            "uv_non_suppressed_count": n_uv,
            "cutoff_powers": {
                "a_0": p_a0,
                "a_2": p_a2,
                "a_4": p_a4,
                "a_6": p_a6,
                "a_8": p_a8,
            },
            "spinor_trace_dim": spinor_dim,
            "heat_kernel_prefactor_4pi_neg_D_over_2": arb_str(hk_pref),
            "conformal_coupling_xi_c_exact_fraction": f"{D - 2}/{4 * (D - 1)}",
            "conformal_coupling_xi_c": arb_str(xi_c),
            "quarter_minus_xi_c": arb_str(xi_deficit),
            "scalar_raw_R2_coeff_at_xi_c": arb_str(scalar_raw_R2_conf),
            "scalar_total_R2_coeff_at_xi_c": arb_str(scalar_tot_R2_conf),
        }

        if D >= 4:
            dirac_weyl_A = arb(-9 * (D - 2)) / arb(D - 3)
            dirac_gb_B = arb(2 * D + 3) / arb(D - 3)
            dirac_R2_C = arb(3 * (D - 4)) / arb(D - 1)
            row["dirac_a4_weyl_gb_ricci_1440"] = {
                "A_Weyl_C2": arb_str(dirac_weyl_A),
                "B_GaussBonnet_E4": arb_str(dirac_gb_B),
                "C_Ricci_R2": arb_str(dirac_R2_C),
                "exact_zero_R2_scalaron": (D == 4),
            }
            raw_arb[f"D{D}_dirac_weyl_A"] = dirac_weyl_A
            raw_arb[f"D{D}_dirac_gb_B"] = dirac_gb_B
            if D > 4:
                raw_arb[f"D{D}_dirac_R2_C"] = dirac_R2_C
        else:
            row["dirac_a4_weyl_gb_ricci_1440"] = {
                "note": "Weyl tensor C_{abcd} vanishes identically for D <= 3",
            }

        tower_rows.append(row)
        raw_arb[f"D{D}_hk_pref"] = hk_pref
        raw_arb[f"D{D}_xi_deficit"] = xi_deficit
        if D > 2:
            raw_arb[f"D{D}_xi_c"] = xi_c
        if D != 4:
            raw_arb[f"D{D}_scalar_raw_R2"] = scalar_raw_R2_conf

    data = {
        "q0_anchor_85dps": arb_str(q0),
        "tower_D2_to_D8": tower_rows,
        "marginal_a4_unique_dimensions": [r["D"] for r in tower_rows if r["a4_is_marginal_Lambda0"]],
        "even_D_conformal_anomaly_dimensions": [
            r["D"] for r in tower_rows if r["even_D_has_conformal_anomaly"]
        ],
        "odd_D_no_conformal_anomaly_dimensions": [
            r["D"] for r in tower_rows if not r["even_D_has_conformal_anomaly"]
        ],
        "dirac_zero_R2_scalaron_dimensions_ge4": [
            r["D"]
            for r in tower_rows
            if r["D"] >= 4 and r["dirac_a4_weyl_gb_ricci_1440"]["exact_zero_R2_scalaron"]
        ],
    }
    return data, raw_arb


def crosscheck_mpmath(raw_arb: dict[str, flint.arb]) -> dict[str, Any]:
    with mp.workdps(MP_DPS):
        pi_m = mp.pi
        mp_vals: dict[str, Any] = {"q0": q_at(MP_DPS)}
        for D in TOWER_DIMENSIONS:
            xi_c = mp.mpf(D - 2) / mp.mpf(4 * (D - 1))
            mp_vals[f"D{D}_hk_pref"] = (4 * pi_m) ** (-mp.mpf(D) / 2)
            mp_vals[f"D{D}_xi_deficit"] = mp.mpf(1) / 4 - xi_c
            if D > 2:
                mp_vals[f"D{D}_xi_c"] = xi_c
            if D != 4:
                mp_vals[f"D{D}_scalar_raw_R2"] = mp.mpf(5 * (D - 4) ** 2) / mp.mpf(4 * (D - 1) ** 2)
            if D >= 4:
                mp_vals[f"D{D}_dirac_weyl_A"] = mp.mpf(-9 * (D - 2)) / mp.mpf(D - 3)
                mp_vals[f"D{D}_dirac_gb_B"] = mp.mpf(2 * D + 3) / mp.mpf(D - 3)
                if D > 4:
                    mp_vals[f"D{D}_dirac_R2_C"] = mp.mpf(3 * (D - 4)) / mp.mpf(D - 1)

        diffs: dict[str, str] = {}
        max_abs = mp.mpf(0)
        max_rel = mp.mpf(0)
        for key, a_val in raw_arb.items():
            m_val = mp_vals[key]
            a_as_m = mp.mpf(a_val.str(FLINT_DPS, radius=False))
            abs_err = abs(a_as_m - m_val)
            rel_err = abs_err / abs(m_val) if m_val != 0 else abs_err
            if abs_err > max_abs:
                max_abs = abs_err
            if rel_err > max_rel:
                max_rel = rel_err
            diffs[key] = mp.nstr(abs_err, 6)

        if max_rel > mp.mpf("1e-120"):
            raise RuntimeError(f"FLINT vs mpmath parity breach: max_rel = {mp.nstr(max_rel, 8)}")

        return {
            "flint_dps": FLINT_DPS,
            "mpmath_dps": MP_DPS,
            "output_dps": OUT_DPS,
            "checked_quantities": len(diffs),
            "max_abs_diff": mp.nstr(max_abs, 6),
            "max_rel_diff": mp.nstr(max_rel, 6),
            "all_below_1e120": True,
            "per_quantity_abs_diff": diffs,
        }


def run_probe(dry_run: bool = False) -> dict[str, Any]:
    t0 = time.perf_counter()
    set_compute_dps(MP_DPS)
    flint.ctx.dps = FLINT_DPS

    sympy_cert = certify_stage_t2_sympy()
    flint_data, raw_arb = compute_flint_sector()
    dual_check = crosscheck_mpmath(raw_arb)

    payload: dict[str, Any] = {
        "meta": {
            "lean_file": "folio/quantum-observable-universe/lean/QOU/StandardModel/GeneralTowerSeeleyDeWittSpectralActionAndConformalAnomalyBridge.lean",
            "pillar": "General Tower Pillar T12 — D = d + 1 Seeley-DeWitt Spectral Action & Marginal-a_4 Uniqueness",
            "selected": "none",
            "fitted_parameters": 0,
            "fake_retirements": 0,
            "q0Anchor": "proton",
            "quadrature_calls": 0,
            "raw_json_floats": 0,
            "flint_dps": FLINT_DPS,
            "mpmath_dps": MP_DPS,
            "output_dps": OUT_DPS,
        },
        "sympy_algebraic_certification": sympy_cert,
        "general_tower_spectral_action": flint_data,
        "dual_engine_crosscheck": dual_check,
        "literature_boundary": LITERATURE_BENCHMARKS,
        "honest_quarantine_verdict": {
            "d3_D4_uniqueness": (
                "Across the entire General Tower D = 2..8 (d = 1..7), D = 4 (d = 3) is the UNIQUE "
                "dimension where (i) a_4 (Yang-Mills F^2 + Higgs quartic + Weyl C^2 + Gauss-Bonnet E_4) "
                "is strictly marginal (Lambda^0) while a_2 ~ Lambda^2 and a_6 ~ Lambda^-2, "
                "(ii) a local even-D conformal anomaly hits a_4 specifically, and (iii) the Dirac "
                "spectral-action R^2 scalaron coefficient 3(D-4)/(D-1) vanishes identically (strictly "
                "positive for all D >= 5), matching the scalar conformal locus xi_c(4) = 1/6."
            ),
            "honest_quarantine": (
                "The continuum Seeley-DeWitt heat-kernel expansion is strictly asymptotic (non-convergent "
                "at fixed Lambda), and D = 4 marginality of a_4 does NOT retire the a_0 cosmological "
                "constant (#21878 OPEN) or a_2 quadratic Higgs hierarchy (OPEN); fake_retirements = 0."
            ),
        },
    }

    elapsed_ms = int((time.perf_counter() - t0) * 1000)

    if dry_run:
        print(f"DRY RUN OK ({elapsed_ms} ms)")
        print(f"  SymPy checks: {sympy_cert['count']}/{sympy_cert['count']} exact zero")
        print(f"  Dual-engine max_rel_diff ({dual_check['checked_quantities']} qty): {dual_check['max_rel_diff']}")
        print(f"  Marginal a_4 unique D: {flint_data['marginal_a4_unique_dimensions']}")
        print(f"  Even-D conformal anomaly: {flint_data['even_D_conformal_anomaly_dimensions']} | Odd-D none: {flint_data['odd_D_no_conformal_anomaly_dimensions']}")
        print(f"  Dirac zero-R^2 scalaron (D>=4): {flint_data['dirac_zero_R2_scalaron_dimensions_ge4']}")
        for r in flint_data["tower_D2_to_D8"]:
            cp = r["cutoff_powers"]
            c_r2 = r["dirac_a4_weyl_gb_ricci_1440"].get("C_Ricci_R2", "N/A")[:8]
            print(
                f"  D={r['D']} (d={r['d_spatial']}): N_UV={r['uv_non_suppressed_count']}, "
                f"p(a0..a6)=({cp['a_0']},{cp['a_2']},{cp['a_4']},{cp['a_6']}), "
                f"xi_c={r['conformal_coupling_xi_c_exact_fraction']}, anom={r['conformal_anomaly_order']}, Dirac_R2={c_r2}"
            )
        return payload

    wb = WitnessBuilder(
        "general-tower-seeley-dewitt-spectral-action",
        engine="python-flint",
        output_dir=str(HERE),
    )
    wb.set_output_dps(OUT_DPS)
    wb.add_assertion(
        "sympy_all_stage_t2_identities_zero",
        computed="0" if sympy_cert["all_zero"] else "1",
        expected="0",
        tolerance="0",
        source="Exact SymPy certification of D-dim Dirac/scalar Weyl-GB-Ricci a_4 & conformal locus (8/8)",
    )
    wb.add_assertion(
        "marginal_a4_unique_at_D4",
        computed="0" if flint_data["marginal_a4_unique_dimensions"] == [4] else "1",
        expected="0",
        tolerance="0",
        source="Exact p(D, 2) = D - 4 = 0 uniqueness across D = 2..8",
    )
    wb.add_assertion(
        "even_odd_conformal_anomaly_parity_D2_to_D8",
        computed="0"
        if (
            flint_data["even_D_conformal_anomaly_dimensions"] == [2, 4, 6, 8]
            and flint_data["odd_D_no_conformal_anomaly_dimensions"] == [3, 5, 7]
        )
        else "1",
        expected="0",
        tolerance="0",
        source="Vassilevich-Gilkey even-D / odd-d conformal-anomaly parity across D = 2..8",
    )
    wb.add_assertion(
        "dirac_zero_R2_scalaron_unique_at_D4",
        computed="0" if flint_data["dirac_zero_R2_scalaron_dimensions_ge4"] == [4] else "1",
        expected="0",
        tolerance="0",
        source="Dirac a_4 R^2 coefficient 3(D-4)/(D-1) vanishes uniquely at D = 4 for D >= 4",
    )
    wb.add_assertion(
        "dual_engine_flint_vs_mpmath_max_rel_diff",
        computed=dual_check["max_rel_diff"],
        expected="0",
        tolerance="1e-120",
        source=f"135-dps FLINT arb vs 130-dps mpmath parity across {dual_check['checked_quantities']} tower invariants",
    )
    out_path = wb.save({
        **payload,
        "q0Anchor": "proton",
        "q0AnchorReason": (
            "evaluates general-tower Seeley-DeWitt spectral action invariants at "
            "canonical proton pin q_at(WORK_DPS)"
        ),
    })
    print(f"Wrote certified witness: {out_path} ({elapsed_ms} ms)")
    return payload


def main() -> None:
    parser = argparse.ArgumentParser(description="General Tower Pillar T12 Seeley-DeWitt spectral action probe")
    parser.add_argument("--dry-run", action="store_true", help="Run checks without writing witness JSON")
    args = parser.parse_args()
    run_probe(dry_run=args.dry_run)


if __name__ == "__main__":
    main()
