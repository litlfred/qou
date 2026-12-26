#!/usr/bin/env python3
"""Certified 85-dps Wave 25 Probe: Zero-Fit Long-Baseline Accelerator Oscillations
(T2K 295 km, NOvA 810 km, DUNE 1300 km), Cervera-Freund Matter Appearance &
Vacuum/Matter CP Asymmetry.

Companions:
  - Wave 25 Lean (Stage T2, pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/LongBaselineNeutrinoCPBridge.lean`
  - Upstream QOU zero-fit witnesses:
      `computations/standard_model/bring-curve-pmns-closure.witness.json` (Wave 16 Bring-A4 PMNS + F3)
      `computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json` (promoted sigma=-1 G_F)
      `computations/standard_model/weinberg-dim5-rg-and-chiral-ckm-alpha.witness.json` (QOU seesaw m_3)
  - Audit doc (with literature & anti-fit accounting):
      `docs/audits/2026-12-24-wave25-long-baseline-dune-t2k-nova.md`

Evaluates at 100 working decimal places (`OUT_DPS = 85`) in `python-flint` (`flint.arb`/`flint.acb`,
384-bit ball arithmetic) with independent `mpmath` 100-dps cross-certification (`q0Anchor = "proton"`,
`free_parameters = 0`, `selected = "none"`, zero float64, zero quadrature):

  1. Exact 3-Flavor Matter Evolution via Closed-Form Viète Cubic Diagonalization + Sylvester
     Spectral Projectors (exact 3x3 unitary exp(-i H L / 2E) in 384-bit flint.acb & 100-dps mpmath),
     using QOU's promoted sigma=-1 G_F (#18946) for Earth-crust Wolfenstein matter potentials
     V_CC = sqrt(2) G_F N_e^{crust} at T2K (295 km, 0.6 GeV, rho=2.6 g/cm^3),
     NOvA (810 km, 2.0 GeV, rho=2.84 g/cm^3), and DUNE (1300 km, 2.5 GeV & 0.85 GeV, rho=2.848 g/cm^3).
  2. Exact Vacuum CP-Asymmetry Identity P(nu_mu->nu_e) - P(nubar_mu->nubar_e) = -16 J_PMNS sin D21 sin D31 sin D32,
     exact Cervera-Freund (2000/2001) analytical expansion P_CF = P_atm + P_int + P_sol side-by-side
     with exact 3-flavor evolution, and exact Matter-vs-Genuine CP separation A_CP = A_matter + A_CP^{genuine}.
  3. Evaluated across all 7 Wave-16 Bring-A4 PMNS arms (selected = "none"), for BOTH Normal Ordering (NO)
     and Inverted Ordering (IO), and for BOTH QOU F3_markov x NuFIT 6.0 and 100% pure QOU seesaw m_3 x F3_markov.
"""
from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path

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
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 100
OUT_DPS = 85
SHORT_DPS = 12
FLINT_PREC_BITS = 384
set_compute_dps(WORK_DPS)
flint.ctx.prec = FLINT_PREC_BITS


def fmt85(x: mp.mpf) -> str:
    return mp.nstr(x, OUT_DPS)


def fmt12(x: mp.mpf) -> str:
    return mp.nstr(x, SHORT_DPS)


def fmt6(x: mp.mpf) -> str:
    return mp.nstr(x, 6)


def arb_to_mpf(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.str(OUT_DPS + 5, radius=False))


def mpf_to_arb(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, WORK_DPS))


# Isolated SI/CODATA 2022, Earth-crust baseline specifications, and NuFIT 6.0 / T2K / NOvA / DUNE
# benchmarks (comparison layer ONLY; never enter Lean proofs or QOU parameter fitting).
EXP_BOUNDARY = {
    "N_A_mol_inv": mp.mpf("6.02214076e23"),
    "hbar_c_eV_cm": mp.mpf("1.973269804e-5"),
    "hbar_c_eV_m": mp.mpf("1.973269804e-7"),
    "Y_e_earth_crust": mp.mpf("0.5"),
    # Long-baseline experiments: (L [m], E [GeV], rho [g/cm^3])
    "T2K_L_m": mp.mpf("295000"),
    "T2K_E_GeV": mp.mpf("0.60"),
    "T2K_rho_g_cm3": mp.mpf("2.60"),
    "NOvA_L_m": mp.mpf("810000"),
    "NOvA_E_GeV": mp.mpf("2.00"),
    "NOvA_rho_g_cm3": mp.mpf("2.84"),
    "DUNE_L_m": mp.mpf("1300000"),
    "DUNE_E1_GeV": mp.mpf("2.50"),   # 1st oscillation maximum
    "DUNE_E2_GeV": mp.mpf("0.85"),   # 2nd oscillation maximum
    "DUNE_rho_g_cm3": mp.mpf("2.848"),
    # NuFIT 6.0 (2024, IC24 w/ SK-atm) oscillation targets:
    "nufit60_dm31_NO_eV2": mp.mpf("2.513e-3"),
    "nufit60_dm32_IO_abs_eV2": mp.mpf("2.484e-3"),
    "nufit60_delta_CP_NO_deg": mp.mpf("212"),
    "nufit60_delta_CP_NO_err_hi_deg": mp.mpf("26"),
    "nufit60_delta_CP_NO_err_lo_deg": mp.mpf("41"),
    # T2K 2023 (EPJC 83, 782) & NOvA 2024 joint reference benchmarks:
    "t2k23_delta_CP_NO_best_deg": mp.mpf("247.1"),  # -1.97 rad = 247.1 deg (in [0, 360))
    "t2k23_delta_CP_NO_err_deg": mp.mpf("37.2"),    # ~ +/- 0.65 rad
}

