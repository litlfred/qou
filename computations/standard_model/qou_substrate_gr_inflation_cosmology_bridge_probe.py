#!/usr/bin/env python3
"""F29 Wave-15 Pure-QOU Discrete-Substrate Continuum Bridge:
GR Precision Pulsar Post-Keplerian Laws, R + R^2/(6 M^2) & Non-Minimal Higgs
Inflation Universal Attractor, Relic Neutrino 4/11 Entropy Transfer & BBN
Helium-4 Mass-Fraction Ceiling.

Certifies at dual 110-dps mpmath (`with mp.workdps(110):`) + 115-dps python-flint
(`flint.arb`) ball arithmetic (85-dps witness output, zero float64, zero global
mpmath precision mutation, zero fitted parameters, `selected = "none"`) plus exact
SymPy ring verification all four Stage-T2 pillars formalized in:
  `QOU.StandardModel.QOUSubstrateGRInflationCosmologyBridge`.

Honest Boundary Contract (brutally honest — NEVER fake-derived):
  - F26 open gravity-scale boundary: Newton's gravitational constant `G` and solar
    gravitational parameter `(G M_sun)` remain explicitly declared external inputs
    (`conj:gravitational-coupling-fefferman`). All dimensionless PK ratios and the
    `beta_orb`-free periastron-Einstein lock are independent of `G`.
  - F27 open cosmic-epoch boundary: `T_CMB`, `H_0`, baryon density `omega_b`,
    matter density `omega_m`, scalar amplitude `A_s`, and `eta_B` remain explicitly
    declared external epoch inputs. All dimensionless ratios `(4/11)^(1/3)`, `3/11`,
    `g_rad(N_eff)`, `n_s`, `r`, `alpha_s`, `Y_p(r)` are pure QOU/substrate laws.
  - Observational benchmarks (Weisberg-Huang 2016, Kramer et al. 2021, Planck 2018,
    BICEP/Keck BK18 2021, PDG 2024 BBN) are strictly isolated in
    `comparison_boundary_experimental` and NEVER enter any assertion.
"""

from __future__ import annotations

import argparse
import json
import sys
from fractions import Fraction
from pathlib import Path

import flint
import mpmath as mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 110
FLINT_DPS = 115
OUT_DPS = 85
flint.ctx.dps = FLINT_DPS


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def arb_from_mp(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, WORK_DPS))


def mp_from_arb_mid(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS, radius=False))


def arb_upper_err(x: flint.arb) -> mp.mpf:
    return mp.mpf(abs(x.mid()).str(35, radius=False)) + mp.mpf(x.rad().str(35, radius=False))


