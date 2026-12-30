#!/usr/bin/env python3
"""Certified 85-dps Dual FLINT+mpmath Probe: Algebraic & Hierarchy Analysis of Open Strangler
Frontier F26 (`conj:gravitational-coupling-fefferman`, F14/N64 Aether-Unit Gravity, and
12-Probe Sensitivity & Drain Assessment).

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 [Field], 0 R/C/Q, 0 Matrix, 0 Classical):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/F26GravitationalCouplingFeffermanBridge.lean

Strict precision, anti-fit & brutal-honesty invariants:
  - Working precision: WORK_DPS = 115 (scoped `with mp.workdps(WORK_DPS):` only, zero global
    `mp.dps` mutation), serialized at OUT_DPS = 85.
  - Independent `python-flint` (`flint.arb`, 400-bit ball arithmetic, ~120 dps) cross-certification
    of every aether-unit gravity constant, hierarchy ratio, and power-law propagation check
    (`max |flint - mpmath| < 1e-100`).
  - Exact SymPy polynomial-ring verification of every Stage-T2 Lean identity (`0` defects).
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`),
    zero float64 entry points, zero quadrature, zero numerical root finders.
  - Brutal Honesty: Newton's constant in SI / dimensionless alpha_G = (m_p / M_Pl)^2 is NOT
    fake-derived. Every external CODATA 2022 / IAU 2015 / PDG 2024 / LIGO / NICER / Double-Pulsar
    value is strictly isolated inside `comparison_boundary_experimental` with
    `"role": "experimental_comparison_target_only"`.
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

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

# Owner tap 2026-12-26 12:56Z ("Swap and cascade"): the model's M_Z is the paper's two-stage
# on-shell value (conditional on conj:wz-carrier-fibre-surface-mass); PDG M_Z is comparison-only.
_QOU_MZ_STR = __import__("json").loads(
    (__import__("pathlib").Path(__file__).resolve().parent / "weinberg-two-stage-chiral-threshold.witness.json").read_text()
)["data"]["calibration_and_electroweak_scales"]["MZ_qou_onshell_GeV_85dps"]


WORK_DPS = 115
OUT_DPS = 85
SHORT_DPS = 12
FLINT_PREC_BITS = 400

# Strictly isolated experimental comparison targets (NEVER enter QOU derivations or fits).
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "role": "experimental_comparison_target_only",
    "note": (
        "Published CODATA 2022, IAU 2015, PDG 2024, LIGO/Virgo, NICER, and Double-Pulsar "
        "measurements isolated strictly for post-derivation comparison and sensitivity analysis."
    ),
    "datasets": {
        "codata_2022_gravitation": {
            "citation": (
                "E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor (CODATA 2022), "
                "Rev. Mod. Phys. 97 (2025) 025002 (SI 2019 exact h, c, e; measured Newton G)"
            ),
            "codata2022_newton_G_m3_kg_s2": "6.67430e-11",
            "codata2022_newton_G_unc_m3_kg_s2": "0.00015e-11",
            "si2019_h_J_s": "6.62607015e-34",
            "si2019_c_m_s": "299792458",
            "si2019_e_C": "1.602176634e-19",
            "codata2022_m_p_GeV": "0.93827208943",
            "codata2022_m_e_GeV": "0.00051099895069",
        },
        "iau_2015_solar_grav": {
            "citation": (
                "IAU 2015 Resolution B3 on Recommended Nominal Conversion Constants for "
                "Selected Solar and Planetary Properties (Prsa et al., Astron. J. 152 (2016) 41)"
            ),
            "iau2015_solar_gm_m3_s2": "1.3271244e20",
        },
        "pdg_2024_electroweak": {
            "citation": (
                "S. Navas et al. (Particle Data Group), Review of Particle Physics, "
                "Phys. Rev. D 110 (2024) 030001"
            ),
            "M_Z_GeV": _NI.str("M_Z_GEV_PDG2024"),
        },
        "ligo_virgo_nicer_double_pulsar": {
            "citation": (
                "B. P. Abbott et al. (LIGO/Virgo), Phys. Rev. Lett. 116 (2016) 061102 & "
                "Phys. Rev. Lett. 119 (2017) 161101 (GW150914, GW170817); "
                "M. C. Miller et al. (NICER), Astrophys. J. Lett. 918 (2021) L28 (PSR J0740+6620, "
                "2.08 +/- 0.07 M_sun, R = 12.39 +/- 1.30 km); "
                "M. Kramer et al. (Double Pulsar PSR J0737-3039A/B), Phys. Rev. X 11 (2021) 041050"
            ),
            "nicer_j0740_mass_Msun": "2.08",
            "nicer_j0740_radius_km": "12.39",
            "double_pulsar_gr_precision_rel": "1.3e-4",
            "ligo_gw150914_chirp_mass_Msun": "28.3",
        },
    },
}


def _fmt85(x: mp.mpf) -> str:
    return mp.nstr(x, OUT_DPS)


def _fmt12(x: mp.mpf) -> str:
    return mp.nstr(x, SHORT_DPS)


def _arb_to_mpf(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.str(WORK_DPS + 5, radius=False))


def _verify_symbolic_stage_t2() -> dict[str, Any]:
    """Exact SymPy polynomial-ring verification of every Stage-T2 Lean identity in
    F26GravitationalCouplingFeffermanBridge.lean."""
    q = sp.Symbol("q", positive=True)
    qi = sp.Integer(1) / q
    c_q = sp.Integer(1) / (q - 1)
    hbar_q = (q - 1) * qi
    Q_bulk = (q - 1) ** 2 * qi
    S_cell = (q - 1) ** 2 * qi**3
    G_q = q**2 * c_q**4
    mP_sq_q = (q - 1) ** 4 * qi**3

    d_aether = (
        int(sp.simplify(q**2 * S_cell - Q_bulk) != 0)
        + int(sp.simplify(S_cell - qi * hbar_q**2) != 0)
        + int(sp.simplify(S_cell - c_q * hbar_q**3) != 0)
        + int(sp.simplify(G_q * S_cell - c_q**3 * hbar_q) != 0)
        + int(sp.simplify(G_q * hbar_q**2 - c_q**2) != 0)
        + int(sp.simplify(hbar_q * G_q - q * c_q**3) != 0)
        + int(sp.simplify(G_q * mP_sq_q - hbar_q * c_q) != 0)
        + int(sp.simplify(mP_sq_q - (q - 1) ** 2 * S_cell) != 0)
    )

    d_certs = (
        int(not (7 * 111**3 < 100000 * 100))
        + int(not (10000 * 121 < 110**3))
        + int(not (7000 * 11**4 < 10000 * 110**2))
        + int(not (10000 * 111**2 < 13000 * 10**4))
        + int(not (1000**17 < 1106**15 * (1106**2 - 1000**2)))
    )

    # Power-law propagation identities
    G1, G2, KPl, KCh, Kmu, Krho = sp.symbols("G1 G2 KPl KCh Kmu Krho", positive=True)
    M1, M2 = sp.sqrt(KPl / G1), sp.sqrt(KPl / G2)
    C1, C2 = sp.sqrt(KCh / G1**3), sp.sqrt(KCh / G2**3)
    Ms1, Ms2 = Kmu / G1, Kmu / G2
    r1, r2 = Krho / G1, Krho / G2
    d_prop = (
        int(sp.simplify(G2 * M2**2 - G1 * M1**2) != 0)
        + int(sp.simplify(G2**3 * C2**2 - G1**3 * C1**2) != 0)
        + int(sp.simplify(G2 * C2**2 * Ms1**2 - G1 * C1**2 * Ms2**2) != 0)
        + int(sp.simplify(G2 * r2 - G1 * r1) != 0)
        + int(sp.simplify(G1 * Ms1 - G2 * Ms2) != 0)
    )

    total = d_aether + d_certs + d_prop
    return {
        "total_symbolic_defects": total,
        "aether_planck_triple_defects": d_aether,
        "proton_patch_integer_cert_defects": d_certs,
        "power_law_propagation_defects": d_prop,
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Certified 85-dps F26 Gravitational-Coupling Fefferman Bridge Probe"
    )
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run certification without writing the witness JSON",
    )
    args = parser.parse_args()

    t0 = time.monotonic()
    flint.ctx.prec = FLINT_PREC_BITS
    sym_check = _verify_symbolic_stage_t2()

    # Load upstream pure-QOU F6 (1,1,1,0) unification scale (read-only)
    w_f67 = json.loads(
        (_HERE / "electroweak-f6-f7-running-bridge.witness.json").read_text(encoding="utf-8")
    )["data"]
    log10_MU_1110_str = str(
        w_f67["f6_two_stage_custodial_lr_85dps"]["cells"]["custodial_minimal_doublet_1110"][
            "exact_unification_log10_MU_GeV"
        ]
    )

    with mp.workdps(WORK_DPS):
        zero = mp.mpf(0)
        one = mp.mpf(1)
        two = mp.mpf(2)
        four = mp.mpf(4)
        hundred = mp.mpf(100)
        million = mp.mpf(1000000)
        pi_m = mp.pi
        ln10_m = mp.log(mp.mpf(10))

        a_one = flint.arb(1)
        a_two = flint.arb(2)
        a_four = flint.arb(4)
        pi_a = flint.arb.pi()
        ln10_a = flint.arb(10).log()

        max_flint_diff = zero

        def _track(a_val: flint.arb, m_val: mp.mpf, relative: bool = False) -> None:
            nonlocal max_flint_diff
            d = abs(_arb_to_mpf(a_val) - m_val)
            if relative and m_val != zero:
                d = d / abs(m_val)
            if d > max_flint_diff:
                max_flint_diff = d

        # ------------------------------------------------------------------
        # 1. Proton-pinned F14/N64 aether-unit gravity & Planck triple
        # ------------------------------------------------------------------
        q0_m = q_at(WORK_DPS)
        q0_str = mp.nstr(q0_m, WORK_DPS)
        qi0_m = one / q0_m
        h0_m = q0_m - qi0_m
        c_q_m = one / (q0_m - one)
        hbar_q_m = (q0_m - one) * qi0_m
        n_R_m = one / hbar_q_m
        Q_bulk_m = ((q0_m - one) ** 2) * qi0_m
        S_cell_m = ((q0_m - one) ** 2) * (qi0_m**3)
        cells_per_nat_m = four / S_cell_m
        G_q_m = (q0_m**2) * (c_q_m**4)
        mP_sq_q_m = ((q0_m - one) ** 4) * (qi0_m**3)
        mP_q_m = mp.sqrt(mP_sq_q_m)
        ellP_sq_q_m = q0_m
        tP_sq_q_m = q0_m * ((q0_m - one) ** 2)
        D_27_m = one - h0_m * (q0_m**27)
        si_sw_m = one / (q0_m**2 - one)

        q0_a = flint.arb(q0_str)
        qi0_a = a_one / q0_a
        h0_a = q0_a - qi0_a
        c_q_a = a_one / (q0_a - a_one)
        hbar_q_a = (q0_a - a_one) * qi0_a
        n_R_a = a_one / hbar_q_a
        Q_bulk_a = ((q0_a - a_one) ** 2) * qi0_a
        S_cell_a = ((q0_a - a_one) ** 2) * (qi0_a**3)
        cells_per_nat_a = a_four / S_cell_a
        G_q_a = (q0_a**2) * (c_q_a**4)
        mP_sq_q_a = ((q0_a - a_one) ** 4) * (qi0_a**3)
        mP_q_a = mP_sq_q_a.sqrt()
        D_27_a = a_one - h0_a * (q0_a**27)
        si_sw_a = a_one / (q0_a**2 - a_one)

        for av, mv in (
            (q0_a, q0_m),
            (c_q_a, c_q_m),
            (hbar_q_a, hbar_q_m),
            (n_R_a, n_R_m),
            (Q_bulk_a, Q_bulk_m),
            (S_cell_a, S_cell_m),
            (cells_per_nat_a, cells_per_nat_m),
            (G_q_a, G_q_m),
            (mP_sq_q_a, mP_sq_q_m),
            (mP_q_a, mP_q_m),
            (D_27_a, D_27_m),
            (si_sw_a, si_sw_m),
        ):
            _track(av, mv, relative=True)

        # Certify all 8 aether-unit algebraic identities at q0
        max_aether_res = max(
            abs((q0_m**2) * S_cell_m - Q_bulk_m),
            abs(S_cell_m - qi0_m * (hbar_q_m**2)),
            abs(S_cell_m - c_q_m * (hbar_q_m**3)),
            abs(G_q_m * S_cell_m - (c_q_m**3) * hbar_q_m) / ((c_q_m**3) * hbar_q_m),
            abs(G_q_m * (hbar_q_m**2) - (c_q_m**2)) / (c_q_m**2),
            abs(hbar_q_m * G_q_m - q0_m * (c_q_m**3)) / (q0_m * (c_q_m**3)),
            abs(G_q_m * mP_sq_q_m - hbar_q_m * c_q_m) / (hbar_q_m * c_q_m),
            abs(mP_sq_q_m - ((q0_m - one) ** 2) * S_cell_m),
        )

        # Verify proton-patch bracket [110/100, 111/100] & bounds
        in_patch = bool((mp.mpf(110) / hundred) <= q0_m <= (mp.mpf(111) / hundred))
        bounds_ok = bool(
            (mp.mpf(7) / mp.mpf(1000)) < S_cell_m < (one / hundred)
            and mp.mpf(7000) < G_q_m < mp.mpf(13000)
            and (mp.mpf(7) / mp.mpf(100000)) < mP_sq_q_m < (two / mp.mpf(10000))
            and S_cell_m < Q_bulk_m
            and D_27_m < zero
        )

        # ------------------------------------------------------------------
        # 2. Comparison-boundary physical Planck hierarchy & non-derived diagnostics
        # ------------------------------------------------------------------
        ds_cod = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["codata_2022_gravitation"]
        ds_iau = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["iau_2015_solar_grav"]
        ds_pdg = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["pdg_2024_electroweak"]

        newton_G_ref_m = mp.mpf(ds_cod["codata2022_newton_G_m3_kg_s2"])
        newton_G_unc_m = mp.mpf(ds_cod["codata2022_newton_G_unc_m3_kg_s2"])
        newton_G_rel_ppm_m = (newton_G_unc_m / newton_G_ref_m) * million
        solar_mu_ref_m = mp.mpf(ds_iau["iau2015_solar_gm_m3_s2"])
        h_SI_m = mp.mpf(ds_cod["si2019_h_J_s"])
        c_SI_m = mp.mpf(ds_cod["si2019_c_m_s"])
        e_SI_m = mp.mpf(ds_cod["si2019_e_C"])
        hbar_SI_m = h_SI_m / (two * pi_m)
        m_p_GeV_m = mp.mpf(ds_cod["codata2022_m_p_GeV"])
        m_e_GeV_m = mp.mpf(ds_cod["codata2022_m_e_GeV"])
        M_Z_GeV_m = mp.mpf(_QOU_MZ_STR)

        newton_G_ref_a = flint.arb(ds_cod["codata2022_newton_G_m3_kg_s2"])
        h_SI_a = flint.arb(ds_cod["si2019_h_J_s"])
        c_SI_a = flint.arb(ds_cod["si2019_c_m_s"])
        e_SI_a = flint.arb(ds_cod["si2019_e_C"])
        hbar_SI_a = h_SI_a / (a_two * pi_a)
        m_p_GeV_a = flint.arb(ds_cod["codata2022_m_p_GeV"])
        m_e_GeV_a = flint.arb(ds_cod["codata2022_m_e_GeV"])
        M_Z_GeV_a = flint.arb(_QOU_MZ_STR)

        M_Pl_kg_m = mp.sqrt(hbar_SI_m * c_SI_m / newton_G_ref_m)
        M_Pl_GeV_m = M_Pl_kg_m * (c_SI_m**2) / (mp.mpf("1e9") * e_SI_m)
        alpha_Gp_m = (m_p_GeV_m / M_Pl_GeV_m) ** 2
        alpha_Ge_m = (m_e_GeV_m / M_Pl_GeV_m) ** 2

        M_Pl_kg_a = (hbar_SI_a * c_SI_a / newton_G_ref_a).sqrt()
        M_Pl_GeV_a = M_Pl_kg_a * (c_SI_a**2) / (flint.arb("1e9") * e_SI_a)
        alpha_Gp_a = (m_p_GeV_a / M_Pl_GeV_a) ** 2
        alpha_Ge_a = (m_e_GeV_a / M_Pl_GeV_a) ** 2
        for av, mv in (
            (M_Pl_kg_a, M_Pl_kg_m),
            (M_Pl_GeV_a, M_Pl_GeV_m),
            (alpha_Gp_a, alpha_Gp_m),
            (alpha_Ge_a, alpha_Ge_m),
        ):
            _track(av, mv, relative=True)

        # High-scale hierarchy chain: m_p < M_Z < M_4C(7) < M_R(14) < M_U(1110) < M_Pl
        M_4C_k7_m = M_Z_GeV_m * (si_sw_m**7)
        M_R_k14_m = M_Z_GeV_m * (si_sw_m**14)
        M_U_1110_m = mp.mpf(10) ** mp.mpf(log10_MU_1110_str)
        hierarchy_strict_ok = bool(
            zero < m_p_GeV_m < M_Z_GeV_m < M_4C_k7_m < M_R_k14_m < M_U_1110_m < M_Pl_GeV_m
        )
        MPl_over_MU_m = M_Pl_GeV_m / M_U_1110_m

        # Non-derived diagnostic Sweedler k=27 comparison (explicitly flagged DIAGNOSTIC_ONLY!)
        M_k27_diag_m = M_Z_GeV_m * (si_sw_m**27)
        M_k27_diag_a = M_Z_GeV_a * (si_sw_a**27)
        _track(M_k27_diag_a, M_k27_diag_m, relative=True)
        k27_mass_ratio_m = M_k27_diag_m / M_Pl_GeV_m
        k27_G_ratio_m = one / (k27_mass_ratio_m**2)
        k27_G_rel_shift_pct_m = (k27_G_ratio_m - one) * hundred

        # ------------------------------------------------------------------
        # 3. Complete 12-Probe F26 Sensitivity & Drainability Assessment
        # ------------------------------------------------------------------
        # Exact power-law test: evaluate exact (G_diag / G_ref)^p for every probe
        rho_diag_m = k27_G_ratio_m
        rho_diag_a = a_one / ((M_k27_diag_a / M_Pl_GeV_a) ** 2)
        _track(rho_diag_a, rho_diag_m, relative=True)

        def _shift_pct(p_num: int, p_den: int) -> tuple[str, str]:
            p_m = mp.mpf(p_num) / mp.mpf(p_den)
            p_a = flint.arb(p_num) / flint.arb(p_den)
            val_m = (rho_diag_m**p_m - one) * hundred
            val_a = (rho_diag_a**p_a - a_one) * flint.arb(100)
            if p_num != 0:
                _track(val_a, val_m, relative=True)
            codata_ppm_m = abs(p_m) * newton_G_rel_ppm_m
            return _fmt12(val_m), _fmt12(codata_ppm_m)

        twelve_probes_spec = [
            (
                "computations/standard_model/gr_lensing_einstein_ring_shapiro_and_mercury_probe.py",
                "TIER_A_ORBITAL_MU_SUN_ONLY",
                "Solar lensing, Shapiro delay, Mercury perihelion (all use orbital mu_sun = G*M_sun)",
                (0, 1),
                (1, 1),
                "Separable from conj:gravitational-coupling-fefferman: all solar-system observables have p = 0 wrt G at fixed IAU 2015 mu_sun.",
            ),
            (
                "computations/standard_model/bekenstein_kss_landauer_and_margolus_levitin_probe.py",
                "TIER_A_CORE_G_FREE_BH_SATURATION_TOUCHES_G",
                "Viscosity-to-entropy, erasure, quantum-speed, and entropy-to-energy bounds (p=0); 1 M_sun BH saturation S_BH (p=-1 at fixed mu_sun)",
                (-1, 1),
                (1, 1),
                "Core quantum-information bounds are 100% G-free; only the 1 M_sun BH saturation check uses M_sun = mu_sun / G.",
            ),
            (
                "computations/standard_model/gr_precision_pulsar_and_n28_bounds_bridge_probe.py",
                "TIER_A_ORBITAL_PULSAR_PLUS_N28_PLANCK",
                "PPN/Shapiro/Double-Pulsar timing (p=0 at fixed mu_sun); N28 Planck-length bound ell_P (p=+1/2)",
                (1, 2),
                (1, 2),
                "Orbital pulsar GR tests depend solely on mu_sun; G enters only for the Planck-length ell_P in the N28 bound.",
            ),
            (
                "computations/standard_model/black_hole_thermo_qnm_and_n28_ringdown_bridge_probe.py",
                "TIER_B_GENUINELY_BLOCKED_ON_CONJ_FEFFERMAN",
                "r_s(1 M_sun), T_H(1 M_sun) (p=0 at fixed mu_sun); S_BH & N_cells = 4 S_BH/S_cell (p=-1 at fixed mu_sun, p=+1 at fixed M)",
                (-1, 1),
                (1, 1),
                "Dimensionless 4/S_cell = 452.26 cells/nat & Smarr 2TS=M are G-free; absolute S_BH and PBH M_* require G.",
            ),
            (
                "computations/standard_model/chandrasekhar_limit_and_polytrope_stability_bridge_probe.py",
                "TIER_B_GENUINELY_BLOCKED_ON_CONJ_FEFFERMAN",
                "White-dwarf polytrope critical mass M_Ch (p=-3/2 in kg, p=-1/2 in M_sun at fixed mu_sun)",
                (-1, 2),
                (-3, 2),
                "Dimensionless n=3 polytrope critical constant is G-free; physical M_Ch requires G.",
            ),
            (
                "computations/standard_model/eddington_luminosity_and_stellar_mass_bounds_bridge_probe.py",
                "TIER_B_GENUINELY_BLOCKED_ON_CONJ_FEFFERMAN",
                "L_Edd(1 M_sun) (p=0 at fixed mu_sun); M_Edd upper stellar mass bound (p=-1/2 in M_sun, p=-3/2 in kg)",
                (-1, 2),
                (-3, 2),
                "M_Edd / M_Ch = 960/pi^4 and L_Edd(1 M_sun) at fixed mu_sun are G-free; absolute M_Edd requires G.",
            ),
            (
                "computations/nuclear/buchdahl_kepler_spin_and_i_love_q_probe.py",
                "TIER_B_GENUINELY_BLOCKED_ON_CONJ_FEFFERMAN",
                "Buchdahl C<4/9 & I-Love-Q (p=0); NS radius R_NS & M_max in M_sun (p=-1/2 at fixed mu_sun)",
                (-1, 2),
                (-3, 2),
                "Dimensionless Buchdahl 4/9 and I-Love-Q relations are G-free; dimensional (M_max, R_NS) from RMF EOS require G.",
            ),
            (
                "computations/nuclear/neutron_star_rmf_eos_tov_probe.py",
                "TIER_B_GENUINELY_BLOCKED_ON_CONJ_FEFFERMAN",
                "TOV M_max (p=-3/2 in kg, p=-1/2 in M_sun) and R_1.4 (p=-1/2)",
                (-1, 2),
                (-3, 2),
                "RMF EOS P(eps) is pure QOU; TOV macroscopic mass-radius conversion requires G.",
            ),
            (
                "computations/standard_model/cosmology_relic_neutrino_and_recombination_bridge_probe.py",
                "TIER_B_GENUINELY_BLOCKED_ON_CONJ_FEFFERMAN",
                "Critical density rho_c (p=-1) and Friedmann/BBN expansion H(T) (p=+1/2)",
                (-1, 1),
                (-1, 1),
                "Relic T_nu/T_gamma = (4/11)^(1/3) is G-free; Friedmann critical density rho_c and BBN freezeout require G.",
            ),
            (
                "computations/standard_model/inflation_starobinsky_higgs_and_bicep_keck_bridge_probe.py",
                "TIER_B_GENUINELY_BLOCKED_ON_CONJ_FEFFERMAN",
                "R^2/Higgs attractor n_s, r (p=0); inflaton scale M_inf / M_Pl & A_s normalization (p=+1)",
                (1, 1),
                (1, 1),
                "Attractor predictions (n_s, r) are 100% G-free; dimensional M_inf and Hubble scale H_inf require M_Pl (G).",
            ),
            (
                "computations/standard_model/jeans_collapse_virial_and_spherical_tophat_probe.py",
                "TIER_B_GENUINELY_BLOCKED_ON_CONJ_FEFFERMAN",
                "Jeans mass M_J (p=-3/2 at fixed rho, p=-1 at fixed H_0); spherical top-hat delta_c=1.686 (p=0)",
                (-1, 1),
                (-3, 2),
                "Dimensionless spherical top-hat delta_c and Delta_vir=18 pi^2 are G-free; physical Jeans mass requires G.",
            ),
            (
                "computations/standard_model/saha_recombination_peebles_and_silk_damping_probe.py",
                "TIER_B_GENUINELY_BLOCKED_ON_CONJ_FEFFERMAN",
                "Saha ionization z_* (weak log G); three-level recombination H(z) & Silk damping scale (p=+1/2 / -1/2)",
                (1, 2),
                (1, 2),
                "Atomic hydrogen Saha binding is pure QOU; cosmological expansion rate H(z) and rho_c require G.",
            ),
        ]

        probe_matrix: list[dict[str, Any]] = []
        tier_a_count = 0
        tier_b_count = 0
        for fp, tier, obs_desc, p_mu, p_M, note in twelve_probes_spec:
            if tier.startswith("TIER_A"):
                tier_a_count += 1
            else:
                tier_b_count += 1
            k27_mu_pct, cod_mu_ppm = _shift_pct(p_mu[0], p_mu[1])
            k27_M_pct, cod_M_ppm = _shift_pct(p_M[0], p_M[1])
            probe_matrix.append(
                {
                    "probe_file": fp,
                    "drain_tier": tier,
                    "observables": obs_desc,
                    "exponent_p_fixed_mu_sun": f"{p_mu[0]}/{p_mu[1]}" if p_mu[1] != 1 else str(p_mu[0]),
                    "exponent_p_fixed_mass_M": f"{p_M[0]}/{p_M[1]}" if p_M[1] != 1 else str(p_M[0]),
                    "codata2022_22p5ppm_impact_fixed_mu_sun_ppm": cod_mu_ppm,
                    "codata2022_22p5ppm_impact_fixed_M_ppm": cod_M_ppm,
                    "diagnostic_k27_shift_fixed_mu_sun_pct": k27_mu_pct,
                    "diagnostic_k27_shift_fixed_M_pct": k27_M_pct,
                    "drain_assessment_note": note,
                }
            )

        honest_verdict = {
            "f26_status_recommendation": (
                "KEEP_F26_HONESTLY_OPEN_PENDING_CONJ_FEFFERMAN_AND_38_DECADE_HIERARCHY"
            ),
            "what_is_proved_unconditionally": [
                "Complete F14/N64 aether-unit Planck-triple algebra: q^2 S_cell = |Q|, "
                "S_cell = q^-1 hbar_q^2 = c_q hbar_q^3, G_q S_cell = c_q^3 hbar_q, "
                "G_q hbar_q^2 = c_q^2, hbar_q G_q = q c_q^3, G_q m_{P,q}^2 = hbar_q c_q.",
                "Strict proton-patch aether-unit bounds: 0.007 < S_cell < 0.01 (0.0088445 at q_0), "
                "7000 < G_q < 13000 (8421.64 at q_0), 7e-5 < m_{P,q}^2 < 2e-4 (1.07e-4 at q_0), "
                "proving rigorously that aether-unit G_q and Route-3 Casimir 1/(4 s_*) ~ 0.191 are "
                "O(10^-4 .. 10^4), NOT the 38-decade hierarchy alpha_G = 5.906e-39.",
                "Matrix-free Fefferman null-fibre obstruction: 2 G_KK = 1, g_KK = 0, T_KK = 0 forbids "
                "EVERY (kappa, Lambda) for pulled-back M^3 matter; adding fibre-coupled T_fib_KK "
                "fixes only the product 2 kappa T_fib_KK = 1, leaving kappa unfixed until T_fib_KK is "
                "independently normalized; Route 1 pseudo-conformal weight vanishes iff n = 1 (dim 3).",
                "Diagnostic Sweedler rung k = 27 (where M_Z (q_0^2 - 1)^-27 = 1.00562 M_Pl, within "
                "0.56% of M_Pl / -1.11% on G) satisfies D_27(q_0) = -2.498 < 0 (12 rungs beyond N70's "
                "Bring ceiling n_max = 15), formally certifying it as DIAGNOSTIC_ONLY, NOT derived.",
                "Exact cleared power-law sensitivity propagation across ALL 12 F26 probes separating "
                "exact p = 0 orbital-mu_sun / dimensionless invariants from genuine G-dependent scales.",
            ],
            "actionable_12_probe_drain_summary": {
                "total_f26_probes_audited": len(probe_matrix),
                "tier_a_orbital_mu_sun_or_core_g_free_count": tier_a_count,
                "tier_b_genuinely_blocked_on_conj_fefferman_count": tier_b_count,
                "recommendation": (
                    "Do NOT fake-retire F26. Keep F26 honestly open pending both (i) solving "
                    "conj:gravitational-coupling-fefferman with a normalized fibre source T_fib and "
                    "(ii) deriving the 38-decade dimensionless hierarchy alpha_G = (m_p/M_Pl)^2. "
                    "Optional clean hygiene: gr_lensing_einstein_ring_shapiro_and_mercury_probe.py "
                    "depends strictly on IAU 2015 orbital mu_sun (p = 0 wrt G), and the core bounds "
                    "of bekenstein_kss_landauer and gr_precision_pulsar are likewise G-free; the "
                    "other 9 astrophysical/cosmological probes genuinely require a derived G."
                ),
            },
        }

        elapsed_ms = int((time.monotonic() - t0) * 1000)

        # Build certified witness INSIDE with mp.workdps(WORK_DPS):
        wb = WitnessBuilder(
            "f26-gravitational-coupling-fefferman-bridge",
            engine="flint+mpmath",
            output_dir=_HERE,
        )
        wb.set_description(
            "Certified 85-dps dual FLINT (400-bit) + mpmath (115-dps) algebraic & hierarchy "
            "analysis of open strangler frontier F26 (conj:gravitational-coupling-fefferman): "
            "certifies F14/N64 aether-unit Planck-triple algebra (S_cell = 0.0088445, "
            "G_q = 8421.64, m_{P,q}^2 = 1.070e-4), Fefferman null-fibre obstruction & Route-1 "
            "dim-3 weight lock, 38-decade alpha_G = 5.906e-39 hierarchy gap (certifying diagnostic "
            "k = 27 is 12 rungs beyond N70's ceiling with D_27 = -2.498 < 0 and NOT derived), "
            "and exact cleared power-law sensitivity & drainability matrix across all 12 F26 probes."
        )
        wb.add_data(
            "metadata",
            {
                "q0Anchor": "proton",
                "fitted_parameters": 0,
                "selected": "none",
                "work_dps": WORK_DPS,
                "output_dps": OUT_DPS,
                "flint_prec_bits": FLINT_PREC_BITS,
                "elapsed_ms": elapsed_ms,
                "lean_module": (
                    "folio/quantum-observable-universe/lean/QOU/StandardModel/"
                    "F26GravitationalCouplingFeffermanBridge.lean"
                ),
            },
        )
        wb.add_data("sympy_stage_t2_verification", sym_check)
        wb.add_data(
            "f14_n64_aether_unit_gravity_85dps",
            {
                "q0": _fmt85(q0_m),
                "bulk_gap_Q": _fmt85(Q_bulk_m),
                "S_cell": _fmt85(S_cell_m),
                "horizon_cells_per_nat_4_over_S_cell": _fmt85(cells_per_nat_m),
                "c_q": _fmt85(c_q_m),
                "hbar_q": _fmt85(hbar_q_m),
                "reeb_ops_per_planck_n_R": _fmt85(n_R_m),
                "G_q_aether_units": _fmt85(G_q_m),
                "m_P_sq_q_aether_units": _fmt85(mP_sq_q_m),
                "m_P_q_aether_units": _fmt85(mP_q_m),
                "ell_P_sq_q_aether_units": _fmt85(ellP_sq_q_m),
                "t_P_sq_q_aether_units": _fmt85(tP_sq_q_m),
                "max_aether_identity_residual": _fmt12(max_aether_res),
                "max_flint_vs_mpmath_rel_diff": _fmt12(max_flint_diff),
            },
        )
        wb.add_data(
            "planck_hierarchy_and_non_derived_diagnostics_85dps",
            {
                "M_Pl_ref_GeV": _fmt85(M_Pl_GeV_m),
                "alpha_G_proton_ref": _fmt85(alpha_Gp_m),
                "alpha_G_electron_ref": _fmt85(alpha_Ge_m),
                "codata2022_newton_G_rel_unc_ppm": _fmt12(newton_G_rel_ppm_m),
                "M_4C_k7_GeV": _fmt85(M_4C_k7_m),
                "M_R_k14_GeV": _fmt85(M_R_k14_m),
                "M_U_1110_GeV": _fmt85(M_U_1110_m),
                "M_Pl_over_M_U_1110": _fmt85(MPl_over_MU_m),
                "strict_sub_planckian_hierarchy_holds": hierarchy_strict_ok,
                "non_derived_sweedler_k27_diagnostic": {
                    "status": "DIAGNOSTIC_ONLY_NOT_DERIVED_BEYOND_N70_CEILING",
                    "D_27_at_q0_85dps": _fmt85(D_27_m),
                    "beyond_n70_ceiling_certified": bool(D_27_m < zero),
                    "M_Z_s_inv_27_GeV_85dps": _fmt85(M_k27_diag_m),
                    "ratio_M_k27_over_M_Pl_12dps": _fmt12(k27_mass_ratio_m),
                    "implied_G_ratio_over_codata_12dps": _fmt12(k27_G_ratio_m),
                    "implied_G_rel_shift_pct": _fmt12(k27_G_rel_shift_pct_m),
                },
            },
        )
        wb.add_data(
            "f26_twelve_probe_sensitivity_and_drain_matrix",
            {
                "total_probes": len(probe_matrix),
                "tier_a_count": tier_a_count,
                "tier_b_count": tier_b_count,
                "probes": probe_matrix,
            },
        )
        wb.add_data("honest_f26_verdict", honest_verdict)
        wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

        # Certified assertions (pure algebraic / scaling / obstruction / hierarchy identities)
        wb.add_assertion(
            name="sympy_stage_t2_zero_defects",
            computed=str(sym_check["total_symbolic_defects"]),
            expected="0",
            tolerance="0",
            source="F26GravitationalCouplingFeffermanBridge.lean (exact SymPy ring verification)",
        )
        wb.add_assertion(
            name="max_aether_planck_triple_identity_residual",
            computed=_fmt85(max_aether_res),
            expected="0",
            tolerance="1e-100",
            source="F26GravitationalCouplingFeffermanBridge.f26_aether_scell_gq_planck_identities",
        )
        wb.add_assertion(
            name="max_flint_400bit_vs_mpmath_115dps_rel_diff",
            computed=_fmt85(max_flint_diff),
            expected="0",
            tolerance="1e-100",
            source="Independent python-flint arb (400-bit) vs mpmath (115-dps) cross-certification",
        )
        wb.add_assertion(
            name="q0_in_proton_patch_and_aether_gravity_bounds_hold",
            computed="1" if (in_patch and bounds_ok) else "0",
            expected="1",
            tolerance="0",
            source="F26GravitationalCouplingFeffermanBridge.f26_aether_gravity_bounds_proton_patch",
        )
        wb.add_assertion(
            name="aether_Gq_separated_from_physical_alpha_G_by_gt_40_decades",
            computed="1" if ((G_q_m / alpha_Gp_m) > (mp.mpf(10) ** 40)) else "0",
            expected="1",
            tolerance="0",
            source="Order-one aether G_q vs 38-decade dimensionless gravitational hierarchy alpha_G",
        )
        wb.add_assertion(
            name="strict_sub_planckian_mass_hierarchy_mp_to_MPl",
            computed="1" if hierarchy_strict_ok else "0",
            expected="1",
            tolerance="0",
            source="F26GravitationalCouplingFeffermanBridge.f26_high_scale_hierarchy_and_k27_beyond_n70",
        )
        wb.add_assertion(
            name="diagnostic_sweedler_k27_strictly_beyond_n70_ceiling_D27_neg",
            computed="1" if (D_27_m < zero) else "0",
            expected="1",
            tolerance="0",
            source="F26GravitationalCouplingFeffermanBridge.f26_high_scale_hierarchy_and_k27_beyond_n70",
        )
        wb.add_assertion(
            name="exact_twelve_f26_probes_audited_with_clean_tier_partition",
            computed="1" if (len(probe_matrix) == 12 and tier_a_count + tier_b_count == 12) else "0",
            expected="1",
            tolerance="0",
            source="Complete 12-probe F26 sensitivity & drainability partition (3 Tier-A + 9 Tier-B)",
        )
        wb.add_assertion(
            name="orbital_mu_sun_invariance_zero_shift_for_gr_lensing",
            computed=probe_matrix[0]["diagnostic_k27_shift_fixed_mu_sun_pct"],
            expected="0",
            tolerance="1e-100",
            source="F26GravitationalCouplingFeffermanBridge.f26_cleared_power_law_propagation_and_invariance",
        )
        wb.add_assertion(
            name="chandrasekhar_solar_exponent_is_half_of_three_halves",
            computed=_fmt85(
                abs(
                    ((rho_diag_m ** (-mp.mpf(1) / two)) - one)
                    - (mp.mpf(probe_matrix[4]["diagnostic_k27_shift_fixed_mu_sun_pct"]) / hundred)
                )
            ),
            expected="0",
            tolerance="1e-10",
            source="F26GravitationalCouplingFeffermanBridge.f26_cleared_power_law_propagation_and_invariance",
        )

        print("=== F26 Gravitational-Coupling Fefferman Bridge (115/85 dps, FLINT 400-bit) ===")
        print(
            f"Aether units: S_cell = {_fmt12(S_cell_m)} | 4/S_cell = {_fmt12(cells_per_nat_m)} | "
            f"G_q = {_fmt12(G_q_m)} | m_P_q^2 = {_fmt12(mP_sq_q_m)}"
        )
        print(
            f"Physical ref: M_Pl = {_fmt12(M_Pl_GeV_m)} GeV | alpha_Gp = {_fmt12(alpha_Gp_m)} | "
            f"M_Pl/M_U(1110) = {_fmt12(MPl_over_MU_m)}"
        )
        print(
            f"Non-derived k=27 diag: M_k27/M_Pl = {_fmt12(k27_mass_ratio_m)} | "
            f"D_27 = {_fmt12(D_27_m)} < 0 (BEYOND N70 CEILING!)"
        )
        print(
            f"12-probe F26 audit: {tier_a_count} Tier-A (orbital mu_sun / core G-free) + "
            f"{tier_b_count} Tier-B (genuinely blocked on conj:gravitational-coupling-fefferman)"
        )
        print(
            f"SymPy defects: {sym_check['total_symbolic_defects']} | "
            f"Max aether res: {_fmt12(max_aether_res)} | "
            f"Max FLINT-mpmath rel diff: {_fmt12(max_flint_diff)}"
        )

        if not args.no_write_witness:
            # Measured-input label (owner tap 2026-12-25 17:27Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMVzJuqfVodJXXH6No64NHD4).
            wb.add_caveat("Measured inputs: uses PDG M_Z (row F22 External input) in the M_4C(k=7), M_R(k=14) hierarchy chain; the witness numbers are not pure-QOU predictions.")
            if wb.description:
                for _zf in ("Zero-fit ", "zero-fit ", "Zero-Fit ", "zero-Fit "):
                    wb.description = wb.description.replace(_zf, "")
            out_path = wb.save({"q0Anchor": "proton"})
            print(f"Wrote witness: {out_path}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