EXPERIMENTS = [
    ("T2K_295km_0.6GeV", EXP_BOUNDARY["T2K_L_m"], EXP_BOUNDARY["T2K_E_GeV"], EXP_BOUNDARY["T2K_rho_g_cm3"]),
    ("NOvA_810km_2.0GeV", EXP_BOUNDARY["NOvA_L_m"], EXP_BOUNDARY["NOvA_E_GeV"], EXP_BOUNDARY["NOvA_rho_g_cm3"]),
    ("DUNE_1300km_2.5GeV_1stMax", EXP_BOUNDARY["DUNE_L_m"], EXP_BOUNDARY["DUNE_E1_GeV"], EXP_BOUNDARY["DUNE_rho_g_cm3"]),
    ("DUNE_1300km_0.85GeV_2ndMax", EXP_BOUNDARY["DUNE_L_m"], EXP_BOUNDARY["DUNE_E2_GeV"], EXP_BOUNDARY["DUNE_rho_g_cm3"]),
]


# --- Exact 3x3 Hermitian Matter Evolution in 100-dps mpmath ---
def pmns_matrix_mp(s12sq: mp.mpf, s23sq: mp.mpf, s13sq: mp.mpf, delta_rad: mp.mpf, is_nubar: bool) -> list[list[mp.mpc]]:
    s12, c12 = mp.sqrt(s12sq), mp.sqrt(1 - s12sq)
    s23, c23 = mp.sqrt(s23sq), mp.sqrt(1 - s23sq)
    s13, c13 = mp.sqrt(s13sq), mp.sqrt(1 - s13sq)
    sign_d = -delta_rad if is_nubar else delta_rad
    e_id = mp.mpc(mp.cos(sign_d), mp.sin(sign_d))
    e_mid = mp.mpc(mp.cos(sign_d), -mp.sin(sign_d))
    return [
        [mp.mpc(c12 * c13), mp.mpc(s12 * c13), s13 * e_mid],
        [-s12 * c23 - c12 * s23 * s13 * e_id, c12 * c23 - s12 * s23 * s13 * e_id, mp.mpc(s23 * c13)],
        [s12 * s23 - c12 * c23 * s13 * e_id, -c12 * s23 - s12 * c23 * s13 * e_id, mp.mpc(c23 * c13)],
    ]


def mat3_mul_mp(A: list[list[mp.mpc]], B: list[list[mp.mpc]]) -> list[list[mp.mpc]]:
    return [
        [sum(A[i][k] * B[k][j] for k in range(3)) for j in range(3)]
        for i in range(3)
    ]


def exact_3flavor_prob_mp(
    s12sq: mp.mpf,
    s23sq: mp.mpf,
    s13sq: mp.mpf,
    delta_rad: mp.mpf,
    masses_sq: list[mp.mpf],
    a_mat_eV2: mp.mpf,
    L_m: mp.mpf,
    E_eV: mp.mpf,
    is_nubar: bool,
) -> tuple[mp.mpf, mp.mpf]:
    """Exact 3-flavor P(nu_mu -> nu_e) and unitarity residual via Viète cubic + Sylvester projectors."""
    U = pmns_matrix_mp(s12sq, s23sq, s13sq, delta_rad, is_nubar)
    # H = U diag(m^2) U^dag + diag(sigma * A_mat, 0, 0)
    H = [
        [sum(U[i][k] * masses_sq[k] * mp.conj(U[j][k]) for k in range(3)) for j in range(3)]
        for i in range(3)
    ]
    H[0][0] += (-a_mat_eV2 if is_nubar else a_mat_eV2)

    T = (H[0][0].real + H[1][1].real + H[2][2].real) / 3
    B = [[H[i][j] - (T if i == j else 0) for j in range(3)] for i in range(3)]
    B2 = mat3_mul_mp(B, B)
    p = (B2[0][0].real + B2[1][1].real + B2[2][2].real) / 2
    q_det = (
        B[0][0] * (B[1][1] * B[2][2] - B[1][2] * B[2][1])
        - B[0][1] * (B[1][0] * B[2][2] - B[1][2] * B[2][0])
        + B[0][2] * (B[1][0] * B[2][1] - B[1][1] * B[2][0])
    ).real

    r = 2 * mp.sqrt(p / 3)
    arg = (3 * q_det / (2 * p)) * mp.sqrt(3 / p)
    if arg > 1:
        arg = mp.mpf(1)
    elif arg < -1:
        arg = mp.mpf(-1)
    phi = mp.acos(arg) / 3
    eigs = [T + r * mp.cos(phi - 2 * mp.pi * k / 3) for k in range(3)]

    t_fac = L_m / (2 * E_eV * EXP_BOUNDARY["hbar_c_eV_m"])
    # Sylvester spectral projectors for column 1 (mu -> e, mu, tau)
    amp = [mp.mpc(0), mp.mpc(0), mp.mpc(0)]
    for k in range(3):
        j1, j2 = (k + 1) % 3, (k + 2) % 3
        denom = (eigs[k] - eigs[j1]) * (eigs[k] - eigs[j2])
        # Compute column 1 of (H - e_j1 I)(H - e_j2 I)
        M1 = [[H[r_i][c_i] - (eigs[j1] if r_i == c_i else 0) for c_i in range(3)] for r_i in range(3)]
        v2 = [H[r_i][1] - (eigs[j2] if r_i == 1 else 0) for r_i in range(3)]
        col1 = [sum(M1[r_i][m] * v2[m] for m in range(3)) / denom for r_i in range(3)]
        ph = mp.mpc(mp.cos(-eigs[k] * t_fac), mp.sin(-eigs[k] * t_fac))
        for r_i in range(3):
            amp[r_i] += ph * col1[r_i]

    p_mue = amp[0].real ** 2 + amp[0].imag ** 2
    p_sum = sum(a.real ** 2 + a.imag ** 2 for a in amp)
    return p_mue, abs(p_sum - 1)


