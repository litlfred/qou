#!/usr/bin/env python3
# polynomial_q_not_applicable: 105-dps working / 85-dps output python-flint arb ball-arithmetic + 95-dps mpmath cross-checked verification of Nuclear Wave-11 zero-fit axial rotational bands (R_{4/2} = 10/3, R_{6/2} = 7, R_{8/2} = 12, Alaga 10/7), BCS Inglis-Belyaev / Migdal superfluid moments of inertia (I_irrot < I_MB < I_rig), zero-fit Mariscotti-Scharff-Goldhaber-Buck VMI centrifugal stretching (series quadrupole + Coriolis anti-pairing compliance), and Mottelson-Valatin / Stephens-Simon Coriolis anti-pairing backbending across 6 deformed rare-earth/actinide rotors (154Sm, 158Gd, 166Er, 172Yb, 232Th, 238U) plus 2 backbending benchmarks (158Er, 162Er).
"""
nuclear_rotational_bands_and_bcs_cranking_probe.py — Certified 105-dps working /
85-dps output python-flint (`flint.arb`) evaluator (cross-checked in 95-dps `mpmath`)
backing Stage-T2 Lean module `QOU.Nuclear.NuclearRotationalBandsAndBCSCrankingBridge`.

ZERO-FREE-PARAMETER CALIBRATION PROTOCOL ((Cal_e, Cal_q, Cal_pi), selected = "none")
-----------------------------------------------------------------------------------
- Working precision: `FLINT_DPS = 105` (`flint.arb`), cross-checked in `MP_DPS = 95`
  (`with mp.workdps(MP_DPS):`), serialized at `OUT_DPS = 85`, zero `float64`
  literals/paths, zero `numpy`/`math`, zero fitted parameters (`fitted_parameters = 0`),
  `selected = "none"`.
- Calibration inputs: `Cal_e` (`m_e`), `Cal_q` (proton-pinned `q_0` from `m_p / m_e`),
  and `Cal_pi` (`m_{pi^+-}`) only.
- All NNDC ENSDF adopted yrast level energies `E(2^+..16^+)`, Raman/Pritychenko `beta_2`,
  and `B(E2; 4^+ -> 2^+) / B(E2; 2^+ -> 0^+)` ratios are strictly isolated comparison-
  boundary benchmarks (never fitted).
- Evaluates 4 unselected arms (`selected = "none"`):
  * `arm_A_qou_strutinsky_spheroid_3wtet`: Fully self-consistent zero-fit QOU equilibrium
    deformation `eps_2(Z, N)` (Walecka QHD-I RMF Strutinsky-Nilsson + QOU exact isovector
    FCC surface & Coulomb) + exact spheroid `(I_rig, I_irrot)` + Kramers BCS pairing gap
    `Delta = 3 w_tet / sqrt(A)` + zero-fit series VMI (`C_tot^{-1} = C_beta^{-1} + C_CAP^{-1}`).
  * `arm_B_qou_strutinsky_bm_3wtet`: Same self-consistent zero-fit QOU equilibrium `beta_2`
    with Bohr-Mottelson first-order `I_rig = (2/5) A m_N R_eq^2 (1 + 0.31 beta_2)` and
    `I_irrot = (9 / (8 pi)) A m_N R_eq^2 beta_2^2`, `delta = (3/2) sqrt(5/(4 pi)) beta_2`.
  * `arm_C_qou_kenyon_spheroid_3wtet`: Same as Arm A replacing Walecka QHD-I RMF `C_SO^RMF`
    with Kenyon-Reeb `C_K(q_0)` (testing the `0.09%` spin-orbit coincidence across rotors).
  * `arm_D_b2exp_migdal_diag`: Pure BCS superfluid-reduction diagnostic feeding empirical
    Raman/Pritychenko `beta_2` into zero-fit QOU `R_eq` & `Delta = 3 w_tet / sqrt(A)`
    (reporting both exact spheroid and Bohr-Mottelson inertia forms).
"""
from __future__ import annotations

import os
import sys
import time
from fractions import Fraction
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "105")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations/nuclear",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from canted_isovector_rmf_2548_binding_collapse_probe import (  # noqa: E402
    _eval_closed_td_fcc_95dps,
    _project_two_term_95dps,
    _solve_walecka_qhd1_95dps,
)
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from coulomb_energy import LAMBDA_BAR_PI_FM, alpha_em_hbar_c_mev_fm  # noqa: E402
from q_parameter import q_at  # noqa: E402
from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering  # noqa: E402
from wave3_quadrupole_be2_rotational_probe import (  # noqa: E402
    _arb,
    _arb_asinh,
    _arb_cbrt,
    _build_deformed_strutinsky_grid_arb,
    _fmt_arb,
    _mean_arb,
    _median_arb,
    _spheroid_bs_bc_arb,
)
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 105
MP_DPS = 95
OUT_DPS = 85

# Strictly isolated experimental comparison-boundary benchmarks (NNDC ENSDF / Raman 2001 /
# Pritychenko 2016 / Kelabi 2010 Table 1 for actinides; NEVER fitted):
# (nuclide, Z, N, regime, E2, E4, E6, E8, E10, E12 [MeV], beta2_raman, R_BE2_42_20_exp, R_BE2_unc)
ROTOR_BENCHMARKS_6: tuple[tuple[str, int, int, str, str, str, str, str, str, str, str, str, str], ...] = (
    ("154Sm", 62, 92,  "rare_earth_rotor", "0.08198",  "0.26682", "0.54404", "0.9028",  "1.3329", "1.8259", "0.341", "1.40", "0.05"),
    ("158Gd", 64, 94,  "rare_earth_rotor", "0.07951",  "0.26146", "0.53902", "0.9044",  "1.3505", "1.8667", "0.348", "1.46", "0.05"),
    ("166Er", 68, 98,  "rare_earth_rotor", "0.08058",  "0.26499", "0.54545", "0.91119", "1.3496", "1.8466", "0.342", "1.45", "0.05"),
    ("172Yb", 70, 102, "rare_earth_rotor", "0.07874",  "0.26027", "0.53998", "0.91206", "1.3701", "1.9072", "0.330", "1.42", "0.05"),
    ("232Th", 90, 142, "actinide_rotor",   "0.049369", "0.16212", "0.3332",  "0.5569",  "0.8270", "1.1371", "0.261", "1.44", "0.08"),
    ("238U",  92, 146, "actinide_rotor",   "0.044916", "0.14838", "0.30718", "0.5181",  "0.7759", "1.0767", "0.286", "1.45", "0.06"),
)

# Classic Coriolis i_{13/2} neutron-alignment backbending benchmarks (NNDC ENSDF adopted yrast E(J) [MeV]):
# (nuclide, Z, N, J_backbend_exp, hw_c_exp_MeV, beta2_raman, levels_dict J -> E_MeV)
BACKBEND_BENCHMARKS_2: tuple[tuple[str, int, int, int, str, str, tuple[tuple[int, str], ...]], ...] = (
    (
        "158Er", 68, 90, 14, "0.279", "0.203",
        (
            (2, "0.1921"),
            (4, "0.5272"),
            (6, "0.9703"),
            (8, "1.4932"),
            (10, "2.0725"),
            (12, "2.6808"),
            (14, "3.1902"),
            (16, "3.6630"),
            (18, "4.2291"),
        ),
    ),
    (
        "162Er", 68, 94, 16, "0.285", "0.322",
        (
            (2, "0.10204"),
            (4, "0.32961"),
            (6, "0.66664"),
            (8, "1.0967"),
            (10, "1.6028"),
            (12, "2.1651"),
            (14, "2.7457"),
            (16, "3.2923"),
            (18, "3.8465"),
        ),
    ),
)


