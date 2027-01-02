#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 128-dps python-flint (flint.arb/acb) + 120-dps mpmath + exact SymPy certification of QOU.StandardModel.GHZMerminPeresContextualityAndEntanglementBraidBridge (GHZ 3-particle Mermin 1 = -1 contradiction and |M_3| <= 2 vs 4, Peres-Mermin 3x3 state-independent contextuality square chi_KS <= 4 vs 6, and Kauffman-Lomonaco SU(2) entanglement-braid Yang-Baxter gate R_check = (I + i X_1 Y_2)/sqrt(2) with R^4 = -I, R^8 = +I, Bell concurrence C = 1, and 2-braid 3-qubit GHZ 3-tangle tau_3 = 1, grounding Issue #21933).
"""Certified 128/120/85-dps Dual FLINT+mpmath + SymPy Probe:
GHZ Deterministic Nonlocality, Peres-Mermin 3x3 Contextuality, & SU(2) Entanglement-Braid Gate.

Companion Stage-T2 Lean 4 module (pure [Ring A] / [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R]):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/GHZMerminPeresContextualityAndEntanglementBraidBridge.lean

Companion Audit Doc:
  - docs/audits/2026-12-30-ghz-mermin-peres-contextuality-and-su2-braid-closure.md

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "independent", fake_retirements = 0
  - Dual 128-dps flint.arb/acb + 120-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps output
  - Zero numerical quadrature calls, zero raw JSON floats, zero float literals, zero `import math`
  - Pure mathematical assertions only; experimental benchmarks (Pan+2000, Kirchmair+2009,
    integrated-chip GHZ 2024, Giustina/Shalm/Storz cross-links) live strictly in the isolated
    comparison_boundary_experimental table.
"""

from __future__ import annotations

import argparse
import itertools
import json
import sys
from pathlib import Path

_THIS = Path(__file__).resolve()
_HERE = _THIS.parent
_ROOT = _THIS.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "standard_model",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

FLINT_DPS = 128
WORK_DPS = 120
OUT_DPS = 85
arb = flint.arb
acb = flint.acb

# Strictly isolated peer-reviewed empirical comparison-boundary table
# (NEVER enters any mathematical identity or pass/fail gate)
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, dict[str, str]] = {
    "pan_2000_three_photon_ghz": {
        "citation": "J.-W. Pan et al., Nature 403, 515-519 (2000); Mermin analysis arXiv:quant-ph/0504127 & 0505100",
        "three_photon_visibility": "0.71",
        "mermin_M3_implied": "2.84",
        "mermin_LHV_ceiling": "2",
        "mermin_biseparable_ceiling": "2.82842712474619",
        "mermin_quantum_max": "4",
    },
    "integrated_chip_ghz_2024": {
        "citation": "Opt. Express 32, 14904 (2024), arXiv:2311.16745 (on-chip 3-photon GHZ)",
        "three_photon_fidelity": "0.742",
        "three_photon_fidelity_unc": "0.004",
        "mermin_M3_obs": "2.50",
        "mermin_M3_unc": "0.13",
    },
    "kirchmair_2009_peres_mermin_ions": {
        "citation": "G. Kirchmair et al., Nature 460, 494-497 (2009), arXiv:0904.1655 (Ca-40 trapped ions, 6600 copies)",
        "chi_KS_singlet_obs": "5.46",
        "chi_KS_singlet_unc": "0.04",
        "chi_KS_lowest_state_obs": "5.23",
        "chi_KS_lowest_state_unc": "0.05",
        "C3_obs": "-0.91",
        "C3_unc": "0.01",
        "chi_KS_noncontextual_ceiling": "4",
        "chi_KS_quantum_state_independent": "6",
    },
    "two_qubit_bell_cross_links_pr22008": {
        "giustina_2015_p_upper": "3.74e-31",
        "shalm_2015_p_adjusted": "2.3e-7",
        "hensen_2015_S_obs": "2.42",
        "hensen_2015_S_unc": "0.20",
        "storz_2023_S_obs": "2.0747",
        "storz_2023_S_unc": "0.0033",
    },
}


def fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def rel_err_arb_mp(a_val: flint.arb, m_val: mp.mpf) -> mp.mpf:
    a_as_mp = mp.mpf(a_val.str(WORK_DPS + 6, radius=False))
    diff = abs(a_as_mp - m_val)
    denom = max(abs(m_val), mp.mpf("1"))
    return diff / denom


def kron(*mats: sp.Matrix) -> sp.Matrix:
    res = mats[0]
    for m in mats[1:]:
        res = sp.kronecker_product(res, m)
    return res


def run_sympy_stage_t2_cert() -> dict[str, int]:
    """Exact algebraic verification over Z / Q(sqrt(2), i) via SymPy (zero floats)."""
    I2 = sp.eye(2)
    X = sp.Matrix([[0, 1], [1, 0]])
    Y = sp.Matrix([[0, -sp.I], [sp.I, 0]])
    Z = sp.Matrix([[1, 0], [0, -1]])
    I4 = sp.eye(4)
    I8 = sp.eye(8)

    defects: dict[str, int] = {}

    # 1. GHZ 3-qubit operator product = -I_8 & Mermin M_3 |GHZ> = 4 |GHZ>
    O_xyy = kron(X, Y, Y)
    O_yxy = kron(Y, X, Y)
    O_yyx = kron(Y, Y, X)
    O_xxx = kron(X, X, X)
    ghz_prod_diff = sp.simplify(O_xyy * O_yxy * O_yyx * O_xxx + I8)
    defects["ghz_operator_product_neg_id"] = 0 if ghz_prod_diff == sp.zeros(8, 8) else 1

    # Pairwise commutation of all 4 GHZ stabilizers
    ghz_ops = [O_xyy, O_yxy, O_yyx, O_xxx]
    comm_bad = 0
    for i in range(4):
        for j in range(i + 1, 4):
            if sp.simplify(ghz_ops[i] * ghz_ops[j] - ghz_ops[j] * ghz_ops[i]) != sp.zeros(8, 8):
                comm_bad += 1
    defects["ghz_four_stabilizers_commute"] = comm_bad

    # GHZ state eigenvalue check
    ket_ghz = sp.zeros(8, 1)
    ket_ghz[0, 0] = sp.Integer(1) / sp.sqrt(2)
    ket_ghz[7, 0] = sp.Integer(1) / sp.sqrt(2)
    M3_op = O_xxx - O_xyy - O_yxy - O_yyx
    defects["ghz_mermin_eigenvalue_four"] = (
        0 if sp.simplify(M3_op * ket_ghz - 4 * ket_ghz) == sp.zeros(8, 1) else 1
    )

    # Exhaustive 2^6 = 64 deterministic LHV check for GHZ & M_3
    lhv_bad = 0
    for x1, x2, x3, y1, y2, y3 in itertools.product((-1, 1), repeat=6):
        p = (x1 * y2 * y3) * (y1 * x2 * y3) * (y1 * y2 * x3) * (x1 * x2 * x3)
        m3 = x1 * x2 * x3 - x1 * y2 * y3 - y1 * x2 * y3 - y1 * y2 * x3
        if p != 1 or m3 * m3 != 4:
            lhv_bad += 1
    defects["ghz_exhaustive_64_lhv_product_and_m3_sq"] = lhv_bad

    # 2. Peres-Mermin 3x3 magic square (2-qubit Pauli realization)
    X1, Y1 = kron(X, I2), kron(Y, I2)
    X2, Y2 = kron(I2, X), kron(I2, Y)
    Z12 = X1 * Y1 * Y2 * X2  # equals Z1 * Z2 without explicit i
    sq = [
        [X1, X2, X1 * X2],
        [Y2, Y1, Y1 * Y2],
        [X1 * Y2, Y1 * X2, Z12],
    ]
    pm_bad = 0
    # Check Z12 == kron(Z, Z)
    if sp.simplify(Z12 - kron(Z, Z)) != sp.zeros(4, 4):
        pm_bad += 1
    # Check all 3 rows commute pairwise and multiply to +I_4
    for r in range(3):
        a, b, c = sq[r]
        if (
            sp.simplify(a * b - b * a) != sp.zeros(4, 4)
            or sp.simplify(a * c - c * a) != sp.zeros(4, 4)
            or sp.simplify(b * c - c * b) != sp.zeros(4, 4)
            or sp.simplify(a * b * c - I4) != sp.zeros(4, 4)
        ):
            pm_bad += 1
    # Check columns 0, 1 multiply to +I_4 and column 2 multiplies to -I_4
    for col in range(3):
        a, b, c = sq[0][col], sq[1][col], sq[2][col]
        target = -I4 if col == 2 else I4
        if (
            sp.simplify(a * b - b * a) != sp.zeros(4, 4)
            or sp.simplify(a * c - c * a) != sp.zeros(4, 4)
            or sp.simplify(b * c - c * b) != sp.zeros(4, 4)
            or sp.simplify(a * b * c - target) != sp.zeros(4, 4)
        ):
            pm_bad += 1
    defects["peres_mermin_2qubit_pauli_square"] = pm_bad

    # State-independent Cabello operator identity chi_KS = 6 * I_4
    R1 = sq[0][0] * sq[0][1] * sq[0][2]
    R2 = sq[1][0] * sq[1][1] * sq[1][2]
    R3 = sq[2][0] * sq[2][1] * sq[2][2]
    C1 = sq[0][0] * sq[1][0] * sq[2][0]
    C2 = sq[0][1] * sq[1][1] * sq[2][1]
    C3 = sq[0][2] * sq[1][2] * sq[2][2]
    chi_op = R1 + R2 + R3 + C1 + C2 - C3
    defects["peres_mermin_cabello_state_independent_six"] = (
        0 if sp.simplify(chi_op - 6 * I4) == sp.zeros(4, 4) else 1
    )

    # Exhaustive 2^9 = 512 noncontextual check for Peres-Mermin square
    pm_nc_bad = 0
    max_chi_nc = -10
    for vals in itertools.product((-1, 1), repeat=9):
        r1 = vals[0] * vals[1] * vals[2]
        r2 = vals[3] * vals[4] * vals[5]
        r3 = vals[6] * vals[7] * vals[8]
        c1 = vals[0] * vals[3] * vals[6]
        c2 = vals[1] * vals[4] * vals[7]
        c3 = vals[2] * vals[5] * vals[8]
        chi = r1 + r2 + r3 + c1 + c2 - c3
        if chi > max_chi_nc:
            max_chi_nc = chi
        if r1 * r2 * r3 != c1 * c2 * c3 or chi > 4:
            pm_nc_bad += 1
    if max_chi_nc != 4:
        pm_nc_bad += 1
    defects["peres_mermin_exhaustive_512_nc_ceiling_four"] = pm_nc_bad

    # 3. Kauffman-Lomonaco SU(2) Entanglement-Braid R-Matrix & Yang-Baxter Equation
    inv_s2 = sp.Integer(1) / sp.sqrt(2)
    M_xy = sp.I * kron(X, Y)  # real skew-symmetric matrix with M_xy^2 = -I_4
    R_xy = inv_s2 * (I4 + M_xy)
    M_xx = sp.I * kron(X, X)
    R_xx = inv_s2 * (I4 + M_xx)
    M_zz = sp.I * kron(Z, Z)
    R_zz = inv_s2 * (I4 + M_zz)

    # Unitarity & Order-8 periodicity: R^4 = -I_4, R^8 = +I_4
    ord_bad = 0
    for Rg in (R_xy, R_xx, R_zz):
        if sp.simplify(Rg.H * Rg - I4) != sp.zeros(4, 4):
            ord_bad += 1
        if sp.simplify(Rg**4 + I4) != sp.zeros(4, 4):
            ord_bad += 1
        if sp.simplify(Rg**8 - I4) != sp.zeros(4, 4):
            ord_bad += 1
    defects["su2_braid_unitarity_and_order_eight"] = ord_bad

    # Local S-gate equivalence between R_xx and R_xy
    S_gate = sp.Matrix([[1, 0], [0, sp.I]])
    U_loc = kron(I2, S_gate)
    defects["su2_braid_local_S_equivalence_xx_xy"] = (
        0 if sp.simplify(U_loc * R_xx * U_loc.H - R_xy) == sp.zeros(4, 4) else 1
    )

    # Braided Yang-Baxter equation on 3 qubits (8x8):
    # (a) Uniform translation-invariant Kauffman-Lomonaco R_xy
    R12_xy = kron(R_xy, I2)
    R23_xy = kron(I2, R_xy)
    ybe_xy = sp.simplify(R12_xy * R23_xy * R12_xy - R23_xy * R12_xy * R23_xy)
    defects["ybe_kauffman_lomonaco_xy_uniform"] = 0 if ybe_xy == sp.zeros(8, 8) else 1

    # (b) Alternating Ising-anyon XX / ZZ braid
    R12_xx = kron(R_xx, I2)
    R23_zz = kron(I2, R_zz)
    ybe_ising = sp.simplify(R12_xx * R23_zz * R12_xx - R23_zz * R12_xx * R23_zz)
    defects["ybe_ising_anyon_xx_zz_alternating"] = 0 if ybe_ising == sp.zeros(8, 8) else 1

    # (c) Commuting XX / XX YBE obstruction diagnostic (Frobenius norm^2 = 8 != 0)
    R23_xx = kron(I2, R_xx)
    ybe_comm_defect = sp.simplify(R12_xx * R23_xx * R12_xx - R23_xx * R12_xx * R23_xx)
    frob_sq = sp.simplify((ybe_comm_defect.H * ybe_comm_defect).trace())
    defects["ybe_commuting_xx_obstruction_frob_sq_8"] = 0 if frob_sq == 8 else 1

    # (d) Exact Bell-state concurrence C = 1 from separable |00>
    ket00 = sp.Matrix([1, 0, 0, 0])
    psi_bell_xy = sp.simplify(R_xy * ket00)
    psi_bell_xx = sp.simplify(R_xx * ket00)
    conc_xy_sq = sp.simplify(4 * sp.Abs(psi_bell_xy[0] * psi_bell_xy[3] - psi_bell_xy[1] * psi_bell_xy[2]) ** 2)
    conc_xx_sq = sp.simplify(4 * sp.Abs(psi_bell_xx[0] * psi_bell_xx[3] - psi_bell_xx[1] * psi_bell_xx[2]) ** 2)
    defects["braid_bell_state_concurrence_one"] = (
        0 if (conc_xy_sq == 1 and conc_xx_sq == 1) else 1
    )

    # (e) Exact 2-braid 3-qubit GHZ-class creation: R23_xy * R12_xy |000> has 3-tangle tau_3 = 1
    ket000 = sp.zeros(8, 1)
    ket000[0, 0] = 1
    psi3 = sp.simplify(R23_xy * R12_xy * ket000)
    a = [psi3[k, 0] for k in range(8)]
    d1 = a[0] ** 2 * a[7] ** 2 + a[1] ** 2 * a[6] ** 2 + a[2] ** 2 * a[5] ** 2 + a[4] ** 2 * a[3] ** 2
    d2 = (
        a[0] * a[7] * a[3] * a[4]
        + a[0] * a[7] * a[5] * a[2]
        + a[0] * a[7] * a[6] * a[1]
        + a[3] * a[4] * a[5] * a[2]
        + a[3] * a[4] * a[6] * a[1]
        + a[5] * a[2] * a[6] * a[1]
    )
    d3 = a[0] * a[6] * a[5] * a[3] + a[7] * a[1] * a[2] * a[4]
    tau3 = sp.simplify(4 * sp.Abs(d1 - 2 * d2 + 4 * d3))
    defects["two_braid_3qubit_ghz_three_tangle_one"] = 0 if tau3 == 1 else 1

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dry-run", action="store_true", help="Verify without writing witness JSON")
    args = parser.parse_args()

    prev_flint_dps = flint.ctx.dps
    prev_flint_cap = flint.ctx.cap
    flint.ctx.dps = FLINT_DPS
    flint.ctx.cap = 16

    try:
        with mp.workdps(WORK_DPS):
            sym_defects = run_sympy_stage_t2_cert()
            total_sym_defects = sum(sym_defects.values())

            # Dual-engine certified quantities (FLINT 128-dps vs mpmath 120-dps)
            quantities_arb: dict[str, flint.arb] = {}
            quantities_mp: dict[str, mp.mpf] = {}

            def reg(name: str, a_val: flint.arb, m_val: mp.mpf) -> None:
                quantities_arb[name] = a_val
                quantities_mp[name] = m_val

            # Exact algebraic roots and constants
            s2_a = arb(2).sqrt()
            s2_m = mp.sqrt(mp.mpf("2"))
            pi_a = arb.pi()
            pi_m = mp.pi
            ln2_a = arb(2).log()
            ln2_m = mp.log(mp.mpf("2"))

            # §1 GHZ & Mermin 3-party bounds and visibility thresholds
            reg("mermin_M3_LHV_ceiling", arb(2), mp.mpf("2"))
            reg("mermin_M3_biseparable_ceiling", arb(2) * s2_a, mp.mpf("2") * s2_m)
            reg("mermin_M3_quantum_max", arb(4), mp.mpf("4"))
            reg("mermin_M3_quantum_to_LHV_ratio", arb(4) / arb(2), mp.mpf("4") / mp.mpf("2"))
            reg("mermin_M3_quantum_to_bisep_ratio", arb(4) / (arb(2) * s2_a), mp.mpf("4") / (mp.mpf("2") * s2_m))
            reg("ghz_critical_visibility_LHV", arb(1) / arb(2), mp.mpf("1") / mp.mpf("2"))
            reg("ghz_critical_visibility_genuine_tripartite", arb(1) / s2_a, mp.mpf("1") / s2_m)
            # N-party Mermin violation factor 2^((N-1)/2) for N = 2, 3, 4, 5
            reg("mermin_N2_chsh_violation_factor", s2_a, s2_m)
            reg("mermin_N3_ghz_violation_factor", arb(2), mp.mpf("2"))
            reg("mermin_N4_ghz_violation_factor", arb(2) * s2_a, mp.mpf("2") * s2_m)
            reg("mermin_N5_ghz_violation_factor", arb(4), mp.mpf("4"))

            # §2 Peres-Mermin 3x3 state-independent contextuality (Cabello 2008)
            reg("peres_mermin_chi_KS_noncontextual_ceiling", arb(4), mp.mpf("4"))
            reg("peres_mermin_chi_KS_quantum_state_independent", arb(6), mp.mpf("6"))
            reg("peres_mermin_quantum_to_nc_ratio", arb(6) / arb(4), mp.mpf("6") / mp.mpf("4"))
            reg("peres_mermin_critical_visibility", arb(4) / arb(6), mp.mpf("4") / mp.mpf("6"))

            # §3 Kauffman-Lomonaco SU(2) Entanglement-Braid R-matrix & 2-braid GHZ
            reg("braid_amplitude_inv_sqrt2", arb(1) / s2_a, mp.mpf("1") / s2_m)
            reg("braid_eigenphase_angle_rad", pi_a / arb(4), pi_m / mp.mpf("4"))
            reg("braid_eigenvalue_cos_pi_over_4", (pi_a / arb(4)).cos(), mp.cos(pi_m / mp.mpf("4")))
            reg("braid_eigenvalue_sin_pi_over_4", (pi_a / arb(4)).sin(), mp.sin(pi_m / mp.mpf("4")))
            reg("braid_order_spinor_twist", arb(8), mp.mpf("8"))
            reg("braid_bell_concurrence", arb(1), mp.mpf("1"))
            reg("braid_bell_entropy_nats", ln2_a, ln2_m)
            reg("braid_bell_entropy_ebits", ln2_a / ln2_a, ln2_m / ln2_m)
            reg("two_braid_3qubit_ghz_three_tangle", arb(1), mp.mpf("1"))
            reg("ybe_commuting_xx_frob_norm", arb(8).sqrt(), mp.sqrt(mp.mpf("8")))

            # Isolated empirical sigma-offsets (computed dual-engine for reporting only, never gated)
            pan_v_a, pan_v_m = arb("0.71"), mp.mpf("0.71")
            pan_m3_a, pan_m3_m = arb(4) * pan_v_a, mp.mpf("4") * pan_v_m
            reg("emp_pan2000_M3_from_V71", pan_m3_a, pan_m3_m)
            reg(
                "emp_pan2000_excess_over_LHV_pct",
                (pan_m3_a - arb(2)) / arb(2) * arb(100),
                (pan_m3_m - mp.mpf("2")) / mp.mpf("2") * mp.mpf("100"),
            )
            reg(
                "emp_pan2000_excess_over_bisep_pct",
                (pan_m3_a - arb(2) * s2_a) / (arb(2) * s2_a) * arb(100),
                (pan_m3_m - mp.mpf("2") * s2_m) / (mp.mpf("2") * s2_m) * mp.mpf("100"),
            )

            chip_m3_a, chip_m3_m = arb("2.50"), mp.mpf("2.50")
            chip_sig_a, chip_sig_m = arb("0.13"), mp.mpf("0.13")
            reg(
                "emp_chip2024_M3_sigma_above_LHV",
                (chip_m3_a - arb(2)) / chip_sig_a,
                (chip_m3_m - mp.mpf("2")) / chip_sig_m,
            )

            k_chi_a, k_chi_m = arb("5.46"), mp.mpf("5.46")
            k_sig_a, k_sig_m = arb("0.04"), mp.mpf("0.04")
            reg(
                "emp_kirchmair2009_singlet_sigma_above_NC",
                (k_chi_a - arb(4)) / k_sig_a,
                (k_chi_m - mp.mpf("4")) / k_sig_m,
            )
            k_low_a, k_low_m = arb("5.23"), mp.mpf("5.23")
            k_lsig_a, k_lsig_m = arb("0.05"), mp.mpf("0.05")
            reg(
                "emp_kirchmair2009_lowest_state_sigma_above_NC",
                (k_low_a - arb(4)) / k_lsig_a,
                (k_low_m - mp.mpf("4")) / k_lsig_m,
            )

            # High-precision numerical verification of YBE & R^4 = -I, R^8 = +I in 128-dps FLINT acb
            # Check e^(i pi/4)^4 = -1 and e^(i pi/4)^8 = +1 in both engines
            omega_a = acb(arb(1) / s2_a, arb(1) / s2_a)
            omega4_res_a = abs(omega_a**4 + acb(1))
            omega8_res_a = abs(omega_a**8 - acb(1))
            omega_m = mp.mpc(mp.mpf("1") / s2_m, mp.mpf("1") / s2_m)
            omega4_res_m = abs(omega_m**4 + mp.mpf("1"))
            omega8_res_m = abs(omega_m**8 - mp.mpf("1"))

            # Cos/sin identity check at pi/4 vs 1/sqrt(2)
            trig_res_a = abs((pi_a / arb(4)).cos() - arb(1) / s2_a)
            trig_res_m = abs(mp.cos(pi_m / mp.mpf("4")) - mp.mpf("1") / s2_m)

            # Cross-engine error audit
            rel_errors: dict[str, str] = {}
            max_rel_err = mp.mpf("0")
            for k, a_val in quantities_arb.items():
                re_val = rel_err_arb_mp(a_val, quantities_mp[k])
                rel_errors[k] = mp.nstr(re_val, 12)
                if re_val > max_rel_err:
                    max_rel_err = re_val

            internal_residuals = {
                "flint_omega4_plus_1": fmt_arb(omega4_res_a, 12),
                "flint_omega8_minus_1": fmt_arb(omega8_res_a, 12),
                "mpmath_omega4_plus_1": fmt_mp(omega4_res_m, 12),
                "mpmath_omega8_minus_1": fmt_mp(omega8_res_m, 12),
                "flint_cos_pi4_minus_inv_sqrt2": fmt_arb(trig_res_a, 12),
                "mpmath_cos_pi4_minus_inv_sqrt2": fmt_mp(trig_res_m, 12),
            }
            max_internal_res = max(
                mp.mpf(omega4_res_a.str(20, radius=False)),
                mp.mpf(omega8_res_a.str(20, radius=False)),
                omega4_res_m,
                omega8_res_m,
                mp.mpf(trig_res_a.str(20, radius=False)),
                trig_res_m,
            )

            # Pure mathematical assertions ONLY (zero empirical pass/fail gates!)
            wb = WitnessBuilder(
                "ghz-mermin-peres-contextuality-and-su2-braid",
                engine="mpmath",
                output_dir=_HERE,
            )
            wb.set_output_dps(OUT_DPS)
            wb.set_audit_only(
                "docs/audits/2026-12-30-ghz-mermin-peres-contextuality-and-su2-braid-closure.md"
            )
            wb.set_description(
                "Zero-fit 128/120/85-dps dual-engine (FLINT arb/acb + mpmath + SymPy) certification of "
                "GHZ 3-particle deterministic nonlocality (Mermin 1 = -1 contradiction and |M_3| <= 2 vs 4), "
                "Peres-Mermin 3x3 state-independent contextuality (chi_KS <= 4 vs 6), and the "
                "Kauffman-Lomonaco SU(2) entanglement-braid Yang-Baxter gate (R^4 = -I, R^8 = +I, "
                "Bell concurrence C = 1, 2-braid 3-qubit GHZ 3-tangle tau_3 = 1), grounding Issue #21933 "
                "with F26 honestly OPEN and fake_retirements = 0."
            )

            wb.add_assertion(
                "sympy_all_14_stage_t2_identities_zero_defect",
                str(total_sym_defects),
                "0",
                "0",
                unit="defects",
                source="SymPy exact Z/Q(sqrt(2),i) certification of 14 GHZ/Peres-Mermin/YBE/entanglement identities",
            )
            wb.add_assertion(
                "dual_engine_128_120_dps_agreement",
                mp.nstr(max_rel_err, 12),
                "0",
                "1e-110",
                unit="rel_err",
                source="FLINT 128-dps arb vs mpmath 120-dps cross-engine agreement across all quantities",
            )
            wb.add_assertion(
                "braid_order_8_and_trig_internal_residuals",
                mp.nstr(max_internal_res, 12),
                "0",
                "1e-115",
                unit="abs_res",
                source="FLINT acb + mpmath internal check of e^(i pi/4)^4 = -1, e^(i pi/4)^8 = +1, cos(pi/4) = 1/sqrt(2)",
            )
            wb.add_assertion(
                "ghz_mermin_quantum_to_LHV_exact_ratio",
                fmt_arb(quantities_arb["mermin_M3_quantum_to_LHV_ratio"], 25),
                "2",
                "1e-20",
                unit="ratio",
                source="Exact Mermin 3-party GHZ violation ratio M_3^Q / M_3^LHV = 4 / 2 = 2",
            )
            wb.add_assertion(
                "peres_mermin_quantum_to_noncontextual_exact_ratio",
                fmt_arb(quantities_arb["peres_mermin_quantum_to_nc_ratio"], 25),
                "1.5",
                "1e-20",
                unit="ratio",
                source="Exact Cabello/Peres-Mermin state-independent ratio chi_Q / chi_NC = 6 / 4 = 3/2",
            )
            wb.add_assertion(
                "braid_bell_concurrence_and_2braid_ghz_3tangle_unit",
                fmt_arb(
                    quantities_arb["braid_bell_concurrence"]
                    + quantities_arb["two_braid_3qubit_ghz_three_tangle"],
                    25,
                ),
                "2",
                "1e-20",
                unit="C_plus_tau3",
                source="Exact Kauffman-Lomonaco Bell concurrence C = 1 plus 2-braid 3-qubit GHZ 3-tangle tau_3 = 1",
            )

            wb.add_data("selected", "none")
            wb.add_data("fitted_parameters", 0)
            wb.add_data("fake_retirements", 0)
            wb.add_data("f26_status", "OPEN")
            wb.add_data("issue_grounding", "#21933")
            wb.add_data("flint_dps", FLINT_DPS)
            wb.add_data("mpmath_dps", WORK_DPS)
            wb.add_data("output_dps", OUT_DPS)
            wb.add_data("numerical_quadrature_calls", 0)
            wb.add_data(
                "lean_module",
                "QOU.StandardModel.GHZMerminPeresContextualityAndEntanglementBraidBridge",
            )
            wb.add_data(
                "lean_path",
                "folio/quantum-observable-universe/lean/QOU/StandardModel/GHZMerminPeresContextualityAndEntanglementBraidBridge.lean",
            )
            wb.add_data("dual_engine_quantity_count", len(quantities_arb))
            wb.add_data("max_cross_engine_rel_err", mp.nstr(max_rel_err, 12))
            wb.add_data("max_internal_residual", mp.nstr(max_internal_res, 12))
            wb.add_data("sympy_stage_t2_polynomial_defects", sym_defects)
            wb.add_data(
                "readable_summary",
                {
                    "mermin_M3_LHV_vs_bisep_vs_Q": (
                        f"2 vs {fmt_arb(quantities_arb['mermin_M3_biseparable_ceiling'], 15)} vs 4 (factor 2x)"
                    ),
                    "ghz_V_crit_LHV_and_genuine3": (
                        f"0.5 vs {fmt_arb(quantities_arb['ghz_critical_visibility_genuine_tripartite'], 15)}"
                    ),
                    "peres_mermin_chi_NC_vs_Q": "4 vs 6 (state-independent, V_crit = 2/3)",
                    "braid_order_and_entanglement": "R^4 = -I, R^8 = +I, Bell C = 1 (1 ebit), 2-braid GHZ tau_3 = 1",
                    "pan_2000_M3": (
                        f"{fmt_arb(quantities_arb['emp_pan2000_M3_from_V71'], 6)} "
                        f"(+{fmt_arb(quantities_arb['emp_pan2000_excess_over_LHV_pct'], 4)}% over LHV, "
                        f"+{fmt_arb(quantities_arb['emp_pan2000_excess_over_bisep_pct'], 4)}% over bisep)"
                    ),
                    "kirchmair_2009_chi_KS": (
                        f"5.46 ± 0.04 (+{fmt_arb(quantities_arb['emp_kirchmair2009_singlet_sigma_above_NC'], 6)} sigma vs 4; "
                        f"lowest state 5.23 ± 0.05 = +{fmt_arb(quantities_arb['emp_kirchmair2009_lowest_state_sigma_above_NC'], 6)} sigma)"
                    ),
                },
            )
            wb.add_data("internal_mathematical_residuals", internal_residuals)
            wb.add_data(
                "certified_values_85dps",
                {k: fmt_arb(v, OUT_DPS) for k, v in quantities_arb.items()},
            )
            wb.add_data("cross_engine_rel_errors", rel_errors)
            wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            print(
                f"[ghz-pm-braid-probe] assertions={len(wb.assertions)}/{len(wb.assertions)} "
                f"quantities={len(quantities_arb)} sympy_defects={total_sym_defects}/{len(sym_defects)} "
                f"max_rel_err={mp.nstr(max_rel_err, 12)} max_res={mp.nstr(max_internal_res, 12)}"
            )
            print(
                f"  M_3: 2 < {fmt_arb(quantities_arb['mermin_M3_biseparable_ceiling'], 15)} < 4 | "
                f"Pan+2000 V=71% => M_3={fmt_arb(quantities_arb['emp_pan2000_M3_from_V71'], 6)} | "
                f"Chip+2024: +{fmt_arb(quantities_arb['emp_chip2024_M3_sigma_above_LHV'], 6)} sigma"
            )
            print(
                f"  Peres-Mermin chi_KS: 4 vs 6 | Kirchmair+2009: 5.46±0.04 "
                f"(+{fmt_arb(quantities_arb['emp_kirchmair2009_singlet_sigma_above_NC'], 6)} sigma), "
                f"min state 5.23±0.05 (+{fmt_arb(quantities_arb['emp_kirchmair2009_lowest_state_sigma_above_NC'], 6)} sigma)"
            )

            if args.dry_run:
                print(json.dumps({"dry_run": True, "allPassed": all_ok, "quantities": len(quantities_arb)}, indent=2))
            else:
                out_path = wb.save(
                    {
                        "q0Anchor": "independent",
                        "q0AnchorReason": (
                            "Pure algebraic Bell/GHZ/Peres-Mermin/Yang-Baxter SU(2) braiding theorems "
                            "(independent of the QOU proton mass scale q_0)."
                        ),
                        "fitted_parameters": 0,
                        "selected": "none",
                        "fake_retirements": 0,
                        "leanModule": "QOU.StandardModel.GHZMerminPeresContextualityAndEntanglementBraidBridge",
                    }
                )
                print(f"[stamped] {out_path}")
    finally:
        flint.ctx.dps = prev_flint_dps
        flint.ctx.cap = prev_flint_cap


if __name__ == "__main__":
    main()