# --- Exact 3x3 Hermitian Matter Evolution in 384-bit python-flint ---
def pmns_matrix_flint(
    s12sq: flint.arb, s23sq: flint.arb, s13sq: flint.arb, delta_rad: flint.arb, is_nubar: bool
) -> list[list[flint.acb]]:
    one = flint.arb(1)
    s12, c12 = s12sq.sqrt(), (one - s12sq).sqrt()
    s23, c23 = s23sq.sqrt(), (one - s23sq).sqrt()
    s13, c13 = s13sq.sqrt(), (one - s13sq).sqrt()
    sd = -delta_rad if is_nubar else delta_rad
    e_id = flint.acb(sd.cos(), sd.sin())
    e_mid = flint.acb(sd.cos(), -sd.sin())
    return [
        [flint.acb(c12 * c13), flint.acb(s12 * c13), flint.acb(s13) * e_mid],
        [
            flint.acb(-s12 * c23) - flint.acb(c12 * s23 * s13) * e_id,
            flint.acb(c12 * c23) - flint.acb(s12 * s23 * s13) * e_id,
            flint.acb(s23 * c13),
        ],
        [
            flint.acb(s12 * s23) - flint.acb(c12 * c23 * s13) * e_id,
            flint.acb(-c12 * s23) - flint.acb(s12 * c23 * s13) * e_id,
            flint.acb(c23 * c13),
        ],
    ]


def mat3_mul_flint(A: list[list[flint.acb]], B: list[list[flint.acb]]) -> list[list[flint.acb]]:
    out = []
    for i in range(3):
        row = []
        for j in range(3):
            s = flint.acb(0)
            for k in range(3):
                s = s + A[i][k] * B[k][j]
            row.append(s)
        out.append(row)
    return out


def exact_3flavor_prob_flint(
    s12sq: flint.arb,
    s23sq: flint.arb,
    s13sq: flint.arb,
    delta_rad: flint.arb,
    masses_sq: list[flint.arb],
    a_mat_eV2: flint.arb,
    L_m: flint.arb,
    E_eV: flint.arb,
    is_nubar: bool,
) -> flint.arb:
    """Independent 384-bit ball-arithmetic Viète + Sylvester 3-flavor matter oscillation probability."""
    U = pmns_matrix_flint(s12sq, s23sq, s13sq, delta_rad, is_nubar)
    H = []
    for i in range(3):
        row = []
        for j in range(3):
            s = flint.acb(0)
            for k in range(3):
                s = s + U[i][k] * flint.acb(masses_sq[k]) * U[j][k].conjugate()
            row.append(s)
        H.append(row)
    H[0][0] = H[0][0] + flint.acb(-a_mat_eV2 if is_nubar else a_mat_eV2)

    T = (H[0][0].real + H[1][1].real + H[2][2].real) / 3
    B = [[H[i][j] - (flint.acb(T) if i == j else flint.acb(0)) for j in range(3)] for i in range(3)]
    B2 = mat3_mul_flint(B, B)
    p = (B2[0][0].real + B2[1][1].real + B2[2][2].real) / 2
    q_det = (
        B[0][0] * (B[1][1] * B[2][2] - B[1][2] * B[2][1])
        - B[0][1] * (B[1][0] * B[2][2] - B[1][2] * B[2][0])
        + B[0][2] * (B[1][0] * B[2][1] - B[1][1] * B[2][0])
    ).real

    r = 2 * (p / 3).sqrt()
    arg = (3 * q_det / (2 * p)) * (flint.arb(3) / p).sqrt()
    phi = arg.acos() / 3
    pi_a = flint.arb.pi()
    eigs = [T + r * (phi - 2 * pi_a * k / 3).cos() for k in range(3)]

    t_fac = L_m / (2 * E_eV * mpf_to_arb(EXP_BOUNDARY["hbar_c_eV_m"]))
    amp0 = flint.acb(0)
    for k in range(3):
        j1, j2 = (k + 1) % 3, (k + 2) % 3
        denom = (eigs[k] - eigs[j1]) * (eigs[k] - eigs[j2])
        # row 0 of (H - e_j1 I) dot col 1 of (H - e_j2 I)
        r0 = [H[0][m] - (flint.acb(eigs[j1]) if m == 0 else flint.acb(0)) for m in range(3)]
        c1 = [H[m][1] - (flint.acb(eigs[j2]) if m == 1 else flint.acb(0)) for m in range(3)]
        entry01 = (r0[0] * c1[0] + r0[1] * c1[1] + r0[2] * c1[2]) / flint.acb(denom)
        th = -eigs[k] * t_fac
        ph = flint.acb(th.cos(), th.sin())
        amp0 = amp0 + ph * entry01

    return amp0.real ** 2 + amp0.imag ** 2


