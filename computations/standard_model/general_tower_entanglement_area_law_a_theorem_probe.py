#!/usr/bin/env python3
# polynomial_q_not_applicable: 135-dps python-flint arb ball-arithmetic + 130-dps mpmath + exact SymPy certification of Stage-T2 Lean file QOU/Foundations/GeneralTowerEntanglementAreaLawAndConformalATheoremBridge.lean (General-Tower entanglement area law L^{d-1} vs L^d, Hofman-Maldacena bounds, exact a_UV > a_IR for generic SU(r_V) QCD, SM, and QOU SU(7)_dark, plus 135-dps D=3 F-theorem constants and D=2,3,4,6 RG-monotonicity atlas).
"""
general_tower_entanglement_area_law_a_theorem_probe.py — 135/130/85-dps certified witness
producer backing Stage-T2 Lean file
`QOU/Foundations/GeneralTowerEntanglementAreaLawAndConformalATheoremBridge.lean`.

General Tower Pillar T21 — Holographic Entanglement Area Law (`L^{d-1}` vs `L^d`) &
Conformal RG Monotonicity (`c` / `F` / `a`-Theorem Across `D = 2, 3, 4, 6`):
  1. Spatial boundary area `L^{d-1}` vs bulk volume `L^d` across `d = 1..7` (`d = 1`: 0D
     endpoints -> Calabrese-Cardy log entanglement `S(L) = (c/3) ln(L/eps)`; `d >= 2`: strict
     holographic sub-extensivity `L^{d-1}/L^d = 1/L -> 0`).
  2. Exact `D = 4` Duff-Capper / Cardy `a` and `c` anomalies (`720 a = 2 N_s + 11 N_W + 124 N_v`,
     `120 c = N_s + 3 N_W + 12 N_v`), exact Hofman-Maldacena collider bounds `1/3 <= a/c <= 31/18`,
     exact `a_UV > a_IR` across the entire asymptotically free window of every `SU(r_V)` (`r_V >= 2`),
     exact visible SM UV -> IR transitions (`a_UV = 253/90 = 2.8111`, `c_UV = 73/30 = 2.4333`,
     `a/c = 1.1553`), 3-flavor QCD (`Delta a = 587/360 = +1.6306`), and QOU `SU(7)_dark`
     (`a_UV = 3053/360 = 8.4806 -> a_IR = 0`, `Delta a = +8.4806`).
  3. Exact `D = 2, 3, 4, 6` RG-monotonicity atlas, including exact closed-form 135-dps `D = 3`
     sphere free energies `F_scalar = (ln 2)/8 - 3 zeta(3)/(16 pi^2)` and
     `F_Dirac = (ln 2)/4 + 3 zeta(3)/(8 pi^2)` (ZERO quadrature!), plus honest quarantine of the
     OPEN non-perturbative `D = 6` `a_6`-theorem (`fake_retirements = 0`).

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

LITERATURE_BENCHMARKS: dict[str, str] = {
    "sources": (
        "Zamolodchikov 1986 JETP Lett. 43 730, Cardy 1988 PLB 215 749, "
        "Calabrese & Cardy 2004 JSTAT P06002, Hofman & Maldacena 2008 JHEP 05 012, "
        "Komargodski & Schwimmer 2011 JHEP 12 099, Jafferis-Klebanov-Pufu-Safdi 2011 JHEP 06 102, "
        "Casini & Huerta 2012 PRD 85 125016, Elvang et al. 2012 JHEP 10 011, "
        "Cordova-Dumitrescu-Intriligator 2015 JHEP 10 080, QOU Pillar T12 (#22141)"
    ),
    "note": "Exact conformal-anomaly and entanglement scaling invariants; zero fitted parameters.",
}


def arb_str(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def certify_stage_t2_sympy() -> dict[str, Any]:
    """Symbolically certify Hofman-Maldacena bounds and generic SU(r_V) QCD a-theorem."""
    Ns, NW, Nv, rV, Nf = sp.symbols("Ns NW Nv rV Nf")
    a720 = 2 * Ns + 11 * NW + 124 * Nv
    c120 = Ns + 3 * NW + 12 * Nv

    d_hm_lo = sp.simplify((a720 - 2 * c120) - (5 * NW + 100 * Nv))
    d_hm_hi = sp.simplify((31 * c120 - 3 * a720) - (25 * Ns + 60 * NW))
    d_pure_scalar = sp.simplify((a720 / (6 * c120)).subs({NW: 0, Nv: 0}) - sp.Rational(1, 3))
    d_pure_weyl = sp.simplify((a720 / (6 * c120)).subs({Ns: 0, Nv: 0}) - sp.Rational(11, 18))
    d_pure_vec = sp.simplify((a720 / (6 * c120)).subs({Ns: 0, NW: 0}) - sp.Rational(31, 18))

    qcd_uv = a720.subs({Ns: 0, NW: 2 * rV * Nf, Nv: rV**2 - 1})
    qcd_ir = a720.subs({Ns: Nf**2 - 1, NW: 0, Nv: 0})
    d_qcd_fac = sp.simplify((qcd_uv - qcd_ir) - ((124 * rV**2 - 122) + 2 * Nf * (11 * rV - Nf)))

    d_sm_uv = sp.simplify(a720.subs({Ns: 4, NW: 48, Nv: 12}) - 2024)
    d_su7_uv = sp.simplify(a720.subs({Ns: 0, NW: 14, Nv: 48}) - 6106)

    checks = {
        "hofman_maldacena_lower_slack": str(d_hm_lo),
        "hofman_maldacena_upper_slack": str(d_hm_hi),
        "pure_scalar_a_over_c_1_3": str(d_pure_scalar),
        "pure_weyl_a_over_c_11_18": str(d_pure_weyl),
        "pure_vector_a_over_c_31_18": str(d_pure_vec),
        "generic_qcd_af_window_factorization": str(d_qcd_fac),
        "sm_uv_720a_eq_2024": str(d_sm_uv),
        "su7_dark_uv_720a_eq_6106": str(d_su7_uv),
    }
    if any(v != "0" for v in checks.values()):
        raise RuntimeError(f"SymPy certification failed: {checks}")
    return {"all_zero": True, "count": len(checks), "defects": checks}


def compute_flint_sector() -> tuple[dict[str, Any], dict[str, flint.arb]]:
    flint.ctx.dps = FLINT_DPS
    arb = flint.arb
    pi_a = arb.pi()
    ln2_a = arb(2).log()
    zeta3_a = arb(3).zeta()
    q0 = arb(mp.nstr(q_at(FLINT_DPS), FLINT_DPS))

    # §1 Entanglement area-law vs thermal volume-law table for d = 1..7 at benchmark L/eps = 100
    area_law_rows: list[dict[str, Any]] = []
    for d in range(1, 8):
        area_law_rows.append(
            {
                "d_spatial": d,
                "D_spacetime": d + 1,
                "boundary_power": d - 1,
                "bulk_power": d,
                "scaling_regime": (
                    "Calabrese-Cardy logarithmic S(L) = (c/3) ln(L/eps)"
                    if d == 1
                    else f"Holographic area law S_EE ~ (L/eps)^{d - 1} << (L T)^{d}"
                ),
                "area_over_vol_at_L_eq_100": f"10^(-2)" if d >= 2 else "log(100)/100",
            }
        )

    # §2 Exact D = 4 a- and c-anomalies & Hofman-Maldacena ratios
    def ac_entry(label: str, Ns: int, NW: int, Nv: int) -> tuple[dict[str, Any], flint.arb, flint.arb, flint.arb]:
        a720_int = 2 * Ns + 11 * NW + 124 * Nv
        c120_int = Ns + 3 * NW + 12 * Nv
        a_val = arb(a720_int) / arb(720)
        c_val = arb(c120_int) / arb(120)
        ratio = a_val / c_val
        in_hm = (2 * c120_int <= a720_int) and (3 * a720_int <= 31 * c120_int)
        return (
            {
                "label": label,
                "N_s": Ns,
                "N_W": NW,
                "N_v": Nv,
                "720_a": a720_int,
                "120_c": c120_int,
                "a": arb_str(a_val),
                "c": arb_str(c_val),
                "a_over_c": arb_str(ratio),
                "satisfies_hofman_maldacena_1_3_to_31_18": bool(in_hm),
            },
            a_val,
            c_val,
            ratio,
        )

    sm_uv_nuR, a_sm_uv_nuR, c_sm_uv_nuR, r_sm_uv_nuR = ac_entry("SM_UV_with_3nuR", 4, 48, 12)
    sm_uv_noNuR, a_sm_uv_noNuR, c_sm_uv_noNuR, r_sm_uv_noNuR = ac_entry("SM_UV_no_nuR", 4, 45, 12)
    sm_ir_gamma_e_3nuL, a_sm_ir_5, c_sm_ir_5, r_sm_ir_5 = ac_entry("SM_IR_gamma_e_3nuL", 0, 5, 1)
    sm_ir_gamma_e_3nuD, a_sm_ir_8, c_sm_ir_8, r_sm_ir_8 = ac_entry("SM_IR_gamma_e_3DiracNu", 0, 8, 1)
    sm_ir_gamma_only, a_sm_ir_gam, c_sm_ir_gam, r_sm_ir_gam = ac_entry("SM_IR_deep_gamma_only", 0, 0, 1)

    qcd3_uv, a_qcd3_uv, c_qcd3_uv, r_qcd3_uv = ac_entry("QCD_SU3_Nf3_UV", 0, 18, 8)
    qcd3_ir, a_qcd3_ir, c_qcd3_ir, r_qcd3_ir = ac_entry("QCD_SU3_Nf3_IR_8Goldstones", 8, 0, 0)
    su7_uv, a_su7_uv, c_su7_uv, r_su7_uv = ac_entry("QOU_SU7_dark_nf1_UV", 0, 14, 48)

    da_sm_5 = a_sm_uv_nuR - a_sm_ir_5
    da_sm_8 = a_sm_uv_nuR - a_sm_ir_8
    da_sm_gam = a_sm_uv_nuR - a_sm_ir_gam
    da_qcd3 = a_qcd3_uv - a_qcd3_ir
    da_su7 = a_su7_uv  # mass-gapped dark baryons/glueballs -> a_IR = 0

    # Generic SU(r_V) AF-window verification grid: r_V in {2, 3, 5, 7}, N_f = 1..floor(11*r_V/2)
    af_grid_checked = 0
    af_grid_min_720da = 10**9
    for rV in (2, 3, 5, 7):
        max_nf = (11 * rV) // 2
        for Nf in range(1, max_nf + 1):
            da720 = 124 * (rV * rV - 1) + 22 * rV * Nf - 2 * (Nf * Nf - 1)
            if da720 < af_grid_min_720da:
                af_grid_min_720da = da720
            af_grid_checked += 1

    # §3 Exact D = 3 F-theorem free energies (Klebanov-Pufu-Safdi 2011; zero quadrature!)
    F_scalar_3d = ln2_a / arb(8) - (arb(3) * zeta3_a) / (arb(16) * pi_a**2)
    F_dirac_3d = ln2_a / arb(4) + (arb(3) * zeta3_a) / (arb(8) * pi_a**2)
    F_majorana_3d = F_dirac_3d / arb(2)
    F_dirac_over_scalar = F_dirac_3d / F_scalar_3d

    rg_atlas = {
        "D2_Zamolodchikov_c_theorem": {
            "status": "PROVED non-perturbatively (Zamolodchikov 1986; Casini-Huerta 2004)",
            "monotone_quantity": "central charge c (c_scalar = 1, c_Majorana = 1/2, c_Dirac = 1)",
            "entanglement_link": "S_EE(L) = (c/3) ln(L/eps)",
        },
        "D3_Jafferis_Casini_Huerta_F_theorem": {
            "status": "PROVED non-perturbatively via strong subadditivity (Casini-Huerta 2012)",
            "monotone_quantity": "sphere free energy F = -ln|Z_{S^3}|",
            "F_scalar_conformally_coupled": arb_str(F_scalar_3d),
            "F_Majorana_fermion": arb_str(F_majorana_3d),
            "F_Dirac_fermion": arb_str(F_dirac_3d),
            "F_Dirac_over_F_scalar": arb_str(F_dirac_over_scalar),
            "F_scalar_strictly_positive": bool(F_scalar_3d > arb(0)),
        },
        "D4_Cardy_Komargodski_Schwimmer_a_theorem": {
            "status": "PROVED non-perturbatively via dilaton dispersion relation (Komargodski-Schwimmer 2011)",
            "monotone_quantity": "Euler Weyl anomaly a (720 a = 2 N_s + 11 N_W + 124 N_v)",
            "hofman_maldacena_window": "[1/3, 31/18]",
        },
        "D6_Euler_a6_theorem": {
            "status": "OPEN non-perturbatively (perturbatively verified along weak flows, Elvang et al. 2012 / CDI 2015; fake_retirements = 0)",
            "monotone_quantity": "6D Euler anomaly a_6 (no general non-perturbative proof for arbitrary interacting RG flows)",
        },
    }

    data = {
        "q0_anchor_85dps": arb_str(q0),
        "pillar1_entanglement_area_law_tower": area_law_rows,
        "pillar2_d4_anomalies_and_a_theorem": {
            "spectra": {
                "SM_UV_with_3nuR": sm_uv_nuR,
                "SM_UV_no_nuR": sm_uv_noNuR,
                "SM_IR_gamma_e_3nuL": sm_ir_gamma_e_3nuL,
                "SM_IR_gamma_e_3DiracNu": sm_ir_gamma_e_3nuD,
                "SM_IR_deep_gamma_only": sm_ir_gamma_only,
                "QCD_SU3_Nf3_UV": qcd3_uv,
                "QCD_SU3_Nf3_IR_8Goldstones": qcd3_ir,
                "QOU_SU7_dark_nf1_UV": su7_uv,
            },
            "rg_flows_a_UV_minus_a_IR": {
                "SM_to_gamma_e_3nuL": arb_str(da_sm_5),
                "SM_to_gamma_e_3DiracNu": arb_str(da_sm_8),
                "SM_to_deep_gamma_only": arb_str(da_sm_gam),
                "QCD_SU3_Nf3_UV_to_8Goldstones": arb_str(da_qcd3),
                "QOU_SU7_dark_nf1_UV_to_gapped_IR": arb_str(da_su7),
                "all_flows_strictly_positive": bool(
                    da_sm_5 > 0 and da_sm_8 > 0 and da_sm_gam > 0 and da_qcd3 > 0 and da_su7 > 0
                ),
            },
            "generic_SU_rV_AF_window_sweep": {
                "ranks_checked": [2, 3, 5, 7],
                "total_rV_Nf_pairs_checked": af_grid_checked,
                "min_720_Delta_a": af_grid_min_720da,
                "all_strictly_positive": af_grid_min_720da > 0,
            },
        },
        "pillar3_rg_monotonicity_atlas_D2_3_4_6": rg_atlas,
    }

    raw_arb: dict[str, flint.arb] = {
        "q0": q0,
        "a_sm_uv_nuR": a_sm_uv_nuR,
        "c_sm_uv_nuR": c_sm_uv_nuR,
        "r_sm_uv_nuR": r_sm_uv_nuR,
        "a_sm_uv_noNuR": a_sm_uv_noNuR,
        "c_sm_uv_noNuR": c_sm_uv_noNuR,
        "r_sm_uv_noNuR": r_sm_uv_noNuR,
        "a_sm_ir_5": a_sm_ir_5,
        "a_sm_ir_8": a_sm_ir_8,
        "a_sm_ir_gam": a_sm_ir_gam,
        "a_qcd3_uv": a_qcd3_uv,
        "a_qcd3_ir": a_qcd3_ir,
        "a_su7_uv": a_su7_uv,
        "c_su7_uv": c_su7_uv,
        "r_su7_uv": r_su7_uv,
        "da_sm_5": da_sm_5,
        "da_sm_8": da_sm_8,
        "da_sm_gam": da_sm_gam,
        "da_qcd3": da_qcd3,
        "da_su7": da_su7,
        "F_scalar_3d": F_scalar_3d,
        "F_majorana_3d": F_majorana_3d,
        "F_dirac_3d": F_dirac_3d,
        "F_dirac_over_scalar": F_dirac_over_scalar,
    }
    return data, raw_arb


def crosscheck_mpmath(raw_arb: dict[str, flint.arb]) -> dict[str, Any]:
    with mp.workdps(MP_DPS):
        pi_m = mp.pi
        ln2_m = mp.log(2)
        zeta3_m = mp.zeta(3)

        def a_m(Ns: int, NW: int, Nv: int) -> Any:
            return mp.mpf(2 * Ns + 11 * NW + 124 * Nv) / 720

        def c_m(Ns: int, NW: int, Nv: int) -> Any:
            return mp.mpf(Ns + 3 * NW + 12 * Nv) / 120

        a_sm_uv_nuR = a_m(4, 48, 12)
        c_sm_uv_nuR = c_m(4, 48, 12)
        a_sm_uv_noNuR = a_m(4, 45, 12)
        c_sm_uv_noNuR = c_m(4, 45, 12)
        a_sm_ir_5 = a_m(0, 5, 1)
        a_sm_ir_8 = a_m(0, 8, 1)
        a_sm_ir_gam = a_m(0, 0, 1)
        a_qcd3_uv = a_m(0, 18, 8)
        a_qcd3_ir = a_m(8, 0, 0)
        a_su7_uv = a_m(0, 14, 48)
        c_su7_uv = c_m(0, 14, 48)

        F_scalar_3d = ln2_m / 8 - (3 * zeta3_m) / (16 * pi_m**2)
        F_dirac_3d = ln2_m / 4 + (3 * zeta3_m) / (8 * pi_m**2)

        mp_vals: dict[str, Any] = {
            "q0": q_at(MP_DPS),
            "a_sm_uv_nuR": a_sm_uv_nuR,
            "c_sm_uv_nuR": c_sm_uv_nuR,
            "r_sm_uv_nuR": a_sm_uv_nuR / c_sm_uv_nuR,
            "a_sm_uv_noNuR": a_sm_uv_noNuR,
            "c_sm_uv_noNuR": c_sm_uv_noNuR,
            "r_sm_uv_noNuR": a_sm_uv_noNuR / c_sm_uv_noNuR,
            "a_sm_ir_5": a_sm_ir_5,
            "a_sm_ir_8": a_sm_ir_8,
            "a_sm_ir_gam": a_sm_ir_gam,
            "a_qcd3_uv": a_qcd3_uv,
            "a_qcd3_ir": a_qcd3_ir,
            "a_su7_uv": a_su7_uv,
            "c_su7_uv": c_su7_uv,
            "r_su7_uv": a_su7_uv / c_su7_uv,
            "da_sm_5": a_sm_uv_nuR - a_sm_ir_5,
            "da_sm_8": a_sm_uv_nuR - a_sm_ir_8,
            "da_sm_gam": a_sm_uv_nuR - a_sm_ir_gam,
            "da_qcd3": a_qcd3_uv - a_qcd3_ir,
            "da_su7": a_su7_uv,
            "F_scalar_3d": F_scalar_3d,
            "F_majorana_3d": F_dirac_3d / 2,
            "F_dirac_3d": F_dirac_3d,
            "F_dirac_over_scalar": F_dirac_3d / F_scalar_3d,
        }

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

    p2 = flint_data["pillar2_d4_anomalies_and_a_theorem"]

    payload: dict[str, Any] = {
        "meta": {
            "lean_file": "folio/quantum-observable-universe/lean/QOU/Foundations/GeneralTowerEntanglementAreaLawAndConformalATheoremBridge.lean",
            "pillar": "General Tower Pillar T21 — Entanglement Area Law & Conformal RG Monotonicity (c/F/a-Theorem)",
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
        "entanglement_and_rg_monotonicity": flint_data,
        "dual_engine_crosscheck": dual_check,
        "literature_boundary": LITERATURE_BENCHMARKS,
        "honest_quarantine_verdict": {
            "exact_proved_results": (
                "Proved holographic area-law sub-extensivity L^{d-1} < L^d (d >= 1), exact "
                "Hofman-Maldacena bounds 1/3 <= a/c <= 31/18 for all unitary free 4D CFTs, "
                "exact a_UV > a_IR across the ENTIRE asymptotically free window (0 <= 2 N_f <= 11 r_V) "
                "of every SU(r_V) (r_V >= 2), exact SM UV->IR irreversibility (a_UV = 253/90 = 2.8111 -> "
                "a_IR = 179/720..31/180, Delta a = +2.5625..+2.6389 > 0), and QOU SU(7)_dark confinement "
                "(a_UV = 3053/360 = 8.4806 -> a_IR = 0, Delta a = +8.4806 > 0), plus 135-dps D=3 "
                "sphere free energies F_scalar = 0.06380705 > 0 and F_Dirac = 0.21895948 > F_scalar."
            ),
            "honest_quarantine": (
                "Non-perturbative interacting RG-monotonicity proofs in D = 2, 3, 4 are imported "
                "external theorems (Zamolodchikov, Casini-Huerta, Komargodski-Schwimmer), while the "
                "general non-perturbative D = 6 a_6-theorem remains OPEN (fake_retirements = 0)."
            ),
        },
    }

    elapsed_ms = int((time.perf_counter() - t0) * 1000)

    if dry_run:
        print(f"DRY RUN OK ({elapsed_ms} ms)")
        print(f"  SymPy checks: {sympy_cert['count']}/{sympy_cert['count']} exact zero")
        print(f"  Dual-engine max_rel_diff ({dual_check['checked_quantities']} qty): {dual_check['max_rel_diff']}")
        print(
            f"  SM UV (nuR): a={arb_str(raw_arb['a_sm_uv_nuR'], 7)}, c={arb_str(raw_arb['c_sm_uv_nuR'], 7)}, "
            f"a/c={arb_str(raw_arb['r_sm_uv_nuR'], 7)} | Delta a (gamma+e+3nuL)={arb_str(raw_arb['da_sm_5'], 7)}"
        )
        print(
            f"  QCD SU(3) Nf=3: a_UV={arb_str(raw_arb['a_qcd3_uv'], 7)}, a_IR={arb_str(raw_arb['a_qcd3_ir'], 7)}, "
            f"Delta a={arb_str(raw_arb['da_qcd3'], 7)}"
        )
        print(
            f"  QOU SU(7)_dark (nf=1): a_UV={arb_str(raw_arb['a_su7_uv'], 7)}, c_UV={arb_str(raw_arb['c_su7_uv'], 7)}, "
            f"a/c={arb_str(raw_arb['r_su7_uv'], 7)}, Delta a={arb_str(raw_arb['da_su7'], 7)}"
        )
        print(
            f"  D=3 F-theorem: F_scalar={arb_str(raw_arb['F_scalar_3d'], 10)}, "
            f"F_Dirac={arb_str(raw_arb['F_dirac_3d'], 10)}, ratio={arb_str(raw_arb['F_dirac_over_scalar'], 8)}"
        )
        print(f"  AF sweep ({p2['generic_SU_rV_AF_window_sweep']['total_rV_Nf_pairs_checked']} pairs): min 720*Da = {p2['generic_SU_rV_AF_window_sweep']['min_720_Delta_a']}")
        return payload

    wb = WitnessBuilder(
        "general-tower-entanglement-area-law-a-theorem",
        engine="python-flint",
        output_dir=str(HERE),
    )
    wb.set_output_dps(OUT_DPS)
    wb.add_assertion(
        "sympy_all_stage_t2_identities_zero",
        computed="0" if sympy_cert["all_zero"] else "1",
        expected="0",
        tolerance="0",
        source="Exact SymPy certification of Hofman-Maldacena bounds & generic SU(r_V) QCD a-theorem (8/8)",
    )
    wb.add_assertion(
        "all_spectra_satisfy_hofman_maldacena_bounds",
        computed="0"
        if all(
            s["satisfies_hofman_maldacena_1_3_to_31_18"]
            for s in p2["spectra"].values()
        )
        else "1",
        expected="0",
        tolerance="0",
        source="All 8 SM, QCD, and QOU SU(7)_dark spectra satisfy 1/3 <= a/c <= 31/18",
    )
    wb.add_assertion(
        "all_rg_flows_and_af_window_satisfy_a_UV_gt_a_IR",
        computed="0"
        if (
            p2["rg_flows_a_UV_minus_a_IR"]["all_flows_strictly_positive"]
            and p2["generic_SU_rV_AF_window_sweep"]["all_strictly_positive"]
        )
        else "1",
        expected="0",
        tolerance="0",
        source="All SM, 3-flavor QCD, SU(7)_dark, and 92 generic SU(r_V) AF-window flows satisfy a_UV > a_IR",
    )
    wb.add_assertion(
        "d3_F_theorem_positivity_F_scalar_gt_0",
        computed="0"
        if flint_data["pillar3_rg_monotonicity_atlas_D2_3_4_6"]["D3_Jafferis_Casini_Huerta_F_theorem"][
            "F_scalar_strictly_positive"
        ]
        else "1",
        expected="0",
        tolerance="0",
        source="Exact closed-form D=3 sphere free energy F_scalar = (ln 2)/8 - 3 zeta(3)/(16 pi^2) > 0",
    )
    wb.add_assertion(
        "dual_engine_flint_vs_mpmath_max_rel_diff",
        computed=dual_check["max_rel_diff"],
        expected="0",
        tolerance="1e-120",
        source=f"135-dps FLINT arb vs 130-dps mpmath parity across {dual_check['checked_quantities']} observables",
    )
    out_path = wb.save({
        **payload,
        "q0Anchor": "proton",
        "q0AnchorReason": (
            "evaluates general-tower entanglement area-law and conformal a-theorem "
            "observables at canonical proton pin q_at(WORK_DPS)"
        ),
    })
    print(f"Wrote certified witness: {out_path} ({elapsed_ms} ms)")
    return payload


def main() -> None:
    parser = argparse.ArgumentParser(description="General Tower Pillar T21 entanglement & conformal a-theorem probe")
    parser.add_argument("--dry-run", action="store_true", help="Run checks without writing witness JSON")
    args = parser.parse_args()
    run_probe(dry_run=args.dry_run)


if __name__ == "__main__":
    main()
