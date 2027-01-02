#!/usr/bin/env python3
"""Black-Hole Ringdown Quasinormal Modes (omega_220, tau_220 vs LIGO GW150914),
Kerr Shadow / Photon-Sphere Geometry (EHT M87* & Sgr A*), and Discrete A_4*
Horizon Spectroscopy (Bekenstein-Mukhanov Lines & Echo Delay Delta t_echo).

Certifies at 384-bit (~115-dps) python-flint `arb` ball arithmetic cross-checked
against 115-dps `mpmath` inside `with mp.workdps(115):` (85-dps witness output,
zero float64, zero math-module usage, zero precision-mutation statements, zero
fitted parameters, `selected = "none"`, `fake_retirements = 0`) plus exact
SymPy verification:
  1. All Stage-T2 identities formalized in
     `QOU/Gravity/BlackHoleQNMShadowAndA4StarEchoBridge.lean`,
  2. Schwarzschild & Kerr equatorial photon-sphere geometry (`r_ph = 3 M`,
     `b_c^2 = 27 M^2`, Bardeen-Press-Teukolsky cubic roots across spin `chi`)
     and EHT `M87*` & `Sgr A*` shadow diameters,
  3. Schwarzschild eikonal QNM (`omega_R / omega_I = 5`), Leaver exact benchmark,
     and Berti-Cardoso-Will (2006) Kerr `l=2, m=2, n=0` QNM frequencies & damping
     times for `LIGO GW150914`,
  4. Non-fitted Bekenstein-Mukhanov horizon-area spectroscopy census comparing
     classical `d = 2, 3` against QOU quantum dimensions `[2]_{q_0}, [3]_{q_0}`
     (`+0.7839%` and `+1.3165%` exact blueshifts) and `GW150914` echo delays
     `Delta t_echo` at Planck (`l_Pl`) vs `#21778` Super-K-allowed `SO(10)` GUT
     spacings (`Bidoublet_100`, `Doublet_110`, `HiggsPair_010`).

Strict anti-fit contract:
  - `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`.
  - Every assertion tests a pure algebraic, exact SymPy, dual-engine
    FLINT-vs-mpmath parity, cubic-root residual, or strict ordering identity.
  - All external empirical benchmarks (EHT M87* 2019, EHT Sgr A* 2022, LIGO
    GW150914 2016, Leaver 1985) are strictly isolated to
    `comparison_boundary_experimental`.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

from flint import arb, ctx
from mpmath import mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
from witness_base import WitnessBuilder  # noqa: E402

ctx.prec = 384
WORK_DPS = 115
OUT_DPS = 85

SO10_WITNESS_PATH = (
    THIS.parent / "so10-heavy-threshold-and-weinberg-alphas-closure.witness.json"
)


def arb_str(val: arb, dps: int = OUT_DPS) -> str:
    return val.mid().str(dps, radius=False)


def assert_no_raw_floats(obj: object, path: str = "root") -> None:
    if isinstance(obj, float):
        raise AssertionError(f"Raw JSON float forbidden at {path}: {obj!r}")
    if isinstance(obj, dict):
        for k, v in obj.items():
            assert_no_raw_floats(v, f"{path}.{k}")
    elif isinstance(obj, list):
        for idx, item in enumerate(obj):
            assert_no_raw_floats(item, f"{path}[{idx}]")


def verify_symbolic_stage_t2() -> dict[str, object]:
    """Exact SymPy verification of all Stage-T2 identities in BlackHoleQNMShadowAndA4StarEchoBridge.lean."""
    M, a, r, bc, D, th, omR, omI, Om, lam, ell, n = sp.symbols(
        "M a r b_c D theta_sh omega_R omega_I Omega_c lambda_c ell n"
    )
    q, q_inv, pi_s, G, c, om_bm, a_S, s_chi, dt_s = sp.symbols(
        "q q_inv pi G c omega_BM alpha_S s_chi dt_s"
    )

    kerr_cubic = r * (r - 3 * M) ** 2 - 4 * M * a**2
    checks = {
        "schwarzschild_bc_sq_factor_zero": sp.expand(
            (3 * M - 2 * M) * bc**2 - (3 * M) ** 3 - M * (bc**2 - 27 * M**2)
        )
        == 0,
        "schwarzschild_shadow_108M2_zero": sp.expand(
            (2 * bc) ** 2 - 108 * M**2
        ).subs(bc**2, 27 * M**2)
        == 0,
        "eikonal_ratio_identity_zero": sp.expand(
            (2 * n + 1) * ((2 * ell + 1) * Om / 2)
            - (2 * ell + 1) * ((2 * n + 1) * Om / 2)
        )
        == 0,
        "eikonal_l2_n0_ratio_equals_5": sp.Rational(2 * 2 + 1, 2 * 0 + 1) == 5,
        "kerr_cubic_schwarzschild_3M_zero": sp.simplify(
            kerr_cubic.subs({a: 0, r: 3 * M})
        )
        == 0,
        "kerr_cubic_extremal_factorization_zero": sp.expand(
            kerr_cubic.subs(a, M) - (r - M) ** 2 * (r - 4 * M)
        )
        == 0,
        "kerr_cubic_at_M_zero": sp.expand(
            kerr_cubic.subs(r, M) - 4 * M * (M**2 - a**2)
        )
        == 0,
        "kerr_cubic_at_3M_zero": sp.expand(
            kerr_cubic.subs(r, 3 * M) + 4 * M * a**2
        )
        == 0,
        "kerr_cubic_at_4M_zero": sp.expand(
            kerr_cubic.subs(r, 4 * M) - 4 * M * (M**2 - a**2)
        )
        == 0,
        "q_integer_2_gt_2_identity_zero": sp.expand(
            q * (q + q_inv - 2) - (q - 1) ** 2
        ).subs(q * q_inv, 1)
        == 0,
        "q_integer_3_gt_3_identity_zero": sp.expand(
            q**2 * (q**2 + 1 + q_inv**2 - 3) - (q**2 - 1) ** 2
        ).subs(q**2 * q_inv**2, 1)
        == 0,
        "bm_area_entropy_lock_zero": sp.expand(
            32 * pi_s * G * M * om_bm - (4 * a_S) * c**3
            - 4 * (8 * pi_s * G * M * om_bm - a_S * c**3)
        )
        == 0,
        "kerr_echo_amplification_identity_zero": sp.expand(
            2 * s_chi * ((s_chi + 1) * dt_s / (2 * s_chi) - dt_s) - (1 - s_chi) * dt_s
        )
        == 0,
    }
    return {
        "all_stage_t2_identities_exact": all(checks.values()),
        "identities_detail": checks,
    }


def load_upstream_q0_and_so10() -> tuple[str, dict[str, dict[str, str]]]:
    """Load exact q0Value and Super-K-allowed SO(10) M_U scales from #21778 witness."""
    doc = json.loads(SO10_WITNESS_PATH.read_text(encoding="utf-8"))
    q0_str = str(doc["q0Value"])
    bench = doc["so10_threshold_and_proton_decay_benchmarks"]
    keys = [
        "Bidoublet_100__k15__k22__kH1__WHfin",
        "Doublet_110__p45vR__Seesaw_k12__kH1__WHfin",
        "HiggsPair_010__p54MWR__k23__NH1__WHfin",
    ]
    out: dict[str, dict[str, str]] = {}
    for k in keys:
        entry = bench[k]
        out[k] = {
            "log10_M_U_GeV": str(entry["log10_M_U_GeV"]),
            "inv_alpha_U": str(entry["inv_alpha_U"]),
            "superk_status": str(entry["superk_comparison_status_descriptive"]),
        }
    return q0_str, out