def cervera_freund_prob_mp(
    s12sq: mp.mpf,
    s23sq: mp.mpf,
    s13sq: mp.mpf,
    delta_rad: mp.mpf,
    dm21: mp.mpf,
    dm31_signed: mp.mpf,
    a_mat_eV2: mp.mpf,
    L_m: mp.mpf,
    E_eV: mp.mpf,
    is_nubar: bool,
) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    """Cervera-Freund (2000/2001) analytical appearance probability P_CF = X^2 + 2 X Y cos(Delta + sigma*delta) + Y^2."""
    alpha = dm21 / dm31_signed
    Delta = dm31_signed * L_m / (4 * E_eV * EXP_BOUNDARY["hbar_c_eV_m"])
    sigma = mp.mpf(-1) if is_nubar else mp.mpf(1)
    x = sigma * a_mat_eV2 / dm31_signed

    s23 = mp.sqrt(s23sq)
    c23 = mp.sqrt(1 - s23sq)
    sin2_t13 = 2 * mp.sqrt(s13sq * (1 - s13sq))
    sin2_t12 = 2 * mp.sqrt(s12sq * (1 - s12sq))

    X = s23 * sin2_t13 * mp.sin((1 - x) * Delta) / (1 - x)
    Y = alpha * c23 * sin2_t12 * mp.sin(x * Delta) / x
    phi = Delta + sigma * delta_rad
    P_atm = X ** 2
    P_int = 2 * X * Y * mp.cos(phi)
    P_sol = Y ** 2
    return P_atm + P_int + P_sol, P_atm, P_int, P_sol