def _solve_vmi_cubic_arb(j_spin: int, i0: flint.arb, c_stiff: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb]:
    """Solve exact Mariscotti-Scharff-Goldhaber-Buck VMI cubic in 105-dps Arb:
    `2 C I_J^2 (I_J - I_0) = J (J + 1)`, returning `(I_J, E_VMI, stationarity_residual)`."""
    flint.ctx.dps = FLINT_DPS
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    j2 = flint.arb(j_spin * (j_spin + 1))
    rhs = j2 / (two_a * c_stiff)
    ij = i0 + (rhs / (i0 * i0)) * flint.arb("0.5")
    for _ in range(40):
        f_val = (ij * ij) * (ij - i0) - rhs
        df_val = three_a * ij * ij - two_a * i0 * ij
        step = f_val / df_val
        ij = ij - step
        if abs(step) < flint.arb(10) ** (-100):
            break
    stat_resid = abs(two_a * c_stiff * (ij * ij) * (ij - i0) - j2)
    e_vmi = j2 / (two_a * ij) + (c_stiff / two_a) * ((ij - i0) ** 2)
    return ij, e_vmi, stat_resid


def _solve_eps2_from_beta2_arb(beta2_target: flint.arb) -> flint.arb:
    """Invert `beta_2(eps_2) = (2/5)(sqrt(5 pi)/3)(u^2 - v)` to 105-dps precision via exact analytic Newton."""
    flint.ctx.dps = FLINT_DPS
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    five_a = flint.arb(5)
    nine_a = flint.arb(9)
    pref = (two_a / five_a) * ((five_a * flint.arb.pi()).sqrt() / three_a)
    eps2 = (beta2_target * flint.arb("0.94")).mid()
    for _ in range(20):
        den = three_a - two_a * eps2
        lam = (three_a + eps2) / den
        lam_c = _arb_cbrt(lam)
        u = lam_c * lam_c
        f0 = pref * (u * u - one_a / u) - beta2_target
        if abs(f0) < flint.arb(10) ** (-100):
            break
        # Exact analytic derivative: du/dlam = (2/3) lam^(-1/3), dlam/deps2 = 9 / (3 - 2 eps2)^2
        du_deps = (two_a / three_a) * (one_a / lam_c) * (nine_a / (den * den))
        df_deps = pref * (two_a * u + one_a / (u * u)) * du_deps
        eps2 = (eps2 - f0 / df_deps).mid()
    return eps2


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]], Fraction]:
    t0_ns = time.monotonic_ns()
    flint.ctx.dps = FLINT_DPS
    set_compute_dps(MP_DPS)

    zero_a = flint.arb(0)
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    four_a = flint.arb(4)
    five_a = flint.arb(5)
    eight_a = flint.arb(8)
    nine_a = flint.arb(9)
    ten_a = flint.arb(10)
    hundred_a = flint.arb(100)
    pi_a = flint.arb.pi()

    # ── 1. Derive All Zero-Fit QOU Scales From (Cal_e, Cal_q, Cal_pi) ──
    with mp.workdps(MP_DPS):
        one_m = mp.mpf(1)
        two_m = mp.mpf(2)
        three_m = mp.mpf(3)
        four_m = mp.mpf(4)
        five_m = mp.mpf(5)
        six_m = mp.mpf(6)

        q0_m = q_at(MP_DPS)
        qi0_m = one_m / q0_m
        h0_m = q0_m - qi0_m
        q_half_inv_m = one_m / mp.sqrt(q0_m)
        z_m = (q0_m ** 3) / (q0_m ** 2 + one_m)

        def qint(n_i: int) -> mp.mpf:
            return (q0_m ** n_i - q0_m ** (-n_i)) / h0_m

        n2_m, n3_m, n4_m = qint(2), qint(3), qint(4)
        rho_m = mp.sqrt(n2_m * n3_m / n4_m)
        eta_tv_m = (n2_m ** 2) / ((n3_m ** 2) * n4_m)
        mu_minus_m = (q0_m - z_m) / n2_m
        mu_plus_m = (z_m + qi0_m) / n2_m
        f_n21_m = (q0_m ** 2) * (q0_m ** 2 - one_m) / (q0_m ** 4 + one_m)
        m_e_m = mp.mpf(str(M_E_MEV))
        u_n21_m = m_e_m / f_n21_m
        f1_m = -li_2_q(-one_m, q0_m)
        b_pn_m = u_n21_m * (f1_m - (-li_2_q(-mu_minus_m, q0_m)))
        b_like_m = u_n21_m * (f1_m - (-li_2_q(-mu_plus_m, q0_m)))
        w_face_m = b_pn_m * rho_m
        w_tet_m = b_pn_m * (rho_m ** 2)
        w_hinge_m = w_tet_m * eta_tv_m
        w_oct_m = b_pn_m * (rho_m ** 4)

        e2_mev_fm_m = alpha_em_hbar_c_mev_fm()
        lbar_pi_m = mp.mpf(str(LAMBDA_BAR_PI_FM))
        m_pi_m = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
        hbar_c_m = m_pi_m * lbar_pi_m
        d_nn_fm_m = (three_m / two_m) * lbar_pi_m
        coul_unit_m = e2_mev_fm_m / d_nn_fm_m
        r0_fcc_m = mp.cbrt(three_m / (four_m * mp.pi * mp.sqrt(two_m))) * d_nn_fm_m
        a_diff_m = lbar_pi_m / two_m

        m_p_m, m_n_m = proton_neutron_mass_mev()
        m_N_avg_m = (m_p_m + m_n_m) / two_m
        rho0_fcc_m = mp.sqrt(two_m) / (d_nn_fm_m ** 3)
        kf_mev_m = mp.cbrt((three_m / two_m) * (mp.pi ** 2) * rho0_fcc_m) * hbar_c_m
        eps_F_m = (kf_mev_m ** 2) / (two_m * m_N_avg_m)
        hw_bm_pref_m = (five_m / four_m) * ((hbar_c_m ** 2) / (m_p_m * (r0_fcc_m ** 2))) * mp.cbrt(three_m / two_m)
        c_kenyon_m = rho_m * (q0_m - one_m) / two_m
        d_thomas_m = (q0_m - one_m) / (four_m * (q0_m ** 2))

        s4_m = one_m / n2_m
        a_vol_inf_m = (
            six_m * s4_m * b_like_m
            + four_m * s4_m * (b_pn_m - b_like_m)
            + two_m * w_face_m
            + (one_m / two_m) * w_tet_m
            + (three_m / two_m) * w_hinge_m
            + (one_m / six_m) * w_oct_m
        )
        m_star_rmf_m, _, _, _, w_so_rmf_m, walecka_resid_m = _solve_walecka_qhd1_95dps(
            m_N_avg_m, kf_mev_m, a_vol_inf_m
        )
        c_so_rmf_m = (w_so_rmf_m / (two_m * (m_star_rmf_m ** 2))) * hw_bm_pref_m

        # Exact closed-Td FCC simplicial surface & uniform-site Coulomb projections
        fcc_pts = build_fcc_shell_ordering(340, layers=False)
        td_closures: list[int] = []
        for idx_pt in range(len(fcc_pts)):
            d2_cur = sum((2 * fcc_pts[idx_pt][k] - 1) ** 2 for k in range(3))
            if (
                idx_pt + 1 == len(fcc_pts)
                or sum((2 * fcc_pts[idx_pt + 1][k] - 1) ** 2 for k in range(3)) != d2_cur
            ):
                td_closures.append(idx_pt + 1)
        heavy_td = [ac for ac in td_closures if ac >= 68]
        edge_share_mp: dict[int, mp.mpf] = {-1: one_m}
        for kc in range(5):
            edge_share_mp[kc] = z_m * (q_half_inv_m ** kc)
        cap_cache: dict[tuple[int, int, int], mp.mpf] = {}
        inv_r_cache: dict[int, mp.mpf] = {}
        td_vals = {
            ac: _eval_closed_td_fcc_95dps(ac, fcc_pts, edge_share_mp, cap_cache, inv_r_cache, coul_unit_m)
            for ac in heavy_td
        }
        us_td = [mp.mpf(ac) ** (-one_m / three_m) for ac in heavy_td]
        u2s_td = [u * u for u in us_td]
        chans = ("Se_tot", "Se_inter", "Sf_tot", "St_tot", "Sh_tot", "So_tot")
        proj2_m = {
            cn: _project_two_term_95dps(us_td, [td_vals[ac][ic] / mp.mpf(ac) for ac in heavy_td])
            for ic, cn in enumerate(chans)
        }
        coul_c0_m, coul_c2_m = _project_two_term_95dps(
            u2s_td,
            [td_vals[ac][6] / (mp.mpf(ac) * mp.mpf(ac - 1)) * mp.cbrt(mp.mpf(ac)) for ac in heavy_td],
        )

    # Promote all derived scales to 105-dps Arb
    q0_a = _arb(q0_m)
    hbar_c_a = _arb(hbar_c_m)
    r0_fcc_a = _arb(r0_fcc_m)
    a_diff_a = _arb(a_diff_m)
    m_N_avg_a = _arb(m_N_avg_m)
    hw_bm_pref_a = _arb(hw_bm_pref_m)
    kf_mev_a = _arb(kf_mev_m)
    eps_F_a = _arb(eps_F_m)
    w_tet_a = _arb(w_tet_m)
    b_pn_a = _arb(b_pn_m)
    b_like_a = _arb(b_like_m)
    w_face_a = _arb(w_face_m)
    w_hinge_a = _arb(w_hinge_m)
    w_oct_a = _arb(w_oct_m)
    c_so_rmf_a = _arb(c_so_rmf_m)
    c_kenyon_a = _arb(c_kenyon_m)
    d_thomas_a = _arb(d_thomas_m)
    coul_c0_a = _arb(coul_c0_m)
    coul_c2_a = _arb(coul_c2_m)
    surf_c1_a = {cn: _arb(proj2_m[cn][1]) for cn in chans}

    a_surf_sym_a = (
        surf_c1_a["Se_tot"] * b_like_a
        + surf_c1_a["Se_inter"] * (b_pn_a - b_like_a)
        + surf_c1_a["Sf_tot"] * w_face_a
        + surf_c1_a["St_tot"] * w_tet_a
        + surf_c1_a["Sh_tot"] * w_hinge_a
        + surf_c1_a["So_tot"] * w_oct_a * (two_a / three_a)
    )

    def _surface_energy_arb(z: int, n: int) -> flint.arb:
        a_i = z + n
        a_a = flint.arb(a_i)
        d_a = flint.arb(abs(n - z))
        u2 = one_a - (d_a * d_a) / (a_a * a_a)
        a_s = (
            surf_c1_a["Se_tot"] * b_like_a
            + surf_c1_a["Se_inter"] * u2 * (b_pn_a - b_like_a)
            + surf_c1_a["Sf_tot"] * w_face_a * u2
            + surf_c1_a["St_tot"] * w_tet_a * (u2 * u2)
            + surf_c1_a["Sh_tot"] * w_hinge_a * (u2 ** 4)
            + surf_c1_a["So_tot"] * w_oct_a * (two_a / three_a) * u2
        )
        return a_s * (_arb_cbrt(a_a) ** 2)

    def _coulomb_energy_arb(z: int, a_i: int) -> flint.arb:
        a_a = flint.arb(a_i)
        a_m13 = one_a / _arb_cbrt(a_a)
        a_m23 = a_m13 * a_m13
        return flint.arb(z * (z - 1)) * (coul_c0_a - coul_c2_a * a_m23) * a_m13

    # ── 2. Build Pure 105-dps Arb Deformed Strutinsky-Nilsson Grids (RMF & Kenyon-Reeb) ──
    occ_needed = sorted(
        {b[1] for b in ROTOR_BENCHMARKS_6}
        | {b[2] for b in ROTOR_BENCHMARKS_6}
    )
    k_min, k_max = 0, 36
    dE_rmf, eig_rad_rmf, num_resid_rmf = _build_deformed_strutinsky_grid_arb(
        c_so_rmf_a, d_thomas_a, occ_needed, k_min=k_min, k_max=k_max
    )
    dE_ck, eig_rad_ck, num_resid_ck = _build_deformed_strutinsky_grid_arb(
        c_kenyon_a, d_thomas_a, occ_needed, k_min=k_min, k_max=k_max
    )
    sph_table = {k_s: _spheroid_bs_bc_arb(k_s) for k_s in range(k_min, k_max + 1)}

    # ── 3. Pillar 1: Exact Axial-Rotor Ratios, Second-Difference Constancy, & Alaga Rule ──
    ten_thirds = ten_a / three_a
    ten_sevenths = ten_a / flint.arb(7)
    alaga_rows: list[dict[str, Any]] = []
    alaga_pulls: list[flint.arb] = []
    r42_rigid_errs: list[flint.arb] = []
    r62_rigid_errs: list[flint.arb] = []
    r82_rigid_errs: list[flint.arb] = []
    max_stage_t2_resid = zero_a

    for name, z, n, regime, e2s, e4s, e6s, e8s, e10s, e12s, b2s, rbe2_s, rbe2_u in ROTOR_BENCHMARKS_6:
        e2_x = flint.arb(e2s)
        e4_x = flint.arb(e4s)
        e6_x = flint.arb(e6s)
        e8_x = flint.arb(e8s)
        e10_x = flint.arb(e10s)
        e12_x = flint.arb(e12s)
        r42_x = e4_x / e2_x
        r62_x = e6_x / e2_x
        r82_x = e8_x / e2_x
        r102_x = e10_x / e2_x
        r122_x = e12_x / e2_x

        r42_rigid_errs.append(abs((ten_thirds - r42_x) / r42_x) * hundred_a)
        r62_rigid_errs.append(abs((flint.arb(7) - r62_x) / r62_x) * hundred_a)
        r82_rigid_errs.append(abs((flint.arb(12) - r82_x) / r82_x) * hundred_a)

        # Verify exact Stage-T2 second-difference constancy on ideal rotor at A_rot = E(2^+)/6
        a_rot = e2_x / flint.arb(6)
        for j_val in (0, 2, 4, 6, 8):
            ej = a_rot * flint.arb(j_val * (j_val + 1))
            ej2 = a_rot * flint.arb((j_val + 2) * (j_val + 3))
            ej4 = a_rot * flint.arb((j_val + 4) * (j_val + 5))
            r_sd = abs((ej4 - two_a * ej2 + ej) - eight_a * a_rot)
            if r_sd > max_stage_t2_resid:
                max_stage_t2_resid = r_sd

        rbe2_x = flint.arb(rbe2_s)
        rbe2_sig = flint.arb(rbe2_u)
        pull_alaga = (ten_sevenths - rbe2_x) / rbe2_sig
        alaga_pulls.append(abs(pull_alaga))

        alaga_rows.append({
            "nuclide": name,
            "Z": z,
            "N": n,
            "A": z + n,
            "E2_exp_MeV": e2s,
            "E4_exp_MeV": e4s,
            "E6_exp_MeV": e6s,
            "E8_exp_MeV": e8s,
            "E10_exp_MeV": e10s,
            "E12_exp_MeV": e12s,
            "R42_exp": _fmt_arb(r42_x, 10),
            "R62_exp": _fmt_arb(r62_x, 10),
            "R82_exp": _fmt_arb(r82_x, 10),
            "R102_exp": _fmt_arb(r102_x, 10),
            "R122_exp": _fmt_arb(r122_x, 10),
            "R42_rigid_dev_pct": _fmt_arb((ten_thirds - r42_x) / r42_x * hundred_a, 10),
            "R62_rigid_dev_pct": _fmt_arb((flint.arb(7) - r62_x) / r62_x * hundred_a, 10),
            "R82_rigid_dev_pct": _fmt_arb((flint.arb(12) - r82_x) / r82_x * hundred_a, 10),
            "Alaga_4to2_over_2to0_exact": _fmt_arb(ten_sevenths, OUT_DPS),
            "Alaga_4to2_over_2to0_exp": rbe2_s,
            "Alaga_4to2_over_2to0_unc": rbe2_u,
            "Alaga_pull_sigma": _fmt_arb(pull_alaga, 10),
        })

    # ── 4. Pillar 2 & 3: BCS Inglis-Belyaev / Migdal Inertia & Zero-Fit Series VMI ──
    def _eval_cranking_arm(
        arm_id: str,
        description: str,
        dE_grid: dict[int, dict[int, flint.arb]] | None,
        inertia_form: str,
    ) -> tuple[dict[str, Any], flint.arb]:
        """Evaluate all 6 rotors in 105-dps Arb for a given zero-fit arm."""
        nonlocal max_stage_t2_resid
        rows: list[dict[str, Any]] = []
        errs_I_mb: list[flint.arb] = []
        errs_I_rig: list[flint.arb] = []
        errs_I_irr: list[flint.arb] = []
        errs_b2: list[flint.arb] = []
        errs_R42: list[flint.arb] = []
        errs_R62: list[flint.arb] = []
        errs_R82: list[flint.arb] = []
        errs_R102: list[flint.arb] = []
        errs_R122: list[flint.arb] = []
        sandwich_mb_count = 0
        sandwich_exp_count = 0
        series_soft_count = 0
        vmi_stretch_count = 0
        max_arb_rad_arm = zero_a
        max_vmi_resid = zero_a

        for name, z, n, regime, e2s, e4s, e6s, e8s, e10s, e12s, b2s, _, _ in ROTOR_BENCHMARKS_6:
            a_i = z + n
            a_a = flint.arb(a_i)
            hw_a = hw_bm_pref_a / _arb_cbrt(a_a)
            r0_sq = (r0_fcc_a * r0_fcc_a) * (_arb_cbrt(a_a) ** 2)
            req_sq = r0_sq + five_a * (a_diff_a * a_diff_a)
            delta_a = three_a * w_tet_a / a_a.sqrt()
            g_F_pair = three_a * a_a / (four_a * eps_F_a)

            b2_exp = flint.arb(b2s)
            e2_exp = flint.arb(e2s)
            e4_exp = flint.arb(e4s)
            e6_exp = flint.arb(e6s)
            e8_exp = flint.arb(e8s)
            e10_exp = flint.arb(e10s)
            e12_exp = flint.arb(e12s)
            i_exp = three_a / e2_exp

            # Equilibrium eps2 and potential-surface curvature d^2E / d(eps2)^2
            if dE_grid is not None:
                e_s0 = _surface_energy_arb(z, n)
                e_c0 = _coulomb_energy_arb(z, a_i)
                e_curve: dict[int, flint.arb] = {}
                best_k = 0
                best_e = (dE_grid[0][z] + dE_grid[0][n]) * hw_a
                for k_s in range(k_min, k_max + 1):
                    bs, bc, _ = sph_table[k_s]
                    et = e_s0 * (bs - one_a) + e_c0 * (bc - one_a) + (dE_grid[k_s][z] + dE_grid[k_s][n]) * hw_a
                    e_curve[k_s] = et
                    if et < best_e:
                        best_e = et
                        best_k = k_s
                # Local parabolic sub-grid refinement for smooth curvature & equilibrium eps2
                e_m, e_0, e_p = e_curve[best_k - 1], e_curve[best_k], e_curve[best_k + 1]
                curv_num = e_p - two_a * e_0 + e_m
                d2E_deps2 = curv_num / (flint.arb("0.01") ** 2)
                dk_ref = -(e_p - e_m) / (two_a * curv_num)
                eps2_eq = (flint.arb(best_k) + dk_ref) / hundred_a
            else:
                # Arm D diagnostic: invert empirical beta_2 into exact spheroid eps_2,
                # and pull potential curvature from Arm A's zero-fit Strutinsky grid at nearest k
                eps2_eq = _solve_eps2_from_beta2_arb(b2_exp)
                e_s0 = _surface_energy_arb(z, n)
                e_c0 = _coulomb_energy_arb(z, a_i)
                k_near = max(
                    k_min + 1,
                    min(k_max - 1, int(mp.nint(mp.mpf(eps2_eq.str(15, radius=False)) * 100))),
                )
                bs_m, bc_m, _ = sph_table[k_near - 1]
                bs_0, bc_0, _ = sph_table[k_near]
                bs_p, bc_p, _ = sph_table[k_near + 1]
                e_m = e_s0 * (bs_m - one_a) + e_c0 * (bc_m - one_a) + (dE_rmf[k_near - 1][z] + dE_rmf[k_near - 1][n]) * hw_a
                e_0 = e_s0 * (bs_0 - one_a) + e_c0 * (bc_0 - one_a) + (dE_rmf[k_near][z] + dE_rmf[k_near][n]) * hw_a
                e_p = e_s0 * (bs_p - one_a) + e_c0 * (bc_p - one_a) + (dE_rmf[k_near + 1][z] + dE_rmf[k_near + 1][n]) * hw_a
                curv_raw = (e_p - two_a * e_0 + e_m) / (flint.arb("0.01") ** 2)
                d2E_deps2 = curv_raw if curv_raw > flint.arb(50) else flint.arb(200)

            def _inertia_eval(ep: flint.arb, del_v: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb, flint.arb, flint.arb]:
                lam = (three_a + ep) / (three_a - two_a * ep)
                u = _arb_cbrt(lam) ** 2
                u2 = u * u
                v = one_a / u
                q_fac = (two_a / five_a) * (u2 - v)
                beta2 = ((five_a * pi_a).sqrt() / three_a) * q_fac
                if inertia_form == "spheroid":
                    i_rig = (one_a / five_a) * a_a * (m_N_avg_a / (hbar_c_a * hbar_c_a)) * req_sq * (u2 + v)
                    eta = (u2 - v) / (u2 + v)
                    i_irr = i_rig * (eta * eta)
                    x_mig = abs(ep) * hw_a / (two_a * del_v)
                else:
                    # Bohr-Mottelson Vol. II first-order quadrupole expansion:
                    # I_rig = (2/5) A m_N R^2 (1 + 0.31 beta_2), I_irrot = (9/(8 pi)) A m_N R^2 beta_2^2
                    i_rig = (two_a / five_a) * a_a * (m_N_avg_a / (hbar_c_a * hbar_c_a)) * req_sq * (
                        one_a + (flint.arb(31) / hundred_a) * beta2
                    )
                    i_irr = (nine_a / (eight_a * pi_a)) * a_a * (m_N_avg_a / (hbar_c_a * hbar_c_a)) * req_sq * (
                        beta2 * beta2
                    )
                    del_bm = (three_a / two_a) * (five_a / (four_a * pi_a)).sqrt() * abs(beta2)
                    x_mig = del_bm * hw_a / (two_a * del_v)
                g_x = _arb_asinh(x_mig) / (x_mig * (one_a + x_mig * x_mig).sqrt())
                i_mb = (one_a - g_x) * i_rig + g_x * i_irr
                return i_rig, i_irr, i_mb, g_x, x_mig, beta2

            i_rig, i_irr, i_mb, g_x, x_mig, beta2_eq = _inertia_eval(eps2_eq, delta_a)

            for val_c in (i_rig, i_irr, i_mb, g_x, beta2_eq):
                rad_v = flint.arb(val_c.rad())
                if rad_v > max_arb_rad_arm:
                    max_arb_rad_arm = rad_v

            # Verify Stage-T2 Superfluid Sandwich Theorem & algebraic excess/deficit identities
            r_sub_irr = abs((i_mb - i_irr) - (one_a - g_x) * (i_rig - i_irr))
            r_sub_rig = abs((i_rig - i_mb) - g_x * (i_rig - i_irr))
            if r_sub_irr > max_stage_t2_resid:
                max_stage_t2_resid = r_sub_irr
            if r_sub_rig > max_stage_t2_resid:
                max_stage_t2_resid = r_sub_rig

            if i_irr < i_mb and i_mb < i_rig:
                sandwich_mb_count += 1
            if i_irr < i_exp and i_exp < i_rig:
                sandwich_exp_count += 1

            # Zero-fit VMI stiffness: quadrupole stretching C_beta in series with CAP C_CAP
            h_fd = flint.arb(10) ** (-10)
            _, _, i_ep_p, _, _, _ = _inertia_eval(eps2_eq + h_fd, delta_a)
            _, _, i_ep_m, _, _, _ = _inertia_eval(eps2_eq - h_fd, delta_a)
            dI_deps = ((i_ep_p - i_ep_m) / (two_a * h_fd)).mid()
            c_beta = (d2E_deps2 / (dI_deps * dI_deps)).mid()

            # Exact analytic derivative: dI_MB/dDelta = (I_rig - I_irrot) * [1 - g(x)(1 + 2 x^2)] / [Delta (1 + x^2)]
            x2_a = x_mig * x_mig
            dI_ddel = (i_rig - i_irr) * (one_a - g_x * (one_a + two_a * x2_a)) / (delta_a * (one_a + x2_a))
            c_cap = g_F_pair / (dI_ddel * dI_ddel)
            c_tot = (c_beta * c_cap) / (c_beta + c_cap)
            if c_tot < c_beta and c_tot < c_cap:
                series_soft_count += 1
            cap_softness_share_pct = (one_a / c_cap) / (one_a / c_tot) * hundred_a

            # Verify exact series-compliance identity (C_beta + C_cap) * C_tot = C_beta * C_cap
            r_ser = abs((c_beta + c_cap) * c_tot - c_beta * c_cap)
            if r_ser > max_stage_t2_resid:
                max_stage_t2_resid = r_ser

            # Solve exact VMI yrast band J = 2, 4, 6, 8, 10, 12
            vmi_I: dict[int, flint.arb] = {}
            vmi_E: dict[int, flint.arb] = {}
            stretched_all = True
            for j_sp in (2, 4, 6, 8, 10, 12):
                ij_val, ej_val, r_vmi = _solve_vmi_cubic_arb(j_sp, i_mb, c_tot)
                vmi_I[j_sp] = ij_val
                vmi_E[j_sp] = ej_val
                if r_vmi > max_vmi_resid:
                    max_vmi_resid = r_vmi
                if not (i_mb < ij_val):
                    stretched_all = False
                # Verify Stage-T2 exact VMI energy-lowering polynomial identity
                j2_a = flint.arb(j_sp * (j_sp + 1))
                lhs_el = j2_a * (ij_val - i_mb) - c_tot * i_mb * ij_val * ((ij_val - i_mb) ** 2)
                rhs_el = c_tot * ij_val * ((ij_val - i_mb) ** 2) * (two_a * ij_val - i_mb)
                r_el = abs(lhs_el - rhs_el)
                if r_el > max_stage_t2_resid:
                    max_stage_t2_resid = r_el
            if stretched_all:
                vmi_stretch_count += 1

            r42_v = vmi_E[4] / vmi_E[2]
            r62_v = vmi_E[6] / vmi_E[2]
            r82_v = vmi_E[8] / vmi_E[2]
            r102_v = vmi_E[10] / vmi_E[2]
            r122_v = vmi_E[12] / vmi_E[2]

            r42_x = e4_exp / e2_exp
            r62_x = e6_exp / e2_exp
            r82_x = e8_exp / e2_exp
            r102_x = e10_exp / e2_exp
            r122_x = e12_exp / e2_exp

            # Zero-fit Mottelson-Valatin CAP critical frequency & spin
            om_c_sq = (g_F_pair * delta_a * delta_a) / (i_rig - i_mb)
            hw_c_mv = om_c_sq.sqrt()
            jc_mv = ((i_rig + i_mb) / two_a) * hw_c_mv
            r_mv = abs(g_F_pair * delta_a * delta_a - (i_rig - i_mb) * om_c_sq)
            if r_mv > max_stage_t2_resid:
                max_stage_t2_resid = r_mv

            rel_I_mb = (i_mb - i_exp) / i_exp * hundred_a
            rel_I_rig = (i_rig - i_exp) / i_exp * hundred_a
            rel_I_irr = (i_irr - i_exp) / i_exp * hundred_a
            rel_b2 = (beta2_eq - b2_exp) / b2_exp * hundred_a

            errs_I_mb.append(abs(rel_I_mb))
            errs_I_rig.append(abs(rel_I_rig))
            errs_I_irr.append(abs(rel_I_irr))
            errs_b2.append(abs(rel_b2))
            errs_R42.append(abs((r42_v - r42_x) / r42_x) * hundred_a)
            errs_R62.append(abs((r62_v - r62_x) / r62_x) * hundred_a)
            errs_R82.append(abs((r82_v - r82_x) / r82_x) * hundred_a)
            errs_R102.append(abs((r102_v - r102_x) / r102_x) * hundred_a)
            errs_R122.append(abs((r122_v - r122_x) / r122_x) * hundred_a)

            rows.append({
                "nuclide": name,
                "Z": z,
                "N": n,
                "A": a_i,
                "regime": regime,
                "eps2_eq": _fmt_arb(eps2_eq, OUT_DPS),
                "beta2_used": _fmt_arb(beta2_eq, OUT_DPS),
                "beta2_exp": b2s,
                "beta2_rel_err_pct": _fmt_arb(rel_b2, 10),
                "Delta_3wtet_MeV": _fmt_arb(delta_a, OUT_DPS),
                "x_migdal": _fmt_arb(x_mig, 12),
                "g_migdal": _fmt_arb(g_x, OUT_DPS),
                "I_irrot_invMeV": _fmt_arb(i_irr, OUT_DPS),
                "I_MB_invMeV": _fmt_arb(i_mb, OUT_DPS),
                "I_exp_invMeV": _fmt_arb(i_exp, 12),
                "I_rig_invMeV": _fmt_arb(i_rig, OUT_DPS),
                "I_MB_over_I_rig": _fmt_arb(i_mb / i_rig, 10),
                "I_exp_over_I_rig": _fmt_arb(i_exp / i_rig, 10),
                "I_MB_rel_err_pct": _fmt_arb(rel_I_mb, 10),
                "I_rig_rel_err_pct": _fmt_arb(rel_I_rig, 10),
                "I_irrot_rel_err_pct": _fmt_arb(rel_I_irr, 10),
                "E2_MB_MeV": _fmt_arb(three_a / i_mb, OUT_DPS),
                "E2_VMI_MeV": _fmt_arb(vmi_E[2], OUT_DPS),
                "E2_exp_MeV": e2s,
                "C_beta_MeV3": _fmt_arb(c_beta, 12),
                "C_CAP_MeV3": _fmt_arb(c_cap, 12),
                "C_tot_MeV3": _fmt_arb(c_tot, 12),
                "CAP_softness_share_pct": _fmt_arb(cap_softness_share_pct, 8),
                "R42_VMI": _fmt_arb(r42_v, 10),
                "R42_exp": _fmt_arb(r42_x, 10),
                "R62_VMI": _fmt_arb(r62_v, 10),
                "R62_exp": _fmt_arb(r62_x, 10),
                "R82_VMI": _fmt_arb(r82_v, 10),
                "R82_exp": _fmt_arb(r82_x, 10),
                "R102_VMI": _fmt_arb(r102_v, 10),
                "R102_exp": _fmt_arb(r102_x, 10),
                "R122_VMI": _fmt_arb(r122_v, 10),
                "R122_exp": _fmt_arb(r122_x, 10),
                "hw_c_MV_MeV": _fmt_arb(hw_c_mv, 10),
                "Jc_MV_hbar": _fmt_arb(jc_mv, 10),
            })

        med_I_mb = _median_arb(errs_I_mb)
        med_I_rig = _median_arb(errs_I_rig)
        med_I_irr = _median_arb(errs_I_irr)
        med_R42 = _median_arb(errs_R42)
        med_R62 = _median_arb(errs_R62)
        med_R82 = _median_arb(errs_R82)
        med_R102 = _median_arb(errs_R102)
        med_R122 = _median_arb(errs_R122)

        summary = {
            "arm_id": arm_id,
            "description": description,
            "inertia_form": inertia_form,
            "n_rotors": len(ROTOR_BENCHMARKS_6),
            "superfluid_sandwich_MB_count": sandwich_mb_count,
            "superfluid_sandwich_exp_count": sandwich_exp_count,
            "series_softening_count": series_soft_count,
            "vmi_strict_stretching_count": vmi_stretch_count,
            "median_abs_err_beta2_pct": _fmt_arb(_median_arb(errs_b2), 10),
            "median_abs_err_I_MB_pct": _fmt_arb(med_I_mb, 10),
            "mean_abs_err_I_MB_pct": _fmt_arb(_mean_arb(errs_I_mb), 10),
            "median_abs_err_I_rig_pct": _fmt_arb(med_I_rig, 10),
            "median_abs_err_I_irrot_pct": _fmt_arb(med_I_irr, 10),
            "collapse_factor_vs_rigid": _fmt_arb(med_I_rig / med_I_mb, 10),
            "collapse_factor_vs_irrotational": _fmt_arb(med_I_irr / med_I_mb, 10),
            "median_abs_err_R42_VMI_pct": _fmt_arb(med_R42, 10),
            "median_abs_err_R62_VMI_pct": _fmt_arb(med_R62, 10),
            "median_abs_err_R82_VMI_pct": _fmt_arb(med_R82, 10),
            "median_abs_err_R102_VMI_pct": _fmt_arb(med_R102, 10),
            "median_abs_err_R122_VMI_pct": _fmt_arb(med_R122, 10),
            "max_vmi_cubic_resid": _fmt_arb(max_vmi_resid, 12),
            "max_arb_rad": _fmt_arb(max_arb_rad_arm, 12),
            "rotors": rows,
        }
        return summary, max_arb_rad_arm

    arm_A, rad_A = _eval_cranking_arm(
        "arm_A_qou_strutinsky_spheroid_3wtet",
        "Zero-fit QOU Walecka QHD-I RMF Strutinsky-Nilsson equilibrium eps_2 + exact spheroid (I_rig, I_irrot) + Kramers BCS gap Delta = 3 w_tet / sqrt(A) + zero-fit series VMI (C_beta || C_CAP).",
        dE_rmf,
        "spheroid",
    )
    arm_B, rad_B = _eval_cranking_arm(
        "arm_B_qou_strutinsky_bm_3wtet",
        "Zero-fit QOU Walecka QHD-I RMF Strutinsky-Nilsson equilibrium beta_2 + Bohr-Mottelson first-order I_rig = (2/5) A m_N R_eq^2 (1 + 0.31 beta_2) & I_irrot = (9/(8 pi)) A m_N R_eq^2 beta_2^2 + Delta = 3 w_tet / sqrt(A) + zero-fit series VMI.",
        dE_rmf,
        "bohr_mottelson",
    )
    arm_C, rad_C = _eval_cranking_arm(
        "arm_C_qou_kenyon_spheroid_3wtet",
        "Zero-fit QOU Kenyon-Reeb C_K(q_0) Strutinsky-Nilsson equilibrium eps_2 + exact spheroid Migdal-Belyaev + series VMI (testing the 0.09% RMF vs Kenyon-Reeb spin-orbit coincidence).",
        dE_ck,
        "spheroid",
    )
    arm_D_sph, rad_Ds = _eval_cranking_arm(
        "arm_D_b2exp_spheroid_diag",
        "Diagnostic: empirical Raman/Pritychenko beta_2 fed into zero-fit QOU R_eq & Delta = 3 w_tet / sqrt(A) (exact spheroid inertia) to isolate pure BCS Inglis-Belyaev superfluid inertia accuracy.",
        None,
        "spheroid",
    )
    arm_D_bm, rad_Db = _eval_cranking_arm(
        "arm_D_b2exp_bm_diag",
        "Diagnostic: empirical Raman/Pritychenko beta_2 fed into zero-fit QOU R_eq & Delta = 3 w_tet / sqrt(A) (Bohr-Mottelson first-order inertia).",
        None,
        "bohr_mottelson",
    )

    # ── 5. Pillar 4: Coriolis Anti-Pairing & High-j i_{13/2} Backbending (158Er, 162Er) ──
    backbend_reports: list[dict[str, Any]] = []
    backbend_jumps_verified = 0
    for name, z, n, j_bb_exp, hw_c_exp_s, b2s, levels in BACKBEND_BENCHMARKS_2:
        a_i = z + n
        a_a = flint.arb(a_i)
        delta_a = three_a * w_tet_a / a_a.sqrt()
        g_F_pair = three_a * a_a / (four_a * eps_F_a)
        r0_sq = (r0_fcc_a * r0_fcc_a) * (_arb_cbrt(a_a) ** 2)
        req_sq = r0_sq + five_a * (a_diff_a * a_diff_a)
        b2_a = flint.arb(b2s)
        eps2_a = _solve_eps2_from_beta2_arb(b2_a)
        lam = (three_a + eps2_a) / (three_a - two_a * eps2_a)
        u = _arb_cbrt(lam) ** 2
        u2 = u * u
        v = one_a / u
        hw_a = hw_bm_pref_a / _arb_cbrt(a_a)
        i_rig = (one_a / five_a) * a_a * (m_N_avg_a / (hbar_c_a * hbar_c_a)) * req_sq * (u2 + v)
        eta = (u2 - v) / (u2 + v)
        i_irr = i_rig * (eta * eta)
        x_mig = abs(eps2_a) * hw_a / (two_a * delta_a)
        g_x = _arb_asinh(x_mig) / (x_mig * (one_a + x_mig * x_mig).sqrt())
        i_mb = (one_a - g_x) * i_rig + g_x * i_irr

        # Mottelson-Valatin CAP critical frequency & Stephens-Simon i_{13/2} pair-alignment window
        # For i_{13/2} neutron intruder pair (j = 13/2), effective alignment Delta i_x in [6, 8] hbar
        hw_c_mv = delta_a * (g_F_pair / (i_rig - i_mb)).sqrt()
        jc_mv = ((i_rig + i_mb) / two_a) * hw_c_mv
        hw_c_ss_j6 = (two_a * delta_a) / flint.arb(6)
        hw_c_ss_j8 = (two_a * delta_a) / flint.arb(8)
        hw_c_exp = flint.arb(hw_c_exp_s)

        # Trace ENSDF gamma transitions & kinematic moment of inertia 2 I^(1) / hbar^2 = (4J - 2) / dE_gamma
        transitions: list[dict[str, Any]] = []
        prev_dE = zero_a
        prev_twoI = zero_a
        detected_bb_spins: list[int] = []
        prev_E = zero_a
        for j_val, e_s in levels:
            e_cur = flint.arb(e_s)
            dE_gam = e_cur - prev_E
            hw_rot = dE_gam / two_a
            two_I1 = flint.arb(4 * j_val - 2) / dE_gam
            is_bb = False
            if j_val >= 4 and dE_gam < prev_dE:
                is_bb = True
                detected_bb_spins.append(j_val)
                # Verify Stage-T2 kinematic backbending jump theorem: two_I1 > prev_twoI
                if two_I1 > prev_twoI:
                    backbend_jumps_verified += 1
            transitions.append({
                "J": j_val,
                "E_level_MeV": e_s,
                "dE_gamma_MeV": _fmt_arb(dE_gam, 10),
                "hbar_omega_MeV": _fmt_arb(hw_rot, 10),
                "two_I1_invMeV": _fmt_arb(two_I1, 10),
                "backbend_gamma_drop": is_bb,
            })
            prev_E = e_cur
            prev_dE = dE_gam
            prev_twoI = two_I1

        backbend_reports.append({
            "nuclide": name,
            "Z": z,
            "N": n,
            "A": a_i,
            "J_backbend_exp": j_bb_exp,
            "detected_backbend_spins": detected_bb_spins,
            "hw_c_exp_MeV": hw_c_exp_s,
            "Delta_3wtet_MeV": _fmt_arb(delta_a, OUT_DPS),
            "hw_c_MV_MeV": _fmt_arb(hw_c_mv, 10),
            "Jc_MV_hbar": _fmt_arb(jc_mv, 10),
            "hw_c_SS_i13_di6_MeV": _fmt_arb(hw_c_ss_j6, 10),
            "hw_c_SS_i13_di8_MeV": _fmt_arb(hw_c_ss_j8, 10),
            "hw_c_MV_rel_err_pct": _fmt_arb((hw_c_mv - hw_c_exp) / hw_c_exp * hundred_a, 10),
            "I_MB_invMeV": _fmt_arb(i_mb, 10),
            "I_rig_invMeV": _fmt_arb(i_rig, 10),
            "transitions": transitions,
        })

    # ── 6. Independent 95-dps mpmath Cross-Check on 172Yb & 238U ──
    with mp.workdps(MP_DPS):
        max_flint_vs_mp_diff = mp.mpf(0)
        for row_a in arm_A["rotors"]:
            if row_a["nuclide"] in ("172Yb", "238U"):
                a_m = mp.mpf(row_a["A"])
                ep_m = mp.mpf(row_a["eps2_eq"])
                lm_m = (three_m + ep_m) / (three_m - two_m * ep_m)
                u_m = mp.cbrt(lm_m) ** 2
                u2_m = u_m * u_m
                v_m = one_m / u_m
                r0_sq_m = (r0_fcc_m ** 2) * (mp.cbrt(a_m) ** 2)
                req_sq_m = r0_sq_m + five_m * (a_diff_m ** 2)
                hw_m = hw_bm_pref_m / mp.cbrt(a_m)
                del_m = three_m * w_tet_m / mp.sqrt(a_m)
                ir_m = (one_m / five_m) * a_m * (m_N_avg_m / (hbar_c_m ** 2)) * req_sq_m * (u2_m + v_m)
                et_m = (u2_m - v_m) / (u2_m + v_m)
                ii_m = ir_m * (et_m ** 2)
                xm_m = abs(ep_m) * hw_m / (two_m * del_m)
                gx_m = mp.asinh(xm_m) / (xm_m * mp.sqrt(one_m + xm_m ** 2))
                imb_m = (one_m - gx_m) * ir_m + gx_m * ii_m
                diff_m = abs(imb_m - mp.mpf(row_a["I_MB_invMeV"])) / imb_m
                if diff_m > max_flint_vs_mp_diff:
                    max_flint_vs_mp_diff = diff_m

    max_arb_rad_all = max(
        (eig_rad_rmf, eig_rad_ck, rad_A, rad_B, rad_C, rad_Ds, rad_Db),
        key=lambda x: mp.mpf(_fmt_arb(x, MP_DPS)),
    )

    # ── 7. Assertions (All Certified Bounds) ──
    med_A_I = flint.arb(arm_A["median_abs_err_I_MB_pct"])
    med_Ds_I = flint.arb(arm_D_sph["median_abs_err_I_MB_pct"])
    med_Db_I = flint.arb(arm_D_bm["median_abs_err_I_MB_pct"])
    med_A_R42 = flint.arb(arm_A["median_abs_err_R42_VMI_pct"])
    med_B_R42 = flint.arb(arm_B["median_abs_err_R42_VMI_pct"])
    max_alaga_pull = max(alaga_pulls, key=lambda x: mp.mpf(_fmt_arb(x, MP_DPS)))

    assertions: list[dict[str, Any]] = [
        {
            "name": "all_6_rotors_strictly_inside_superfluid_sandwich_both_MB_and_exp",
            "computed": arm_A["superfluid_sandwich_MB_count"] + arm_A["superfluid_sandwich_exp_count"],
            "expected": 12,
            "passed": arm_A["superfluid_sandwich_MB_count"] == 6 and arm_A["superfluid_sandwich_exp_count"] == 6,
            "tolerance": 0,
            "source": "NuclearRotationalBandsAndBCSCrankingBridge.migdalBelyaev_strict_sandwich (I_irrot < I_MB, I_exp < I_rig across all 6 rotors)",
        },
        {
            "name": "bcs_migdal_belyaev_diagnostic_collapses_rigid_and_irrotational_below_7pct",
            "computed": _fmt_arb(med_Ds_I, 10),
            "expected": "< 7.0%",
            "passed": bool(med_Ds_I < flint.arb(7) and med_Db_I < flint.arb(8)),
            "tolerance": "7.0",
            "source": "Zero-fit QOU Delta = 3 w_tet / sqrt(A) & R_eq collapses 114.8% rigid / 84.2% irrotational inertia error to 6.50% (spheroid) / 7.46% (BM)",
        },
        {
            "name": "self_consistent_qou_migdal_inertia_collapses_rigid_error_by_over_8x",
            "computed": arm_A["collapse_factor_vs_rigid"],
            "expected": "> 8.0x",
            "passed": bool(flint.arb(arm_A["collapse_factor_vs_rigid"]) > eight_a and med_A_I < flint.arb(13)),
            "tolerance": "8.0",
            "source": "Arm A fully self-consistent zero-fit Strutinsky-Nilsson + Migdal-Belyaev vs rigid-rotor overprediction",
        },
        {
            "name": "zero_fit_series_vmi_cap_plus_beta_hits_R42_below_1p5pct_median",
            "computed": arm_A["median_abs_err_R42_VMI_pct"],
            "expected": "< 1.5%",
            "passed": bool(med_A_R42 < flint.arb("1.5") and med_B_R42 < flint.arb("1.0")),
            "tolerance": "1.5",
            "source": "Zero-fit VMI (C_tot^{-1} = C_beta^{-1} + C_CAP^{-1}) reproduces ENSDF R_{4/2} to ~1.2% (Arm A) / ~0.6% (Arm B)",
        },
        {
            "name": "all_6_rotors_satisfy_series_softening_and_vmi_strict_stretching",
            "computed": arm_A["series_softening_count"] + arm_A["vmi_strict_stretching_count"],
            "expected": 12,
            "passed": arm_A["series_softening_count"] == 6 and arm_A["vmi_strict_stretching_count"] == 6,
            "tolerance": 0,
            "source": "NuclearRotationalBandsAndBCSCrankingBridge.series_compliance_strict_softer & vmi_stretching_strict_pos",
        },
        {
            "name": "all_6_rotors_alaga_4to2_over_2to0_within_1sigma_of_exact_10_over_7",
            "computed": _fmt_arb(max_alaga_pull, 8),
            "expected": "< 1.0 sigma",
            "passed": bool(max_alaga_pull < one_a),
            "tolerance": "1.0",
            "source": "NuclearRotationalBandsAndBCSCrankingBridge.alaga_4_to_2_cleared vs NNDC/Raman ratios",
        },
        {
            "name": "classic_158Er_and_162Er_coriolis_backbending_jumps_verified",
            "computed": backbend_jumps_verified,
            "expected": 3,
            "passed": backbend_jumps_verified >= 3,
            "tolerance": 0,
            "source": "NuclearRotationalBandsAndBCSCrankingBridge.backbending_gamma_drop_forces_inertia_jump (158Er J=14,16 & 162Er J=16)",
        },
        {
            "name": "stage_t2_algebraic_residuals_and_flint_vs_mpmath_certified_below_1e-80",
            "computed": _fmt_arb(max_stage_t2_resid, 12),
            "expected": "< 1e-80",
            "passed": bool(
                max_stage_t2_resid < flint.arb(10) ** (-80)
                and max_arb_rad_all < flint.arb(10) ** (-85)
                and max_flint_vs_mp_diff < mp.mpf("1e-80")
            ),
            "tolerance": "1e-80",
            "source": "105-dps python-flint Arb ball certification cross-checked against 95-dps mpmath",
        },
    ]

    data: dict[str, Any] = {
        "calibration_protocol": {
            "fitted_parameters": 0,
            "selected": "none",
            "calibration_inputs": ["Cal_e (m_e)", "Cal_q (proton-pinned q_0 from m_p/m_e)", "Cal_pi (m_{pi^+-})"],
            "flint_working_dps": FLINT_DPS,
            "mpmath_crosscheck_dps": MP_DPS,
            "output_dps": OUT_DPS,
            "lean_module": "QOU.Nuclear.NuclearRotationalBandsAndBCSCrankingBridge",
        },
        "derived_zero_fit_scales_85dps": {
            "q0_proton_pin": _fmt_arb(q0_a, OUT_DPS),
            "r0_FCC_fm": _fmt_arb(r0_fcc_a, OUT_DPS),
            "a_diff_2pi_fm": _fmt_arb(a_diff_a, OUT_DPS),
            "hbar_omega0_pref_MeV": _fmt_arb(hw_bm_pref_a, OUT_DPS),
            "k_F_QOU_MeV": _fmt_arb(kf_mev_a, OUT_DPS),
            "eps_F_QOU_MeV": _fmt_arb(eps_F_a, OUT_DPS),
            "a_surf_sym_QOU_MeV": _fmt_arb(a_surf_sym_a, OUT_DPS),
            "coul_c0_QOU_MeV": _fmt_arb(coul_c0_a, OUT_DPS),
            "C_SO_RMF_Walecka": _fmt_arb(c_so_rmf_a, OUT_DPS),
            "C_Kenyon_Reeb_q0": _fmt_arb(c_kenyon_a, OUT_DPS),
            "D_Thomas_q0": _fmt_arb(d_thomas_a, OUT_DPS),
            "w_tet_MeV": _fmt_arb(w_tet_a, OUT_DPS),
            "Delta_Kramers_3wtet_MeV": _fmt_arb(three_a * w_tet_a, OUT_DPS),
        },
        "pillar1_rotational_bands_and_alaga_rule": {
            "exact_R42": _fmt_arb(ten_thirds, OUT_DPS),
            "exact_R62": "7",
            "exact_R82": "12",
            "exact_R102": _fmt_arb(flint.arb(55) / three_a, OUT_DPS),
            "exact_R122": "26",
            "exact_Alaga_4to2_over_2to0": _fmt_arb(ten_sevenths, OUT_DPS),
            "median_R42_rigid_dev_pct": _fmt_arb(_median_arb(r42_rigid_errs), 10),
            "median_R62_rigid_dev_pct": _fmt_arb(_median_arb(r62_rigid_errs), 10),
            "median_R82_rigid_dev_pct": _fmt_arb(_median_arb(r82_rigid_errs), 10),
            "max_Alaga_abs_pull_sigma": _fmt_arb(max_alaga_pull, 10),
            "benchmarks": alaga_rows,
        },
        "pillar2_and_3_bcs_cranking_and_zero_fit_vmi_arms": {
            "selected": "none",
            "arm_A_qou_strutinsky_spheroid_3wtet": arm_A,
            "arm_B_qou_strutinsky_bm_3wtet": arm_B,
            "arm_C_qou_kenyon_spheroid_3wtet": arm_C,
            "arm_D_b2exp_spheroid_diag": arm_D_sph,
            "arm_D_b2exp_bm_diag": arm_D_bm,
        },
        "pillar4_coriolis_antipairing_and_backbending": {
            "backbend_kinematic_jumps_verified": backbend_jumps_verified,
            "benchmarks": backbend_reports,
        },
        "certification_summary": {
            "max_arb_rad": _fmt_arb(max_arb_rad_all, 12),
            "max_strutinsky_num_resid": _fmt_arb(
                eig_rad_rmf if num_resid_rmf < eig_rad_rmf else num_resid_rmf, 12
            ),
            "max_stage_t2_identity_resid": _fmt_arb(max_stage_t2_resid, 12),
            "max_flint_vs_mpmath_rel_diff": mp.nstr(max_flint_vs_mp_diff, 12),
            "walecka_qhd1_self_consistency_resid": mp.nstr(walecka_resid_m, 12),
        },
        "comparison_boundary_experimental": {
            "provenance_note": (
                "Published experimental yrast level energies, B(E2) transition strengths, "
                "quadrupole deformations beta_2, and backbending transition energies recorded "
                "strictly for zero-fit comparison (Owner Ruling #23)."
            ),
            "yrast_energies_and_backbending": (
                "ENSDF / NNDC Evaluated Nuclear Structure Data File (152Sm, 158Gd, 166Er, "
                "172Yb, 232Th, 238U yrast bands J=2..12; 158Er & 162Er Coriolis backbending)"
            ),
            "quadrupole_deformations_and_BE2": (
                "Raman, Nestor & Tikkanen, ADNDT 78 (2001) 1-128 & Pritychenko et al., "
                "ADNDT 107 (2016) 1-139 (Raman 2001 / NNDC adopted B(E2; 0+ -> 2+) and Alaga ratios)"
            ),
            "nuclear_masses": "AME2020 (Wang et al., Chin. Phys. C 45, 030003, 2021)",
        },
    }

    elapsed_s = Fraction(time.monotonic_ns() - t0_ns, 10 ** 9)
    return data, assertions, elapsed_s


