#!/usr/bin/env python3
"""General-Tower Pillar T8: Hadamard-Huygens Sharp Propagation (Odd d >= 3),
p-Form Gauge Field Hodge Self-Duality (d = 2p + 1) & Conformal Tracelessness,
and d-Dimensional Planck Blackbody Stefan-Boltzmann / Wien / Fermi-Bose Ladder
Across d = 1..7 — Dual-Engine 160/150/120-dps Certification Probe.

Companion Stage-T2 Lean v4.35.0 module:
  folio/quantum-observable-universe/lean/QOU/Foundations/GeneralTowerHuygensHodgeDualityPFormAndBlackbodyBridge.lean

Precision & Hygiene Contract:
  - FLINT_DPS = 160 (python-flint arb), WORK_DPS = 150 (mpmath inside `with mp.workdps(150):`),
    OUT_DPS = 120 (guard_digits = 40 / 30).
  - Zero numerical quadrature calls (`0` quad calls): exact Gamma(d+1)*zeta(d+1) and
    deterministic Newton steps for Wien roots x_nu(d), x_lambda(d) solving (x - n)*e^x + n = 0.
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

# Exact SI 2019 defining constants
H_SI = "6.62607015e-34"
C_SI = "299792458"
KB_SI = "1.380649e-23"


def s120(x: arb) -> str:
    return x.str(OUT_DPS, radius=False)


def s18(x: arb) -> str:
    return x.str(18, radius=False)


def s12(x: arb) -> str:
    return x.str(12, radius=False)


def comb_int(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    num = 1
    den = 1
    for i in range(1, min(k, n - k) + 1):
        num *= n - i + 1
        den *= i
    return num // den


def solve_wien_root_arb(n: int) -> arb:
    """Solve (x - n) * exp(x) + n = 0 for integer n >= 2 to 160-dps in flint.arb."""
    n_a = arb(n)
    # Initial guess n - n * exp(-n) is already within 1e-2 for n >= 2
    x = (n_a - n_a * (-n_a).exp()).mid()
    for _ in range(14):
        ex = x.exp()
        f = (x - n_a) * ex + n_a
        df = (x - n_a + arb(1)) * ex
        x = (x - f / df).mid()
    eps = arb(10) ** (-154)
    flo = (x - eps - n_a) * (x - eps).exp() + n_a
    fhi = (x + eps - n_a) * (x + eps).exp() + n_a
    assert bool(flo < arb(0) and fhi > arb(0)), f"Wien root bracket failed for n={n}"
    return arb(x.mid(), eps.mid())


def solve_wien_root_mp(n: int) -> mp.mpf:
    """Independent mpmath (150-dps) Wien root solve for (x - n)*exp(x) + n = 0."""
    n_m = mp.mpf(n)
    x = n_m - n_m * mp.exp(-n_m)
    for _ in range(14):
        ex = mp.exp(x)
        f = (x - n_m) * ex + n_m
        df = (x - n_m + 1) * ex
        x = x - f / df
    return x


def verify_sympy_stage_t2() -> dict[str, str]:
    """Exact SymPy verification of Stage-T2 identities in the Pillar-T8 Lean bridge."""
    d, p, u, P, T, s, Fsq, Ttr = sp.symbols("d p u P T s Fsq Ttr")
    # 1. Maxwell p=1 electric-magnetic difference: C(d,1) - C(d,2) = d*(3 - d)/2
    d_maxwell = sp.expand(2 * d - d * (d - 1) - d * (3 - d))
    # 2. Conformal stress-energy trace coefficient: 2*(p+1) - (d+1) = (2p + 1) - d
    d_conf = sp.expand((2 * (p + 1) - (d + 1)) - ((2 * p + 1) - d))
    # 3. Blackbody entropy from d*P = u and T*s = u + P -> d*T*s = (d+1)*u
    d_ent = sp.expand(d * (u + u / d) - (d + 1) * u)
    # 4. Fermi-Bose entropy-per-particle excess numerator: (2^d - 1) - 2*(2^{d-1} - 1) = 1
    k = sp.symbols("k")
    d_fb_gap = sp.expand((2 * k - 1) - 2 * (k - 1) - 1)
    # 5. Pascal identity for d=1..7, p=1..3 check
    pascal_def = sum(
        abs(comb_int(dd, pp) + comb_int(dd, pp + 1) - comb_int(dd + 1, pp + 1))
        for dd in range(1, 8)
        for pp in range(1, 4)
    )
    return {
        "maxwell_p1_E_minus_B_poly": str(d_maxwell),
        "pform_conformal_trace_coeff": str(d_conf),
        "d_dim_blackbody_entropy_identity": str(d_ent),
        "fermi_bose_entropy_excess_unit_gap": str(d_fb_gap),
        "pascal_electric_magnetic_sum_d1_to_d7": str(pascal_def),
    }


def main() -> None:
    set_compute_dps(FLINT_DPS)
    flint.ctx.dps = FLINT_DPS

    sympy_defects = verify_sympy_stage_t2()
    sym_nonzero = sum(1 for v in sympy_defects.values() if v != "0")

    with mp.workdps(FLINT_DPS + 10):
        q0_str_160 = mp.nstr(q_at(FLINT_DPS), FLINT_DPS)
    q0_arb = arb(q0_str_160)

    # =========================================================================
    # PILLAR 1: HADAMARD-HUYGENS & P-FORM HODGE SELF-DUALITY (d = 1..7)
    # =========================================================================
    huygens_table: dict[str, dict[str, int | bool | str]] = {}
    distortion_free_dims: list[int] = []
    maxwell_self_dual_dims: list[int] = []
    self_dual_pform_pairs: list[dict[str, int]] = []

    for d in range(1, 8):
        is_odd = (d % 2) == 1
        sharp = is_odd and (d >= 3)
        k_ord = (d - 3) // 2 if sharp else -1
        if sharp and k_ord == 0:
            distortion_free_dims.append(d)
        n_E_1 = comb_int(d, 1)
        n_B_1 = comb_int(d, 2)
        n_F_1 = comb_int(d + 1, 2)
        n_pol_1 = comb_int(d - 1, 1) if d >= 1 else 0
        if n_E_1 == n_B_1:
            maxwell_self_dual_dims.append(d)
        huygens_table[f"d{d}_D{d + 1}"] = {
            "d_space": d,
            "D_spacetime": d + 1,
            "huygens_sharp_lightcone": sharp,
            "retarded_kernel_deriv_order": k_ord,
            "distortion_free_delta_pulse": sharp and (k_ord == 0),
            "maxwell_p1_nE": n_E_1,
            "maxwell_p1_nB": n_B_1,
            "maxwell_p1_nF": n_F_1,
            "maxwell_p1_nPol": n_pol_1,
            "maxwell_p1_hodge_self_dual_and_conformal": (d == 3),
            "maxwell_stress_trace_factor_3_minus_d": 3 - d,
        }
        for p in range(1, 4):
            if d == 2 * p + 1:
                self_dual_pform_pairs.append(
                    {
                        "p_form": p,
                        "d_space": d,
                        "D_spacetime": d + 1,
                        "field_strength_degree": p + 1,
                        "n_E_equals_n_B": comb_int(d, p),
                        "n_F_total": comb_int(d + 1, p + 1),
                        "n_transverse_pol": comb_int(d - 1, p),
                    }
                )

    # =========================================================================
    # ENGINE 1: python-flint (arb, 160 dps) — d-Dimensional Planck Blackbody
    # =========================================================================
    pi = arb.pi()
    h_arb = arb(H_SI)
    c_arb = arb(C_SI)
    kB_arb = arb(KB_SI)
    hbar_arb = h_arb / (arb(2) * pi)

    # Exact d = 1..7 blackbody dimensionless constants, SI sigma_d, Wien x_nu / x_lambda, Fermi/Bose
    bb_arb: dict[int, dict[str, arb]] = {}
    wien_sep_ok = True
    max_wien_res = arb(0)
    sigma3_exact_arb = (pi ** 2 * kB_arb ** 4) / (arb(60) * hbar_arb ** 3 * c_arb ** 2)

    for d in range(1, 8):
        # Solid angle Omega_{d-1} = 2 pi^{d/2} / Gamma(d/2)
        omega_dm1 = arb(2) * (pi ** (arb(d) / arb(2))) / (arb(d) / arb(2)).gamma()
        # Per-polarization dimensionless energy coefficient:
        # C_u_per_pol(d) = (Omega_{d-1} / (2 pi)^d) * Gamma(d+1) * zeta(d+1)
        c_u_per_pol = (
            (omega_dm1 / ((arb(2) * pi) ** d))
            * arb(d + 1).gamma()
            * arb.zeta(arb(d + 1))
        )
        # Flux projection factor: Gamma(d/2) / (2 sqrt(pi) Gamma((d+1)/2))
        flux_proj = (arb(d) / arb(2)).gamma() / (
            arb(2) * pi.sqrt() * (arb(d + 1) / arb(2)).gamma()
        )
        # Transverse Maxwell photon polarizations g_pol = max(1, d - 1) [1 scalar mode at d=1, d-1 photon at d>=2]
        g_pol = 1 if d == 1 else (d - 1)
        c_u_maxwell = arb(g_pol) * c_u_per_pol
        c_sigma_maxwell = flux_proj * c_u_maxwell
        # SI Stefan-Boltzmann constant sigma_d [W m^{-(d-1)} K^{-(d+1)}]
        sigma_d_SI = c_sigma_maxwell * c_arb * (kB_arb ** (d + 1)) / ((hbar_arb * c_arb) ** d)

        # Exact Wien roots: x_lam solves (x - (d+2))*e^x + (d+2) = 0; x_nu solves (x - d)*e^x + d = 0 (for d>=2; 0 at d=1)
        x_lam = solve_wien_root_arb(d + 2)
        res_lam = abs((x_lam - arb(d + 2)) * x_lam.exp() + arb(d + 2))
        max_wien_res = max(max_wien_res, res_lam)
        if d >= 2:
            x_nu = solve_wien_root_arb(d)
            res_nu = abs((x_nu - arb(d)) * x_nu.exp() + arb(d))
            max_wien_res = max(max_wien_res, res_nu)
            wien_ratio = x_nu / x_lam
            wien_sep_ok = wien_sep_ok and bool(x_nu < arb(d) and arb(d + 1) < x_lam and x_lam < arb(d + 2))
        else:
            x_nu = arb(0)
            wien_ratio = arb(0)

        # Relativistic Fermi-Bose ratios
        fb_energy_ratio = arb(2 ** d - 1) / arb(2 ** d)
        fb_number_ratio = arb(2 ** (d - 1) - 1) / arb(2 ** (d - 1)) if d >= 2 else arb(0)
        fb_entropy_per_particle_ratio = (
            arb(2 ** d - 1) / arb(2 * (2 ** (d - 1) - 1)) if d >= 2 else arb(0)
        )
        # Boson entropy per particle s_B / (k_B n_B) = ((d+1)/d) * d * zeta(d+1) / zeta(d) = (d+1) * zeta(d+1) / zeta(d) (for d >= 2)
        s_over_n_boson = (
            arb(d + 1) * arb.zeta(arb(d + 1)) / arb.zeta(arb(d)) if d >= 2 else arb(0)
        )

        bb_arb[d] = {
            "omega_dm1": omega_dm1,
            "c_u_per_pol": c_u_per_pol,
            "flux_proj": flux_proj,
            "c_u_maxwell": c_u_maxwell,
            "c_sigma_maxwell": c_sigma_maxwell,
            "sigma_d_SI": sigma_d_SI,
            "x_nu": x_nu,
            "x_lam": x_lam,
            "wien_ratio": wien_ratio,
            "fb_energy_ratio": fb_energy_ratio,
            "fb_number_ratio": fb_number_ratio,
            "fb_entropy_per_particle_ratio": fb_entropy_per_particle_ratio,
            "s_over_n_boson": s_over_n_boson,
        }

    # Exact d = 3 cross-check: sigma_3_SI vs exact pi^2 k_B^4 / (60 hbar^3 c^2) & x_lam(d) == x_nu(d+2)
    sigma3_lock_res = abs(bb_arb[3]["sigma_d_SI"] - sigma3_exact_arb) / sigma3_exact_arb
    wien_shift_res = max(abs(bb_arb[d]["x_lam"] - bb_arb[d + 2]["x_nu"]) for d in range(1, 6))

    # =========================================================================
    # ENGINE 2: independent mpmath (150 dps inside `with mp.workdps(WORK_DPS):`)
    # =========================================================================
    with mp.workdps(WORK_DPS):
        pi_mp = mp.pi
        h_mp = mp.mpf(H_SI)
        c_mp = mp.mpf(C_SI)
        kB_mp = mp.mpf(KB_SI)
        hbar_mp = h_mp / (2 * pi_mp)

        dual_pairs: list[tuple[str, arb, mp.mpf]] = []
        for d in range(1, 8):
            omega_mp = 2 * (pi_mp ** (mp.mpf(d) / 2)) / mp.gamma(mp.mpf(d) / 2)
            cu_pol_mp = (omega_mp / ((2 * pi_mp) ** d)) * mp.gamma(d + 1) * mp.zeta(d + 1)
            fproj_mp = mp.gamma(mp.mpf(d) / 2) / (2 * mp.sqrt(pi_mp) * mp.gamma(mp.mpf(d + 1) / 2))
            g_pol = 1 if d == 1 else (d - 1)
            cu_max_mp = g_pol * cu_pol_mp
            csig_mp = fproj_mp * cu_max_mp
            sig_si_mp = csig_mp * c_mp * (kB_mp ** (d + 1)) / ((hbar_mp * c_mp) ** d)
            xlam_mp = solve_wien_root_mp(d + 2)
            xnu_mp = solve_wien_root_mp(d) if d >= 2 else mp.mpf(0)
            s_n_mp = (d + 1) * mp.zeta(d + 1) / mp.zeta(d) if d >= 2 else mp.mpf(0)

            dual_pairs.extend(
                [
                    (f"d{d}_omega_dm1", bb_arb[d]["omega_dm1"], omega_mp),
                    (f"d{d}_c_u_maxwell", bb_arb[d]["c_u_maxwell"], cu_max_mp),
                    (f"d{d}_c_sigma_maxwell", bb_arb[d]["c_sigma_maxwell"], csig_mp),
                    (f"d{d}_sigma_d_SI", bb_arb[d]["sigma_d_SI"], sig_si_mp),
                    (f"d{d}_x_lam", bb_arb[d]["x_lam"], xlam_mp),
                ]
            )
            if d >= 2:
                dual_pairs.extend(
                    [
                        (f"d{d}_x_nu", bb_arb[d]["x_nu"], xnu_mp),
                        (f"d{d}_s_over_n_boson", bb_arb[d]["s_over_n_boson"], s_n_mp),
                    ]
                )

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
    # RIGOROUS ASSERTIONS (Zero fitted parameters, zero external data!)
    # =========================================================================
    wb = WitnessBuilder(
        "general-tower-huygens-hodge-pform-blackbody",
        engine="python-flint",
        output_dir=str(HERE),
    )
    wb.set_output_dps(OUT_DPS)

    wb.add_assertion(
        name="sympy_all_five_stage_t2_identities_zero_defect",
        computed=str(sym_nonzero),
        expected="0",
        tolerance="0",
        source="Exact SymPy verification of all 5 Stage-T2 identities in GeneralTowerHuygensHodgeDualityPFormAndBlackbodyBridge.lean",
    )
    wb.add_assertion(
        name="huygens_distortion_free_and_maxwell_hodge_unique_d3",
        computed="1" if (distortion_free_dims == [3] and maxwell_self_dual_dims == [3]) else "0",
        expected="1",
        tolerance="0",
        source="Unique spatial dimension in d=1..7 with undifferentiated sharp Huygens pulse (k=0) and Maxwell p=1 Hodge self-duality / conformal tracelessness is d=3",
    )
    wb.add_assertion(
        name="wien_cleared_residuals_and_d_plus_2_shift_sub_1e145",
        computed=s12(max(max_wien_res, wien_shift_res)) if wien_sep_ok else "1",
        expected="0",
        tolerance="1e-145",
        source="Cleared Wien equations (x - n)*e^x + n = 0, strict separation x_nu(d) < d < d+1 < x_lam(d) < d+2, and x_lam(d) = x_nu(d+2)",
    )
    wb.add_assertion(
        name="d3_stefan_boltzmann_recovers_pi2_over_60_sub_1e150",
        computed=s12(sigma3_lock_res),
        expected="0",
        tolerance="1e-150",
        source="General-tower sigma_d formula at d=3 recovers exact SI 2019 sigma_SB = pi^2 k_B^4 / (60 hbar^3 c^2)",
    )
    wb.add_assertion(
        name="dual_engine_flint160_vs_mpmath150_parity_sub_1e140",
        computed=max_rel_diff_str,
        expected="0",
        tolerance="1e-140",
        source=f"Independent FLINT arb ({FLINT_DPS} dps) vs mpmath ({WORK_DPS} dps) across {len(dual_pairs)} quantities (worst={worst_name})",
    )

    bb_json: dict[str, dict[str, str | int]] = {}
    for d in range(1, 8):
        g_pol = 1 if d == 1 else (d - 1)
        bb_json[f"d{d}_T_pow_{d + 1}"] = {
            "d_space": d,
            "T_exponent": d + 1,
            "g_polarizations_used": g_pol,
            "omega_dm1_18sig": s18(bb_arb[d]["omega_dm1"]),
            "flux_projection_18sig": s18(bb_arb[d]["flux_proj"]),
            "c_u_maxwell_dimensionless_120dps": s120(bb_arb[d]["c_u_maxwell"]),
            "c_sigma_maxwell_dimensionless_120dps": s120(bb_arb[d]["c_sigma_maxwell"]),
            "sigma_d_SI_120dps": s120(bb_arb[d]["sigma_d_SI"]),
            "x_nu_freq_peak_120dps": s120(bb_arb[d]["x_nu"]),
            "x_lam_wave_peak_120dps": s120(bb_arb[d]["x_lam"]),
            "wien_xnu_over_xlam_18sig": s18(bb_arb[d]["wien_ratio"]),
            "fermi_over_bose_energy_ratio": f"{2 ** d - 1}/{2 ** d}",
            "fermi_over_bose_number_ratio": f"{2 ** (d - 1) - 1}/{2 ** (d - 1)}" if d >= 2 else "n/a (d=1 IR log)",
            "fermi_over_bose_s_per_n_ratio": f"{2 ** d - 1}/{2 * (2 ** (d - 1) - 1)}" if d >= 2 else "n/a",
            "boson_s_over_kB_n_18sig": s18(bb_arb[d]["s_over_n_boson"]) if d >= 2 else "n/a",
        }

    payload = {
        "q0Anchor": "proton",
        "q0Value": s120(q0_arb),
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "leanModule": "folio/quantum-observable-universe/lean/QOU/Foundations/GeneralTowerHuygensHodgeDualityPFormAndBlackbodyBridge.lean",
        "tier1_vs_tier2_boundary": {
            "tier1_exact_general_tower_derived": [
                "Hadamard-Huygens sharp light-cone propagation (Odd d >= 3) and unique distortion-free pulse (k(d) = (d-3)/2 = 0 <-> d = 3)",
                "p-form Pascal electric-magnetic sum, exact Hodge self-duality (d = 2p + 1), Maxwell p=1 uniqueness (d = 3), and stress-energy conformal tracelessness (T^mu_mu = 0 <-> d = 2p + 1)",
                "d-dimensional Planck blackbody EOS (d*P = u), entropy (d*T*s = (d+1)*u), exact Stefan-Boltzmann T^{d+1} coefficients via Gamma(d+1)*zeta(d+1), strict Wien separation x_nu(d) < x_lam(d) = x_nu(d+2), and d-dimensional Fermi-Bose ratios",
            ],
            "tier2_quarantined_geometric_boundary": [
                "HadamardFlatVsCurvedTailPremise: flat Minkowski sharp propagation vs curved-spacetime DeWitt-Brehme Riemann-curvature interior wake tails",
                "SI 2019 exact unit conversion constants (h, c, k_B) used solely to express sigma_d in SI units",
            ],
        },
        "symbolic_stage_t2_verification": sympy_defects,
        "pillar1_huygens_and_pform_hodge_duality_d1_to_d7": {
            "distortion_free_sharp_huygens_dims": distortion_free_dims,
            "maxwell_p1_hodge_self_dual_and_conformal_dims": maxwell_self_dual_dims,
            "self_dual_pform_tower_d1_to_d7": self_dual_pform_pairs,
            "per_dimension_d1_to_d7": huygens_table,
        },
        "pillar2_d_dimensional_planck_blackbody_d1_to_d7": {
            "d3_sigma_SB_SI_exact_120dps": s120(sigma3_exact_arb),
            "d3_sigma_SB_rel_lock_residual": s12(sigma3_lock_res),
            "wien_x_lam_d_equals_x_nu_d_plus_2_max_residual": s12(wien_shift_res),
            "per_dimension_d1_to_d7": bb_json,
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
