#!/usr/bin/env python3
# polynomial_q_not_applicable: 95/85-dps mpmath + SymPy probe evaluating Bring A4->A3->A2 trace-zero four-flavour (u,d,s,c) Cartan weights/coweights, Gell-Mann-Nishijima operator identity, and folded-Yukawa well C1 matching, volume conservation, Krappe-Nix surface reduction, order-2 Laguerre Strutinsky moments, and local-patch spin-orbit monotonicity across varying q(x) > 1.
"""95/85-dps zero-fit probe for the Wave-4 Eightfold Way & Folded-Yukawa Shell derivation-gap drain
(`qou-wyy9` and `qou-5rnm`).

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorryAx`, `0` custom axioms, `0 Matrix`, `0 Module`, `0 Classical`, `0 [Field]`, `0 R/C`):
  `folio/quantum-observable-universe/lean/QOU/EightfoldWay/BringFlavourCartanAndFoldedYukawaShell.lean`

Strict precision, anti-fit, and varying-q(x) discipline (`NO FITTING, EXCEPT CAL-1/2/3`):
  - Working precision: `WORK_DPS = 95`, serialized at `OUT_DPS = 85` (`set_compute_dps(95)` at import).
  - Substrate field semantics: `q(x) > 1` is a locally varying substrate deformation field across
    cosmic patches, gravitational cusps (`q(x) > q_0`), and horizon boundaries (`q(x) -> 1+`);
    `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`) is solely our local solar/galactic ambient
    patch benchmark (never a universal constant).
  - `fitted_parameters = 0`, `selected = "none"`.
  - Pure closed-form analytic integrals and symbolic polynomial proofs (`0` float64 literals,
    `0` numerical quadratures, `0` numerical root-finders, `0` ODE solvers).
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

from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

import _path_bridge  # noqa: E402, F401
import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _dot5_int(x: tuple[int, ...], y: tuple[int, ...]) -> int:
    return sum(a * b for a, b in zip(x, y))


def _audit_bring_flavour_cartan() -> dict[str, Any]:
    """Exact integer & symbolic verification of Part I (`qou-wyy9`) on Bring's Cartan hyperplane."""
    flavours: dict[str, tuple[int, int, int, int, int]] = {
        "u": (1, 0, 0, 0, -1),
        "d": (0, 1, 0, 0, -1),
        "s": (0, 0, 1, 0, -1),
        "c": (0, 0, 0, 1, -1),
    }
    coweights: dict[str, tuple[int, int, int, int, int]] = {
        "two_I3": (1, -1, 0, 0, 0),
        "five_S": (1, 1, -4, 1, 1),
        "five_C": (-1, -1, -1, 4, -1),
        "fifteen_B": (1, 1, 1, 1, -4),
        "fifteen_Qem": (8, -7, -7, 8, -2),
    }

    all_trace_zero = all(sum(v) == 0 for v in flavours.values()) and all(
        sum(w) == 0 for w in coweights.values()
    )

    expected_charges: dict[str, dict[str, int]] = {
        "u": {"two_I3": 1, "five_S": 0, "five_C": 0, "fifteen_B": 5, "fifteen_Qem": 10},
        "d": {"two_I3": -1, "five_S": 0, "five_C": 0, "fifteen_B": 5, "fifteen_Qem": -5},
        "s": {"two_I3": 0, "five_S": -5, "five_C": 0, "fifteen_B": 5, "fifteen_Qem": -5},
        "c": {"two_I3": 0, "five_S": 0, "five_C": 5, "fifteen_B": 5, "fifteen_Qem": 10},
    }
    extracted_charges: dict[str, dict[str, str]] = {}
    quark_charges_match = True
    for qf, vec in flavours.items():
        row: dict[str, str] = {}
        for cname, cvec in coweights.items():
            val = _dot5_int(cvec, vec)
            row[cname] = str(val)
            if val != expected_charges[qf][cname]:
                quark_charges_match = False
        extracted_charges[qf] = row

    # Intrinsic 4-flavour Gell-Mann-Nishijima operator identity across all 5 ambient coordinates:
    # 2 * coweight15Qem = 15 * coweightTwoI3 + coweight15B + 3 * coweight5S + 3 * coweight5C
    gmn_coweight_exact = all(
        2 * coweights["fifteen_Qem"][k]
        == (
            15 * coweights["two_I3"][k]
            + coweights["fifteen_B"][k]
            + 3 * coweights["five_S"][k]
            + 3 * coweights["five_C"][k]
        )
        for k in range(5)
    )

    # Symbolic 10x vector reconstruction on h_{A4}: x_4 = -(x_0 + x_1 + x_2 + x_3)
    x0, x1, x2, x3 = sp.symbols("x0 x1 x2 x3")
    x4 = -(x0 + x1 + x2 + x3)
    x_sym = (x0, x1, x2, x3, x4)
    q_i = sum(coweights["two_I3"][k] * x_sym[k] for k in range(5))
    q_s = sum(coweights["five_S"][k] * x_sym[k] for k in range(5))
    q_c = sum(coweights["five_C"][k] * x_sym[k] for k in range(5))
    q_b = sum(coweights["fifteen_B"][k] * x_sym[k] for k in range(5))
    recon_residuals = [
        sp.expand(10 * x0 - (5 * q_i + q_b + q_s - q_c)),
        sp.expand(10 * x1 - (-5 * q_i + q_b + q_s - q_c)),
        sp.expand(5 * x2 - (-q_s)),
        sp.expand(5 * x3 - q_c),
        sp.expand(5 * x4 - (-q_b)),
    ]
    reconstruction_exact = all(r == 0 for r in recon_residuals)

    # Root systems R(A2) subset R(A3) subset h_{A4}
    flavour_keys = ("u", "d", "s", "c")
    a3_pairs = [(a, b) for a in flavour_keys for b in flavour_keys if a != b]
    a2_pairs = [(a, b) for a in ("u", "d", "s") for b in ("u", "d", "s") if a != b]

    def root_vec(p: tuple[str, str]) -> tuple[int, int, int, int, int]:
        va, vb = flavours[p[0]], flavours[p[1]]
        return (va[0] - vb[0], va[1] - vb[1], va[2] - vb[2], va[3] - vb[3], va[4] - vb[4])

    a3_roots_exact = len(a3_pairs) == 12 and all(
        sum(root_vec(p)) == 0
        and _dot5_int(coweights["fifteen_B"], root_vec(p)) == 0
        and _dot5_int(root_vec(p), root_vec(p)) == 2
        for p in a3_pairs
    )
    a2_roots_exact = len(a2_pairs) == 6 and all(
        _dot5_int(coweights["five_C"], root_vec(p)) == 0 for p in a2_pairs
    )

    # 4x4 Gram matrix G_{ab} = <v_a, v_b> = delta_{ab} + 1 on h_{A4}: det(G) = 5 > 0
    gram_sym = sp.Matrix(
        [[_dot5_int(flavours[a], flavours[b]) for b in flavour_keys] for a in flavour_keys]
    )
    gram_det = int(gram_sym.det())

    # Composite hadron weight checks (baryons & charmed/strange mesons)
    def add_vecs(coefs: dict[str, int]) -> tuple[int, int, int, int, int]:
        return tuple(
            sum(mult * flavours[qf][k] for qf, mult in coefs.items()) for k in range(5)
        )  # type: ignore[return-value]

    composite_specs: dict[str, tuple[dict[str, int], tuple[int, int, int, int, int]]] = {
        "proton_uud": ({"u": 2, "d": 1}, (1, 0, 0, 15, 15)),
        "neutron_udd": ({"u": 1, "d": 2}, (-1, 0, 0, 15, 0)),
        "lambda_uds": ({"u": 1, "d": 1, "s": 1}, (0, -5, 0, 15, 0)),
        "omega_minus_sss": ({"s": 3}, (0, -15, 0, 15, -15)),
        "lambda_c_plus_udc": ({"u": 1, "d": 1, "c": 1}, (0, 0, 5, 15, 15)),
        "kaon_plus_u_sbar": ({"u": 1, "s": -1}, (1, 5, 0, 0, 15)),
        "d_plus_c_dbar": ({"c": 1, "d": -1}, (1, 0, 5, 0, 15)),
        "d_s_plus_c_sbar": ({"c": 1, "s": -1}, (0, 5, 5, 0, 15)),
    }
    composite_results: dict[str, dict[str, Any]] = {}
    composites_exact = True
    for hname, (recipe, exp_tuple) in composite_specs.items():
        hv = add_vecs(recipe)
        got = (
            _dot5_int(coweights["two_I3"], hv),
            _dot5_int(coweights["five_S"], hv),
            _dot5_int(coweights["five_C"], hv),
            _dot5_int(coweights["fifteen_B"], hv),
            _dot5_int(coweights["fifteen_Qem"], hv),
        )
        if sum(hv) != 0 or got != exp_tuple:
            composites_exact = False
        composite_results[hname] = {
            "bring_cartan_vector": [str(coord) for coord in hv],
            "two_I3": str(got[0]),
            "five_S": str(got[1]),
            "five_C": str(got[2]),
            "fifteen_B": str(got[3]),
            "fifteen_Qem": str(got[4]),
        }

    all_exact = (
        all_trace_zero
        and quark_charges_match
        and gmn_coweight_exact
        and reconstruction_exact
        and a3_roots_exact
        and a2_roots_exact
        and gram_det == 5
        and composites_exact
    )
    return {
        "all_vectors_and_coweights_in_cartan_A4": all_trace_zero,
        "quark_flavour_charges_cleared": extracted_charges,
        "gell_mann_nishijima_coweight_identity_exact": gmn_coweight_exact,
        "symbolic_10x_cartan_reconstruction_exact": reconstruction_exact,
        "a3_su4_root_count": "12",
        "a2_su3_root_count": "6",
        "a3_and_a2_root_nesting_exact": a3_roots_exact and a2_roots_exact,
        "flavour_basis_gram_determinant": str(gram_det),
        "composite_hadron_weights": composite_results,
        "scope_b_cartan_vs_chiral_fiber_verdict": (
            "Bring's 4D trace-zero permutation hyperplane h_{A4} carries a positive-definite "
            "S5-invariant pairing (Gram det = 5 > 0, h_{A4} ~= h_{A4}^v) and canonically hosts "
            "the 4-flavour (u, d, s, c) Cartan weight/coweight lattice X*(T) with native "
            "(2*I3, 5*S, 5*C, 15*B, 15*Q_em) extraction and R(A2) subset R(A3) root nesting, "
            "whereas complex chirality (Hom(1, W x W) = 0) lives on the complexified fiber W "
            "rather than a self-dual real S5/A5 representation."
        ),
        "all_exact": all_exact,
    }