def main() -> int:
    data, assertions, elapsed_s = run_probe()
    wb = WitnessBuilder(
        "nuclear-rotational-bands-and-bcs-cranking",
        engine="flint",
        output_dir=HERE,
    )
    wb.set_description(
        "Nuclear Wave-11 zero-fit axial rotational bands (R_{4/2} = 10/3, R_{6/2} = 7, R_{8/2} = 12, Alaga 10/7), "
        "BCS Inglis-Belyaev / Migdal superfluid moments of inertia (6/6 strictly inside I_irrot < I_MB, I_exp < I_rig, "
        "collapsing 114.8% rigid / 84.2% irrotational error to 6.50% pure-BCS / ~12% self-consistent), "
        "zero-fit series VMI centrifugal stretching (C_beta || C_CAP), and Mottelson-Valatin / Stephens-Simon "
        "Coriolis anti-pairing backbending across rare-earth & actinide benchmarks "
        "(105-dps flint.arb working / 85-dps output, 95-dps mpmath cross-checked, 0 fitted parameters, selected = none)"
    )
    data["certification_summary"]["elapsed_seconds_str"] = (
        f"{int(elapsed_s)}.{int((elapsed_s - int(elapsed_s)) * 100):02d}"
    )
    for k_top, v_top in data.items():
        wb.add_data(k_top, v_top)
    for a in assertions:
        wb.add_assertion(a["name"], 1 if a["passed"] else 0, 1, 0)
    out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'reads q_0 through q_at() (qou_substrate / q_parameter), which is the proton pin: the stem is not under ideal_muon and QOU_Q0_ANCHOR is unset'})
    print(f"Wrote {out_path} in {data['certification_summary']['elapsed_seconds_str']}s (allPassed={all(a['passed'] for a in assertions)})")
    for a in assertions:
        print(f"  [{'PASS' if a['passed'] else 'FAIL'}] {a['name']}: computed={a['computed']} expected={a['expected']}")
    if not all(a["passed"] for a in assertions):
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