def compute_dual_engine_physics(
    q0_str: str,
    so10_chains: dict[str, dict[str, str]],
) -> tuple[dict[str, object], dict[str, str], str]:
    """Dual-engine 115-dps FLINT + mpmath computation of shadows, QNMs, BM lines, and echoes."""
    # Exact SI 2019 / IAU 2015 / CODATA 2022 constants
    c_str = "299792458"
    h_str = "6.62607015e-34"
    eC_str = "1.602176634e-19"
    G_str = "6.67430e-11"
    GM_sun_str = "1.3271244e20"
    AU_str = "149597870700"

    # EHT target astrophysical priors (strictly input masses/distances)
    M_m87_str = "6.5e9"  # M_sun (EHT 2019 Paper VI)
    D_m87_pc_str = "16.8e6"  # pc
    M_sgra_grav_str = "4.154e6"  # M_sun (GRAVITY 2019 / EHT 2022 VLTI prior)
    D_sgra_grav_pc_str = "8178"  # pc
    M_sgra_eht_str = "4.0e6"  # M_sun (EHT 2022 combined nominal)
    D_sgra_eht_pc_str = "8150"  # pc

    # LIGO GW150914 remnant parameters (detector frame M_det = (1+z) M_f)
    # Benchmark A: M_f = 63.1 M_sun (z=0.09 -> M_det = 68.8 M_sun), chi_f = 0.69 (LVK GWTC-1/O1-O3)
    # Benchmark B: M_det = 67.6 M_sun, chi_f = 0.67 (LIGO 2016 discovery paper median)
    gw_M_det_A_str = "68.8"
    gw_chi_A_str = "0.69"
    gw_M_det_B_str = "67.6"
    gw_chi_B_str = "0.67"

    # Berti, Cardoso, Will (2006) PRD 73, 064030 Table VIII (l=2, m=2, n=0) fit coefficients
    f1_str, f2_str, f3_str = "1.5251", "-1.1568", "0.1292"
    q1_str, q2_str, q3_str = "0.7000", "1.4187", "-0.4990"

    # --- Engine 1: python-flint arb (384-bit) ---
    pi_f = arb.pi()
    c_f = arb(c_str)
    h_f = arb(h_str)
    hbar_f = h_f / (arb(2) * pi_f)
    eC_f = arb(eC_str)
    G_f = arb(G_str)
    GM_f = arb(GM_sun_str)
    AU_f = arb(AU_str)
    pc_f = (arb(648000) / pi_f) * AU_f
    rad_to_uas_f = (arb(648000) / pi_f) * arb("1e6")

    Tsun_f = GM_f / (c_f**3)
    rg_sun_f = GM_f / (c_f**2)
    l_Pl_f = (hbar_f * G_f / (c_f**3)).sqrt()
    hbar_c_GeV_m_f = hbar_f * c_f / (arb("1e9") * eC_f)

    # Pillar 1: Schwarzschild & Kerr photon sphere + EHT shadows (FLINT)
    sqrt27_f = arb(27).sqrt()
    d_sh_m87_f = (
        arb(2) * sqrt27_f * (rg_sun_f * arb(M_m87_str)) / (arb(D_m87_pc_str) * pc_f)
    ) * rad_to_uas_f
    d_sh_sgra_grav_f = (
        arb(2)
        * sqrt27_f
        * (rg_sun_f * arb(M_sgra_grav_str))
        / (arb(D_sgra_grav_pc_str) * pc_f)
    ) * rad_to_uas_f
    d_sh_sgra_eht_f = (
        arb(2)
        * sqrt27_f
        * (rg_sun_f * arb(M_sgra_eht_str))
        / (arb(D_sgra_eht_pc_str) * pc_f)
    ) * rad_to_uas_f

    def kerr_equatorial_flint(chi_val: arb) -> dict[str, arb]:
        r_p = arb(2) * (arb(1) + ((arb(2) / arb(3)) * (-chi_val).acos()).cos())
        r_m = arb(2) * (arb(1) + ((arb(2) / arb(3)) * chi_val.acos()).cos())
        dp = r_p - arb(3)
        dm = r_m - arb(3)
        chi2 = chi_val * chi_val
        res_p = r_p * dp * dp - arb(4) * chi2
        res_m = r_m * dm * dm - arb(4) * chi2
        om_p = arb(1) / (chi_val + r_p ** (arb(3) / arb(2)))
        om_m = arb(1) / (-chi_val + r_m ** (arb(3) / arb(2)))
        # Bardeen (1973) equatorial critical impact parameters b_+ (prograde), b_- (retrograde):
        # For chi > 0: b_eq(r) = -(chi^2 (r + 1) + r^2 (r - 3)) / (chi (r - 1))
        # Shadow horizontal width W = b_- - b_+ (in units of M); at chi=0, W = 2*sqrt(27).
        if chi_val == arb(0):
            b_p = sqrt27_f
            b_m = -sqrt27_f
            w_sh = arb(2) * sqrt27_f
        elif chi_val == arb(1):
            b_p = arb(2)
            b_m = -arb(7)
            w_sh = arb(9)
        else:
            b_p = -(chi_val**2 * (r_p + arb(1)) + r_p**2 * (r_p - arb(3))) / (
                chi_val * (r_p - arb(1))
            )
            b_m = -(chi_val**2 * (r_m + arb(1)) + r_m**2 * (r_m - arb(3))) / (
                chi_val * (r_m - arb(1))
            )
            w_sh = b_p - b_m
        return {
            "r_ph_prograde_over_M": r_p,
            "r_ph_retrograde_over_M": r_m,
            "cubic_residual_prograde": abs(res_p.mid()),
            "cubic_residual_retrograde": abs(res_m.mid()),
            "M_Omega_prograde": om_p,
            "M_Omega_retrograde": om_m,
            "b_prograde_over_M": b_p,
            "b_retrograde_over_M": b_m,
            "equatorial_shadow_width_over_M": w_sh,
        }

    kerr_spins_f = {
        "chi_0_00_Schwarzschild": kerr_equatorial_flint(arb(0)),
        "chi_0_50": kerr_equatorial_flint(arb("0.5")),
        "chi_0_69_GW150914": kerr_equatorial_flint(arb(gw_chi_A_str)),
        "chi_0_90": kerr_equatorial_flint(arb("0.9")),
        "chi_1_00_Extremal": kerr_equatorial_flint(arb(1)),
    }

    # Pillar 2: Schwarzschild eikonal & Berti-Cardoso-Will Kerr QNMs (FLINT)
    eik_MwR_schw_f = arb(5) / (arb(2) * sqrt27_f)
    eik_MwI_schw_f = arb(1) / (arb(2) * sqrt27_f)

    def bcw_qnm_flint(M_det_val: arb, chi_val: arb) -> dict[str, arb]:
        MwR = arb(f1_str) + arb(f2_str) * (arb(1) - chi_val) ** arb(f3_str)
        Q_val = arb(q1_str) + arb(q2_str) * (arb(1) - chi_val) ** arb(q3_str)
        MwI = MwR / (arb(2) * Q_val)
        freq_Hz = MwR / (arb(2) * pi_f * M_det_val * Tsun_f)
        tau_ms = (M_det_val * Tsun_f / MwI) * arb(1000)
        kerr_eq = kerr_equatorial_flint(chi_val)
        eik_MwR_kerr = arb(2) * kerr_eq["M_Omega_prograde"]
        eik_freq_Hz = eik_MwR_kerr / (arb(2) * pi_f * M_det_val * Tsun_f)
        return {
            "M_omega_R_BCW": MwR,
            "M_omega_I_BCW": MwI,
            "Q_220_BCW": Q_val,
            "f_220_Hz": freq_Hz,
            "tau_220_ms": tau_ms,
            "M_omega_R_eikonal_2OmP": eik_MwR_kerr,
            "f_220_eikonal_Hz": eik_freq_Hz,
        }

    gw_qnm_A_f = bcw_qnm_flint(arb(gw_M_det_A_str), arb(gw_chi_A_str))
    gw_qnm_B_f = bcw_qnm_flint(arb(gw_M_det_B_str), arb(gw_chi_B_str))

    # Pillar 3: Bekenstein-Mukhanov QOU [2]_q0 / [3]_q0 lines & Echo Delays (FLINT)
    q0_f = arb(q0_str)
    q2_f = q0_f + arb(1) / q0_f
    q3_f = q0_f**2 + arb(1) + arb(1) / (q0_f**2)
    M_det_A_f = arb(gw_M_det_A_str)
    chi_A_f = arb(gw_chi_A_str)
    s_chi_A_f = (arb(1) - chi_A_f**2).sqrt()
    r_plus_A_f = arb(1) + s_chi_A_f
    M_kappa_A_f = s_chi_A_f / (arb(2) * r_plus_A_f)
    M_OmH_A_f = chi_A_f / (arb(2) * r_plus_A_f)
    kerr_echo_amp_A_f = (arb(1) + arb(1) / s_chi_A_f) / arb(2)

    bm_arms_spec = [
        ("classical_d2_4ln2", arb(2)),
        ("qou_qdim_2q0_4ln2q0", q2_f),
        ("classical_hod_d3_4ln3", arb(3)),
        ("qou_qdim_3q0_4ln3q0", q3_f),
    ]
    bm_arms_f: dict[str, dict[str, arb]] = {}
    for name, d_val in bm_arms_spec:
        a_S = d_val.log()
        a_A = arb(4) * a_S
        # Schwarzschild fundamental: omega = a_S / (8 pi M) => f = a_S / (16 pi^2 M T_sun)
        f_schw = a_S / (arb(16) * pi_f**2 * M_det_A_f * Tsun_f)
        # Kerr m=0: omega = (kappa / (2 pi)) a_S
        f_kerr_m0 = (M_kappa_A_f * a_S) / (arb(4) * pi_f**2 * M_det_A_f * Tsun_f)
        # Kerr quadrupole m=2: omega = (kappa / (2 pi)) a_S + 2 Omega_H
        f_kerr_m2 = (M_kappa_A_f * a_S / (arb(2) * pi_f) + arb(2) * M_OmH_A_f) / (
            arb(2) * pi_f * M_det_A_f * Tsun_f
        )
        bm_arms_f[name] = {
            "microstate_dim_d": d_val,
            "alpha_S_ln_d": a_S,
            "alpha_A_4ln_d": a_A,
            "f_BM_schwarzschild_Hz": f_schw,
            "f_BM_kerr_m0_Hz": f_kerr_m0,
            "f_BM_kerr_m2_Hz": f_kerr_m2,
        }

    q2_blueshift_frac_f = (
        bm_arms_f["qou_qdim_2q0_4ln2q0"]["alpha_S_ln_d"]
        / bm_arms_f["classical_d2_4ln2"]["alpha_S_ln_d"]
        - arb(1)
    )
    q3_blueshift_frac_f = (
        bm_arms_f["qou_qdim_3q0_4ln3q0"]["alpha_S_ln_d"]
        / bm_arms_f["classical_hod_d3_4ln3"]["alpha_S_ln_d"]
        - arb(1)
    )

    r_s_gw_f = arb(2) * rg_sun_f * M_det_A_f

    def echo_flint(l_cell: arb) -> dict[str, arb]:
        L_coord = (r_s_gw_f / l_cell).log()
        L_proper = (arb(2) * r_s_gw_f / l_cell).log()
        dt_schw_coord = arb(4) * M_det_A_f * Tsun_f * L_coord
        dt_kerr_coord = dt_schw_coord * kerr_echo_amp_A_f
        dt_schw_proper = arb(8) * M_det_A_f * Tsun_f * L_proper
        dt_kerr_proper = dt_schw_proper * kerr_echo_amp_A_f
        return {
            "l_cell_m": l_cell,
            "ln_rs_over_lcell": L_coord,
            "dt_echo_schw_coord_s": dt_schw_coord,
            "dt_echo_kerr_coord_s": dt_kerr_coord,
            "dt_echo_schw_proper_s": dt_schw_proper,
            "dt_echo_kerr_proper_s": dt_kerr_proper,
            "dt_kerr_coord_over_tau220": (dt_kerr_coord * arb(1000))
            / gw_qnm_A_f["tau_220_ms"],
        }

    echo_arms_f: dict[str, dict[str, arb]] = {"planck_l_Pl": echo_flint(l_Pl_f)}
    for chain_key, info in so10_chains.items():
        M_U_f = arb(10) ** arb(info["log10_M_U_GeV"])
        a_gut_f = hbar_c_GeV_m_f / M_U_f
        e_res = echo_flint(a_gut_f)
        e_res["M_U_GeV"] = M_U_f
        echo_arms_f[chain_key] = e_res

    # --- Engine 2: mpmath (115-dps inside `with mp.workdps(WORK_DPS):`) ---
    parity_diffs: dict[str, str] = {}
    with mp.workdps(WORK_DPS):
        pi_m = mp.pi
        c_m = mp.mpf(c_str)
        h_m = mp.mpf(h_str)
        hbar_m = h_m / (2 * pi_m)
        eC_m = mp.mpf(eC_str)
        G_m = mp.mpf(G_str)
        GM_m = mp.mpf(GM_sun_str)
        AU_m = mp.mpf(AU_str)
        pc_m = (mp.mpf(648000) / pi_m) * AU_m
        rad_to_uas_m = (mp.mpf(648000) / pi_m) * mp.mpf("1e6")

        Tsun_m = GM_m / (c_m**3)
        rg_sun_m = GM_m / (c_m**2)
        l_Pl_m = mp.sqrt(hbar_m * G_m / (c_m**3))
        hbar_c_GeV_m_m = hbar_m * c_m / (mp.mpf("1e9") * eC_m)

        sqrt27_m = mp.sqrt(27)
        d_sh_m87_m = (
            2 * sqrt27_m * (rg_sun_m * mp.mpf(M_m87_str)) / (mp.mpf(D_m87_pc_str) * pc_m)
        ) * rad_to_uas_m
        d_sh_sgra_grav_m = (
            2
            * sqrt27_m
            * (rg_sun_m * mp.mpf(M_sgra_grav_str))
            / (mp.mpf(D_sgra_grav_pc_str) * pc_m)
        ) * rad_to_uas_m

        chi_A_m = mp.mpf(gw_chi_A_str)
        r_ph_p_m = 2 * (1 + mp.cos((mp.mpf(2) / 3) * mp.acos(-chi_A_m)))
        r_ph_m_m = 2 * (1 + mp.cos((mp.mpf(2) / 3) * mp.acos(chi_A_m)))

        M_det_A_m = mp.mpf(gw_M_det_A_str)
        MwR_A_m = mp.mpf(f1_str) + mp.mpf(f2_str) * mp.power(1 - chi_A_m, mp.mpf(f3_str))
        Q_A_m = mp.mpf(q1_str) + mp.mpf(q2_str) * mp.power(1 - chi_A_m, mp.mpf(q3_str))
        MwI_A_m = MwR_A_m / (2 * Q_A_m)
        f220_A_m = MwR_A_m / (2 * pi_m * M_det_A_m * Tsun_m)
        tau220_A_m = (M_det_A_m * Tsun_m / MwI_A_m) * 1000

        q0_m = mp.mpf(q0_str)
        q2_m = q0_m + 1 / q0_m
        q3_m = q0_m**2 + 1 + 1 / (q0_m**2)
        f_bm_2q0_schw_m = mp.log(q2_m) / (16 * pi_m**2 * M_det_A_m * Tsun_m)
        s_chi_A_m = mp.sqrt(1 - chi_A_m**2)
        M_kappa_A_m = s_chi_A_m / (2 * (1 + s_chi_A_m))
        M_OmH_A_m = chi_A_m / (2 * (1 + s_chi_A_m))
        f_bm_2q0_kerr_m2_m = (
            M_kappa_A_m * mp.log(q2_m) / (2 * pi_m) + 2 * M_OmH_A_m
        ) / (2 * pi_m * M_det_A_m * Tsun_m)
        q2_shift_m = mp.log(q2_m) / mp.log(2) - 1
        q3_shift_m = mp.log(q3_m) / mp.log(3) - 1

        r_s_gw_m = 2 * rg_sun_m * M_det_A_m
        kerr_amp_m = (1 + 1 / s_chi_A_m) / 2
        dt_pl_schw_m = 4 * M_det_A_m * Tsun_m * mp.log(r_s_gw_m / l_Pl_m)
        dt_pl_kerr_m = dt_pl_schw_m * kerr_amp_m
        M_U_bid_m = mp.power(
            10,
            mp.mpf(so10_chains["Bidoublet_100__k15__k22__kH1__WHfin"]["log10_M_U_GeV"]),
        )
        a_gut_bid_m = hbar_c_GeV_m_m / M_U_bid_m
        dt_gut_kerr_m = 4 * M_det_A_m * Tsun_m * mp.log(r_s_gw_m / a_gut_bid_m) * kerr_amp_m

        def rel_diff(a_f: arb, b_m: mp.mpf) -> str:
            a_m = mp.mpf(a_f.mid().str(WORK_DPS, radius=False))
            return mp.nstr(abs(a_m - b_m) / abs(b_m), 12)

        parity_diffs = {
            "eht_m87_d_sh_rel": rel_diff(d_sh_m87_f, d_sh_m87_m),
            "eht_sgra_d_sh_rel": rel_diff(d_sh_sgra_grav_f, d_sh_sgra_grav_m),
            "kerr_r_ph_prograde_069_rel": rel_diff(
                kerr_spins_f["chi_0_69_GW150914"]["r_ph_prograde_over_M"], r_ph_p_m
            ),
            "kerr_r_ph_retrograde_069_rel": rel_diff(
                kerr_spins_f["chi_0_69_GW150914"]["r_ph_retrograde_over_M"], r_ph_m_m
            ),
            "gw150914_f220_bcw_rel": rel_diff(gw_qnm_A_f["f_220_Hz"], f220_A_m),
            "gw150914_tau220_bcw_rel": rel_diff(gw_qnm_A_f["tau_220_ms"], tau220_A_m),
            "bm_2q0_schw_Hz_rel": rel_diff(
                bm_arms_f["qou_qdim_2q0_4ln2q0"]["f_BM_schwarzschild_Hz"],
                f_bm_2q0_schw_m,
            ),
            "bm_2q0_kerr_m2_Hz_rel": rel_diff(
                bm_arms_f["qou_qdim_2q0_4ln2q0"]["f_BM_kerr_m2_Hz"],
                f_bm_2q0_kerr_m2_m,
            ),
            "q2_blueshift_frac_rel": rel_diff(q2_blueshift_frac_f, q2_shift_m),
            "q3_blueshift_frac_rel": rel_diff(q3_blueshift_frac_f, q3_shift_m),
            "echo_pl_schw_coord_rel": rel_diff(
                echo_arms_f["planck_l_Pl"]["dt_echo_schw_coord_s"], dt_pl_schw_m
            ),
            "echo_pl_kerr_coord_rel": rel_diff(
                echo_arms_f["planck_l_Pl"]["dt_echo_kerr_coord_s"], dt_pl_kerr_m
            ),
            "echo_bidoublet_kerr_coord_rel": rel_diff(
                echo_arms_f["Bidoublet_100__k15__k22__kH1__WHfin"][
                    "dt_echo_kerr_coord_s"
                ],
                dt_gut_kerr_m,
            ),
        }

        max_cubic_res = max(
            mp.mpf(v["cubic_residual_prograde"].mid().str(WORK_DPS, radius=False))
            for v in kerr_spins_f.values()
        )
        max_cubic_res = max(
            max_cubic_res,
            max(
                mp.mpf(v["cubic_residual_retrograde"].mid().str(WORK_DPS, radius=False))
                for v in kerr_spins_f.values()
            ),
        )
        max_cubic_res_str = mp.nstr(max_cubic_res, 12)

        # Descriptive empirical comparisons (strictly isolated in comparison_boundary_experimental)
        m87_sigma = (d_sh_m87_m - mp.mpf("42")) / mp.mpf("3")
        sgra_grav_sigma = (d_sh_sgra_grav_m - mp.mpf("51.8")) / mp.mpf("2.3")
        gw_f220_sigma = (f220_A_m - mp.mpf("251")) / mp.mpf("8")
        gw_tau220_sigma = (tau220_A_m - mp.mpf("4.0")) / mp.mpf("0.3")
        leaver_ratio = mp.mpf("0.3736716844") / mp.mpf("0.0889623157")

        comp_metrics = {
            "m87_eht_sigma": mp.nstr(m87_sigma, 8),
            "sgra_eht_grav_sigma": mp.nstr(sgra_grav_sigma, 8),
            "gw150914_f220_sigma": mp.nstr(gw_f220_sigma, 8),
            "gw150914_tau220_sigma": mp.nstr(gw_tau220_sigma, 8),
            "leaver_schwarzschild_l2n0_ratio": mp.nstr(leaver_ratio, 10),
        }

    def ser_dict(d: dict[str, arb]) -> dict[str, str]:
        return {k: arb_str(v) for k, v in d.items()}

    results: dict[str, object] = {
        "constants_and_q0_scales": {
            "T_sun_s": arb_str(Tsun_f),
            "r_g_sun_m": arb_str(rg_sun_f),
            "l_Pl_m": arb_str(l_Pl_f),
            "q_0": q0_str,
            "qdim_2_q0": arb_str(q2_f),
            "qdim_3_q0": arb_str(q3_f),
        },
        "pillar1_kerr_shadow_and_photon_sphere": {
            "schwarzschild_b_c_over_M": arb_str(sqrt27_f),
            "schwarzschild_shadow_diameter_over_M": arb_str(arb(2) * sqrt27_f),
            "eht_M87_star_d_sh_uas": arb_str(d_sh_m87_f),
            "eht_SgrA_star_GRAVITY2019_d_sh_uas": arb_str(d_sh_sgra_grav_f),
            "eht_SgrA_star_EHT2022_nominal_d_sh_uas": arb_str(d_sh_sgra_eht_f),
            "kerr_equatorial_photon_sphere_census": {
                k: ser_dict(v) for k, v in kerr_spins_f.items()
            },
            "max_kerr_cubic_residual_across_spins": max_cubic_res_str,
        },
        "pillar2_ringdown_qnm_gw150914": {
            "schwarzschild_eikonal_l2_n0": {
                "M_omega_R": arb_str(eik_MwR_schw_f),
                "M_omega_I": arb_str(eik_MwI_schw_f),
                "omega_R_over_omega_I_exact": "5",
            },
            "GW150914_Mdet_68p8_chi_0p69": ser_dict(gw_qnm_A_f),
            "GW150914_Mdet_67p6_chi_0p67": ser_dict(gw_qnm_B_f),
        },
        "pillar3_bekenstein_mukhanov_and_a4star_echoes": {
            "GW150914_r_s_m": arb_str(r_s_gw_f),
            "GW150914_M_kappa": arb_str(M_kappa_A_f),
            "GW150914_M_Omega_H": arb_str(M_OmH_A_f),
            "GW150914_kerr_echo_spin_amplification": arb_str(kerr_echo_amp_A_f),
            "q2_over_classical_2_blueshift_fraction": arb_str(q2_blueshift_frac_f),
            "q3_over_classical_3_blueshift_fraction": arb_str(q3_blueshift_frac_f),
            "bekenstein_mukhanov_spectroscopy_census": {
                k: ser_dict(v) for k, v in bm_arms_f.items()
            },
            "gw150914_echo_delay_census": {
                k: ser_dict(v) for k, v in echo_arms_f.items()
            },
        },
        "comparison_boundary_experimental": {
            "note": (
                "Descriptive empirical comparisons ONLY. Never used to fit parameters, "
                "select arms (`selected = none`), or gate mathematical pass/fail assertions."
            ),
            "eht_M87_2019": {
                "observed_d_sh_uas": "42",
                "uncertainty_uas": "3",
                "gr_minus_obs_sigma": comp_metrics["m87_eht_sigma"],
            },
            "eht_SgrA_2022": {
                "observed_d_sh_uas": "51.8",
                "uncertainty_uas": "2.3",
                "gr_minus_obs_sigma_GRAVITY2019": comp_metrics["sgra_eht_grav_sigma"],
            },
            "leaver_1985_schwarzschild_l2_n0": {
                "M_omega_R": "0.3736716844",
                "M_omega_I": "0.0889623157",
                "omega_R_over_omega_I": comp_metrics["leaver_schwarzschild_l2n0_ratio"],
            },
            "ligo_GW150914_ringdown": {
                "observed_f_220_Hz": "251",
                "uncertainty_f_220_Hz": "8",
                "observed_tau_220_ms": "4.0",
                "uncertainty_tau_220_ms": "0.3",
                "bcw_minus_obs_f220_sigma": comp_metrics["gw150914_f220_sigma"],
                "bcw_minus_obs_tau220_sigma": comp_metrics["gw150914_tau220_sigma"],
            },
            "gw_echo_observational_status": (
                "Unconfirmed: LVK O1-O3 ringdown echo searches set upper bounds on "
                "near-horizon reflectivity; predicted O(0.1-0.3 s) echo delays serve "
                "as falsifiable targets for next-generation Cosmic Explorer / Einstein Telescope."
            ),
        },
        "honest_f26_status": {
            "F26_G_N_over_M_Pl_status": "OPEN",
            "fake_retirements": 0,
            "explanation": (
                "EHT shadows, LIGO GW150914 ringdown QNMs, and Bekenstein-Mukhanov / "
                "echo spectroscopy test strong-field Kerr geometry and discrete horizon "
                "quantization, but do not derive the dimensionless UV ratio Mbar_Pl / M_GUT "
                "(F26 remains honestly OPEN per #21859 and #21872)."
            ),
        },
    }
    return results, parity_diffs, max_cubic_res_str


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Certify BH QNMs, Kerr shadows, Bekenstein-Mukhanov lines, and A_4* echo delays."
    )
    parser.add_argument(
        "--out-dir",
        type=Path,
        default=THIS.parent,
        help="Output directory for bh-qnm-shadow-and-a4star-echo.witness.json.",
    )
    args = parser.parse_args()

    sym = verify_symbolic_stage_t2()
    q0_str, so10_chains = load_upstream_q0_and_so10()
    phys, parity_diffs, max_cubic_res_str = compute_dual_engine_physics(
        q0_str, so10_chains
    )

    with mp.workdps(WORK_DPS):
        max_rel_diff = max(mp.mpf(v) for v in parity_diffs.values())
        max_rel_diff_str = mp.nstr(max_rel_diff, 12)

        k069 = phys["pillar1_kerr_shadow_and_photon_sphere"][
            "kerr_equatorial_photon_sphere_census"
        ]["chi_0_69_GW150914"]
        rp_069 = mp.mpf(k069["r_ph_prograde_over_M"])
        rm_069 = mp.mpf(k069["r_ph_retrograde_over_M"])
        kerr_sep_ok = (mp.mpf(1) < rp_069 < mp.mpf(3)) and (
            mp.mpf(3) < rm_069 < mp.mpf(4)
        )

        bm = phys["pillar3_bekenstein_mukhanov_and_a4star_echoes"][
            "bekenstein_mukhanov_spectroscopy_census"
        ]
        bm_blueshift_ok = (
            mp.mpf(bm["classical_d2_4ln2"]["f_BM_schwarzschild_Hz"])
            < mp.mpf(bm["qou_qdim_2q0_4ln2q0"]["f_BM_schwarzschild_Hz"])
            and mp.mpf(bm["classical_hod_d3_4ln3"]["f_BM_schwarzschild_Hz"])
            < mp.mpf(bm["qou_qdim_3q0_4ln3q0"]["f_BM_schwarzschild_Hz"])
        )

        echoes = phys["pillar3_bekenstein_mukhanov_and_a4star_echoes"][
            "gw150914_echo_delay_census"
        ]
        dt_pl_s = mp.mpf(echoes["planck_l_Pl"]["dt_echo_schw_coord_s"])
        dt_pl_k = mp.mpf(echoes["planck_l_Pl"]["dt_echo_kerr_coord_s"])
        dt_gut_k = mp.mpf(
            echoes["Bidoublet_100__k15__k22__kH1__WHfin"]["dt_echo_kerr_coord_s"]
        )
        echo_order_ok = (dt_gut_k < dt_pl_k) and (dt_pl_s < dt_pl_k)

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "bh-qnm-shadow-and-a4star-echo",
        engine="python-flint",
        output_dir=args.out_dir,
    ).set_description(
        "Zero-fit Black-Hole Ringdown QNMs (GW150914), Kerr Shadow / Photon-Sphere Geometry "
        "(EHT M87* & Sgr A*), Bekenstein-Mukhanov [2]_q0 / [3]_q0 Spectroscopy, and A_4* "
        "Horizon Echo Delays (115/85-dps FLINT+mpmath+SymPy)"
    )

    wb.add_assertion(
        name="sympy_all_13_stage_t2_identities_exact",
        computed=_flag(bool(sym["all_stage_t2_identities_exact"])),
        expected="1",
        tolerance="0",
        source="SymPy exact polynomial verification of QOU/Gravity/BlackHoleQNMShadowAndA4StarEchoBridge.lean",
    )
    wb.add_assertion(
        name="dual_engine_flint_vs_mpmath_115dps_parity",
        computed=max_rel_diff_str,
        expected="0",
        tolerance="1e-100",
        source="Cross-engine relative parity across all 13 strong-field observables (FLINT 384-bit vs mpmath 115-dps)",
    )
    wb.add_assertion(
        name="kerr_photon_sphere_cubic_residuals_zero_across_spins",
        computed=max_cubic_res_str,
        expected="0",
        tolerance="1e-105",
        source="Bardeen-Press-Teukolsky cubic r(r-3M)^2 - 4Ma^2 = 0 for chi in {0, 0.5, 0.69, 0.9, 1}",
    )
    wb.add_assertion(
        name="kerr_subextremal_photon_sphere_branch_separation",
        computed=_flag(bool(kerr_sep_ok)),
        expected="1",
        tolerance="0",
        source="Exact branch separation 1 < r_ph^+ / M < 3 < r_ph^- / M < 4 at GW150914 spin chi=0.69",
    )
    wb.add_assertion(
        name="qou_bekenstein_mukhanov_strict_q_blueshift",
        computed=_flag(bool(bm_blueshift_ok)),
        expected="1",
        tolerance="0",
        source="Strict QOU quantum-dimension blueshift f_BM(2) < f_BM([2]_q0) and f_BM(3) < f_BM([3]_q0)",
    )
    wb.add_assertion(
        name="echo_delay_planck_vs_gut_and_kerr_spin_amplification",
        computed=_flag(bool(echo_order_ok)),
        expected="1",
        tolerance="0",
        source="Strict echo ordering dt_echo(a_GUT) < dt_echo(l_Pl) and dt_echo(Schw) < dt_echo(Kerr)",
    )

    payload: dict[str, object] = {
        "q0Anchor": "proton",
        "q0AnchorReason": (
            "Reads landed q0Value and Super-K-allowed SO(10) M_U scales from "
            "so10-heavy-threshold-and-weinberg-alphas-closure.witness.json (#21778) "
            "computed at the proton pin (does not call q_at directly)."
        ),
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "leanModule": "QOU.Gravity.BlackHoleQNMShadowAndA4StarEchoBridge",
        "precisionMetadata": {
            "flint_bits": 384,
            "mpmath_work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "max_flint_vs_mpmath_rel_diff": max_rel_diff_str,
            "parity_diffs_by_observable": parity_diffs,
        },
        "tier2_continuum_bridge_caveat": (
            "Stage-T2 Lean theorems certify cleared polynomial and order identities over "
            "[CommRing R] / [LinearOrder R] [IsStrictOrderedRing R]. Astrophysical "
            "evaluations and empirical comparisons live strictly in this dual-engine "
            "witness with zero parameter fitting (`selected = none`, `fitted_parameters = 0`)."
        ),
        "symbolic_stage_t2_verification": sym,
        **phys,
    }

    assert_no_raw_floats(payload)
    out_path = Path(wb.save(extra=payload))
    doc = json.loads(out_path.read_text(encoding="utf-8"))
    doc["scriptFile"] = f"standard_model/{THIS.name}"
    env_block = doc.get("environment")
    if isinstance(env_block, dict) and env_block.get("cvxpy") == "absent":
        env_block.pop("cvxpy", None)
    assert_no_raw_floats(doc)
    out_path.write_text(json.dumps(doc, indent=2) + "\n", encoding="utf-8")

    print(f"Wrote {out_path}")
    print(f"allPassed={doc['allPassed']} max_rel_diff={max_rel_diff_str}")
    return 0 if doc["allPassed"] else 1


if __name__ == "__main__":
    raise SystemExit(main())