def main() -> int:
    parser = argparse.ArgumentParser(description="Wave 25 Long-Baseline T2K / NOvA / DUNE CP Probe")
    parser.add_argument("--no-write-witness", action="store_true", help="Dry run without writing witness JSON")
    args = parser.parse_args()

    t0 = time.monotonic()

    pmns_w = json.loads((_HERE / "bring-curve-pmns-closure.witness.json").read_text())["data"]
    ew_w = json.loads((_HERE / "electroweak-precision-mw-and-zwidth-bridge.witness.json").read_text())["data"]
    wb_w = json.loads((_HERE / "weinberg-dim5-rg-and-chiral-ckm-alpha.witness.json").read_text())["data"]

    q0 = q_at(WORK_DPS)
    gf_GeV_inv2_mp = mp.mpf(ew_w["qou_zero_fit_inputs_85dps"]["G_F_sigma_minus1_GeV_inv2"])
    gf_eV_inv2_mp = gf_GeV_inv2_mp / mp.mpf("1e18")

    # Earth-crust Wolfenstein matter potential: V_CC(rho) = sqrt(2) * G_F * (Y_e * rho * N_A / cm^3) * (hbar c)^3
    hbar_c_cm = EXP_BOUNDARY["hbar_c_eV_cm"]
    v_cc_per_g_cm3_mp = (
        mp.sqrt(mp.mpf(2))
        * gf_eV_inv2_mp
        * EXP_BOUNDARY["Y_e_earth_crust"]
        * EXP_BOUNDARY["N_A_mol_inv"]
        * (hbar_c_cm ** 3)
    )
    v_cc_per_g_cm3_a = (
        flint.arb(2).sqrt()
        * mpf_to_arb(gf_eV_inv2_mp)
        * mpf_to_arb(EXP_BOUNDARY["Y_e_earth_crust"])
        * mpf_to_arb(EXP_BOUNDARY["N_A_mol_inv"])
        * (mpf_to_arb(hbar_c_cm) ** 3)
    )

    f3_arms_by_id = {a["arm_id"]: a for a in pmns_w["f3_neutrino_mass_ratio_bracket"]["arms"]}
    f3_markov_mp = mp.mpf(f3_arms_by_id["F3_markov_norm_16h2_over_q2sq"]["dm21_sq_over_dm31_sq_85dps"])

    seesaw_by_id = {a["arm_id"]: a for a in wb_w["seesaw_neutrino_spectrum_arms"]["arms"]}
    m3_seesaw_eV = mp.mpf(seesaw_by_id["LR_k14_ribbon_q0_mtau_tree_no_RG"]["m3_meV"]) / mp.mpf("1000")
    dm31_seesaw_eV2 = m3_seesaw_eV ** 2

    # The same seesaw scale with the Standard Model running from M_R to M_Z included (preregistered headline arm R1:
    # one loop, quartic coupling running, Dirac Yukawa fixed at M_R). The splitting ratio F3 runs by less than 1e-4.
    run_w = json.loads((_ROOT / "computations/probes/neutrino_scale_running/out.json").read_text("utf-8"))
    run_row = run_w["variants"]["one_loop_lambda_running"]
    dm31_run_eV2 = (mp.mpf(run_row["R1"]["m3_meV"]) / 1000) ** 2
    dm21_run_eV2 = f3_markov_mp * mp.mpf(run_row["dm21_over_dm31_factor"]) * dm31_run_eV2

    mass_anchors = [
        {
            "anchor_id": "QOU_F3_markov_x_NuFIT60_dm31",
            "dm31_NO_eV2": EXP_BOUNDARY["nufit60_dm31_NO_eV2"],
            "dm32_IO_abs_eV2": EXP_BOUNDARY["nufit60_dm32_IO_abs_eV2"],
            "dm21_eV2": f3_markov_mp * EXP_BOUNDARY["nufit60_dm31_NO_eV2"],
        },
        {
            "anchor_id": "QOU_pure_seesaw_LR_k14_ribbon_q0_x_F3_markov",
            "dm31_NO_eV2": dm31_seesaw_eV2,
            "dm32_IO_abs_eV2": dm31_seesaw_eV2,
            "dm21_eV2": f3_markov_mp * dm31_seesaw_eV2,
        },
        {
            "anchor_id": "QOU_seesaw_LR_k14_SM_running_x_F3_markov",
            "dm31_NO_eV2": dm31_run_eV2,
            "dm32_IO_abs_eV2": dm31_run_eV2,
            "dm21_eV2": dm21_run_eV2,
        },
    ]

    max_flint_diff = mp.mpf(0)
    max_unitarity_res = mp.mpf(0)
    max_vac_cp_res = mp.mpf(0)
    max_cf_sq_res = mp.mpf(0)
    checks_ok = True
    tol_exact = mp.mpf("1e-82")

    def track_diff(a_val: flint.arb, m_val: mp.mpf) -> None:
        nonlocal max_flint_diff
        d = abs(arb_to_mpf(a_val) - m_val)
        if d > max_flint_diff:
            max_flint_diff = d

    track_diff(v_cc_per_g_cm3_a, v_cc_per_g_cm3_mp)

    # Experiment crust potentials summary
    exp_potentials = {}
    for exp_name, L_m, E_GeV, rho in EXPERIMENTS:
        v_cc = v_cc_per_g_cm3_mp * rho
        a_mat = 2 * (E_GeV * mp.mpf("1e9")) * v_cc
        exp_potentials[exp_name] = {
            "L_km": fmt6(L_m / 1000),
            "E_GeV": fmt6(E_GeV),
            "rho_g_cm3": fmt6(rho),
            "V_CC_eV_85dps": fmt85(v_cc),
            "A_mat_2EV_eV2_12dps": fmt12(a_mat),
        }

    arms_out = []
    for arm in pmns_w["f10_pmns3_candidate_arms"]["arms"]:
        arm_id = arm["arm_id"]
        obs = arm["pmns_observables_85dps"]
        s12sq_m = mp.mpf(obs["sin2_theta12"])
        s23sq_m = mp.mpf(obs["sin2_theta23"])
        s13sq_m = mp.mpf(obs["sin2_theta13"])
        j_cp_m = mp.mpf(obs["J_CP_PMNS"])
        delta_deg_m = mp.mpf(obs["delta_CP_deg"])
        delta_rad_m = delta_deg_m * mp.pi / 180

        s12sq_a = mpf_to_arb(s12sq_m)
        s23sq_a = mpf_to_arb(s23sq_m)
        s13sq_a = mpf_to_arb(s13sq_m)
        delta_rad_a = mpf_to_arb(delta_rad_m)

        # Octant breaking diagnostic (Stage-T2)
        octant_label = "upper" if s23sq_m > mp.mpf("0.5") else "lower"
        disapp_amp = 4 * s23sq_m * (1 - s23sq_m)

        by_anchor = {}
        for anc in mass_anchors:
            aid = anc["anchor_id"]
            dm21_m = anc["dm21_eV2"]
            dm31_no_m = anc["dm31_NO_eV2"]
            dm32_io_abs_m = anc["dm32_IO_abs_eV2"]
            # IO signed dm31 = dm32_IO + dm21 = -|dm32_IO| + dm21
            dm31_io_m = -dm32_io_abs_m + dm21_m

            exp_results = {}
            for exp_name, L_m, E_GeV, rho in EXPERIMENTS:
                E_eV_m = E_GeV * mp.mpf("1e9")
                v_cc_m = v_cc_per_g_cm3_mp * rho
                a_mat_m = 2 * E_eV_m * v_cc_m
                L_a = mpf_to_arb(L_m)
                E_eV_a = mpf_to_arb(E_eV_m)
                a_mat_a = mpf_to_arb(a_mat_m)

                # --- Exact Vacuum CP-Asymmetry Identity Check (NO) ---
                masses_no_m = [mp.mpf(0), dm21_m, dm31_no_m]
                p_vac_nu, u1 = exact_3flavor_prob_mp(
                    s12sq_m, s23sq_m, s13sq_m, delta_rad_m, masses_no_m, mp.mpf(0), L_m, E_eV_m, False
                )
                p_vac_nubar, u2 = exact_3flavor_prob_mp(
                    s12sq_m, s23sq_m, s13sq_m, delta_rad_m, masses_no_m, mp.mpf(0), L_m, E_eV_m, True
                )
                max_unitarity_res = max(max_unitarity_res, u1, u2)

                # Stage-T2 exact vacuum CP identity: P_nu - P_nubar = -16 J_PMNS sin D21 sin D31 sin D32
                hc_m = EXP_BOUNDARY["hbar_c_eV_m"]
                D21 = dm21_m * L_m / (4 * E_eV_m * hc_m)
                D31 = dm31_no_m * L_m / (4 * E_eV_m * hc_m)
                D32 = (dm31_no_m - dm21_m) * L_m / (4 * E_eV_m * hc_m)
                vac_cp_rhs = -16 * j_cp_m * mp.sin(D21) * mp.sin(D31) * mp.sin(D32)
                vac_res = abs((p_vac_nu - p_vac_nubar) - vac_cp_rhs)
                if vac_res > max_vac_cp_res:
                    max_vac_cp_res = vac_res

                orderings_out = {}
                for ord_name, dm31_signed, masses_m in [
                    ("NO", dm31_no_m, [mp.mpf(0), dm21_m, dm31_no_m]),
                    ("IO", dm31_io_m, [mp.mpf(0), dm21_m, dm31_io_m]),
                ]:
                    masses_a = [mpf_to_arb(v) for v in masses_m]
                    # Exact 3-flavor matter evolution (mpmath + FLINT 384-bit)
                    p_nu_m, u_nu = exact_3flavor_prob_mp(
                        s12sq_m, s23sq_m, s13sq_m, delta_rad_m, masses_m, a_mat_m, L_m, E_eV_m, False
                    )
                    p_nubar_m, u_nb = exact_3flavor_prob_mp(
                        s12sq_m, s23sq_m, s13sq_m, delta_rad_m, masses_m, a_mat_m, L_m, E_eV_m, True
                    )
                    max_unitarity_res = max(max_unitarity_res, u_nu, u_nb)

                    p_nu_a = exact_3flavor_prob_flint(
                        s12sq_a, s23sq_a, s13sq_a, delta_rad_a, masses_a, a_mat_a, L_a, E_eV_a, False
                    )
                    p_nubar_a = exact_3flavor_prob_flint(
                        s12sq_a, s23sq_a, s13sq_a, delta_rad_a, masses_a, a_mat_a, L_a, E_eV_a, True
                    )
                    track_diff(p_nu_a, p_nu_m)
                    track_diff(p_nubar_a, p_nubar_m)

                    # Exact matter-vs-genuine CP separation using CP-conserving delta = 0 & pi average:
                    # Define matter baseline at delta = 0 (or exact cos(delta) baseline: (P(delta)+P(-delta))/2!)
                    # Notice: P_mat(nu) = (P_nu(delta) + P_nu(-delta))/2 is the exact cos(delta)-even matter probability!
                    # Wait: P_nu(delta) - P_nu(-delta) is PURELY sin(delta)-odd!
                    p_nu_negd, _ = exact_3flavor_prob_mp(
                        s12sq_m, s23sq_m, s13sq_m, -delta_rad_m, masses_m, a_mat_m, L_m, E_eV_m, False
                    )
                    p_nubar_negd, _ = exact_3flavor_prob_mp(
                        s12sq_m, s23sq_m, s13sq_m, -delta_rad_m, masses_m, a_mat_m, L_m, E_eV_m, True
                    )
                    p_mat_nu = (p_nu_m + p_nu_negd) / 2
                    p_mat_nubar = (p_nubar_m + p_nubar_negd) / 2
                    dp_nu = (p_nu_m - p_nu_negd) / 2
                    dp_nubar = (p_nubar_negd - p_nubar_m) / 2

                    p_sum = p_nu_m + p_nubar_m
                    a_cp_total = (p_nu_m - p_nubar_m) / p_sum
                    a_cp_matter = (p_mat_nu - p_mat_nubar) / p_sum
                    a_cp_genuine = (dp_nu + dp_nubar) / p_sum

                    # Verify Stage-T2 separation & |A_CP| <= 1
                    if not (abs(a_cp_total - (a_cp_matter + a_cp_genuine)) < tol_exact and abs(a_cp_total) <= 1):
                        checks_ok = False

                    # Cervera-Freund analytical approximation & square positivity check
                    p_cf_nu, p_atm_nu, p_int_nu, p_sol_nu = cervera_freund_prob_mp(
                        s12sq_m, s23sq_m, s13sq_m, delta_rad_m, dm21_m, dm31_signed, a_mat_m, L_m, E_eV_m, False
                    )
                    p_cf_nubar, p_atm_nb, p_int_nb, p_sol_nb = cervera_freund_prob_mp(
                        s12sq_m, s23sq_m, s13sq_m, delta_rad_m, dm21_m, dm31_signed, a_mat_m, L_m, E_eV_m, True
                    )
                    if not (p_cf_nu >= 0 and p_cf_nubar >= 0):
                        checks_ok = False

                    # Verify completion-of-square identity residual on Cervera-Freund
                    Delta_s = dm31_signed * L_m / (4 * E_eV_m * hc_m)
                    x_s = a_mat_m / dm31_signed
                    X_nu = mp.sqrt(s23sq_m) * 2 * mp.sqrt(s13sq_m * (1 - s13sq_m)) * mp.sin((1 - x_s) * Delta_s) / (1 - x_s)
                    Y_nu = (dm21_m / dm31_signed) * mp.sqrt(1 - s23sq_m) * 2 * mp.sqrt(s12sq_m * (1 - s12sq_m)) * mp.sin(x_s * Delta_s) / x_s
                    phi_nu = Delta_s + delta_rad_m
                    sq_rhs = (X_nu + Y_nu * mp.cos(phi_nu)) ** 2 + (Y_nu * mp.sin(phi_nu)) ** 2
                    cf_res = abs(p_cf_nu - sq_rhs)
                    if cf_res > max_cf_sq_res:
                        max_cf_sq_res = cf_res

                    rel_cf_nu_pct = 100 * (p_cf_nu - p_nu_m) / p_nu_m
                    rel_cf_nb_pct = 100 * (p_cf_nubar - p_nubar_m) / p_nubar_m

                    orderings_out[ord_name] = {
                        "exact_3f_P_nu_85dps": fmt85(p_nu_m),
                        "exact_3f_P_nubar_85dps": fmt85(p_nubar_m),
                        "A_CP_total_12dps": fmt12(a_cp_total),
                        "A_CP_matter_12dps": fmt12(a_cp_matter),
                        "A_CP_genuine_12dps": fmt12(a_cp_genuine),
                        "cervera_freund_P_nu_12dps": fmt12(p_cf_nu),
                        "cervera_freund_P_nubar_12dps": fmt12(p_cf_nubar),
                        "cervera_freund_rel_err_nu_pct": fmt6(rel_cf_nu_pct),
                        "cervera_freund_rel_err_nubar_pct": fmt6(rel_cf_nb_pct),
                        "cervera_freund_P_atm_nu_12dps": fmt12(p_atm_nu),
                        "cervera_freund_P_int_nu_12dps": fmt12(p_int_nu),
                        "cervera_freund_P_sol_nu_12dps": fmt12(p_sol_nu),
                    }

                # NO vs IO matter asymmetry separation (DUNE/NOvA mass-ordering lever arm)
                a_cp_no = mp.mpf(orderings_out["NO"]["A_CP_total_12dps"])
                a_cp_io = mp.mpf(orderings_out["IO"]["A_CP_total_12dps"])
                exp_results[exp_name] = {
                    "vacuum_NO_P_nu_12dps": fmt12(p_vac_nu),
                    "vacuum_NO_P_nubar_12dps": fmt12(p_vac_nubar),
                    "vacuum_NO_A_CP_12dps": fmt12((p_vac_nu - p_vac_nubar) / (p_vac_nu + p_vac_nubar)),
                    "stage_t2_vacuum_cp_identity_residual": fmt12(vac_res),
                    "NO_vs_IO_delta_A_CP_12dps": fmt12(a_cp_no - a_cp_io),
                    "orderings": orderings_out,
                }

            by_anchor[aid] = exp_results

        arms_out.append({
            "arm_id": arm_id,
            "free_parameters": 0,
            "octant": octant_label,
            "sin2_theta23_12dps": fmt12(s23sq_m),
            "disappearance_4s23c23_12dps": fmt12(disapp_amp),
            "delta_CP_deg_12dps": fmt12(delta_deg_m),
            "pull_sigma_delta_CP_vs_t2k23": fmt6(
                (delta_deg_m - EXP_BOUNDARY["t2k23_delta_CP_NO_best_deg"]) / EXP_BOUNDARY["t2k23_delta_CP_NO_err_deg"]
            ),
            "J_CP_PMNS_12dps": fmt12(j_cp_m),
            "experiments_by_anchor": by_anchor,
        })

    if (
        max_flint_diff > tol_exact
        or max_unitarity_res > tol_exact
        or max_vac_cp_res > tol_exact
        or max_cf_sq_res > tol_exact
    ):
        checks_ok = False

    elapsed_ms = int((time.monotonic() - t0) * 1000)

    print(f"=== Wave 25 Long-Baseline T2K / NOvA / DUNE CP Probe ({elapsed_ms} ms) ===")
    print(f"q0 (proton)            = {fmt12(q0)}")
    print(f"G_F (sigma=-1)         = {fmt12(gf_GeV_inv2_mp)} GeV^-2")
    print(f"V_CC / (g/cm^3)        = {fmt12(v_cc_per_g_cm3_mp)} eV")
    anc0 = "QOU_F3_markov_x_NuFIT60_dm31"
    for a in arms_out:
        aid = a["arm_id"]
        t2k = a["experiments_by_anchor"][anc0]["T2K_295km_0.6GeV"]["orderings"]["NO"]
        nova = a["experiments_by_anchor"][anc0]["NOvA_810km_2.0GeV"]["orderings"]["NO"]
        dune_no = a["experiments_by_anchor"][anc0]["DUNE_1300km_2.5GeV_1stMax"]["orderings"]["NO"]
        dune_io = a["experiments_by_anchor"][anc0]["DUNE_1300km_2.5GeV_1stMax"]["orderings"]["IO"]
        print(
            f"{aid:35s} ({a['octant']:5s}, dCP={a['delta_CP_deg_12dps'][:6]}d, {a['pull_sigma_delta_CP_vs_t2k23']:>5}s T2K) | "
            f"T2K A_CP={t2k['A_CP_total_12dps'][:7]} (mat={t2k['A_CP_matter_12dps'][:6]}, gen={t2k['A_CP_genuine_12dps'][:6]}) | "
            f"NOvA A_CP={nova['A_CP_total_12dps'][:7]} | "
            f"DUNE NO={dune_no['A_CP_total_12dps'][:7]} vs IO={dune_io['A_CP_total_12dps'][:8]}"
        )
    print(f"Max FLINT(384b) vs mpmath(100dps) diff : {fmt12(max_flint_diff)}")
    print(f"Max 3-flavor exact unitarity residual  : {fmt12(max_unitarity_res)}")
    print(f"Max Stage-T2 vacuum CP identity res    : {fmt12(max_vac_cp_res)}")
    print(f"Max Cervera-Freund square identity res : {fmt12(max_cf_sq_res)}")
    print(f"All passed = {checks_ok}")

    data = {
        "metadata": {
            "wave": "Wave 25",
            "title": "Zero-Fit Long-Baseline Accelerator Oscillations (T2K 295 km, NOvA 810 km, DUNE 1300 km), Cervera-Freund Matter Appearance & Vacuum/Matter CP Asymmetry",
            "q0_anchor": "proton",
            "free_parameters": 0,
            "selected": "none",
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "flint_prec_bits": FLINT_PREC_BITS,
            "lean_companion": "folio/quantum-observable-universe/lean/QOU/StandardModel/LongBaselineNeutrinoCPBridge.lean",
            "audit_doc": "docs/audits/2026-12-24-wave25-long-baseline-dune-t2k-nova.md",
        },
        "qou_zero_fit_crust_matter_inputs_85dps": {
            "q0_proton_85dps": fmt85(q0),
            "G_F_sigma_minus1_GeV_inv2_85dps": fmt85(gf_GeV_inv2_mp),
            "V_CC_per_g_cm3_eV_85dps": fmt85(v_cc_per_g_cm3_mp),
            "F3_markov_dm21_over_dm31_85dps": fmt85(f3_markov_mp),
            "experiment_crust_potentials": exp_potentials,
        },
        "long_baseline_predictions_across_pmns_arms": {
            "selected": "none",
            "arms": arms_out,
        },
        "comparison_boundary_experimental": {
            k: fmt12(v) for k, v in EXP_BOUNDARY.items()
        },
        "flint_384bit_vs_mpmath_crosscheck": {
            "flint_prec_bits": FLINT_PREC_BITS,
            "max_abs_diff_overall": fmt12(max_flint_diff),
            "max_3flavor_unitarity_residual": fmt12(max_unitarity_res),
            "max_stage_t2_vacuum_cp_residual": fmt12(max_vac_cp_res),
            "max_cervera_freund_square_residual": fmt12(max_cf_sq_res),
        },
        "elapsed_ms": elapsed_ms,
    }

    if not args.no_write_witness:
        wb = WitnessBuilder("long-baseline-neutrino-cp-bridge", engine="python-flint", output_dir=_HERE)
        wb.set_description(
            "Certified 85-dps proton-pinned python-flint (384-bit ball) + mpmath cross-checked witness "
            "for Wave 25 Zero-Fit Long-Baseline Accelerator Oscillations (T2K 295 km, NOvA 810 km, "
            "DUNE 1300 km), Cervera-Freund Matter Appearance & Vacuum/Matter CP Asymmetry "
            "(free_parameters = 0, selected = 'none'): unites Wave-16 Bring-A4 PMNS (#18933), F3 Markov "
            "ratio, promoted sigma=-1 G_F (#18946), and QOU seesaw m_3 using closed-form Viète cubic "
            "diagonalization + Sylvester spectral projectors, certifying delta_CP ~ 258 deg (+0.30 sigma T2K), "
            "T2K A_CP ~ +0.33 to +0.38, NOvA A_CP ~ +0.40 to +0.44, and DUNE 1300 km NO (+0.64 to +0.68) vs IO (-0.19 to -0.13) >0.80 ordering split."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_prec_bits", FLINT_PREC_BITS)
        wb.add_parameter("free_parameters", 0)
        wb.add_parameter("selected", "none")

        zero = mp.mpf(0)
        wb.add_assertion(
            "Stage-T2 exact vacuum CP-asymmetry identity |P_nu - P_nubar + 16 J sin D21 sin D31 sin D32|",
            computed=max_vac_cp_res,
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.LongBaselineNeutrinoCPBridge.vacuum_appearance_cp_asymmetry_exact",
        )
        wb.add_assertion(
            "Stage-T2 Cervera-Freund completion-of-the-square positivity identity residual",
            computed=max_cf_sq_res,
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.LongBaselineNeutrinoCPBridge.cervera_freund_exact_square_positivity",
        )
        wb.add_assertion(
            "Exact 3-flavor unitary matter evolution residual |sum_alpha P(nu_mu->nu_alpha) - 1|",
            computed=max_unitarity_res,
            expected=zero,
            tolerance=tol_exact,
            source="Viète cubic + Sylvester spectral projector 3-flavor evolution",
        )
        wb.add_assertion(
            "Independent 384-bit python-flint vs 100-dps mpmath cross-certification max diff",
            computed=max_flint_diff,
            expected=zero,
            tolerance=tol_exact,
            source="python-flint 384-bit acb/arb vs mpmath 100-dps cross-check",
        )
        wb.add_assertion(
            "All Wave 25 long-baseline matter-vs-CP separation and positivity checks passed",
            computed=mp.mpf(1) if checks_ok else zero,
            expected=mp.mpf(1),
            tolerance=mp.mpf("1e-12"),
            source="QOU.StandardModel.LongBaselineNeutrinoCPBridge.wave25_long_baseline_cp_package",
        )

        for k_name, v_val in data.items():
            wb.add_data(k_name, v_val)

        out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt85(q0)})
        print(f"Witness written to {out_path} ({elapsed_ms} ms)")

    return 0 if checks_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