def _two_u_in(x: mp.mpf, e_rm: mp.mpf, u: mp.mpf, e_up: mp.mpf, e_um: mp.mpf) -> mp.mpf:
    return mp.mpf(2) * u - (mp.mpf(1) + x) * e_rm * (e_up - e_um)


def _two_u_out(x: mp.mpf, e_rp: mp.mpf, e_rm: mp.mpf, e_um: mp.mpf) -> mp.mpf:
    return ((x - mp.mpf(1)) * e_rp + (x + mp.mpf(1)) * e_rm) * e_um


def _du_two_u_in(x: mp.mpf, e_rm: mp.mpf, e_up: mp.mpf, e_um: mp.mpf) -> mp.mpf:
    return mp.mpf(2) - (mp.mpf(1) + x) * e_rm * (e_up + e_um)


def _du_two_u_out(x: mp.mpf, e_rp: mp.mpf, e_rm: mp.mpf, e_um: mp.mpf) -> mp.mpf:
    return -((x - mp.mpf(1)) * e_rp + (x + mp.mpf(1)) * e_rm) * e_um


def _du2_two_u_in(x: mp.mpf, e_rm: mp.mpf, e_up: mp.mpf, e_um: mp.mpf) -> mp.mpf:
    return -(mp.mpf(1) + x) * e_rm * (e_up - e_um)


