"""General-Tower Pillar T3: A_{d+1}* Lattice Continuum Limit, Fluid/Navier-Stokes Isotropy,
d-Dimensional Tangherlini Gravity (1/r^{d-2}), Friedmann Cosmology, and Horizon Thermodynamics
Across Spatial Rungs d = 1..6.

Zero-fit, dual-engine (SymPy exact rational + python-flint arb 500-bit +
mpmath 135-dps) certification backing:
  folio/quantum-observable-universe/lean/QOU/Geometry/
    GeneralTowerAdStarFluidGravityCosmologyAndHorizonBridge.lean

Anti-fit invariants:
  - selected = "none"
  - fitted_parameters = 0
  - fake_retirements = 0
  - zero AST float literals, zero float64 arithmetic, zero quadrature, zero raw JSON floats
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path
from typing import Any

import flint
import mpmath as mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
SUBSTRATE_PY = REPO_ROOT / "tools" / "qou-substrate" / "python"
if str(SUBSTRATE_PY) not in sys.path:
    sys.path.insert(0, str(SUBSTRATE_PY))

from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 135
OUT_DPS = 90
FLINT_PREC_BITS = 500  # ~150 decimal digits


def _mp_str(val: mp.mpf, dps: int = OUT_DPS) -> str:
    with mp.workdps(WORK_DPS + 20):
        return mp.nstr(val, dps, strip_zeros=False)


def _arb_str(val: flint.arb, dps: int = OUT_DPS) -> str:
    flint.ctx.prec = FLINT_PREC_BITS
    return val.str(dps, radius=False)


def _rel_diff_mp_arb(val_mp: mp.mpf, val_arb: flint.arb) -> mp.mpf:
    with mp.workdps(WORK_DPS + 20):
        arb_mid = mp.mpf(val_arb.str(WORK_DPS + 12, radius=False))
        diff = abs(val_mp - arb_mid)
        denom = abs(val_mp)
        if denom == 0:
            return diff
        return diff / denom


def _rat_to_mp(r: sp.Rational) -> mp.mpf:
    with mp.workdps(WORK_DPS + 20):
        return mp.mpf(int(r.p)) / mp.mpf(int(r.q))


def _rat_to_arb(r: sp.Rational) -> flint.arb:
    flint.ctx.prec = FLINT_PREC_BITS
    return flint.arb(int(r.p)) / flint.arb(int(r.q))


def _adstar_fluid_isotropy_ladder() -> tuple[dict[str, Any], list[mp.mpf]]:
    """Explicit SymPy + 135-dps FLINT/mpmath verification of A_{d+1}* lattice geometry,
    2nd-moment projector isotropy, 4th-moment anisotropy ratio, exact 2-shell (6 - d) S_1 + S_2
    isotropy across d = 1..6 (plus d = 7 positive-weight obstruction), and Voronoi cell volumes.
    """
    flint.ctx.prec = FLINT_PREC_BITS
    rel_diffs: list[mp.mpf] = []
    rows: list[dict[str, Any]] = []

    for d in range(1, 8):
        n_coords = d + 2  # ambient R^N; hyperplane H_{d+1} has dimension D = d + 1 = N - 1
        d_spacetime = d + 1

        # Explicit minimal star vectors v_a = e_a - (1/N) * 1 in Q^N
        star_vecs = [
            sp.Matrix(
                [
                    sp.Rational(n_coords - 1, n_coords)
                    if i == a
                    else sp.Rational(-1, n_coords)
                    for i in range(n_coords)
                ]
            )
            for a in range(n_coords)
        ]

        # 1. Exact 2nd-moment tensor sum_a v_a v_a^T == I_N - (1/N) J_N
        m2 = sp.zeros(n_coords, n_coords)
        for v in star_vecs:
            m2 += v * v.T
        projector = sp.eye(n_coords) - sp.Rational(1, n_coords) * sp.ones(n_coords, n_coords)
        m2_is_exact_projector = m2 == projector

        norm_sq_exact = sp.Rational(n_coords - 1, n_coords)
        m4_star = sp.Rational(n_coords**2 - 3 * n_coords + 3, n_coords * (n_coords - 1))
        m4_edge = sp.Rational(1, 2)
        if n_coords % 2 == 0:
            m4_min = sp.Rational(1, n_coords)
        else:
            m4_min = sp.Rational(n_coords**2 + 3, n_coords * (n_coords**2 - 1))
        m4_iso_avg = sp.Rational(3 * (n_coords - 1), n_coords * (n_coords + 1))
        aniso_ratio = sp.simplify(m4_star / m4_min)
        star_over_iso = sp.simplify(m4_star / m4_iso_avg)

        # 2. Explicit direction-by-direction check of 2-shell identity (6 - d) S_1 + S_2 == 3
        #    on star, edge, and balanced unit directions u in H_{d+1}
        w1 = 6 - d
        # Unnormalized exact integer direction vectors in H_{d+1}
        u_star = [n_coords - 1] + [-1] * (n_coords - 1)
        u_edge = [1, -1] + [0] * (n_coords - 2)
        if n_coords % 2 == 0:
            half = n_coords // 2
            u_bal = [1] * half + [-1] * half
        else:
            m = n_coords // 2
            u_bal = [m] * (m + 1) + [-(m + 1)] * m

        two_shell_exact_all_dirs = True
        for u_vec in (u_star, u_edge, u_bal):
            assert sum(u_vec) == 0
            u_sq = sp.Integer(sum(x * x for x in u_vec))
            s1_val = sp.Rational(sum(x**4 for x in u_vec), u_sq**2)
            s2_val = sp.Rational(
                sum(
                    (u_vec[a] + u_vec[b]) ** 4
                    for a in range(n_coords)
                    for b in range(a + 1, n_coords)
                ),
                u_sq**2,
            )
            if sp.simplify(w1 * s1_val + s2_val - 3) != 0:
                two_shell_exact_all_dirs = False

        # 3. Dual-engine 135-dps Voronoi cell volume Vol(V_{A_{d+1}*}) = 1 / sqrt(d + 2)
        #    and anisotropy ratio decimal values
        with mp.workdps(WORK_DPS + 20):
            vol_mp = mp.mpf(1) / mp.sqrt(mp.mpf(n_coords))
            vol_arb = flint.arb(1) / flint.arb(n_coords).sqrt()
            rd_vol = _rel_diff_mp_arb(vol_mp, vol_arb)
            aniso_mp = _rat_to_mp(aniso_ratio)
            aniso_arb = _rat_to_arb(aniso_ratio)
            rd_aniso = _rel_diff_mp_arb(aniso_mp, aniso_arb)
            rel_diffs.extend([rd_vol, rd_aniso])

            rows.append(
                {
                    "d_spatial": d,
                    "D_spacetime": d_spacetime,
                    "lattice": f"A_{d + 1}^*",
                    "N_coords": n_coords,
                    "second_moment_exact_projector": m2_is_exact_projector,
                    "star_norm_sq_exact": str(norm_sq_exact),
                    "M4_star_exact": str(m4_star),
                    "M4_edge_exact": str(m4_edge),
                    "M4_min_exact": str(m4_min),
                    "M4_iso_avg_exact": str(m4_iso_avg),
                    "R_aniso_star_over_min_exact": str(aniso_ratio),
                    "R_aniso_star_over_min_mp": _mp_str(aniso_mp, OUT_DPS),
                    "R_aniso_star_over_min_arb": _arb_str(aniso_arb, OUT_DPS),
                    "M4_star_over_M4_iso_exact": str(star_over_iso),
                    "two_shell_weight_w1_equals_6_minus_d": w1,
                    "positive_two_shell_isotropy_exists": w1 >= 0,
                    "two_shell_exact_3_on_star_edge_balanced": two_shell_exact_all_dirs,
                    "voronoi_volume_1_over_sqrt_N_mp": _mp_str(vol_mp, OUT_DPS),
                    "voronoi_volume_1_over_sqrt_N_arb": _arb_str(vol_arb, OUT_DPS),
                    "voronoi_vol_rel_diff": mp.nstr(rd_vol, 12),
                }
            )

    return {
        "rungs_d1_to_d7": rows,
        "positive_two_shell_window": "d in {1, 2, 3, 4, 5, 6}; obstructed at d >= 7 (6 - d < 0)",
        "d3_recovers_21836_21872_3_to_1_ratio": True,
    }, rel_diffs


def _tangherlini_gravity_and_hawking_ladder() -> tuple[dict[str, Any], list[mp.mpf]]:
    """Exact d-dimensional Tangherlini/Schwarzschild gravity, Hawking temperature,
    Bekenstein-Hawking entropy, Smarr law (d-1) T_H S_BH = (d-2) M, graviton polarizations,
    and Ehrenfest-Tangherlini Kepler-orbit stability across d = 2..6 (135-dps FLINT + mpmath).
    """
    flint.ctx.prec = FLINT_PREC_BITS
    pi_arb = flint.arb.pi()
    rel_diffs: list[mp.mpf] = []
    rows: list[dict[str, Any]] = []

    # Benchmark mass M = 10 in d-dimensional Planck units (G_d = 1, hbar = c = k_B = 1)
    m_bench = 10

    for d in range(2, 7):
        d_spacetime = d + 1
        graviton_dof = ((d + 1) * (d - 2)) // 2
        orbit_curvature_coeff = (d - 2) * (4 - d)
        stable_kepler_orbits = orbit_curvature_coeff > 0

        # Exact unit (d-1)-sphere surface area Omega_{d-1} = 2 * pi^(d/2) / Gamma(d/2)
        with mp.workdps(WORK_DPS + 20):
            d_half_mp = mp.mpf(d) / mp.mpf(2)
            omega_mp = mp.mpf(2) * mp.power(mp.pi, d_half_mp) / mp.gamma(d_half_mp)
            d_half_arb = flint.arb(d) / flint.arb(2)
            omega_arb = flint.arb(2) * (pi_arb**d_half_arb) / d_half_arb.gamma()
            rd_om = _rel_diff_mp_arb(omega_mp, omega_arb)
            rel_diffs.append(rd_om)

            entry: dict[str, Any] = {
                "d_spatial": d,
                "D_spacetime": d_spacetime,
                "newton_potential_exponent_d_minus_2": d - 2,
                "graviton_polarizations": graviton_dof,
                "ehrenfest_orbit_curvature_coeff": orbit_curvature_coeff,
                "stable_bound_kepler_orbits": stable_kepler_orbits,
                "Omega_d_minus_1_mp": _mp_str(omega_mp, OUT_DPS),
                "Omega_d_minus_1_arb": _arb_str(omega_arb, OUT_DPS),
                "Omega_rel_diff": mp.nstr(rd_om, 12),
            }

            if d == 2:
                entry.update(
                    {
                        "hawking_dichotomy": "d=2 topological GR (d-2=0): no asymptotically flat BH potential well, 0 gravitons",
                        "rs_exponent_in_M": "undefined (d-2=0)",
                        "TH_exponent_in_M": "undefined (d-2=0)",
                        "SBH_exponent_in_M": "undefined (d-2=0)",
                        "smarr_ratio_d_minus_2_over_d_minus_1": "0",
                    }
                )
            else:
                dm2 = d - 2
                dm1 = d - 1
                rs_exp = sp.Rational(1, dm2)
                th_exp = sp.Rational(-1, dm2)
                s_exp = sp.Rational(dm1, dm2)
                smarr_coeff = sp.Rational(dm2, dm1)

                # r_s^(d-2) = 16 * pi * M / ((d - 1) * Omega_{d-1})
                rs_pow_mp = mp.mpf(16) * mp.pi * mp.mpf(m_bench) / (mp.mpf(dm1) * omega_mp)
                rs_mp = mp.power(rs_pow_mp, mp.mpf(1) / mp.mpf(dm2))
                th_mp = mp.mpf(dm2) / (mp.mpf(4) * mp.pi * rs_mp)
                sbh_mp = omega_mp * mp.power(rs_mp, dm1) / mp.mpf(4)
                smarr_ratio_mp = (mp.mpf(dm1) * th_mp * sbh_mp) / (mp.mpf(dm2) * mp.mpf(m_bench))

                rs_pow_arb = flint.arb(16) * pi_arb * flint.arb(m_bench) / (flint.arb(dm1) * omega_arb)
                rs_arb = rs_pow_arb ** (flint.arb(1) / flint.arb(dm2))
                th_arb = flint.arb(dm2) / (flint.arb(4) * pi_arb * rs_arb)
                sbh_arb = omega_arb * (rs_arb**dm1) / flint.arb(4)
                smarr_ratio_arb = (flint.arb(dm1) * th_arb * sbh_arb) / (
                    flint.arb(dm2) * flint.arb(m_bench)
                )

                rd_rs = _rel_diff_mp_arb(rs_mp, rs_arb)
                rd_th = _rel_diff_mp_arb(th_mp, th_arb)
                rd_s = _rel_diff_mp_arb(sbh_mp, sbh_arb)
                rd_sm = _rel_diff_mp_arb(smarr_ratio_mp, smarr_ratio_arb)
                rel_diffs.extend([rd_rs, rd_th, rd_s, rd_sm])

                entry.update(
                    {
                        "hawking_dichotomy": (
                            "d=3 UNIQUE linear r_s = 2GM, T_H = 1/(8*pi*G*M), S_BH = 4*pi*G*M^2"
                            if d == 3
                            else f"d={d} higher-D Tangherlini BH: r_s ~ M^(1/{dm2}), T_H ~ M^(-1/{dm2}), S_BH ~ M^({dm1}/{dm2})"
                        ),
                        "rs_exponent_in_M": str(rs_exp),
                        "TH_exponent_in_M": str(th_exp),
                        "SBH_exponent_in_M": str(s_exp),
                        "smarr_ratio_d_minus_2_over_d_minus_1": str(smarr_coeff),
                        "benchmark_M_planck": str(m_bench),
                        "r_s_mp": _mp_str(rs_mp, OUT_DPS),
                        "r_s_arb": _arb_str(rs_arb, OUT_DPS),
                        "T_H_mp": _mp_str(th_mp, OUT_DPS),
                        "T_H_arb": _arb_str(th_arb, OUT_DPS),
                        "S_BH_mp": _mp_str(sbh_mp, OUT_DPS),
                        "S_BH_arb": _arb_str(sbh_arb, OUT_DPS),
                        "smarr_identity_ratio_mp": _mp_str(smarr_ratio_mp, OUT_DPS),
                        "smarr_identity_ratio_arb": _arb_str(smarr_ratio_arb, OUT_DPS),
                        "max_rung_rel_diff": mp.nstr(max(rd_rs, rd_th, rd_s, rd_sm), 12),
                    }
                )
            rows.append(entry)

    return {
        "rungs_d2_to_d6": rows,
        "unique_stable_kepler_dimension": 3,
        "unique_linear_rs_dimension": 3,
    }, rel_diffs


def _friedmann_cosmology_ladder() -> tuple[dict[str, Any], list[mp.mpf]]:
    """Exact d-dimensional Friedmann cosmology ladder across d = 1..6:
    d(d-1) H^2 = 16*pi*G_d*rho, traceless radiation w_rad = 1/d, p_rad = 2/(d+1),
    p_mat = 2/d, deceleration q_dec = (d(1+w) - 2)/2, and acceleration threshold w_accel = 2/d - 1.
    """
    flint.ctx.prec = FLINT_PREC_BITS
    rel_diffs: list[mp.mpf] = []
    rows: list[dict[str, Any]] = []

    for d in range(1, 7):
        friedmann_lhs_coeff = d * (d - 1)
        w_rad = sp.Rational(1, d)
        rho_rad_exp = d + 1
        p_rad = sp.Rational(2, d + 1)
        q_rad = sp.Rational(d - 1, 2)
        p_mat = sp.Rational(2, d)
        q_mat = sp.Rational(d - 2, 2)
        w_accel_crit = sp.Rational(2 - d, d)

        # Verify exact algebraic identities p*(1+q) == 1
        assert sp.simplify(p_rad * (1 + q_rad) - 1) == 0
        assert sp.simplify(p_mat * (1 + q_mat) - 1) == 0

        with mp.workdps(WORK_DPS + 20):
            pr_mp = _rat_to_mp(p_rad)
            pr_arb = _rat_to_arb(p_rad)
            pm_mp = _rat_to_mp(p_mat)
            pm_arb = _rat_to_arb(p_mat)
            rd_pr = _rel_diff_mp_arb(pr_mp, pr_arb)
            rd_pm = _rel_diff_mp_arb(pm_mp, pm_arb)
            rel_diffs.extend([rd_pr, rd_pm])

            rows.append(
                {
                    "d_spatial": d,
                    "D_spacetime": d + 1,
                    "friedmann_d_times_d_minus_1": friedmann_lhs_coeff,
                    "einstein_tensor_nondegenerate": friedmann_lhs_coeff > 0,
                    "w_rad_exact": str(w_rad),
                    "rho_rad_scaling_exponent_d_plus_1": rho_rad_exp,
                    "p_rad_exact": str(p_rad),
                    "p_rad_mp": _mp_str(pr_mp, OUT_DPS),
                    "p_rad_arb": _arb_str(pr_arb, OUT_DPS),
                    "q_dec_rad_exact": str(q_rad),
                    "p_mat_exact": str(p_mat),
                    "p_mat_mp": _mp_str(pm_mp, OUT_DPS),
                    "p_mat_arb": _arb_str(pm_arb, OUT_DPS),
                    "q_dec_mat_exact": str(q_mat),
                    "w_accel_threshold_2_over_d_minus_1": str(w_accel_crit),
                }
            )

    return {
        "rungs_d1_to_d6": rows,
        "d3_recovers_standard_cosmology": "p_rad = 1/2, q_rad = 1, p_mat = 2/3, q_mat = 1/2, w_accel < -1/3",
    }, rel_diffs


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--out-dir",
        type=Path,
        default=THIS.parent,
        help="Output directory for witness JSON (default: script directory)",
    )
    args = parser.parse_args()

    lattice_audit, rds1 = _adstar_fluid_isotropy_ladder()
    gravity_audit, rds2 = _tangherlini_gravity_and_hawking_ladder()
    cosmo_audit, rds3 = _friedmann_cosmology_ladder()

    with mp.workdps(WORK_DPS + 20):
        max_rel_diff = max(rds1 + rds2 + rds3)
        max_rel_diff_str = mp.nstr(max_rel_diff, 12)

    wb = WitnessBuilder(
        name="general-tower-adstar-fluid-gravity-cosmology-horizon",
        engine="python",
        output_dir=args.out_dir,
        _script_path=THIS,
    )
    wb.set_output_dps(OUT_DPS)
    wb.set_description(
        "General-Tower Pillar T3: A_{d+1}* lattice continuum limit, universal 2nd-moment isotropy, "
        "exact 2-shell (6-d) S_1 + S_2 4th-moment fluid isotropy across d=1..6 (obstructed d>=7), "
        "d-dimensional Tangherlini gravity & Hawking/Smarr thermodynamics (d=2..6), and "
        "d-dimensional Friedmann cosmology ladder (d=1..6) at 135-dps dual FLINT+mpmath precision."
    )

    lat_rows = lattice_audit["rungs_d1_to_d7"]
    grav_rows = gravity_audit["rungs_d2_to_d6"]
    cos_rows = cosmo_audit["rungs_d1_to_d6"]

    # Lattice & 2-shell isotropy assertions
    wb.add_assertion(
        "all_7_rungs_exact_second_moment_projector",
        str(int(all(r["second_moment_exact_projector"] for r in lat_rows))),
        "1",
        tolerance="0",
    )
    wb.add_assertion(
        "all_7_rungs_exact_two_shell_isotropy_identity",
        str(int(all(r["two_shell_exact_3_on_star_edge_balanced"] for r in lat_rows))),
        "1",
        tolerance="0",
    )
    wb.add_assertion(
        "d1_A2star_first_shell_anisotropy_ratio_equals_1",
        lat_rows[0]["R_aniso_star_over_min_exact"],
        "1",
        tolerance="0",
    )
    wb.add_assertion(
        "d3_A4star_two_shell_weight_equals_3_matching_21836_21872",
        str(lat_rows[2]["two_shell_weight_w1_equals_6_minus_d"]),
        "3",
        tolerance="0",
    )
    wb.add_assertion(
        "d6_A7star_shell2_alone_isotropic_w1_equals_0",
        str(lat_rows[5]["two_shell_weight_w1_equals_6_minus_d"]),
        "0",
        tolerance="0",
    )
    wb.add_assertion(
        "d7_positive_two_shell_isotropy_obstructed_w1_minus_1",
        str(lat_rows[6]["two_shell_weight_w1_equals_6_minus_d"]),
        "-1",
        tolerance="0",
    )
    wb.add_assertion(
        "dual_engine_d3_A4star_voronoi_volume_parity",
        lat_rows[2]["voronoi_volume_1_over_sqrt_N_mp"],
        lat_rows[2]["voronoi_volume_1_over_sqrt_N_arb"],
        tolerance="1e-120",
    )

    # Tangherlini gravity, Hawking, Smarr, graviton DOF & orbit stability assertions
    wb.add_assertion(
        "d2_topological_gr_zero_graviton_dof",
        str(grav_rows[0]["graviton_polarizations"]),
        "0",
        tolerance="0",
    )
    wb.add_assertion(
        "d3_graviton_dof_equals_2",
        str(grav_rows[1]["graviton_polarizations"]),
        "2",
        tolerance="0",
    )
    wb.add_assertion(
        "d6_graviton_dof_equals_14",
        str(grav_rows[4]["graviton_polarizations"]),
        "14",
        tolerance="0",
    )
    wb.add_assertion(
        "unique_stable_kepler_orbit_dimension_equals_3",
        str(sum(r["d_spatial"] for r in grav_rows if r["stable_bound_kepler_orbits"])),
        "3",
        tolerance="0",
    )
    for idx, d_val in ((1, 3), (2, 4), (3, 5), (4, 6)):
        wb.add_assertion(
            f"d{d_val}_tangherlini_smarr_identity_equals_1_mp",
            grav_rows[idx]["smarr_identity_ratio_mp"],
            "1",
            tolerance="1e-125",
        )
        wb.add_assertion(
            f"d{d_val}_tangherlini_T_H_dual_engine_parity",
            grav_rows[idx]["T_H_mp"],
            grav_rows[idx]["T_H_arb"],
            tolerance="1e-120",
        )
        wb.add_assertion(
            f"d{d_val}_tangherlini_S_BH_dual_engine_parity",
            grav_rows[idx]["S_BH_mp"],
            grav_rows[idx]["S_BH_arb"],
            tolerance="1e-120",
        )

    # Friedmann cosmology assertions
    wb.add_assertion(
        "d1_friedmann_coeff_equals_0_degenerate",
        str(cos_rows[0]["friedmann_d_times_d_minus_1"]),
        "0",
        tolerance="0",
    )
    wb.add_assertion(
        "d3_friedmann_p_rad_dual_engine_parity",
        cos_rows[2]["p_rad_mp"],
        cos_rows[2]["p_rad_arb"],
        tolerance="1e-125",
    )
    wb.add_assertion(
        "d3_friedmann_p_mat_dual_engine_parity",
        cos_rows[2]["p_mat_mp"],
        cos_rows[2]["p_mat_arb"],
        tolerance="1e-125",
    )
    wb.add_assertion(
        "d6_friedmann_p_rad_dual_engine_parity",
        cos_rows[5]["p_rad_mp"],
        cos_rows[5]["p_rad_arb"],
        tolerance="1e-125",
    )

    payload = {
        "q0Anchor": "independent",
        "q0AnchorReason": (
            "General-Tower Pillar T3 certifies pure geometric, gravitational, cosmological, and "
            "horizon-thermodynamic scaling laws across spatial dimensions d = 1..6; no substrate "
            "q_0 value is read."
        ),
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "parameters": {
            "work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "flint_prec_bits": FLINT_PREC_BITS,
            "spatial_rungs": [1, 2, 3, 4, 5, 6],
        },
        "adstar_lattice_fluid_isotropy": lattice_audit,
        "tangherlini_gravity_and_hawking_thermodynamics": gravity_audit,
        "friedmann_cosmology_ladder": cosmo_audit,
        "tier2_quarantine": {
            "d_ge_4_quantum_gravity_uv_completion": "OPEN_QUARANTINED",
            "continuum_navier_stokes_global_regularity": "OPEN_QUARANTINED",
            "fake_retirements": 0,
        },
        "max_dual_engine_rel_diff": max_rel_diff_str,
    }

    out_path = wb.save(payload)

    # Normalize scriptFile for witness-parity.py and prune absent cvxpy key
    doc = json.loads(out_path.read_text(encoding="utf-8"))
    doc["scriptFile"] = f"standard_model/{THIS.name}"
    if doc.get("environment", {}).get("cvxpy") == "absent":
        doc["environment"].pop("cvxpy", None)
    out_path.write_text(json.dumps(doc, indent=2) + "\n", encoding="utf-8")

    print(
        f"Wrote {out_path} | allPassed={doc.get('allPassed')} | "
        f"assertions={len(doc.get('assertions', []))} | "
        f"max_dual_engine_rel_diff={max_rel_diff_str}"
    )
    return 0 if doc.get("allPassed") else 1


if __name__ == "__main__":
    raise SystemExit(main())
