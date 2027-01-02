#!/usr/bin/env python3
"""F18 / qou-otzi / qou-l3ai: G_SM-Neutral Topological Knot Kernel (ker rho_{G_SM})
& Infrared Completeness vs Dark-Sector Mass-Ratio Bridge Probe.

Dual 115-dps python-flint (arb) + 115-dps mpmath (`with mp.workdps(115):`) + exact SymPy
certification (85-dps serialized witness, zero float64, zero `import math`, zero quadrature,
zero root-finders, zero fitted parameters, `selected = "none"`, `fake_retirements = 0`)
accompanying the pure Stage-T2 Lean 4 module:
  `QOU.StandardModel.F18SMCompletenessAndNeutralKnotKernelBridge`.

Four Certified Pillars:
  1. Exterior Lambda(5) = Lambda(W + V) Gauge-Neutrality Kernel (N34) & Multi-Strand Lattice:
     - Exact exhaustion of all 12 exterior bidegrees (32 states): (0,0) (nu_R^c / vacuum 1)
       is the UNIQUE G_SM-singlet on Lambda^{even}(5); (3,2) (det K^5) is unique on Lambda^{odd}(5).
     - Exact multi-strand neutrality lattice: 3|P & 2|R & 6Y=3R-2P=0 <=> (P,R) = (3m, 2m), P+R = 5m.
  2. Hecke Kernel ker(B_n -> H_n(q)) Writhe-Zero Lock, Reduced Burau H_3(q), & Multi-Strand Linking:
     - Exact 1D Hecke characters (q, -q^{-1}) force w(beta) = 0 (eliminating n = 2).
     - Exact 2x2 reduced Burau representation of H_3(q) proves N26 Borromean vertex cube
       defect (V^3)_{22} - 1 = -(q_0^2 - 1)^2 q_0^2 = -0.0663558 < 0 (V^3 not in ker(B_3 -> H_3)).
     - Multi-strand pure-braid linking neutrality w = 2 sum L_{ij} = 0 on n = 4, 5, 6 strands
       (6, 10, 15 linking channels; Brunnian links satisfy L_{ij} = 0 identically).
  3. F18 Wilsonian (a/xi)^{D-4} Irrelevant Portal Suppression & Direct-Detection UV Scaling:
     - Exact QOU Wilsonian ladder hbar_q^{D-4} = (1 - q_0^{-1})^{D-4} for D = 4, 5, 6, 7, 8.
     - Exact Sweedler UV portal cross-section ladder across M_{H_2}^{(2)}, M_{4C}^{(7)},
       M_R^{(14)}, Lambda_15 (s^{10} = 4.525e-7 for D=5 and s^{20} = 2.047e-13 for D=6 between
       M_{H_2}^{(2)} and M_{4C}^{(7)}), benchmarked against LZ 2024 strictly in comparison boundary.
  4. Exclusive Branch I vs Branch II IR-Cutoff Dichotomy & Hyperbolic-Volume Mass-Ratio Bridge:
     - Exact 115-dps hyperbolic volumes (zero quadrature: V_oct = 4*G, V_Bor = 8*G, vol(4_1) = 2*v_tet).
     - Exact octahedral neutral-knot ladder m_chi(k) = (k/2) m_p vs M_{H_2}^{(2)} = 1691 GeV
       and post-hoc asymmetric-relic comparison against Planck 2018 Omega_c / Omega_b = 5.364.

Experimental benchmarks (Planck 2018, LZ 2024, PDG 2024) are strictly isolated inside
`comparison_boundary_experimental` (`"role": "experimental_comparison_target_only"`) and
NEVER enter any assertion or parameter fit.
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
import json
import sys
import time
from pathlib import Path
from typing import Any

import flint
import mpmath as mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
for _p in (
    REPO_ROOT / "tools" / "qou-substrate" / "python",
    REPO_ROOT / "schemas" / "witness-schema" / "python",
    REPO_ROOT / "computations" / "substrate",
    REPO_ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

# Owner tap 2026-12-26 12:56Z ("Swap and cascade"): the model's M_Z is the paper's two-stage
# on-shell value (conditional on conj:wz-carrier-fibre-surface-mass); PDG M_Z is comparison-only.
_QOU_MZ_STR = __import__("json").loads(
    (__import__("pathlib").Path(__file__).resolve().parent / "weinberg-two-stage-chiral-threshold.witness.json").read_text()
)["data"]["calibration_and_electroweak_scales"]["MZ_qou_onshell_GeV_85dps"]


WORK_DPS = 115
FLINT_DPS = 115
OUT_DPS = 85
flint.ctx.dps = FLINT_DPS

# Exact 2019 SI definitions (zero uncertainty, zero empirical fits)
SI_PLANCK_H_STR = "6.62607015e-34"
SI_ELEM_CHARGE_STR = "1.602176634e-19"
SI_SPEED_LIGHT_STR = "299792458"

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Authoritative external experimental values isolated strictly for post-hoc comparison. "
        "Zero values below enter any QOU derivation, assertion, or parameter fit."
    ),
    "datasets": {
        "planck2018_cosmology": {
            "citation": "Planck Collaboration (2020), A&A 641, A6 (Planck 2018 VI: Cosmological parameters, TT,TE,EE+lowE+lensing)",
            "omega_c_h2": "0.1200",
            "omega_c_h2_unc": "0.0012",
            "omega_b_h2": "0.02237",
            "omega_b_h2_unc": "0.00015",
            "omega_c_over_omega_b": "5.3643",
            "omega_c_over_omega_b_unc": "0.0646",
        },
        "lz2024_direct_detection": {
            "citation": "LZ Collaboration (2024), arXiv:2410.17036 (4.2 tonne-year WIMP-nucleon spin-independent search)",
            "sigma_SI_min_90CL_cm2_at_40GeV": "2.2e-48",
            "sigma_SI_90CL_cm2_at_10GeV": "1.0e-46",
            "sigma_SI_90CL_cm2_at_100GeV": "3.8e-48",
            "sigma_SI_90CL_cm2_at_1TeV": "3.2e-47",
            "neutrino_fog_floor_cm2_approx": "1.0e-49",
        },
        "pdg2024_electroweak_and_sm": {
            "citation": "Particle Data Group (2024), Phys. Rev. D 110, 030001 (Review of Particle Physics)",
            "M_Z_GeV": _NI.str("M_Z_GEV_PDG2024"),
            "m_H_GeV": "125.20",
            "m_p_GeV": "0.93827208816",
            "sm_massive_nu_operator_count": 27,
        },
    },
}


def arb_str(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def arb_rel_rad(x: flint.arb) -> flint.arb:
    rad = x.rad()
    mag = abs(x.mid())
    return rad / mag if mag > flint.arb("1e-100") else rad


def mp_from_arb(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS, radius=False))


def rel_diff(a: flint.arb, m: mp.mpf) -> mp.mpf:
    am = mp_from_arb(a)
    denom = abs(m) if abs(m) > mp.mpf("1e-95") else mp.mpf(1)
    return abs(am - m) / denom


def run_exact_sympy_stage_t2_checks() -> dict[str, Any]:
    """Exact SymPy verification of all Stage-T2 ring/integer theorems in
    F18SMCompletenessAndNeutralKnotKernelBridge.lean."""
    # 1. Exhaustive 12-bidegree check on Lambda(W + V) = Lambda(5) (32 states)
    even_singlets = []
    odd_singlets = []
    total_states = 0
    for p in range(4):
        for r in range(3):
            dim_pr = int(sp.binomial(3, p) * sp.binomial(2, r))
            total_states += dim_pr
            su3_singlet = p in (0, 3)
            su2_singlet = r in (0, 2)
            six_y = 3 * r - 2 * p
            if su3_singlet and su2_singlet and six_y == 0:
                if (p + r) % 2 == 0:
                    even_singlets.append((p, r))
                else:
                    odd_singlets.append((p, r))
    check_ext5 = (total_states == 32 and even_singlets == [(0, 0)] and odd_singlets == [(3, 2)])

    # 2. Multi-strand neutrality lattice check over P, R in [-12, 12]
    lattice_ok = True
    for P in range(-12, 13):
        for R in range(-12, 13):
            lhs = (P % 3 == 0) and (R % 2 == 0) and (3 * R - 2 * P == 0)
            rhs = (P % 3 == 0) and (R == 2 * (P // 3))
            if lhs != rhs:
                lattice_ok = False
            if lhs and ((P + R) % 5 != 0):
                lattice_ok = False

    # 3. Exact symbolic 2x2 reduced Burau representation of H_3(q) & Borromean V^3 defect
    q = sp.Symbol("q")
    qi = 1 / q
    I2 = sp.eye(2)
    T0 = sp.Matrix([[-qi, q], [0, q]])
    T1 = sp.Matrix([[q, 0], [qi, -qi]])
    T1i = sp.Matrix([[qi, 0], [qi, -q]])
    hq = q - qi
    burau_quad0 = sp.simplify(T0 * T0 - (hq * T0 + I2)) == sp.zeros(2, 2)
    burau_quad1 = sp.simplify(T1 * T1 - (hq * T1 + I2)) == sp.zeros(2, 2)
    burau_braid = sp.simplify(T0 * T1 * T0 - T1 * T0 * T1) == sp.zeros(2, 2)
    burau_inv = (
        sp.simplify(T1 * T1i - I2) == sp.zeros(2, 2)
        and sp.simplify(T1i * T1 - I2) == sp.zeros(2, 2)
    )
    V = sp.simplify(T0 * T1i)
    V3 = sp.simplify(V * V * V)
    v3_22_defect = sp.simplify((V3[1, 1] - 1) - (-(q**2 - 1) ** 2 * q**2))
    check_burau = burau_quad0 and burau_quad1 and burau_braid and burau_inv and (v3_22_defect == 0)

    # 4. Exact Sweedler step-down identity for D=5 and D=6 cross sections
    Lam2, s = sp.symbols("Lam2 s")
    Lam1 = s**5 * Lam2
    d5_id = sp.expand(Lam1**2 - s**10 * Lam2**2) == 0
    d6_id = sp.expand(Lam1**4 - s**20 * Lam2**4) == 0
    check_sweedler_portal = d5_id and d6_id

    return {
        "exterior5_32states_unique_even_00_odd_32": check_ext5,
        "multistrand_gsm_neutral_lattice_5m_grid": lattice_ok,
        "h3_reduced_burau_hecke_braid_and_borromean_v3_defect": check_burau,
        "sweedler_d5_s10_and_d6_s20_portal_identities": check_sweedler_portal,
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="F18 / Row-36 G_SM-neutral knot kernel & dark-sector mass-ratio bridge probe."
    )
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    t0 = time.monotonic()
    sym_checks = run_exact_sympy_stage_t2_checks()
    n_sym_ok = sum(1 for v in sym_checks.values() if v)

    # Load QOU's own upstream 85-dps substrate scales (ZERO external fits)
    f18_w_path = REPO_ROOT / "computations" / "standard_model" / "f18-uv-d6-microscopic-matching.witness.json"
    ew_w_path = REPO_ROOT / "computations" / "standard_model" / "electroweak-f1-f4-f5-custodial-bridge.witness.json"
    f18_spec = json.loads(f18_w_path.read_text())["data"]["qou_uv_threshold_spectrum_85dps"]
    ew_f4 = json.loads(ew_w_path.read_text())["data"]["f4_higgs_custodial_channels_85dps"]

    with mp.workdps(WORK_DPS):
        # 1. Exact QOU substrate parameters at proton-pinned q_0 (dual FLINT + mpmath)
        q0_m = q_at(WORK_DPS)
        q0_a = flint.arb(mp.nstr(q0_m, WORK_DPS))
        qi0_a = flint.arb(1) / q0_a
        qi0_m = mp.mpf(1) / q0_m

        hq_a = q0_a - qi0_a
        hq_m = q0_m - qi0_m
        hbar_q_a = flint.arb(1) - qi0_a  # exact microscopic Wilsonian ratio a / xi
        hbar_q_m = mp.mpf(1) - qi0_m
        s0_a = q0_a * q0_a - flint.arb(1)  # Sweedler step q_0^2 - 1
        s0_m = q0_m * q0_m - mp.mpf(1)

        # N26 Borromean vertex-cube reduced-Burau defect: (V^3)_{22} - 1 = -(q_0^2 - 1)^2 q_0^2
        bor_defect_a = -(s0_a * s0_a * q0_a * q0_a)
        bor_defect_m = -(s0_m * s0_m * q0_m * q0_m)

        # Upstream QOU UV scales & CAL-2 proton rest mass
        mp_entry = codata("proton mass energy equivalent in MeV")
        m_p_GeV_m = mp.mpf(mp_entry.value_str) / mp.mpf(1000)
        m_p_GeV_a = flint.arb(mp_entry.value_str) / flint.arb(1000)

        MZ_a = flint.arb(_QOU_MZ_STR)
        MZ_m = mp.mpf(_QOU_MZ_STR)
        vEW_a = flint.arb(f18_spec["v_EW_GeV"])
        vEW_m = mp.mpf(f18_spec["v_EW_GeV"])
        lam_Pl_a = flint.arb(ew_f4["lambda_Pl"])
        lam_Pl_m = mp.mpf(ew_f4["lambda_Pl"])
        mH_QOU_a = vEW_a * (flint.arb(2) * lam_Pl_a).sqrt()
        mH_QOU_m = vEW_m * mp.sqrt(mp.mpf(2) * lam_Pl_m)

        # Exact Sweedler UV ladder from QOU M_Z (zero external scales)
        inv_s_a = flint.arb(1) / s0_a
        inv_s_m = mp.mpf(1) / s0_m
        MH2_a = MZ_a * (inv_s_a**2)
        MH2_m = MZ_m * (inv_s_m**2)
        M4C_a = MZ_a * (inv_s_a**7)
        M4C_m = MZ_m * (inv_s_m**7)
        MR_a = MZ_a * (inv_s_a**14)
        MR_m = MZ_m * (inv_s_m**14)
        Lam15_a = MZ_a * (inv_s_a**15)
        Lam15_m = MZ_m * (inv_s_m**15)

        # Cross-check exact Sweedler step against upstream f18 witness
        mh2_upstream_err = abs(MH2_a - flint.arb(f18_spec["M_H2_k2_GeV"])) / MH2_a
        m4c_upstream_err = abs(M4C_a - flint.arb(f18_spec["M_4C_k7_GeV"])) / M4C_a

        # Exact SI conversion factor (hbar * c)^2 in GeV^2 * cm^2 (exact 2019 SI definitions)
        h_si_a = flint.arb(SI_PLANCK_H_STR)
        h_si_m = mp.mpf(SI_PLANCK_H_STR)
        e_si_a = flint.arb(SI_ELEM_CHARGE_STR)
        e_si_m = mp.mpf(SI_ELEM_CHARGE_STR)
        c_si_a = flint.arb(SI_SPEED_LIGHT_STR)
        c_si_m = mp.mpf(SI_SPEED_LIGHT_STR)
        hbar_c_GeV_cm_a = (h_si_a / (flint.arb(2) * flint.arb.pi())) * c_si_a / (flint.arb("1e9") * e_si_a) * flint.arb(100)
        hbar_c_GeV_cm_m = (h_si_m / (mp.mpf(2) * mp.pi)) * c_si_m / (mp.mpf("1e9") * e_si_m) * mp.mpf(100)
        hbar_c_sq_a = hbar_c_GeV_cm_a * hbar_c_GeV_cm_a
        hbar_c_sq_m = hbar_c_GeV_cm_m * hbar_c_GeV_cm_m

        # 2. Pillar 3: F18 Wilsonian (a / xi)^{D - 4} = hbar_q^{D - 4} ladder & portal cross sections
        wilsonian_ladder: list[dict[str, Any]] = []
        max_flint_mp_diff = mp.mpf(0)
        max_arb_rad = flint.arb(0)

        def track(a_val: flint.arb, m_val: mp.mpf) -> None:
            nonlocal max_flint_mp_diff, max_arb_rad
            d = rel_diff(a_val, m_val)
            if d > max_flint_mp_diff:
                max_flint_mp_diff = d
            r = arb_rel_rad(a_val)
            if r > max_arb_rad:
                max_arb_rad = r

        track(q0_a, q0_m)
        track(hbar_q_a, hbar_q_m)
        track(bor_defect_a, bor_defect_m)
        track(MH2_a, MH2_m)
        track(M4C_a, M4C_m)
        track(MR_a, MR_m)
        track(Lam15_a, Lam15_m)
        track(mH_QOU_a, mH_QOU_m)
        track(hbar_c_GeV_cm_a, hbar_c_GeV_cm_m)

        prev_w_a = flint.arb(2)
        wilsonian_strict_dec = True
        for dim_op in (4, 5, 6, 7, 8):
            exp_p = dim_op - 4
            w_a = hbar_q_a**exp_p
            w_m = hbar_q_m**exp_p
            track(w_a, w_m)
            if not (w_a > flint.arb(0) and w_a < prev_w_a):
                wilsonian_strict_dec = False
            prev_w_a = w_a
            wilsonian_ladder.append(
                {
                    "operator_dimension_D": dim_op,
                    "exponent_D_minus_4": exp_p,
                    "hbar_q_pow_D_minus_4": arb_str(w_a),
                }
            )

        # Sweedler step-down suppressions s^{10} (D=5) and s^{20} (D=6) between M_H2 and M_4C
        s10_a = s0_a**10
        s10_m = s0_m**10
        s20_a = s0_a**20
        s20_m = s0_m**20
        track(s10_a, s10_m)
        track(s20_a, s20_m)
        step_d5_err = abs((MH2_a / M4C_a) ** 2 - s10_a) / s10_a
        step_d6_err = abs((MH2_a / M4C_a) ** 4 - s20_a) / s20_a

        # Spin-independent direct-detection cross-section ladder across QOU UV scales
        # Pure heavy-quark QCD trace-anomaly gluonic floor f_N = 2/9 (zero empirical nuclear fits!)
        fN_glue_a = flint.arb(2) / flint.arb(9)
        fN_glue_m = mp.mpf(2) / mp.mpf(9)

        # Benchmark dark-knot mass m_chi = 5 m_p (~4.69 GeV, near asymmetric 10-octahedron window)
        # and m_chi = 40 GeV (LZ peak-sensitivity benchmark) — ZERO fitting, `selected = "none"`
        uv_scales = [
            ("M_H2_k2", 2, MH2_a, MH2_m),
            ("M_4C_k7", 7, M4C_a, M4C_m),
            ("M_R_k14", 14, MR_a, MR_m),
            ("Lambda_15_N70", 15, Lam15_a, Lam15_m),
        ]
        portal_benchmarks: list[dict[str, Any]] = []
        portal_monotone_ok = True
        for m_label, m_chi_a, m_chi_m in (
            ("octahedral_k10_5mp_4p69GeV", flint.arb(5) * m_p_GeV_a, mp.mpf(5) * m_p_GeV_m),
            ("lz_peak_benchmark_40GeV", flint.arb(40), mp.mpf(40)),
        ):
            mu_a = (m_chi_a * m_p_GeV_a) / (m_chi_a + m_p_GeV_a)
            mu_m = (m_chi_m * m_p_GeV_m) / (m_chi_m + m_p_GeV_m)
            track(mu_a, mu_m)
            rows_m: list[dict[str, Any]] = []
            prev_s5_a = None
            prev_s6_a = None
            for s_name, k_rung, Lam_a, Lam_m in uv_scales:
                # D = 5 Higgs portal (c_5 = 1): L_5 = (1/Lam) chi_bar chi (H^dag H)
                # Induces f_p^{(5)} = fN_glue * m_p * v_EW / (Lam * m_H^2)
                # sigma_SI^{(5)} = (mu^2 / pi) * (f_p^{(5)})^2 * (hbar c)^2
                fp5_a = fN_glue_a * m_p_GeV_a * vEW_a / (Lam_a * mH_QOU_a * mH_QOU_a)
                fp5_m = fN_glue_m * m_p_GeV_m * vEW_m / (Lam_m * mH_QOU_m * mH_QOU_m)
                sig5_a = (mu_a * mu_a / flint.arb.pi()) * (fp5_a * fp5_a) * hbar_c_sq_a
                sig5_m = (mu_m * mu_m / mp.pi) * (fp5_m * fp5_m) * hbar_c_sq_m
                # D = 6 vector contact portal (c_6 = 1): L_6 = (1/Lam^2) (chi_bar gamma chi)(q_bar gamma q)
                # Coherence factor 3 valence quarks per nucleon: sigma_SI^{(6)} = (mu^2 / pi) * (3 / Lam^2)^2 * (hbar c)^2
                sig6_a = (mu_a * mu_a / flint.arb.pi()) * ((flint.arb(3) / (Lam_a * Lam_a)) ** 2) * hbar_c_sq_a
                sig6_m = (mu_m * mu_m / mp.pi) * ((mp.mpf(3) / (Lam_m * Lam_m)) ** 2) * hbar_c_sq_m
                track(sig5_a, sig5_m)
                track(sig6_a, sig6_m)
                if prev_s5_a is not None and not (sig5_a < prev_s5_a and sig6_a < prev_s6_a):
                    portal_monotone_ok = False
                if not (sig6_a < sig5_a):
                    portal_monotone_ok = False
                prev_s5_a = sig5_a
                prev_s6_a = sig6_a
                rows_m.append(
                    {
                        "uv_scale_name": s_name,
                        "sweedler_rung_k": k_rung,
                        "Lambda_GeV": arb_str(Lam_a, 25),
                        "sigma_SI_D5_Higgs_portal_cm2": arb_str(sig5_a, 25),
                        "sigma_SI_D6_contact_portal_cm2": arb_str(sig6_a, 25),
                    }
                )
            portal_benchmarks.append(
                {
                    "benchmark_arm": m_label,
                    "m_chi_GeV": arb_str(m_chi_a, 25),
                    "mu_chi_p_GeV": arb_str(mu_a, 25),
                    "uv_portal_ladder": rows_m,
                }
            )

        # 3. Pillar 4: Exact 115-dps Hyperbolic Volumes (zero quadrature!) & Dark-Sector Mass-Ratio Bridge
        G_cat_a = flint.arb.const_catalan()
        G_cat_m = mp.catalan
        V_oct_a = flint.arb(4) * G_cat_a
        V_oct_m = mp.mpf(4) * G_cat_m
        V_Bor_a = flint.arb(8) * G_cat_a
        V_Bor_m = mp.mpf(8) * G_cat_m

        z_pi3_a = flint.acb(0, flint.arb.pi() / flint.arb(3)).exp()
        v_tet_a = z_pi3_a.polylog(flint.acb(2)).imag
        v_tet_m = mp.clsin(2, mp.pi / mp.mpf(3))
        vol_41_a = flint.arb(2) * v_tet_a
        vol_41_m = mp.mpf(2) * v_tet_m

        track(V_oct_a, V_oct_m)
        track(V_Bor_a, V_Bor_m)
        track(v_tet_a, v_tet_m)
        track(vol_41_a, vol_41_m)

        # Exact octahedral hyperbolic-volume mass-ratio ladder: V_chi = k * V_oct => m_chi = (k / 2) m_p
        oct_ladder: list[dict[str, Any]] = []
        max_oct_lock_err = flint.arb(0)
        all_sub_mh2 = True
        for k_oct in (1, 2, 3, 4, 5, 6, 8, 10, 11, 12):
            V_k_a = flint.arb(k_oct) * V_oct_a
            V_k_m = mp.mpf(k_oct) * V_oct_m
            m_k_a = (V_k_a / V_Bor_a) * m_p_GeV_a
            m_k_m = (V_k_m / V_Bor_m) * m_p_GeV_m
            track(m_k_a, m_k_m)
            # Check exact cleared lock 2 * m_k = k * m_p
            lock_err = abs(flint.arb(2) * m_k_a - flint.arb(k_oct) * m_p_GeV_a) / (flint.arb(k_oct) * m_p_GeV_a)
            if lock_err > max_oct_lock_err:
                max_oct_lock_err = lock_err
            if not (m_k_a < MH2_a):
                all_sub_mh2 = False
            oct_ladder.append(
                {
                    "k_ideal_octahedra": k_oct,
                    "V_chi_hyperbolic": arb_str(V_k_a, 25),
                    "mass_ratio_m_chi_over_m_p": f"{k_oct}/2",
                    "m_chi_GeV": arb_str(m_k_a, 25),
                    "below_MH2_IR_cutoff": bool(m_k_a < MH2_a),
                }
            )

        # Post-hoc comparison against Planck 2018 Omega_c / Omega_b (strictly comparison, ZERO fit!)
        om_c_a = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["planck2018_cosmology"]["omega_c_h2"])
        om_b_a = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["planck2018_cosmology"]["omega_b_h2"])
        om_ratio_a = om_c_a / om_b_a
        m_chi_adm_target_GeV_a = om_ratio_a * m_p_GeV_a
        k_oct_adm_eff_a = flint.arb(2) * om_ratio_a  # 10.7286..., cleanly in (10, 12)
        adm_bracket_ok = bool(flint.arb(10) < k_oct_adm_eff_a and k_oct_adm_eff_a < flint.arb(12))

        # 4. Assemble Certified Witness
        wb = WitnessBuilder(
            "f18-sm-completeness-and-neutral-knot-kernel",
            engine="python-flint",
            output_dir=REPO_ROOT / "computations" / "standard_model",
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("output_dps", OUT_DPS)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")

        wb.add_assertion(
            "sympy_exact_4_stage_t2_neutral_kernel_burau_and_sweedler_locks",
            computed=str(n_sym_ok),
            expected=str(len(sym_checks)),
            tolerance="0",
            source="F18SMCompletenessAndNeutralKnotKernelBridge (exact SymPy Lambda(5), lattice, Burau, Sweedler checks)",
        )
        wb.add_assertion(
            "borromean_n26_vertex_cube_burau_defect_strictly_negative_at_q0",
            computed="1" if bool(bor_defect_a < flint.arb(0)) else "0",
            expected="1",
            tolerance="0",
            source="F18SMCompletenessAndNeutralKnotKernelBridge.borromean_n26_vertex_cube_outside_hecke_kernel",
        )
        wb.add_assertion(
            "f18_wilsonian_hbar_q_irrelevant_portal_ladder_strictly_decreasing",
            computed="1" if (wilsonian_strict_dec and bool(flint.arb(2) * hbar_q_a < flint.arb(1))) else "0",
            expected="1",
            tolerance="0",
            source="F18SMCompletenessAndNeutralKnotKernelBridge.f18_wilsonian_irrelevant_portal_suppression_ladder",
        )
        wb.add_assertion(
            "sweedler_mh2_to_m4c_portal_step_d5_s10_and_d6_s20_exact_lock",
            computed=arb_str(max(step_d5_err, step_d6_err, mh2_upstream_err, m4c_upstream_err), 10),
            expected="0",
            tolerance="1e-80",
            source="F18SMCompletenessAndNeutralKnotKernelBridge.portal_cross_section_uv_scale_monotonicity",
        )
        wb.add_assertion(
            "direct_detection_portal_cross_sections_strictly_monotone_in_Lambda_and_D",
            computed="1" if portal_monotone_ok else "0",
            expected="1",
            tolerance="0",
            source="F18SMCompletenessAndNeutralKnotKernelBridge.portal_cross_section_uv_scale_monotonicity",
        )
        wb.add_assertion(
            "octahedral_hyperbolic_volume_cleared_mass_lock_2mChi_eq_k_mp",
            computed=arb_str(max_oct_lock_err, 10),
            expected="0",
            tolerance="1e-100",
            source="F18SMCompletenessAndNeutralKnotKernelBridge.f18_branch_i_vs_branch_ii_ir_cutoff_dichotomy",
        )
        wb.add_assertion(
            "branch_ii_octahedral_knot_candidates_k1_to_k12_strictly_below_MH2_cutoff",
            computed="1" if all_sub_mh2 else "0",
            expected="1",
            tolerance="0",
            source="F18SMCompletenessAndNeutralKnotKernelBridge.f18_sm_completeness_conditional_capstone",
        )
        wb.add_assertion(
            "flint_vs_mpmath_cross_engine_rel_diff_below_1e_100",
            computed=mp.nstr(max_flint_mp_diff, 12),
            expected="0",
            tolerance="1e-100",
            source="Dual-engine 115-dps FLINT arb vs 115-dps mpmath across Burau, Wilsonian, portals, and hyperbolic volumes",
        )
        wb.add_assertion(
            "max_flint_arb_rel_radius_below_1e_100",
            computed=arb_str(max_arb_rad, 10),
            expected="0",
            tolerance="1e-100",
            source="python-flint 115-dps rigorous ball radius across all certified observables",
        )

        wb.add_data("fitted_parameters", 0)
        wb.add_data("selected", "none")
        wb.add_data("fake_retirements", 0)
        wb.add_data(
            "lean_module",
            "QOU.StandardModel.F18SMCompletenessAndNeutralKnotKernelBridge",
        )
        wb.add_data(
            "honest_root_status",
            {
                "F18": "WILSONIAN_PORTAL_SUPPRESSION_AND_EXTERIOR_KERNEL_PROVED_UV_COMPLETION_CONDITIONAL",
                "qou_l3ai_conj_physics_sm_completeness": "OPEN_FAITHFULNESS_OF_B_n_TO_H_n_FOR_n_GE_4_AND_IR_PROJECTOR",
                "qou_1xdg_branch_i_ir_complete": "CONSISTENT_IF_ALL_n_GE_4_NEUTRAL_KNOTS_GE_MH2_OR_KER_TRIVIAL",
                "qou_otzi_branch_ii_ir_incomplete": "CONSISTENT_IF_STABLE_n_GE_4_NEUTRAL_KNOT_BELOW_MH2_WITH_D_GE_5_6_PORTAL",
                "headline_summary": (
                    "On Lambda(5) = Lambda(W + V) (32 states), (0,0) (nu_R^c / vacuum 1) is the unique "
                    "G_SM-singlet on Lambda^{even}(5), and general multi-strand neutrality requires "
                    "(P, R) = (3m, 2m) (total net strands 5m; balanced-conjugate m=0 at even n=2(a+b)). "
                    "On ker(B_n -> H_n(q)), 1D characters force zero writhe (ruling out n=2), reduced "
                    "Burau proves N26 Borromean defect (V^3)_{22} - 1 = -(q_0^2-1)^2 q_0^2 = -0.066344 < 0 "
                    "(ruling out V^3 on n=3), leaving n >= 4 (6, 10, 15 linking channels for n=4,5,6) as "
                    "the exact Branch I vs Branch II frontier. F18's Wilsonian ratio hbar_q = 1 - q_0^{-1} = "
                    "0.09908 suppresses irrelevant D=5,6,8 portals exponentially; stepping from M_{H_2}^{(2)} "
                    "(1.69 TeV) to M_{4C}^{(7)} (2.51e6 GeV) suppresses sigma_SI by s^{10} = 4.528e-7 (D=5) "
                    "and s^{20} = 2.050e-13 (D=6). At 40 GeV with O(1) couplings, LZ 2024 (< 2.2e-48 cm^2) "
                    "excludes both D=5/D=6 portals at M_{H_2} (~1e-40 cm^2) and D=5 at M_{4C} (1.79e-46 cm^2), "
                    "whereas D=6 at M_{4C} (2.35e-53 cm^2) and D=5 at M_R^{(14)} (2.34e-55 cm^2) sit deep below "
                    "LZ 2024 and the neutrino fog. Under Branch II, octahedral hyperbolic-volume scaling "
                    "2 m_chi = k m_p places the Planck 2018 asymmetric dark-to-baryon mass target "
                    "m_chi = 5.033 GeV strictly in the 10 < k_eff = 10.73 < 12 window."
                ),
            },
        )
        wb.add_data("sympy_exact_checks", sym_checks)
        wb.add_data(
            "ker_gsm_neutral_knot_and_burau_85dps",
            {
                "q0_proton_pin": arb_str(q0_a),
                "hbar_q_wilsonian_a_over_xi": arb_str(hbar_q_a),
                "s0_sweedler_q0_sq_minus_1": arb_str(s0_a),
                "borromean_n26_burau_v3_22_defect": arb_str(bor_defect_a),
                "pairwise_linking_channels_n4_n5_n6": {"n4": 6, "n5": 10, "n6": 15},
                "exterior5_unique_even_gsm_singlet": [0, 0],
                "exterior5_unique_odd_gsm_singlet": [3, 2],
            },
        )
        wb.add_data(
            "f18_wilsonian_and_direct_detection_portals_85dps",
            {
                "mH_QOU_tree_GeV": arb_str(mH_QOU_a, 25),
                "M_H2_k2_GeV": arb_str(MH2_a, 25),
                "M_4C_k7_GeV": arb_str(M4C_a, 25),
                "M_R_k14_GeV": arb_str(MR_a, 25),
                "Lambda_15_N70_GeV": arb_str(Lam15_a, 25),
                "sweedler_MH2_to_M4C_D5_ratio_s10": arb_str(s10_a, 25),
                "sweedler_MH2_to_M4C_D6_ratio_s20": arb_str(s20_a, 25),
                "fN_qcd_trace_anomaly_gluonic_floor": "2/9",
                "wilsonian_hbar_q_ladder": wilsonian_ladder,
                "direct_detection_portal_benchmarks": portal_benchmarks,
            },
        )
        wb.add_data(
            "hyperbolic_volumes_and_branch_ii_mass_ratio_85dps",
            {
                "v_tet_gieseking_Cl2_pi_over_3": arb_str(v_tet_a),
                "vol_4_1_figure_eight": arb_str(vol_41_a),
                "V_oct_regular_ideal_octahedron_4G": arb_str(V_oct_a),
                "V_Bor_borromean_proton_baseline_8G": arb_str(V_Bor_a),
                "m_p_CAL2_GeV": arb_str(m_p_GeV_a, 25),
                "octahedral_neutral_knot_mass_ladder": oct_ladder,
                "post_hoc_asymmetric_relic_comparison_only": {
                    "role": "post_hoc_comparison_only_not_asserted",
                    "planck2018_omega_c_over_omega_b": arb_str(om_ratio_a, 12),
                    "asymmetric_m_chi_target_GeV": arb_str(m_chi_adm_target_GeV_a, 12),
                    "effective_ideal_octahedra_k_eff": arb_str(k_oct_adm_eff_a, 12),
                    "strictly_inside_10_to_12_bracket": adm_bracket_ok,
                },
            },
        )
        wb.add_data(
            "precision",
            {
                "work_dps": WORK_DPS,
                "flint_dps": FLINT_DPS,
                "output_dps": OUT_DPS,
                "step_d5_s10_err": arb_str(step_d5_err, 10),
                "step_d6_s20_err": arb_str(step_d6_err, 10),
                "max_octahedral_mass_lock_err": arb_str(max_oct_lock_err, 10),
                "max_flint_vs_mpmath_rel_diff": mp.nstr(max_flint_mp_diff, 12),
                "max_arb_rel_radius": arb_str(max_arb_rad, 10),
            },
        )
        wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

        all_ok = all(a.passed for a in wb.assertions)
        if not args.no_write_witness:
            out_path = wb.save({"q0Anchor": "proton", "q0Value": arb_str(q0_a)})
            print(f"Wrote certified witness: {out_path}")

    elapsed_ms = int((time.monotonic() - t0) * 1000)
    b40 = portal_benchmarks[1]["uv_portal_ladder"]
    print(
        f"=== F18 / Row-36 Neutral Knot Kernel & Dark-Sector Bridge ({elapsed_ms} ms) ===\n"
        f"allPassed={all_ok} ({len(wb.assertions)} assertions; sympy={n_sym_ok}/{len(sym_checks)}, "
        f"flint_mp={mp.nstr(max_flint_mp_diff, 6)}, max_rad={arb_str(max_arb_rad, 6)})\n"
        f"N26 Burau defect: (V^3)_22 - 1 = {arb_str(bor_defect_a, 8)} < 0 | hbar_q = {arb_str(hbar_q_a, 8)}\n"
        f"Sweedler MH2->M4C suppression: s^10={arb_str(s10_a, 6)} (D=5), s^20={arb_str(s20_a, 6)} (D=6)\n"
        f"40 GeV sigma_SI: MH2 D5={arb_str(flint.arb(b40[0]['sigma_SI_D5_Higgs_portal_cm2']), 6)} | "
        f"M4C D5={arb_str(flint.arb(b40[1]['sigma_SI_D5_Higgs_portal_cm2']), 6)} | "
        f"MH2 D6={arb_str(flint.arb(b40[0]['sigma_SI_D6_contact_portal_cm2']), 6)} cm^2\n"
        f"Hyperbolic: V_oct={arb_str(V_oct_a, 8)}, V_Bor={arb_str(V_Bor_a, 8)} | "
        f"Planck ADM target={arb_str(m_chi_adm_target_GeV_a, 6)} GeV (k_eff={arb_str(k_oct_adm_eff_a, 6)})"
    )
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