def rel_diff_mp_arb(m_val: mp.mpf, a_val: flint.arb) -> mp.mpf:
    a_mid = mp_from_arb_mid(a_val)
    denom = abs(m_val) if abs(m_val) > mp.mpf("1e-90") else mp.mpf(1)
    return abs(m_val - a_mid) / denom


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of every polynomial identity in QOUSubstrateGRInflationCosmologyBridge.lean."""
    e1, e2, e = sp.symbols("e1 e2 e")
    G, c, n_orb, beta_orb, T_tot, x_p, r_Sh, s, m_p, m_c = sp.symbols(
        "G c n_orb beta_orb T_tot x_p r_Sh s m_p m_c"
    )
    N, r1, r2, r4_sym = sp.symbols("N r1 r2 r4_sym")
    T_gamma, n_gamma = sp.symbols("T_gamma n_gamma")

    defects: dict[str, int] = {}

    # Pillar 1a: eccentricity & quadrupole polynomial factorizations
    d1a = sp.expand((1 - e1 ** 2) - (1 - e2 ** 2) - (e2 - e1) * (e2 + e1))
    pm1 = 96 + 292 * e1 ** 2 + 37 * e1 ** 4
    pm2 = 96 + 292 * e2 ** 2 + 37 * e2 ** 4
    d1b = sp.expand((pm2 - pm1) - (e2 - e1) * (e2 + e1) * (292 + 37 * (e2 ** 2 + e1 ** 2)))
    defects["pillar1_eccentricity_and_quadrupole_defect"] = 0 if (d1a == 0 and d1b == 0) else 1

    # Pillar 1b: beta_orb-free periastron-Einstein GR PK consistency lock
    M_tot = m_p + m_c
    omega_dot = 3 * n_orb * beta_orb ** 2 / (1 - e ** 2)
    gamma_E = e * beta_orb ** 2 * m_c * (m_p + 2 * m_c) / (M_tot ** 2 * n_orb)
    d1_lock = sp.simplify(
        3 * M_tot ** 2 * n_orb ** 2 * gamma_E
        - (1 - e ** 2) * e * omega_dot * m_c * (m_p + 2 * m_c)
    )
    defects["pillar1_pk_periastron_einstein_lock_defect"] = 0 if d1_lock == 0 else 1

    # Pillar 1c: Kepler-Shapiro-mass-function lock
    T_tot_e = G * M_tot / c ** 3
    r_Sh_e = G * m_c / c ** 3
    beta_cubed = n_orb * T_tot_e
    xp_cubed = (beta_cubed * r_Sh_e ** 3 * s ** 3) / (n_orb ** 3 * T_tot_e ** 3)
    f_M_e = c ** 3 * n_orb ** 2 * xp_cubed / G
    d1_sh = sp.simplify(n_orb ** 2 * T_tot_e ** 2 * xp_cubed - r_Sh_e ** 3 * s ** 3)
    d1_fm = sp.simplify(f_M_e * M_tot ** 2 - m_c ** 3 * s ** 3)
    defects["pillar1_kepler_shapiro_mass_function_defect"] = 0 if (d1_sh == 0 and d1_fm == 0) else 1

    # Pillar 2: R + R^2/(6 M^2) & non-minimal Higgs large-N universal attractor
    ns_e = 1 - 2 / N
    r_e = 12 / N ** 2
    as_e = -2 / N ** 2
    nt_e = -r_e / 8
    d2_all = (
        sp.simplify(3 * (1 - ns_e) ** 2 - r_e) == 0
        and sp.simplify(2 * as_e + (1 - ns_e) ** 2) == 0
        and sp.simplify(r_e + 6 * as_e) == 0
        and sp.simplify(4 * nt_e - 3 * as_e) == 0
    )
    defects["pillar2_plateau_attractor_consistency_defect"] = 0 if d2_all else 1

    # Pillar 3: e^+ e^- annihilation 4/11 & 3/11 & N_eff=3 radiation DOF
    gS_b = sp.Integer(2) + sp.Rational(7, 8) * 4
    gS_a = sp.Integer(2)
    T_nu_cubed = (gS_a / gS_b) * T_gamma ** 3
    n_nu_e = sp.Rational(3, 4) * (T_nu_cubed / T_gamma ** 3) * n_gamma
    g_rad_3 = sp.Integer(2) + sp.Rational(7, 4) * 3 * r4_sym
    d3_all = (
        sp.simplify(11 * T_nu_cubed - 4 * T_gamma ** 3) == 0
        and sp.simplify(11 * n_nu_e - 3 * n_gamma) == 0
        and sp.simplify(4 * g_rad_3 - (8 + 21 * r4_sym)) == 0
    )
    defects["pillar3_epem_4_11_and_neff3_defect"] = 0 if d3_all else 1

    # Pillar 4: BBN Y_p = 2r/(1+r) identities
    Y1 = 2 * r1 / (1 + r1)
    Y2 = 2 * r2 / (1 + r2)
    d4_all = (
        sp.simplify((1 + r1) * (2 - Y1) - 2) == 0
        and sp.simplify((1 + r1) * (1 - Y1) - (1 - r1)) == 0
        and sp.simplify((1 + r1) * (1 - 4 * Y1) - (1 - 7 * r1)) == 0
        and sp.simplify((1 + r1) * (1 + r2) * (Y2 - Y1) - 2 * (r2 - r1)) == 0
    )
    defects["pillar4_bbn_helium4_identities_defect"] = 0 if d4_all else 1

    return defects


def evaluate_pulsar_system(
    Pb_days_str: str,
    e_str: str,
    mp_msun_str: str,
    mc_msun_str: str,
    s_sin_i_str: str,
    solar_T_mp: mp.mpf,
    solar_T_arb: flint.arb,
    newton_G_mp: mp.mpf,
    newton_G_arb: flint.arb,
    c_mp: mp.mpf,
    c_arb: flint.arb,
    msun_kg_mp: mp.mpf,
    msun_kg_arb: flint.arb,
) -> tuple[dict[str, str], mp.mpf, mp.mpf, dict[str, mp.mpf]]:
    """Certify a binary-pulsar system in BOTH 110-dps mpmath and 115-dps flint.arb."""
    # --- mpmath 110 dps ---
    Pb_m = mp.mpf(Pb_days_str) * mp.mpf(86400)
    e_m = mp.mpf(e_str)
    mp_m = mp.mpf(mp_msun_str)
    mc_m = mp.mpf(mc_msun_str)
    Mtot_m = mp_m + mc_m
    s_m = mp.mpf(s_sin_i_str)
    n_m = mp.mpf(2) * mp.pi / Pb_m
    Ttot_m = solar_T_mp * Mtot_m
    rSh_m = solar_T_mp * mc_m
    beta_m = (n_m * Ttot_m) ** (mp.mpf(1) / mp.mpf(3))
    one_me2_m = mp.mpf(1) - e_m ** 2
    om_dot_circ_m = mp.mpf(3) * n_m * (beta_m ** 2)
    om_dot_m = om_dot_circ_m / one_me2_m
    gam_E_m = e_m * (beta_m ** 2) * mc_m * (mp_m + mp.mpf(2) * mc_m) / ((Mtot_m ** 2) * n_m)
    xp_m = beta_m * rSh_m * s_m / (n_m * Ttot_m)
    fM_msun_m = (mc_m ** 3) * (s_m ** 3) / (Mtot_m ** 2)
    fM_kep_msun_m = (c_mp ** 3) * (n_m ** 2) * (xp_m ** 3) / (newton_G_mp * msun_kg_mp)
    P_quad_m = mp.mpf(96) + mp.mpf(292) * (e_m ** 2) + mp.mpf(37) * (e_m ** 4)
    f_e_m = P_quad_m / (mp.mpf(96) * (one_me2_m ** (mp.mpf(7) / mp.mpf(2))))
    Pdot_m = (
        -(mp.mpf(192) * mp.pi / mp.mpf(5))
        * ((n_m * solar_T_mp) ** (mp.mpf(5) / mp.mpf(3)))
        * (mp_m * mc_m)
        / (Mtot_m ** (mp.mpf(1) / mp.mpf(3)))
        * f_e_m
    )

    # Cleared PK consistency residuals (relative) in mpmath
    lhs_pk_m = mp.mpf(3) * (Mtot_m ** 2) * (n_m ** 2) * gam_E_m
    rhs_pk_m = one_me2_m * e_m * om_dot_m * mc_m * (mp_m + mp.mpf(2) * mc_m)
    res_pk_m = abs(lhs_pk_m - rhs_pk_m) / abs(rhs_pk_m)

    lhs_sh_m = (n_m ** 2) * (Ttot_m ** 2) * (xp_m ** 3)
    rhs_sh_m = (rSh_m ** 3) * (s_m ** 3)
    res_sh_m = abs(lhs_sh_m - rhs_sh_m) / abs(rhs_sh_m)

    res_fm_m = abs(fM_msun_m - fM_kep_msun_m) / abs(fM_msun_m)

    # --- flint.arb 115 dps ---
    pi_a = flint.arb.pi()
    Pb_a = flint.arb(Pb_days_str) * flint.arb(86400)
    e_a = flint.arb(e_str)
    mp_a = flint.arb(mp_msun_str)
    mc_a = flint.arb(mc_msun_str)
    Mtot_a = mp_a + mc_a
    s_a = flint.arb(s_sin_i_str)
    n_a = flint.arb(2) * pi_a / Pb_a
    Ttot_a = solar_T_arb * Mtot_a
    rSh_a = solar_T_arb * mc_a
    beta_a = (n_a * Ttot_a) ** (flint.arb(1) / flint.arb(3))
    one_me2_a = flint.arb(1) - e_a ** 2
    om_dot_circ_a = flint.arb(3) * n_a * (beta_a ** 2)
    om_dot_a = om_dot_circ_a / one_me2_a
    gam_E_a = e_a * (beta_a ** 2) * mc_a * (mp_a + flint.arb(2) * mc_a) / ((Mtot_a ** 2) * n_a)
    xp_a = beta_a * rSh_a * s_a / (n_a * Ttot_a)
    fM_msun_a = (mc_a ** 3) * (s_a ** 3) / (Mtot_a ** 2)
    fM_kep_msun_a = (c_arb ** 3) * (n_a ** 2) * (xp_a ** 3) / (newton_G_arb * msun_kg_arb)
    P_quad_a = flint.arb(96) + flint.arb(292) * (e_a ** 2) + flint.arb(37) * (e_a ** 4)
    f_e_a = P_quad_a / (flint.arb(96) * ((one_me2_a ** 7).sqrt()))
    Pdot_a = (
        -(flint.arb(192) * pi_a / flint.arb(5))
        * ((n_a * solar_T_arb) ** (flint.arb(5) / flint.arb(3)))
        * (mp_a * mc_a)
        / (Mtot_a ** (flint.arb(1) / flint.arb(3)))
        * f_e_a
    )

    lhs_pk_a = flint.arb(3) * (Mtot_a ** 2) * (n_a ** 2) * gam_E_a
    rhs_pk_a = one_me2_a * e_a * om_dot_a * mc_a * (mp_a + flint.arb(2) * mc_a)
    res_pk_a = arb_upper_err(abs(lhs_pk_a - rhs_pk_a) / abs(rhs_pk_a))

    lhs_sh_a = (n_a ** 2) * (Ttot_a ** 2) * (xp_a ** 3)
    rhs_sh_a = (rSh_a ** 3) * (s_a ** 3)
    res_sh_a = arb_upper_err(abs(lhs_sh_a - rhs_sh_a) / abs(rhs_sh_a))

    res_fm_a = arb_upper_err(abs(fM_msun_a - fM_kep_msun_a) / abs(fM_msun_a))

    max_resid = max(res_pk_m, res_sh_m, res_fm_m, res_pk_a, res_sh_a, res_fm_a)
    max_dual = max(
        rel_diff_mp_arb(one_me2_m, one_me2_a),
        rel_diff_mp_arb(om_dot_m, om_dot_a),
        rel_diff_mp_arb(gam_E_m, gam_E_a),
        rel_diff_mp_arb(rSh_m, rSh_a),
        rel_diff_mp_arb(xp_m, xp_a),
        rel_diff_mp_arb(fM_msun_m, fM_msun_a),
        rel_diff_mp_arb(f_e_m, f_e_a),
        rel_diff_mp_arb(Pdot_m, Pdot_a),
    )

    deg_per_yr = mp.mpf(180) / mp.pi * mp.mpf("31557600")
    out = {
        "P_b_s": fmt_mp(Pb_m),
        "e": fmt_mp(e_m, 25),
        "one_minus_e_squared": fmt_mp(one_me2_m),
        "m_p_Msun": fmt_mp(mp_m, 25),
        "m_c_Msun": fmt_mp(mc_m, 25),
        "M_tot_Msun": fmt_mp(Mtot_m, 25),
        "s_sin_i": fmt_mp(s_m, 25),
        "n_orb_rad_per_s": fmt_mp(n_m),
        "beta_orb": fmt_mp(beta_m),
        "omega_dot_circ_rad_per_s": fmt_mp(om_dot_circ_m),
        "omega_dot_rad_per_s": fmt_mp(om_dot_m),
        "omega_dot_deg_per_yr": fmt_mp(om_dot_m * deg_per_yr),
        "gamma_einstein_s": fmt_mp(gam_E_m),
        "shapiro_r_s": fmt_mp(rSh_m),
        "projected_semimajor_x_p_s": fmt_mp(xp_m),
        "binary_mass_function_Msun": fmt_mp(fM_msun_m),
        "quadrupole_poly_P_e": fmt_mp(P_quad_m),
        "quadrupole_enhancement_f_e": fmt_mp(f_e_m),
        "orbital_decay_Pdot_GR_s_per_s": fmt_mp(Pdot_m),
        "pk_periastron_einstein_lock_rel_resid": fmt_mp(max(res_pk_m, res_pk_a), 20),
        "kepler_shapiro_lock_rel_resid": fmt_mp(max(res_sh_m, res_sh_a), 20),
        "mass_function_lock_rel_resid": fmt_mp(max(res_fm_m, res_fm_a), 20),
        "dual_mpmath_flint_max_rel_diff": fmt_mp(max_dual, 20),
    }
    raw = {
        "one_me2": one_me2_m,
        "om_dot_circ": om_dot_circ_m,
        "om_dot": om_dot_m,
        "gam_E": gam_E_m,
        "fM": fM_msun_m,
        "mc": mc_m,
        "f_e": f_e_m,
        "Pdot": Pdot_m,
    }
    return out, max_resid, max_dual, raw


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dry-run", "--no-write-witness", dest="dry_run", action="store_true")
    args = parser.parse_args()

    sym_defects = run_symbolic_stage_t2_checks()
    sym_total = sum(sym_defects.values())

    with mp.workdps(WORK_DPS):
        # ------------------------------------------------------------------
        # Pure-QOU substrate constants at proton-pinned q_0 (full 110 dps)
        # ------------------------------------------------------------------
        q0_m = q_at(WORK_DPS)
        q0_a = arb_from_mp(q0_m)
        h0_m = q0_m - mp.mpf(1) / q0_m
        h0_a = q0_a - flint.arb(1) / q0_a
        H0_m = h0_m ** 2
        H0_a = h0_a ** 2
        q3_m = q0_m ** 2 + mp.mpf(1) + mp.mpf(1) / (q0_m ** 2)
        q3_a = q0_a ** 2 + flint.arb(1) + flint.arb(1) / (q0_a ** 2)
        lam_Pl_m = (q3_m ** 2) / mp.mpf(72)
        lam_Pl_a = (q3_a ** 2) / flint.arb(72)
        c_HS_m = H0_m * (mp.mpf(2) * H0_m + mp.mpf(3)) / mp.mpf(6)
        c_HS_a = H0_a * (flint.arb(2) * H0_a + flint.arb(3)) / flint.arb(6)
        c_BM_m = H0_m * (mp.mpf(4) * (H0_m ** 2) + mp.mpf(18) * H0_m + mp.mpf(21)) / (
            mp.mpf(3) * (H0_m + mp.mpf(2))
        )
        c_BM_a = H0_a * (flint.arb(4) * (H0_a ** 2) + flint.arb(18) * H0_a + flint.arb(21)) / (
            flint.arb(3) * (H0_a + flint.arb(2))
        )
        ratio_BM_HS_m = c_BM_m / c_HS_m
        ratio_BM_HS_a = c_BM_a / c_HS_a

        # Load upstream pure-QOU witnesses (zero F26/F27 inputs)
        w_n28 = json.loads(
            (REPO_ROOT / "computations/standard_model/ntable-wave6-wave-b-hard-roots.witness.json").read_text(
                encoding="utf-8"
            )
        )["data"]
        c_n28_l2_m = mp.mpf(w_n28["local_ambient_proton_q0_summary"]["n28_l2_HS_minus_BM_q0"])
        w_np = json.loads(
            (REPO_ROOT / "computations/standard_model/np-two-sector-pathway-a.witness.json").read_text(
                encoding="utf-8"
            )
        )["data"]
        dm_np_A1_m = mp.mpf(w_np["pathway_A1_certified_observables"]["dm_np_pred_MeV"])

        dual_qou_max = max(
            rel_diff_mp_arb(q0_m, q0_a),
            rel_diff_mp_arb(h0_m, h0_a),
            rel_diff_mp_arb(H0_m, H0_a),
            rel_diff_mp_arb(lam_Pl_m, lam_Pl_a),
            rel_diff_mp_arb(c_HS_m, c_HS_a),
            rel_diff_mp_arb(c_BM_m, c_BM_a),
        )

        # Exact SI 2019 defining constants
        c_m = mp.mpf("299792458")
        c_a = flint.arb("299792458")

        # Explicitly declared F26 open gravity-scale boundary inputs (NEVER fake-derived!)
        newton_G_ext_m = mp.mpf("6.67430e-11")
        newton_G_ext_a = flint.arb("6.67430e-11")
        solar_GM_ext_m = mp.mpf("1.3271244e20")
        solar_GM_ext_a = flint.arb("1.3271244e20")
        solar_T_ext_m = solar_GM_ext_m / (c_m ** 3)
        solar_T_ext_a = solar_GM_ext_a / (c_a ** 3)
        msun_ext_m = solar_GM_ext_m / newton_G_ext_m
        msun_ext_a = solar_GM_ext_a / newton_G_ext_a

        # ------------------------------------------------------------------
        # PILLAR 1: GR Precision Pulsar Post-Keplerian Relations
        # ------------------------------------------------------------------
        ht_out, ht_res, ht_dual, ht_raw = evaluate_pulsar_system(
            Pb_days_str="0.322997448918",
            e_str="0.6171340",
            mp_msun_str="1.438",
            mc_msun_str="1.390378",
            s_sin_i_str="0.734",
            solar_T_mp=solar_T_ext_m,
            solar_T_arb=solar_T_ext_a,
            newton_G_mp=newton_G_ext_m,
            newton_G_arb=newton_G_ext_a,
            c_mp=c_m,
            c_arb=c_a,
            msun_kg_mp=msun_ext_m,
            msun_kg_arb=msun_ext_a,
        )
        dp_out, dp_res, dp_dual, dp_raw = evaluate_pulsar_system(
            Pb_days_str="0.1022515592973",
            e_str="0.087777023",
            mp_msun_str="1.338185",
            mc_msun_str="1.248868",
            s_sin_i_str="0.999936",
            solar_T_mp=solar_T_ext_m,
            solar_T_arb=solar_T_ext_a,
            newton_G_mp=newton_G_ext_m,
            newton_G_arb=newton_G_ext_a,
            c_mp=c_m,
            c_arb=c_a,
            msun_kg_mp=msun_ext_m,
            msun_kg_arb=msun_ext_a,
        )
        p1_max_res = max(ht_res, dp_res)
        p1_max_dual = max(ht_dual, dp_dual)

        # ------------------------------------------------------------------
        # PILLAR 2: R + R^2/(6 M^2) & Non-Minimal Higgs Inflation Attractor
        # ------------------------------------------------------------------
        N_grid = (50, 55, 60)
        p2_grid: dict[str, dict[str, str]] = {}
        p2_raw: dict[int, dict[str, mp.mpf]] = {}
        p2_max_res = mp.mpf(0)
        p2_max_dual = mp.mpf(0)

        for N_int in N_grid:
            Nm = mp.mpf(N_int)
            Na = flint.arb(N_int)

            ns_m = mp.mpf(1) - mp.mpf(2) / Nm
            r_m = mp.mpf(12) / (Nm ** 2)
            as_m = -mp.mpf(2) / (Nm ** 2)
            nt_m = -r_m / mp.mpf(8)
            eps_m = mp.mpf(3) / (mp.mpf(4) * (Nm ** 2))
            eta_m = -mp.mpf(1) / Nm
            lyth_m = mp.sqrt(r_m / mp.mpf(8)) * Nm

            ns_a = flint.arb(1) - flint.arb(2) / Na
            r_a = flint.arb(12) / (Na ** 2)
            as_a = -flint.arb(2) / (Na ** 2)
            nt_a = -r_a / flint.arb(8)
            eps_a = flint.arb(3) / (flint.arb(4) * (Na ** 2))
            eta_a = -flint.arb(1) / Na
            lyth_a = (r_a / flint.arb(8)).sqrt() * Na

            res_m = max(
                abs(mp.mpf(3) * (mp.mpf(1) - ns_m) ** 2 - r_m),
                abs(mp.mpf(2) * as_m + (mp.mpf(1) - ns_m) ** 2),
                abs(r_m + mp.mpf(6) * as_m),
                abs(mp.mpf(4) * nt_m - mp.mpf(3) * as_m),
                abs(mp.mpf(2) * (lyth_m ** 2) - mp.mpf(3)),
            )
            res_a = max(
                arb_upper_err(abs(flint.arb(3) * (flint.arb(1) - ns_a) ** 2 - r_a)),
                arb_upper_err(abs(flint.arb(2) * as_a + (flint.arb(1) - ns_a) ** 2)),
                arb_upper_err(abs(r_a + flint.arb(6) * as_a)),
                arb_upper_err(abs(flint.arb(4) * nt_a - flint.arb(3) * as_a)),
                arb_upper_err(abs(flint.arb(2) * (lyth_a ** 2) - flint.arb(3))),
            )
            dual_n = max(
                rel_diff_mp_arb(ns_m, ns_a),
                rel_diff_mp_arb(r_m, r_a),
                rel_diff_mp_arb(as_m, as_a),
                rel_diff_mp_arb(nt_m, nt_a),
                rel_diff_mp_arb(eps_m, eps_a),
                rel_diff_mp_arb(lyth_m, lyth_a),
            )
            if max(res_m, res_a) > p2_max_res:
                p2_max_res = max(res_m, res_a)
            if dual_n > p2_max_dual:
                p2_max_dual = dual_n

            p2_raw[N_int] = {"ns": ns_m, "r": r_m, "as": as_m, "nt": nt_m, "lyth": lyth_m}
            p2_grid[f"N_{N_int}"] = {
                "N_efolds": str(N_int),
                "n_s_leading": fmt_mp(ns_m),
                "r_leading": fmt_mp(r_m),
                "alpha_s_leading": fmt_mp(as_m),
                "n_t_leading": fmt_mp(nt_m),
                "eps_V_leading": fmt_mp(eps_m),
                "eta_V_leading": fmt_mp(eta_m),
                "lyth_Delta_phi_over_MPl": fmt_mp(lyth_m),
                "consistency_max_resid": fmt_mp(max(res_m, res_a), 20),
                "dual_mpmath_flint_max_rel_diff": fmt_mp(dual_n, 20),
            }

        # Pure-QOU Higgs-inflation unitarity ratio H_inf / Lambda_unit = sqrt(lambda_Pl_q0 / 12)
        unitarity_ratio_m = mp.sqrt(lam_Pl_m / mp.mpf(12))
        unitarity_ratio_a = (lam_Pl_a / flint.arb(12)).sqrt()
        p2_max_dual = max(p2_max_dual, rel_diff_mp_arb(unitarity_ratio_m, unitarity_ratio_a))

        # ------------------------------------------------------------------
        # PILLAR 3: Relic Neutrino Temperature Ratio (4/11)^(1/3) & N_eff=3
        # ------------------------------------------------------------------
        gS_before_frac = Fraction(2, 1) + Fraction(7, 8) * Fraction(4, 1)  # 11/2
        gS_after_frac = Fraction(2, 1)
        T_cube_frac = gS_after_frac / gS_before_frac  # 4/11
        n_nu_over_ng_frac = Fraction(3, 4) * T_cube_frac  # 3/11
        n_nu_tot_over_ng_frac = Fraction(3, 1) * n_nu_over_ng_frac  # 9/11
        g_dec_frac = Fraction(2, 1) + Fraction(7, 8) * Fraction(10, 1)  # 43/4

        T_ratio_m = (mp.mpf(4) / mp.mpf(11)) ** (mp.mpf(1) / mp.mpf(3))
        T_ratio_a = (flint.arb(4) / flint.arb(11)) ** (flint.arb(1) / flint.arb(3))
        T_inv_ratio_m = (mp.mpf(11) / mp.mpf(4)) ** (mp.mpf(1) / mp.mpf(3))
        T_inv_ratio_a = (flint.arb(11) / flint.arb(4)) ** (flint.arb(1) / flint.arb(3))
        r4_m = (mp.mpf(4) / mp.mpf(11)) ** (mp.mpf(4) / mp.mpf(3))
        r4_a = (flint.arb(4) / flint.arb(11)) ** (flint.arb(4) / flint.arb(3))

        Neff_std_m = mp.mpf("3.044")
        Neff_std_a = flint.arb("3.044")
        g_rad_3_m = mp.mpf(2) + (mp.mpf(7) / mp.mpf(4)) * mp.mpf(3) * r4_m
        g_rad_3_a = flint.arb(2) + (flint.arb(7) / flint.arb(4)) * flint.arb(3) * r4_a
        g_rad_3044_m = mp.mpf(2) + (mp.mpf(7) / mp.mpf(4)) * Neff_std_m * r4_m
        g_rad_3044_a = flint.arb(2) + (flint.arb(7) / flint.arb(4)) * Neff_std_a * r4_a

        p3_res_m = max(
            abs(mp.mpf(11) * (T_ratio_m ** 3) - mp.mpf(4)),
            abs(mp.mpf(4) * (T_inv_ratio_m ** 3) - mp.mpf(11)),
            abs(mp.mpf(4) * g_rad_3_m - (mp.mpf(8) + mp.mpf(21) * r4_m)),
            abs(T_ratio_m * T_inv_ratio_m - mp.mpf(1)),
        )
        p3_res_a = max(
            arb_upper_err(abs(flint.arb(11) * (T_ratio_a ** 3) - flint.arb(4))),
            arb_upper_err(abs(flint.arb(4) * (T_inv_ratio_a ** 3) - flint.arb(11))),
            arb_upper_err(abs(flint.arb(4) * g_rad_3_a - (flint.arb(8) + flint.arb(21) * r4_a))),
            arb_upper_err(abs(T_ratio_a * T_inv_ratio_a - flint.arb(1))),
        )
        p3_max_res = max(p3_res_m, p3_res_a)
        p3_max_dual = max(
            rel_diff_mp_arb(T_ratio_m, T_ratio_a),
            rel_diff_mp_arb(T_inv_ratio_m, T_inv_ratio_a),
            rel_diff_mp_arb(r4_m, r4_a),
            rel_diff_mp_arb(g_rad_3_m, g_rad_3_a),
            rel_diff_mp_arb(g_rad_3044_m, g_rad_3044_a),
        )

        # Explicitly declared F27 external CMB monopole anchor (evaluated for reference only)
        cmb_monopole_ext_K_m = mp.mpf("2.72548")
        cmb_monopole_ext_K_a = flint.arb("2.72548")
        T_nu0_at_ext_K_m = cmb_monopole_ext_K_m * T_ratio_m
        T_nu0_at_ext_K_a = cmb_monopole_ext_K_a * T_ratio_a
        p3_max_dual = max(p3_max_dual, rel_diff_mp_arb(T_nu0_at_ext_K_m, T_nu0_at_ext_K_a))

        # ------------------------------------------------------------------
        # PILLAR 4: BBN Neutron-to-Proton Freeze-Out & ^4He Mass-Fraction Ceiling
        # ------------------------------------------------------------------
        r_points = [
            ("bbn_canonical_freezeout_0p1391", mp.mpf("0.1391"), flint.arb("0.1391")),
            ("bbn_quarter_landmark_1_over_7", mp.mpf(1) / mp.mpf(7), flint.arb(1) / flint.arb(7)),
            ("bbn_pre_decay_landmark_1_over_6", mp.mpf(1) / mp.mpf(6), flint.arb(1) / flint.arb(6)),
            (
                "bbn_qou_A1_boltzmann_at_0p8MeV",
                mp.exp(-dm_np_A1_m / mp.mpf("0.8")),
                (-arb_from_mp(dm_np_A1_m) / flint.arb("0.8")).exp(),
            ),
        ]
        p4_pts: dict[str, dict[str, str]] = {}
        p4_raw: dict[str, tuple[mp.mpf, mp.mpf]] = {}
        p4_max_res = mp.mpf(0)
        p4_max_dual = mp.mpf(0)

        for label, rm, ra in r_points:
            Ym = mp.mpf(2) * rm / (mp.mpf(1) + rm)
            Ya = flint.arb(2) * ra / (flint.arb(1) + ra)
            res_m = max(
                abs((mp.mpf(1) + rm) * Ym - mp.mpf(2) * rm),
                abs((mp.mpf(1) + rm) * (mp.mpf(2) - Ym) - mp.mpf(2)),
                abs((mp.mpf(1) + rm) * (mp.mpf(1) - Ym) - (mp.mpf(1) - rm)),
                abs((mp.mpf(1) + rm) * (mp.mpf(1) - mp.mpf(4) * Ym) - (mp.mpf(1) - mp.mpf(7) * rm)),
                abs(((mp.mpf(1) + rm) ** 2) * Ym * (mp.mpf(2) - Ym) - mp.mpf(4) * rm),
            )
            res_a = max(
                arb_upper_err(abs((flint.arb(1) + ra) * Ya - flint.arb(2) * ra)),
                arb_upper_err(abs((flint.arb(1) + ra) * (flint.arb(2) - Ya) - flint.arb(2))),
                arb_upper_err(abs((flint.arb(1) + ra) * (flint.arb(1) - Ya) - (flint.arb(1) - ra))),
                arb_upper_err(
                    abs((flint.arb(1) + ra) * (flint.arb(1) - flint.arb(4) * Ya) - (flint.arb(1) - flint.arb(7) * ra))
                ),
                arb_upper_err(abs(((flint.arb(1) + ra) ** 2) * Ya * (flint.arb(2) - Ya) - flint.arb(4) * ra)),
            )
            dual_r = max(rel_diff_mp_arb(rm, ra), rel_diff_mp_arb(Ym, Ya))
            if max(res_m, res_a) > p4_max_res:
                p4_max_res = max(res_m, res_a)
            if dual_r > p4_max_dual:
                p4_max_dual = dual_r
            p4_raw[label] = (rm, Ym)
            p4_pts[label] = {
                "r_n_over_p": fmt_mp(rm),
                "Y_p_exact": fmt_mp(Ym),
                "identity_max_resid": fmt_mp(max(res_m, res_a), 20),
                "dual_mpmath_flint_max_rel_diff": fmt_mp(dual_r, 20),
            }

        global_max_resid = max(p1_max_res, p2_max_res, p3_max_res, p4_max_res)
        global_max_dual = max(dual_qou_max, p1_max_dual, p2_max_dual, p3_max_dual, p4_max_dual)

        # ------------------------------------------------------------------
        # Build Certified Witness (pure mathematical / dual-engine assertions)
        # ------------------------------------------------------------------
        def _flag(cond: bool) -> str:
            return "1" if cond else "0"

        wb = WitnessBuilder(
            "qou-substrate-gr-inflation-cosmology-bridge",
            engine="python-flint+mpmath",
            output_dir=THIS.parent,
        ).set_description(
            "F29 Wave-15 pure-QOU discrete-substrate continuum bridge (110-dps mpmath + 115-dps "
            "flint.arb, 85-dps output, exact SymPy) certifying QOUSubstrateGRInflationCosmologyBridge.lean: "
            "GR pulsar PK locks, R+R^2/(6 M^2) & Higgs inflation attractor, relic neutrino (4/11)^(1/3) "
            "entropy transfer & N_eff=3 scaling, and BBN He-4 mass-fraction ceiling & monotonicity."
        )

        wb.add_assertion(
            name="sympy_all_six_stage_t2_polynomial_defects_zero",
            computed=str(sym_total),
            expected="0",
            tolerance="0",
            source="QOUSubstrateGRInflationCosmologyBridge exact SymPy ring checks",
        )
        wb.add_assertion(
            name="dual_mpmath_flint_all_four_pillars_rel_diff_below_1e_minus_100",
            computed=fmt_mp(global_max_dual, 20),
            expected="0",
            tolerance="1e-100",
            source="110-dps mpmath vs 115-dps flint.arb cross-engine certification",
        )
        wb.add_assertion(
            name="all_four_pillars_cleared_algebraic_residuals_below_1e_minus_100",
            computed=fmt_mp(global_max_resid, 20),
            expected="0",
            tolerance="1e-100",
            source="Cleared Stage-T2 residuals across all 4 pillars",
        )
        # Pillar 1 assertions
        wb.add_assertion(
            name="pillar1_hulse_taylor_eccentricity_pk_and_mass_function_bounds",
            computed=_flag(
                mp.mpf(0) < ht_raw["one_me2"] < mp.mpf(1)
                and mp.mpf(0) < ht_raw["om_dot_circ"] < ht_raw["om_dot"]
                and mp.mpf(0) < ht_raw["gam_E"]
                and mp.mpf(0) < ht_raw["fM"] < ht_raw["mc"]
                and ht_raw["f_e"] > mp.mpf(11)
                and ht_raw["Pdot"] < mp.mpf(0)
            ),
            expected="1",
            tolerance="0",
            source="QOUSubstrateGRInflationCosmologyBridge.pulsar_gr_consistency_and_bounds (B1913+16)",
        )
        wb.add_assertion(
            name="pillar1_double_pulsar_eccentricity_pk_and_mass_function_bounds",
            computed=_flag(
                mp.mpf(0) < dp_raw["one_me2"] < mp.mpf(1)
                and mp.mpf(0) < dp_raw["om_dot_circ"] < dp_raw["om_dot"]
                and mp.mpf(0) < dp_raw["gam_E"]
                and mp.mpf(0) < dp_raw["fM"] < dp_raw["mc"]
                and mp.mpf(1) < dp_raw["f_e"] < ht_raw["f_e"]
                and dp_raw["Pdot"] < mp.mpf(0)
            ),
            expected="1",
            tolerance="0",
            source="QOUSubstrateGRInflationCosmologyBridge.pulsar_gr_consistency_and_bounds (J0737-3039)",
        )
        wb.add_assertion(
            name="pillar1_pk_consistency_locks_below_1e_minus_100",
            computed=fmt_mp(p1_max_res, 20),
            expected="0",
            tolerance="1e-100",
            source="QOUSubstrateGRInflationCosmologyBridge.pulsar_pk_periastron_einstein_lock_cleared",
        )
        # Pillar 2 assertions
        wb.add_assertion(
            name="pillar2_attractor_N_gt_50_strict_bounds_and_r_ceiling_12_over_2500",
            computed=_flag(
                all(
                    mp.mpf(24) / mp.mpf(25) < p2_raw[n]["ns"] < mp.mpf(1)
                    and mp.mpf(0) < p2_raw[n]["r"] < mp.mpf(12) / mp.mpf(2500)
                    for n in (55, 60)
                )
            ),
            expected="1",
            tolerance="0",
            source="QOUSubstrateGRInflationCosmologyBridge.starobinsky_higgs_attractor_bounds_for_N_gt_50",
        )
        wb.add_assertion(
            name="pillar2_attractor_strict_monotonicity_across_N_50_55_60",
            computed=_flag(
                p2_raw[50]["ns"] < p2_raw[55]["ns"] < p2_raw[60]["ns"]
                and p2_raw[60]["r"] < p2_raw[55]["r"] < p2_raw[50]["r"]
            ),
            expected="1",
            tolerance="0",
            source="QOUSubstrateGRInflationCosmologyBridge.starobinsky_higgs_attractor_strict_monotonicity",
        )
        wb.add_assertion(
            name="pillar2_qou_plancherel_unitarity_and_n28_ratio_bounds",
            computed=_flag(
                mp.mpf(0) < unitarity_ratio_m < mp.mpf(1)
                and mp.mpf(0) < c_HS_m < c_BM_m < mp.mpf(7) * c_HS_m
                and c_n28_l2_m > mp.mpf(0)
            ),
            expected="1",
            tolerance="0",
            source="Pure-QOU lambda_Pl < 12 unitarity & N28 HS-vs-BM curvature ratio < 7",
        )
        # Pillar 3 assertions
        wb.add_assertion(
            name="pillar3_epem_4_11_temperature_cube_ratio_below_half_exact",
            computed=_flag(
                gS_before_frac == Fraction(11, 2)
                and gS_after_frac == Fraction(2, 1)
                and T_cube_frac == Fraction(4, 11)
                and n_nu_over_ng_frac == Fraction(3, 11)
                and n_nu_tot_over_ng_frac == Fraction(9, 11)
                and mp.mpf(0) < T_ratio_m < mp.mpf(1)
                and mp.mpf(2) * (T_ratio_m ** 3) < mp.mpf(1)
            ),
            expected="1",
            tolerance="0",
            source="QOUSubstrateGRInflationCosmologyBridge.epem_relic_neutrino_ratio_bounds_and_neff_scaling",
        )
        wb.add_assertion(
            name="pillar3_neff_3_and_3p044_radiation_dof_strict_monotonicity",
            computed=_flag(mp.mpf(2) < g_rad_3_m < g_rad_3044_m),
            expected="1",
            tolerance="0",
            source="QOUSubstrateGRInflationCosmologyBridge.epem_relic_neutrino_ratio_bounds_and_neff_scaling",
        )
        # Pillar 4 assertions
        r_can, y_can = p4_raw["bbn_canonical_freezeout_0p1391"]
        r_qtr, y_qtr = p4_raw["bbn_quarter_landmark_1_over_7"]
        r_pre, y_pre = p4_raw["bbn_pre_decay_landmark_1_over_6"]
        r_a1, y_a1 = p4_raw["bbn_qou_A1_boltzmann_at_0p8MeV"]
        wb.add_assertion(
            name="pillar4_bbn_helium4_ceiling_quarter_threshold_and_monotonicity",
            computed=_flag(
                mp.mpf(0) < y_can < y_qtr < y_pre < y_a1 < mp.mpf(1)
                and mp.mpf(7) * r_can < mp.mpf(1)
                and mp.mpf(4) * y_can < mp.mpf(1)
                and abs(mp.mpf(4) * y_qtr - mp.mpf(1)) < mp.mpf("1e-100")
                and mp.mpf(7) * r_pre > mp.mpf(1)
                and mp.mpf(4) * y_pre > mp.mpf(1)
            ),
            expected="1",
            tolerance="0",
            source="QOUSubstrateGRInflationCosmologyBridge.bbn_helium4_mass_fraction_bounds_and_monotonicity",
        )

        data = {
            "q0Anchor": "proton-pinned q_0 (110-dps mpmath + 115-dps flint.arb; 85-dps output)",
            "fitted_parameters": 0,
            "selected": "none",
            "lean_module": "QOU.StandardModel.QOUSubstrateGRInflationCosmologyBridge",
            "sympy_stage_t2_defects": sym_defects,
            "cross_engine_certification": {
                "mpmath_work_dps": WORK_DPS,
                "flint_arb_work_dps": FLINT_DPS,
                "output_dps": OUT_DPS,
                "global_max_cleared_residual": fmt_mp(global_max_resid, 20),
                "global_max_mpmath_vs_flint_rel_diff": fmt_mp(global_max_dual, 20),
            },
            "qou_pure_substrate_constants_85dps": {
                "q0_proton_pin": fmt_mp(q0_m),
                "h0_q0_minus_q0inv": fmt_mp(h0_m),
                "H0_h0_squared": fmt_mp(H0_m),
                "q3_q0": fmt_mp(q3_m),
                "lambda_Pl_q0": fmt_mp(lam_Pl_m),
                "H_inf_over_Lambda_unit_exact": fmt_mp(unitarity_ratio_m),
                "c_HS_q0": fmt_mp(c_HS_m),
                "c_BM_q0": fmt_mp(c_BM_m),
                "ratio_BM_over_HS_q0": fmt_mp(ratio_BM_HS_m),
                "n28_l2_HS_minus_BM_q0": fmt_mp(c_n28_l2_m),
                "dm_np_pathway_A1_MeV": fmt_mp(dm_np_A1_m),
            },
            "pillar1_gr_pulsar_pk_85dps": {
                "hulse_taylor_psr_b1913p16": ht_out,
                "double_pulsar_psr_j0737m3039": dp_out,
            },
            "pillar2_plateau_higgs_attractor_85dps": {
                "by_N_efolds": p2_grid,
                "lyth_exact_sqrt_3_over_2": fmt_mp(mp.sqrt(mp.mpf(3) / mp.mpf(2))),
                "higgs_unitarity_ratio_sqrt_lambda_Pl_over_12": fmt_mp(unitarity_ratio_m),
            },
            "pillar3_relic_neutrino_entropy_85dps": {
                "g_S_before_exact": f"{gS_before_frac.numerator}/{gS_before_frac.denominator}",
                "g_S_after_exact": f"{gS_after_frac.numerator}/{gS_after_frac.denominator}",
                "T_nu_over_T_gamma_cubed_exact": f"{T_cube_frac.numerator}/{T_cube_frac.denominator}",
                "T_gamma_over_T_nu_cubed_exact": "11/4",
                "n_nu_over_n_gamma_per_flavor_exact": f"{n_nu_over_ng_frac.numerator}/{n_nu_over_ng_frac.denominator}",
                "n_nu_total_3flav_over_n_gamma_exact": f"{n_nu_tot_over_ng_frac.numerator}/{n_nu_tot_over_ng_frac.denominator}",
                "g_dec_N3_exact": f"{g_dec_frac.numerator}/{g_dec_frac.denominator}",
                "T_nu_over_T_gamma": fmt_mp(T_ratio_m),
                "T_gamma_over_T_nu": fmt_mp(T_inv_ratio_m),
                "r4_T_ratio_fourth_power": fmt_mp(r4_m),
                "g_star_rad_Neff_3": fmt_mp(g_rad_3_m),
                "g_star_rad_Neff_3p044": fmt_mp(g_rad_3044_m),
                "f27_evaluated_T_nu0_at_external_2p72548K": fmt_mp(T_nu0_at_ext_K_m),
            },
            "pillar4_bbn_helium4_ceiling_85dps": p4_pts,
            "honest_external_boundaries": {
                "F26_gravity_scale": {
                    "status": "OPEN external gravity-scale input (conj:gravitational-coupling-fefferman); NEVER fake-derived",
                    "newton_G_external_SI": "6.67430e-11 m^3 kg^-1 s^-2 (CODATA 2022)",
                    "solar_gravitational_param_external_SI": "1.3271244e20 m^3 s^-2 (IAU 2015)",
                    "solar_gravitational_time_external_s": fmt_mp(solar_T_ext_m),
                },
                "F27_cosmic_epoch_inputs": {
                    "status": "OPEN cosmic epoch boundary inputs; NEVER fake-derived",
                    "cmb_monopole_T_external_K": "2.72548 K (Fixsen 2009)",
                    "hubble_reduced_external_h": "0.6736 (Planck 2018)",
                    "baryon_density_external": "0.02237 (Planck 2018)",
                    "matter_density_external": "0.1430 (Planck 2018)",
                    "baryon_to_photon_external_eta_B": "6.143e-10 (Planck 2018 / PDG 2024)",
                    "scalar_amplitude_external_ln_1e10_As": "3.044 (Planck 2018)",
                },
            },
            "comparison_boundary_experimental": {
                "note": "Read-only empirical measurements isolated from all assertions.",
                "hulse_taylor_WeisbergHuang2016": {
                    "omega_dot_obs_deg_per_yr": "4.226598(5)",
                    "gamma_obs_ms": "4.2992(8)",
                    "Pdot_obs_intrinsic_s_per_s": "-2.398(4)e-12",
                },
                "double_pulsar_Kramer2021": {
                    "omega_dot_obs_deg_per_yr": "16.899323(13)",
                    "gamma_obs_ms": "0.384045(94)",
                    "shapiro_r_obs_us": "6.162(21)",
                    "shapiro_s_obs": "0.999936(+9/-10)",
                    "Pdot_obs_s_per_s": "-1.247782(79)e-12",
                },
                "planck2018_bicep_keck_bk18": {
                    "Planck2018_n_s": "0.9649 +/- 0.0042",
                    "Planck2018_alpha_s": "-0.0045 +/- 0.0067",
                    "BK18_2021_r_95CL": "< 0.036",
                    "Planck2018_N_eff": "2.99 +/- 0.17",
                },
                "pdg2024_bbn": {
                    "Y_p_obs": "0.245 +/- 0.003",
                },
            },
        }
        for k, v in data.items():
            wb.add_data(k, v)

        print(
            f"F29 Wave-15 Pure-QOU Substrate GR/Inflation/Cosmology Bridge ({len(wb.assertions)} assertions):"
        )
        print(f"  SymPy defects       : {sym_total}/6")
        print(f"  Global max resid    : {fmt_mp(global_max_resid, 10)}")
        print(f"  Dual mp vs arb diff : {fmt_mp(global_max_dual, 10)}")
        print(
            f"  Pillar 1 (HT / DP)  : omega_dot = {ht_out['omega_dot_deg_per_yr'][:10]} / "
            f"{dp_out['omega_dot_deg_per_yr'][:10]} deg/yr, f(e_HT) = {ht_out['quadrupole_enhancement_f_e'][:10]}"
        )
        print(
            f"  Pillar 2 (N=55)     : n_s = {p2_grid['N_55']['n_s_leading'][:10]}, "
            f"r = {p2_grid['N_55']['r_leading'][:10]}, H_inf/Lambda_unit = {fmt_mp(unitarity_ratio_m, 8)}"
        )
        print(
            f"  Pillar 3 (4/11)     : T_nu/T_gamma = {fmt_mp(T_ratio_m, 10)}, "
            f"g_rad(3) = {fmt_mp(g_rad_3_m, 10)}, g_rad(3.044) = {fmt_mp(g_rad_3044_m, 10)}"
        )
        print(
            f"  Pillar 4 (BBN Y_p)  : Y_p(0.1391) = {fmt_mp(y_can, 10)}, Y_p(1/7) = {fmt_mp(y_qtr, 10)}"
        )

        if args.dry_run:
            failed = [a for a in wb.assertions if not a.passed]
            if failed:
                raise SystemExit(f"FAILED assertions: {[a.to_dict() for a in failed]}")
            print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")
        else:
            out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'reads q_0 through q_at() (qou_substrate / q_parameter), which is the proton pin: the stem is not under ideal_muon and QOU_Q0_ANCHOR is unset'})
            print(f"Wrote certified 85-dps witness: {out_path}")


if __name__ == "__main__":
    main()