def _du2_two_u_out(x: mp.mpf, e_rp: mp.mpf, e_rm: mp.mpf, e_um: mp.mpf) -> mp.mpf:
    return ((x - mp.mpf(1)) * e_rp + (x + mp.mpf(1)) * e_rm) * e_um


def _cleared_vol_in(x: mp.mpf, e_rp: mp.mpf, e_rm: mp.mpf) -> mp.mpf:
    return mp.mpf(2) * x**3 - mp.mpf(3) * (mp.mpf(1) + x) * e_rm * (
        (x - mp.mpf(1)) * e_rp + (x + mp.mpf(1)) * e_rm
    )


def _cleared_vol_out(x: mp.mpf, e_rp: mp.mpf, e_rm: mp.mpf) -> mp.mpf:
    return mp.mpf(3) * ((x - mp.mpf(1)) * e_rp + (x + mp.mpf(1)) * e_rm) * (
        x + mp.mpf(1)
    ) * e_rm


def _audit_folded_yukawa_and_strutinsky(q0_local: mp.mpf) -> dict[str, Any]:
    """95/85-dps + symbolic audit of Part II (`qou-5rnm`) across doubly-magic A and varying patches."""
    # 1. Exact SymPy analytical verification of integrals and Krappe-Nix surface factor
    u_s, x_s = sp.symbols("u x", positive=True)
    t_s = sp.Symbol("t", real=True)
    f_in_s = (2 * u_s - (1 + x_s) * sp.exp(-x_s) * (sp.exp(u_s) - sp.exp(-u_s))) / (2 * u_s)
    f_out_s = ((x_s - 1) * sp.exp(x_s) + (x_s + 1) * sp.exp(-x_s)) * sp.exp(-u_s) / (2 * u_s)
    int_in_3 = sp.simplify(3 * sp.integrate(2 * u_s**2 * f_in_s, (u_s, 0, x_s)))
    int_out_3 = sp.simplify(3 * sp.integrate(2 * u_s**2 * f_out_s, (u_s, x_s, sp.oo)))
    vol_sum_residual = sp.simplify(int_in_3 + int_out_3 - 2 * x_s**3)
    f_kn_s = 1 - 1 / x_s**2 + (1 + 1 / x_s) ** 2 * sp.exp(-2 * x_s)
    kn_bridge_residual = sp.simplify(
        int_out_3 / (2 * x_s**3) - (sp.Rational(3, 2) / x_s) * f_kn_s
    )

    p_lag2 = sp.Rational(15, 8) - sp.Rational(5, 2) * t_s**2 + sp.Rational(1, 2) * t_s**4
    cleared_moments_256: dict[str, int] = {}
    for two_k in (0, 2, 4, 6):
        mom = sp.simplify(
            sp.integrate(t_s**two_k * p_lag2 * sp.exp(-(t_s**2)), (t_s, -sp.oo, sp.oo))
            / sp.sqrt(sp.pi)
        )
        cleared_moments_256[f"2k_eq_{two_k}"] = int(256 * mom)

    symbolic_exact = (
        vol_sum_residual == 0
        and kn_bridge_residual == 0
        and cleared_moments_256 == {"2k_eq_0": 256, "2k_eq_2": 0, "2k_eq_4": 0, "2k_eq_6": 480}
    )

    # 2. Scale-free 95/85-dps evaluation across doubly-magic nuclei A in {16, 40, 90, 132, 208}:
    # In production (`computations/nuclear_shell_term.py`), R(A) = lambda_bar_pi * A^(1/3) and
    # pair range a_2 = lambda_bar_pi / 2 (`StrandPairBondRange.pair_range`), so x_2(A) = R / a_2 = 2 * A^(1/3)
    # is exact and free of any fitted radius, while single-strand p = 1 gives x_1(A) = A^(1/3).
    doubly_magic_a = (16, 40, 90, 132, 208)
    nuclei_rows: dict[str, dict[str, str]] = {}
    max_c1_and_vol_residual = mp.mpf(0)

    vol_ret_pb208 = mp.mpf(0)
    vol_kn_comp_pb208 = mp.mpf(0)
    greens_jump_ca40 = mp.mpf(0)
    greens_target_ca40 = mp.mpf(0)
    saturation_bounds_ok = True

    dimless_fermi_energy = mp.mpf(1) / mp.mpf(2) * (mp.mpf(9) * mp.pi / mp.mpf(8)) ** (
        mp.mpf(2) / mp.mpf(3)
    )
    hw_prefactor = (mp.mpf(5) / mp.mpf(4)) * mp.cbrt(mp.mpf(3) / mp.mpf(2))

    for a_num in doubly_magic_a:
        a_mp = mp.mpf(a_num)
        cbrt_a = mp.cbrt(a_mp)
        x2 = mp.mpf(2) * cbrt_a
        x1 = cbrt_a
        e_rp = mp.exp(x2)
        e_rm = mp.mpf(1) / e_rp

        val_in = _two_u_in(x2, e_rm, x2, e_rp, e_rm)
        val_out = _two_u_out(x2, e_rp, e_rm, e_rm)
        der_in = _du_two_u_in(x2, e_rm, e_rp, e_rm)
        der_out = _du_two_u_out(x2, e_rp, e_rm, e_rm)
        g_jump = (_du2_two_u_out(x2, e_rp, e_rm, e_rm) - val_out) - (
            _du2_two_u_in(x2, e_rm, e_rp, e_rm) - val_in
        )
        v_in = _cleared_vol_in(x2, e_rp, e_rm)
        v_out = _cleared_vol_out(x2, e_rp, e_rm)
        v_sum = v_in + v_out
        v_tgt = mp.mpf(2) * x2**3

        f0_pair = mp.mpf(1) - (mp.mpf(1) + x2) * e_rm
        f0_single = mp.mpf(1) - (mp.mpf(1) + x1) * mp.exp(-x1)
        if not (mp.mpf(0) < f0_single < f0_pair < mp.mpf(1)):
            saturation_bounds_ok = False

        f_kn_pair = mp.mpf(1) - mp.mpf(1) / (x2**2) + (mp.mpf(1) + mp.mpf(1) / x2) ** 2 * (e_rm**2)
        retained_in_frac = v_in / v_tgt
        kn_identity_res = abs((mp.mpf(1) - retained_in_frac) - (mp.mpf(3) / (mp.mpf(2) * x2)) * f_kn_pair)

        local_res = max(
            abs(val_in - val_out),
            abs(der_in - der_out),
            abs(g_jump - mp.mpf(2) * x2),
            abs(v_sum - v_tgt),
            kn_identity_res,
        )
        if local_res > max_c1_and_vol_residual:
            max_c1_and_vol_residual = local_res

        if a_num == 40:
            greens_jump_ca40 = g_jump
            greens_target_ca40 = mp.mpf(2) * x2
        if a_num == 208:
            vol_ret_pb208 = retained_in_frac
            vol_kn_comp_pb208 = mp.mpf(1) - (mp.mpf(3) / (mp.mpf(2) * x2)) * f_kn_pair

        nuclei_rows[f"A_{a_num}"] = {
            "x_pair_eq_2_cbrt_A_85dps": fmt(x2, OUT_DPS),
            "central_saturation_f0_pair_p2_85dps": fmt(f0_pair, OUT_DPS),
            "central_saturation_f0_single_p1_85dps": fmt(f0_single, OUT_DPS),
            "retained_interior_volume_fraction_p2_85dps": fmt(retained_in_frac, OUT_DPS),
            "krappe_nix_surface_factor_F_KN_p2_85dps": fmt(f_kn_pair, OUT_DPS),
            "dimless_hbar_omega_scale_85dps": fmt(hw_prefactor / cbrt_a, OUT_DPS),
        }

    # 3. Varying local patch deformation q(x) > 1 spin-orbit coupling profile:
    # C_ls(q(x)) = -(q(x) - 1), with |C_ls(q(x))|^2 = q(x) * P_press(q(x))
    patch_samples: list[tuple[str, mp.mpf]] = [
        ("near_horizon_patch_38_over_37", mp.mpf(38) / mp.mpf(37)),
        ("underdense_patch_41_over_37", mp.mpf(41) / mp.mpf(37)),
        ("local_solar_galactic_patch_q0", q0_local),
        ("mild_gravitational_cusp_8_over_7", mp.mpf(8) / mp.mpf(7)),
        ("steep_gravitational_cusp_9_over_7", mp.mpf(9) / mp.mpf(7)),
    ]
    patch_rows: dict[str, dict[str, str]] = {}
    c_vals: list[mp.mpf] = []
    max_pressure_bridge_res = mp.mpf(0)
    for label, qv in patch_samples:
        c_ls = -(qv - mp.mpf(1))
        p_press = (qv + mp.mpf(1) / qv) - mp.mpf(2)
        bridge_res = abs(abs(c_ls) - mp.sqrt(qv * p_press))
        if bridge_res > max_pressure_bridge_res:
            max_pressure_bridge_res = bridge_res
        c_vals.append(c_ls)
        patch_rows[label] = {
            "q_patch_85dps": fmt(qv, OUT_DPS),
            "spin_orbit_C_ls_eq_minus_q_sub_1_85dps": fmt(c_ls, OUT_DPS),
            "bulk_pressure_excess_P_press_85dps": fmt(p_press, OUT_DPS),
        }

    spin_orbit_strict_monotone = all(
        c_vals[i + 1] < c_vals[i] < mp.mpf(0) for i in range(len(c_vals) - 1)
    )
    p_press_q0 = (q0_local + mp.mpf(1) / q0_local) - mp.mpf(2)

    return {
        "symbolic_integrals_and_strutinsky_exact": symbolic_exact,
        "strutinsky_laguerre2_cleared_256x_moments": {
            k: str(v) for k, v in cleared_moments_256.items()
        },
        "strand_pair_surface_variance_compression_ratio_p1_over_p2": "4",
        "dimless_fermi_gas_kinetic_scale_EF_85dps": fmt(dimless_fermi_energy, OUT_DPS),
        "doubly_magic_folded_yukawa_benchmarks_85dps": nuclei_rows,
        "max_95dps_c1_greens_and_volume_residual": fmt(max_c1_and_vol_residual, OUT_DPS),
        "varying_local_patch_spin_orbit_profile": {
            "strict_monotonicity_verified": spin_orbit_strict_monotone,
            "max_spin_orbit_to_quantum_pressure_identity_residual_85dps": fmt(
                max_pressure_bridge_res, OUT_DPS
            ),
            "patches": patch_rows,
        },
        "honest_conj_folded_yukawa_shell_term_premise_split": {
            "stage_t2_proved_algebraic_core": [
                "Exact C^1 value and radial derivative matching at r = R plus -2*mu*R radial Yukawa Green's jump",
                "Exact range-independent 4*pi*R^3/3 volume conservation and Krappe-Nix surface factor F_KN(x)",
                "Strict central saturation bounds 0 < 1 - (1 + x) e^{-x} < 1 and 4:1 surface-variance compression at p = 2 strand-pair range a = lambda_bar_pi / 2",
                "Sharp degree-<=5 polynomial moment preservation of order-2 Laguerre Strutinsky kernel (15/8 - 5/2 u^2 + 1/2 u^4)",
                "Single-entry shell accounting on smooth radial placement vs 2*delta_B double-counting on shell-folded placement",
            ],
            "remaining_conditional_continuum_premises": [
                "Single-particle continuum radial Schrodinger operator mean-field reduction from the multi-nucleon Hecke tower",
                "Zero-parameter Fermi-gas + pre-shell binding depth closure V_0 = E_F + B_pre / A",
                "Kruppa (1998) finite-box free-gas subtraction with Strutinsky width gamma = 1.2 hbar*omega(A) (evaluated numerically via h -> 0 Richardson extrapolation in computations/nuclear_shell_term.py)",
            ],
        },
        "_check_values": {
            "vol_ret_pb208_85dps": fmt(vol_ret_pb208, OUT_DPS),
            "vol_kn_comp_pb208_85dps": fmt(vol_kn_comp_pb208, OUT_DPS),
            "greens_jump_ca40_85dps": fmt(greens_jump_ca40, OUT_DPS),
            "greens_target_ca40_85dps": fmt(greens_target_ca40, OUT_DPS),
            "abs_c_ls_q0_85dps": fmt(q0_local - mp.mpf(1), OUT_DPS),
            "sqrt_q0_P_press_q0_85dps": fmt(mp.sqrt(q0_local * p_press_q0), OUT_DPS),
            "all_ok": (
                symbolic_exact
                and saturation_bounds_ok
                and max_c1_and_vol_residual < mp.mpf("1e-88")
                and spin_orbit_strict_monotone
                and max_pressure_bridge_res < mp.mpf("1e-88")
            ),
        },
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    q0_local = q_at(WORK_DPS)
    cartan_audit = _audit_bring_flavour_cartan()
    yukawa_full = _audit_folded_yukawa_and_strutinsky(q0_local)
    checks = yukawa_full.pop("_check_values")

    if not (cartan_audit["all_exact"] and checks["all_ok"]):
        raise RuntimeError("Internal exactness or monotonicity pre-check failed")

    data = {
        "substrate_field_and_anchor_scope": {
            "q0Anchor": "proton",
            "q_field_semantics": (
                "q(x) > 1 is a locally varying substrate deformation field across cosmic patches, "
                "gravitational cusps (q(x) > q_0), and horizon boundaries (q(x) -> 1+); q_0 is "
                "solely our local solar/galactic ambient patch benchmark."
            ),
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "q0_local_patch_85dps": fmt(q0_local, OUT_DPS),
            "fitted_parameters": 0,
            "selected": "none",
        },
        "qou_wyy9_bring_trace_zero_flavour_cartan_lattice": cartan_audit,
        "qou_5rnm_folded_yukawa_shell_and_strutinsky_algebra": yukawa_full,
    }

    assertions = [
        {
            "name": "qou_wyy9_bring_cartan_4flavour_gram_determinant_exact",
            "computed": str(cartan_audit["flavour_basis_gram_determinant"]),
            "expected": "5",
            "tolerance": "0",
            "source": "QOU.EightfoldWay.BringFlavourCartanAndFoldedYukawaShell.bring_flavour_quantum_numbers_and_gellMannNishijima",
            "passed": cartan_audit["flavour_basis_gram_determinant"] == "5"
            and bool(cartan_audit["all_exact"]),
        },
        {
            "name": "qou_5rnm_folded_yukawa_volume_and_krappe_nix_pb208_85dps",
            "computed": str(checks["vol_ret_pb208_85dps"]),
            "expected": str(checks["vol_kn_comp_pb208_85dps"]),
            "tolerance": "1e-80",
            "source": "QOU.EightfoldWay.BringFlavourCartanAndFoldedYukawaShell.foldedYukawa_volume_integral_exact",
            "passed": abs(
                mp.mpf(checks["vol_ret_pb208_85dps"]) - mp.mpf(checks["vol_kn_comp_pb208_85dps"])
            )
            <= mp.mpf("1e-80"),
        },
        {
            "name": "qou_5rnm_folded_yukawa_c1_greens_jump_ca40_85dps",
            "computed": str(checks["greens_jump_ca40_85dps"]),
            "expected": str(checks["greens_target_ca40_85dps"]),
            "tolerance": "1e-80",
            "source": "QOU.EightfoldWay.BringFlavourCartanAndFoldedYukawaShell.foldedYukawa_C1_boundary_and_greens_jump",
            "passed": abs(
                mp.mpf(checks["greens_jump_ca40_85dps"])
                - mp.mpf(checks["greens_target_ca40_85dps"])
            )
            <= mp.mpf("1e-80"),
        },
        {
            "name": "qou_5rnm_strutinsky_laguerre2_cleared_256x_sixth_moment_sharp",
            "computed": str(
                yukawa_full["strutinsky_laguerre2_cleared_256x_moments"]["2k_eq_6"]
            ),
            "expected": "480",
            "tolerance": "0",
            "source": "QOU.EightfoldWay.BringFlavourCartanAndFoldedYukawaShell.strutinsky_laguerre2_moment_exactness_and_sharpness",
            "passed": yukawa_full["strutinsky_laguerre2_cleared_256x_moments"]["2k_eq_6"]
            == "480"
            and bool(yukawa_full["symbolic_integrals_and_strutinsky_exact"]),
        },
        {
            "name": "qou_5rnm_local_patch_q0_spin_orbit_vs_quantum_pressure_root_85dps",
            "computed": str(checks["abs_c_ls_q0_85dps"]),
            "expected": str(checks["sqrt_q0_P_press_q0_85dps"]),
            "tolerance": "1e-82",
            "source": "QOU.EightfoldWay.BringFlavourCartanAndFoldedYukawaShell.foldedYukawa_central_saturation_and_pair_range_variance",
            "passed": abs(
                mp.mpf(checks["abs_c_ls_q0_85dps"]) - mp.mpf(checks["sqrt_q0_P_press_q0_85dps"])
            )
            <= mp.mpf("1e-82"),
        },
    ]
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run calculations and assertions without writing witness JSON",
    )
    args = parser.parse_args()

    t0_ns = time.monotonic_ns()
    data, assertions = run_probe()
    dur_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    if not all(bool(a["passed"]) for a in assertions):
        raise RuntimeError(f"Probe assertions failed: {assertions}")

    q0_str = data["substrate_field_and_anchor_scope"]["q0_local_patch_85dps"]
    cartan = data["qou_wyy9_bring_trace_zero_flavour_cartan_lattice"]
    yukawa = data["qou_5rnm_folded_yukawa_shell_and_strutinsky_algebra"]
    o16 = yukawa["doubly_magic_folded_yukawa_benchmarks_85dps"]["A_16"]
    pb208 = yukawa["doubly_magic_folded_yukawa_benchmarks_85dps"]["A_208"]

    print(f"q_0 (local ambient patch, 85 dps) : {q0_str[:32]}...")
    print(
        f"Bring Cartan A3/A2 roots & det(G) : |R(A3)|={cartan['a3_su4_root_count']}, "
        f"|R(A2)|={cartan['a2_su3_root_count']}, det(G)={cartan['flavour_basis_gram_determinant']}"
    )
    print(
        f"16O central saturation (p=2 vs 1) : f0(p=2)={o16['central_saturation_f0_pair_p2_85dps'][:16]}... "
        f"vs f0(p=1)={o16['central_saturation_f0_single_p1_85dps'][:16]}..."
    )
    print(
        f"208Pb central saturation & F_KN   : f0(p=2)={pb208['central_saturation_f0_pair_p2_85dps'][:16]}..., "
        f"F_KN={pb208['krappe_nix_surface_factor_F_KN_p2_85dps'][:16]}..."
    )
    print(
        f"Max 95-dps C1/Green/Vol residual  : {yukawa['max_95dps_c1_greens_and_volume_residual'][:18]}"
    )
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "bring-flavour-cartan-folded-yukawa",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "eightfold_way",
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "95/85-dps mpmath + symbolic probe draining Eightfold Way and folded-Yukawa shell "
            "derivation-gap beans qou-wyy9 (native four-flavour u,d,s,c Cartan weight/coweight "
            "lattice, Gell-Mann-Nishijima operator identity, and A2 subset A3 root nesting on "
            "Bring's 4D trace-zero hyperplane h_{A4}) and qou-5rnm (Stage-T2 folded-Yukawa C1 "
            "matching, radial Yukawa Green's jump, exact range-independent volume conservation, "
            "Krappe-Nix surface factor, 4:1 strand-pair variance compression, order-2 Laguerre "
            "Strutinsky moments, and local-patch spin-orbit monotonicity across varying q(x) > 1)."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0_local_patch", q0_str)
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
        out_path = Path(wb.save({"q0Anchor": "proton", "q0Value": q0_str}))
        out_path.chmod(0o644)
        print(f"Wrote witness: {out_path.relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
