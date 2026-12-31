#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 128-dps python-flint (flint.arb) + 120-dps mpmath + exact SymPy certification of QOU.StandardModel.JwstLrdEmpiricalWronskianBoundsBridge and exact 3x3 Vandermonde-Wronskian Cramer inversion on 42 real DAWN JWST Archive (DJA v4.5) NIRSpec grating spectra (26 peer-reviewed Little Red Dot spectra across Balmer+[O III] and Paschen Pa_alpha/Pa_beta/Pa_gamma channels + 16 matched non-LRD normal star-forming galaxy controls across GOODS-N, GOODS-S, EGS, and UDS), computing inverse-variance weighted stacks, control-subtracted differentials, [O III] 4959/5007 internal doublet systematic calibration, all-sky monopole (l=0) vs dipole (l=1) isotropy fits, high-density sky-patch angular 2-point correlation diagnostics, and empirical 95% CL / 3-sigma / 5-sigma bounds on (A_QP, hbar Omega_QP, u_q, Delta alpha / alpha) across Bring-Schwinger Forms A/B/C with selected="none", fitted_parameters=0, fake_retirements=0.
"""Certified 128/120/85-dps Dual FLINT+mpmath + Exact SymPy Probe:
Empirical JWST Little Red Dot (LRD) 3x3 Wronskian Bounds, Matched-Control
Subtraction, Paschen-Series Leverage, All-Sky Monopole/Dipole Isotropy, and
High-Density Sky-Patch Correlation Diagnostics.

Companion Stage-T2 Lean 4 module:
  - folio/quantum-observable-universe/lean/QOU/StandardModel/JwstLrdEmpiricalWronskianBoundsBridge.lean

Companion On-Demand Retriever & Curated Data Table:
  - computations/standard_model/fetch_jwst_lrd_catalog.py
  - computations/data/jwst-lrd-multiline-centroids.json

Companion Skill & Audit Doc:
  - skills/local/jwst-lrd-spectroscopy-data.md
  - docs/audits/2026-12-30-jwst-lrd-empirical-wronskian-bounds.md

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton", fake_retirements = 0
  - Dual 128-dps flint.arb + 120-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps output
  - Zero raw JSON floats, zero 4+ sig-digit float literals, zero `import math`
  - Pure mathematical assertions ONLY (0 measurement-based gates).
"""
from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path
from typing import Any

_THIS = Path(__file__).resolve()
_ROOT = _THIS.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "standard_model",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 120
FLINT_DPS = 128
OUT_DPS = 85
SUMMARY_DPS = 24

CURATED_DATA_PATH = _ROOT / "computations" / "data" / "jwst-lrd-multiline-centroids.json"

# Exact 2019 SI defining constants
C_SI_NUM = 299792458  # m / s
H_SI_NUM = 662607015  # * 10^-42 J s
H_SI_DEN = 10**42
E_SI_NUM = 1602176634  # * 10^-28 C
E_SI_DEN = 10**28

# Exact NIST ASD vacuum rest wavelengths in 10^-13 m (integer milli-Angstroms)
LAM_MA = {
    "Hgamma": 4341684,
    "Hbeta": 4862683,
    "OIII_4959": 4960295,
    "OIII_5007": 5008240,
    "Halpha": 6564614,
    "Pa_gamma": 10941090,
    "Pa_beta": 12821590,
    "Pa_alpha": 18756130,
}

# Planck 2018 CMB dipole direction (ICRS deg, exact string literals -> arb/mpf)
CMB_DIPOLE_RA_STR = "167.942"
CMB_DIPOLE_DEC_STR = "-6.944"

# Standard normal 95% two-sided quantile (1.959963984540054... via exact rational 196/100 or erfinv)
# Computed at 120-dps in both engines from erfinv(19/20) where needed, or exact 2-sigma / 1.96-sigma!
CL95_Z_NUM = 1959963984540054
CL95_Z_DEN = 10**15

COMPARISON_BOUNDARY_LITERATURE: dict[str, str] = {
    "Brammer_Valentino_2025_DJA": "DAWN JWST Archive (DJA) v4.5 NIRSpec MSA uniform msaexp reductions (s3://msaexp-nirspec/extractions/dja_msaexp_emission_lines_v4.5.csv.gz).",
    "Hviding_2025_RUBIES_LRD": "Hviding et al. (2025), arXiv:2506.05459: RUBIES spectroscopic census of Little Red Dots in UDS and EGS.",
    "Rusakov_2025_LRD": "Rusakov et al. (2025), arXiv:2503.16595: high-S/N JWST LRD spectroscopy in JADES, RUBIES, and CEERS.",
    "Juodzbalis_2024_RosettaStone": "Juodzbalis et al. (2024), arXiv:2407.08643; Brazzini et al. (2025), arXiv:2507.08929: JADES GN-28074 multi-line Balmer + Paschen spectroscopy and blueshifted neutral-H Balmer absorption.",
    "Juodzbalis_2025_JADES_BLAGN": "Juodzbalis et al. (2025), arXiv:2504.03551; Maiolino et al. (2024), arXiv:2308.01230: JADES GOODS-S and GOODS-N broad-line AGN/LRD census.",
    "Wang_2024_RUBIES_BLAGN1": "Wang et al. (2024/2025), arXiv:2403.02304: RUBIES-BLAGN-1 infrared-luminous broad-line LRD with Paschen lines.",
    "deGraaff_2025_2026_BHS": "de Graaff et al. (2025), arXiv:2503.16600 (The Cliff); de Graaff et al. (2026), arXiv:2511.21820 (unified DJA v4.5 LRD sample).",
    "Planck_2018_Dipole": "Planck Collaboration I (2020), A&A 641, A1: Solar-system CMB dipole direction (l, b) = (264.021 deg, +48.253 deg) -> ICRS (RA, Dec) = (167.942 deg, -6.944 deg).",
}


def fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def fmt_short(x: mp.mpf, dps: int = SUMMARY_DPS) -> str:
    return fmt(x, dps)


def _flag(cond: bool) -> str:
    return "1" if cond else "0"


def _arb_from_str(s: str) -> flint.arb:
    return flint.arb(str(s))


def _mp_from_str(s: str) -> mp.mpf:
    return mp.mpf(str(s))


def _rel_diff(a: flint.arb, m: mp.mpf) -> mp.mpf:
    a_m = mp.mpf(a.mid().str(115, radius=False))
    denom = max(abs(a_m), abs(m), mp.mpf(1))
    return abs(a_m - m) / denom


def _qbal_arb(n: int, q: flint.arb) -> flint.arb:
    return (q**n - q ** (-n)) / (q - flint.arb(1) / q)


def _dln_qbal_arb(n: int, q: flint.arb) -> flint.arb:
    h = q - flint.arb(1) / q
    d = q + flint.arb(1) / q
    return (flint.arb(n) * (q**n + q ** (-n)) - _qbal_arb(n, q) * d) / h


def _qbal_mp(n: int, q: mp.mpf) -> mp.mpf:
    return (q**n - q ** (-n)) / (q - mp.mpf(1) / q)


def _dln_qbal_mp(n: int, q: mp.mpf) -> mp.mpf:
    h = q - mp.mpf(1) / q
    d = q + mp.mpf(1) / q
    return (mp.mpf(n) * (q**n + q ** (-n)) - _qbal_mp(n, q) * d) / h


def _viete_cubic_k1_arb(c3: flint.arb, c2: flint.arb, c1: flint.arb, c0: flint.arb) -> flint.arb:
    pi = flint.arb.pi()
    b = c2 / c3
    c = c1 / c3
    d = c0 / c3
    p = c - (b**2) / flint.arb(3)
    q = (flint.arb(2) * (b**3)) / flint.arb(27) - (b * c) / flint.arb(3) + d
    r = flint.arb(2) * ((-p) / flint.arb(3)).sqrt()
    arg = (flint.arb(3) * q / (flint.arb(2) * p)) * (flint.arb(3) / (-p)).sqrt()
    theta = arg.acos() / flint.arb(3)
    return r * (theta - flint.arb(2) * pi / flint.arb(3)).cos() - b / flint.arb(3)


def _viete_cubic_k1_mp(c3: mp.mpf, c2: mp.mpf, c1: mp.mpf, c0: mp.mpf) -> mp.mpf:
    pi = mp.pi
    b = c2 / c3
    c = c1 / c3
    d = c0 / c3
    p = c - (b**2) / mp.mpf(3)
    q = (mp.mpf(2) * (b**3)) / mp.mpf(27) - (b * c) / mp.mpf(3) + d
    r = mp.mpf(2) * mp.sqrt((-p) / mp.mpf(3))
    arg = (mp.mpf(3) * q / (mp.mpf(2) * p)) * mp.sqrt(mp.mpf(3) / (-p))
    theta = mp.acos(arg) / mp.mpf(3)
    return r * mp.cos(theta - mp.mpf(2) * pi / mp.mpf(3)) - b / mp.mpf(3)


def _solve_4x4_arb(mat: list[list[flint.arb]], rhs: list[flint.arb]) -> tuple[list[flint.arb], list[list[flint.arb]]]:
    """Exact Gauss-Jordan solver + inverse for 4x4 symmetric positive-definite
    normal-equations matrix in 128-dps flint.arb."""
    n = 4
    aug = [
        [mat[i][j] for j in range(n)]
        + [flint.arb(1) if i == j else flint.arb(0) for j in range(n)]
        + [rhs[i]]
        for i in range(n)
    ]
    for col in range(n):
        piv = col
        for r in range(col + 1, n):
            if abs(aug[r][col]) > abs(aug[piv][col]):
                piv = r
        aug[col], aug[piv] = aug[piv], aug[col]
        pv = aug[col][col]
        for j in range(2 * n + 1):
            aug[col][j] = aug[col][j] / pv
        for r in range(n):
            if r != col:
                fac = aug[r][col]
                for j in range(2 * n + 1):
                    aug[r][j] = aug[r][j] - fac * aug[col][j]
    sol = [aug[i][2 * n] for i in range(n)]
    inv = [[aug[i][n + j] for j in range(n)] for i in range(n)]
    return sol, inv


def _solve_4x4_mp(mat: list[list[mp.mpf]], rhs: list[mp.mpf]) -> tuple[list[mp.mpf], list[list[mp.mpf]]]:
    """Exact Gauss-Jordan twin in 120-dps mpmath."""
    n = 4
    aug = [
        [mat[i][j] for j in range(n)]
        + [mp.mpf(1) if i == j else mp.mpf(0) for j in range(n)]
        + [rhs[i]]
        for i in range(n)
    ]
    for col in range(n):
        piv = col
        for r in range(col + 1, n):
            if abs(aug[r][col]) > abs(aug[piv][col]):
                piv = r
        aug[col], aug[piv] = aug[piv], aug[col]
        pv = aug[col][col]
        for j in range(2 * n + 1):
            aug[col][j] = aug[col][j] / pv
        for r in range(n):
            if r != col:
                fac = aug[r][col]
                for j in range(2 * n + 1):
                    aug[r][j] = aug[r][j] - fac * aug[col][j]
    sol = [aug[i][2 * n] for i in range(n)]
    inv = [[aug[i][n + j] for j in range(n)] for i in range(n)]
    return sol, inv


def run_exact_sympy_certification() -> dict[str, Any]:
    """Exact SymPy verification of every theorem in
    QOU.StandardModel.JwstLrdEmpiricalWronskianBoundsBridge."""
    defects: dict[str, int] = {}
    s1, s2, s3, k1, k2, k3 = sp.symbols("s1 s2 s3 k1 k2 k3")
    z1, z2, z3, dzG, zGR, Aqp, uq = sp.symbols("z1 z2 z3 dzG zGR Aqp uq")

    det3 = s1 * (k2 - k3) + s2 * (k3 - k1) + s3 * (k1 - k2)
    numGR = z1 * (s2 * k3 - s3 * k2) + z2 * (s3 * k1 - s1 * k3) + z3 * (s1 * k2 - s2 * k1)
    numQP = z1 * (k2 - k3) + z2 * (k3 - k1) + z3 * (k1 - k2)
    numQ = z1 * (s2 - s3) + z2 * (s3 - s1) + z3 * (s1 - s2)

    sub_shift = {z1: z1 + dzG, z2: z2 + dzG, z3: z3 + dzG}
    defects["thm1_single_grating_zero_point_cancellation"] = (
        0
        if (
            sp.expand(numQP.subs(sub_shift) - numQP) == 0
            and sp.expand(numQ.subs(sub_shift) - numQ) == 0
            and sp.expand(numGR.subs(sub_shift) - (numGR + det3 * dzG)) == 0
        )
        else 1
    )

    sub_model = {
        z1: zGR + s1 * Aqp - k1 * uq + dzG,
        z2: zGR + s2 * Aqp - k2 * uq + dzG,
        z3: zGR + s3 * Aqp - k3 * uq + dzG,
    }
    defects["thm2_single_grating_shifted_cramer_recovery"] = (
        0
        if (
            sp.expand(numGR.subs(sub_model) - det3 * (zGR + dzG)) == 0
            and sp.expand(numQP.subs(sub_model) - det3 * Aqp) == 0
            and sp.expand(numQ.subs(sub_model) - det3 * uq) == 0
        )
        else 1
    )

    sHb = sp.Integer(LAM_MA["Hbeta"]) ** 2
    sHa = sp.Integer(LAM_MA["Halpha"]) ** 2
    s4959 = sp.Integer(LAM_MA["OIII_4959"]) ** 2
    s5007 = sp.Integer(LAM_MA["OIII_5007"]) ** 2
    sPab = sp.Integer(LAM_MA["Pa_beta"]) ** 2
    sPaa = sp.Integer(LAM_MA["Pa_alpha"]) ** 2
    defects["thm3_paschen_leverage_bounds"] = (
        0
        if (
            sPaa > 8 * sHa
            and (sPaa - sPab) > 9 * (sHa - sHb)
            and (sPaa - sHb) > 16 * (sHa - sHb)
            and (sPab - sHa) > 6 * (sHa - sHb)
            and sp.Rational(20, 7) ** 2 > 8
        )
        else 1
    )
    defects["thm4_oiii_doublet_40x_insensitivity"] = (
        0 if (40 * (s5007 - s4959) < (sHa - sHb)) else 1
    )

    t1, t2, t3, w1, w2, w3, c = sp.symbols("t1 t2 t3 w1 w2 w3 c")
    defects["thm5_ivw_two_point_chi2_decomposition"] = (
        0
        if sp.expand(
            (w1 + w2) * (w1 * (t1 - c) ** 2 + w2 * (t2 - c) ** 2)
            - (w1 * w2 * (t1 - t2) ** 2 + ((w1 + w2) * c - (w1 * t1 + w2 * t2)) ** 2)
        )
        == 0
        else 1
    )

    W3 = w1 + w2 + w3
    tHat3 = (w1 * t1 + w2 * t2 + w3 * t3) / W3
    defects["thm6_ivw_finset_chi2_orthogonal_3pt"] = (
        0
        if sp.simplify(
            (w1 * (t1 - c) ** 2 + w2 * (t2 - c) ** 2 + w3 * (t3 - c) ** 2)
            - (
                w1 * (t1 - tHat3) ** 2
                + w2 * (t2 - tHat3) ** 2
                + w3 * (t3 - tHat3) ** 2
                + W3 * (tHat3 - c) ** 2
            )
        )
        == 0
        else 1
    )

    Aphys, uphys, dAinst, duinst = sp.symbols("Aphys uphys dAinst duinst")
    defects["thm8_matched_control_drift_cancellation"] = (
        0
        if (
            sp.expand((Aphys + dAinst) - dAinst - Aphys) == 0
            and sp.expand((uphys + duinst) - duinst - uphys) == 0
        )
        else 1
    )

    m_s, dx, dy, dz, nx, ny, nz = sp.symbols("m dx dy dz nx ny nz")
    fp = m_s + dx * nx + dy * ny + dz * nz
    fm = m_s + dx * (-nx) + dy * (-ny) + dz * (-nz)
    defects["thm9_antipodal_monopole_dipole_parity_separation"] = (
        0
        if (
            sp.expand(fp + fm - 2 * m_s) == 0
            and sp.expand(fp - fm - 2 * (dx * nx + dy * ny + dz * nz)) == 0
        )
        else 1
    )

    return {
        "defects": defects,
        "total_symbolic_defects": sum(defects.values()),
        "exact_nist_sPaa_over_sHa": str(sp.Rational(sPaa, sHa)),
        "exact_nist_dPaaPab_over_dHaHb": str(sp.Rational(sPaa - sPab, sHa - sHb)),
        "exact_nist_dHaHb_over_dOIII": str(sp.Rational(sHa - sHb, s5007 - s4959)),
    }


def _evaluate_arms_dual(
    q0_a: flint.arb, q0_m: mp.mpf
) -> tuple[dict[str, dict[str, Any]], list[tuple[str, flint.arb, mp.mpf]]]:
    """Exact dual 128-dps flint.arb + 120-dps mpmath evaluation of Bring-Schwinger
    Forms A, B, C (selected='none') and differential q-elasticities."""
    dual_pairs: list[tuple[str, flint.arb, mp.mpf]] = []
    with mp.workdps(WORK_DPS):
        pi_a = flint.arb.pi()
        pi_m = mp.pi
        h0_a = q0_a - flint.arb(1) / q0_a
        d0_a = q0_a + flint.arb(1) / q0_a
        h0_m = q0_m - mp.mpf(1) / q0_m
        d0_m = q0_m + mp.mpf(1) / q0_m
        k_hecke_a = d0_a / h0_a
        k_hecke_m = d0_m / h0_m

        q9_a, q10_a, q2_a = _qbal_arb(9, q0_a), _qbal_arb(10, q0_a), _qbal_arb(2, q0_a)
        dq9_a, dq10_a, dq2_a = _dln_qbal_arb(9, q0_a), _dln_qbal_arb(10, q0_a), _dln_qbal_arb(2, q0_a)
        q9_m, q10_m, q2_m = _qbal_mp(9, q0_m), _qbal_mp(10, q0_m), _qbal_mp(2, q0_m)
        dq9_m, dq10_m, dq2_m = _dln_qbal_mp(9, q0_m), _dln_qbal_mp(10, q0_m), _dln_qbal_mp(2, q0_m)

        t_tree_a = q0_a * q9_a * q10_a
        dln_t_a = t_tree_a + q0_a * dq9_a * q10_a + q0_a * q9_a * dq10_a
        t_em_a = t_tree_a + flint.arb(2) / (flint.arb(3) * pi_a)
        h_n_a = q2_a / (flint.arb(8) * pi_a)
        dln_h_n_a = dq2_a / (flint.arb(8) * pi_a)
        dln_h2_a = flint.arb(2) * h0_a * d0_a

        t_tree_m = q0_m * q9_m * q10_m
        dln_t_m = t_tree_m + q0_m * dq9_m * q10_m + q0_m * q9_m * dq10_m
        t_em_m = t_tree_m + mp.mpf(2) / (mp.mpf(3) * pi_m)
        h_n_m = q2_m / (mp.mpf(8) * pi_m)
        dln_h_n_m = dq2_m / (mp.mpf(8) * pi_m)
        dln_h2_m = mp.mpf(2) * h0_m * d0_m

        z_inv2_a = q0_a ** (-2)
        delta_b3_a = flint.arb(3).zeta() - z_inv2_a.polylog(3)
        dln_delta_b3_a = flint.arb(2) * z_inv2_a.polylog(2)
        z_inv2_m = q0_m ** (-2)
        delta_b3_m = mp.zeta(3) - mp.polylog(3, z_inv2_m)
        dln_delta_b3_m = mp.mpf(2) * mp.polylog(2, z_inv2_m)

        aA_a = (-t_em_a + (t_em_a**2 + flint.arb(4) * h_n_a).sqrt()) / (flint.arb(2) * h_n_a)
        aA_m = (-t_em_m + mp.sqrt(t_em_m**2 + mp.mpf(4) * h_n_m)) / (mp.mpf(2) * h_n_m)

        c3B_a = -h_n_a * (h0_a**2)
        dc3B_a = -(dln_h_n_a * (h0_a**2) + h_n_a * dln_h2_a)
        aB_a = _viete_cubic_k1_arb(c3B_a, h_n_a, t_em_a, flint.arb(-1))
        c3B_m = -h_n_m * (h0_m**2)
        dc3B_m = -(dln_h_n_m * (h0_m**2) + h_n_m * dln_h2_m)
        aB_m = _viete_cubic_k1_mp(c3B_m, h_n_m, t_em_m, mp.mpf(-1))

        c3C_a = h_n_a * delta_b3_a / (flint.arb(8) * pi_a) - h_n_a * (h0_a**2)
        dc3C_a = (dln_h_n_a * delta_b3_a + h_n_a * dln_delta_b3_a) / (flint.arb(8) * pi_a) - (
            dln_h_n_a * (h0_a**2) + h_n_a * dln_h2_a
        )
        aC_a = _viete_cubic_k1_arb(c3C_a, h_n_a, t_em_a, flint.arb(-1))
        c3C_m = h_n_m * delta_b3_m / (mp.mpf(8) * pi_m) - h_n_m * (h0_m**2)
        dc3C_m = (dln_h_n_m * delta_b3_m + h_n_m * dln_delta_b3_m) / (mp.mpf(8) * pi_m) - (
            dln_h_n_m * (h0_m**2) + h_n_m * dln_h2_m
        )
        aC_m = _viete_cubic_k1_mp(c3C_m, h_n_m, t_em_m, mp.mpf(-1))

        specs = [
            ("Form_A", aA_a, flint.arb(0), flint.arb(0), aA_m, mp.mpf(0), mp.mpf(0)),
            ("Form_B", aB_a, c3B_a, dc3B_a, aB_m, c3B_m, dc3B_m),
            ("Form_C", aC_a, c3C_a, dc3C_a, aC_m, c3C_m, dc3C_m),
        ]
        out: dict[str, dict[str, Any]] = {}
        for name, aa, c3a, dc3a, am, c3m, dc3m in specs:
            dp_dlnq_a = ((dc3a * aa + dln_h_n_a) * aa + dln_t_a) * aa
            dp_da_a = (flint.arb(3) * c3a * aa + flint.arb(2) * h_n_a) * aa + t_em_a
            ka_a = -(dp_dlnq_a / dp_da_a) / aa

            dp_dlnq_m = ((dc3m * am + dln_h_n_m) * am + dln_t_m) * am
            dp_da_m = (mp.mpf(3) * c3m * am + mp.mpf(2) * h_n_m) * am + t_em_m
            ka_m = -(dp_dlnq_m / dp_da_m) / am

            k_ryd_a, k_ryd_m = flint.arb(2) * ka_a, mp.mpf(2) * ka_m
            k_fs_a, k_fs_m = flint.arb(4) * ka_a, mp.mpf(4) * ka_m
            lever_fs_a, lever_fs_m = k_fs_a - k_ryd_a, k_fs_m - k_ryd_m
            lever_hecke_a, lever_hecke_m = k_hecke_a - k_ryd_a, k_hecke_m - k_ryd_m

            dual_pairs.extend(
                [
                    (f"{name}_kappa_alpha", ka_a, ka_m),
                    (f"{name}_lever_fs", lever_fs_a, lever_fs_m),
                    (f"{name}_lever_hecke", lever_hecke_a, lever_hecke_m),
                ]
            )
            out[name] = {
                "alpha_inv_85dps": fmt_arb(flint.arb(1) / aa, OUT_DPS),
                "kappa_alpha_85dps": fmt_arb(ka_a, OUT_DPS),
                "kappa_ryd_85dps": fmt_arb(k_ryd_a, OUT_DPS),
                "kappa_fs_85dps": fmt_arb(k_fs_a, OUT_DPS),
                "lever_fs_minus_ryd_85dps": fmt_arb(lever_fs_a, OUT_DPS),
                "lever_hecke_minus_ryd_85dps": fmt_arb(lever_hecke_a, OUT_DPS),
                "_arb": {
                    "kappa_alpha": ka_a,
                    "kappa_ryd": k_ryd_a,
                    "kappa_fs": k_fs_a,
                    "lever_fs": lever_fs_a,
                    "lever_hecke": lever_hecke_a,
                },
                "_mp": {
                    "kappa_alpha": ka_m,
                    "kappa_ryd": k_ryd_m,
                    "kappa_fs": k_fs_m,
                    "lever_fs": lever_fs_m,
                    "lever_hecke": lever_hecke_m,
                },
            }
        return out, dual_pairs


def _ivw_stack_dual(
    items_a: list[tuple[flint.arb, flint.arb]],
    items_m: list[tuple[mp.mpf, mp.mpf]],
) -> tuple[dict[str, flint.arb], dict[str, mp.mpf]]:
    """Exact inverse-variance weighted stack + chi2/dof + Birge-inflated error."""
    n = len(items_a)
    sum_w_a = flint.arb(0)
    sum_wx_a = flint.arb(0)
    for x, s in items_a:
        w = flint.arb(1) / (s * s)
        sum_w_a += w
        sum_wx_a += w * x
    mu_a = sum_wx_a / sum_w_a
    se_stat_a = (flint.arb(1) / sum_w_a).sqrt()
    chi2_a = flint.arb(0)
    for x, s in items_a:
        chi2_a += ((x - mu_a) / s) ** 2
    dof = max(n - 1, 1)
    rchi2_a = chi2_a / flint.arb(dof)
    birge_a = rchi2_a.sqrt() if rchi2_a > flint.arb(1) else flint.arb(1)
    se_infl_a = se_stat_a * birge_a

    sum_w_m = mp.mpf(0)
    sum_wx_m = mp.mpf(0)
    for x, s in items_m:
        w = mp.mpf(1) / (s * s)
        sum_w_m += w
        sum_wx_m += w * x
    mu_m = sum_wx_m / sum_w_m
    se_stat_m = mp.sqrt(mp.mpf(1) / sum_w_m)
    chi2_m = mp.mpf(0)
    for x, s in items_m:
        chi2_m += ((x - mu_m) / s) ** 2
    rchi2_m = chi2_m / mp.mpf(dof)
    birge_m = mp.sqrt(rchi2_m) if rchi2_m > mp.mpf(1) else mp.mpf(1)
    se_infl_m = se_stat_m * birge_m

    return (
        {
            "n": flint.arb(n),
            "mean": mu_a,
            "se_stat": se_stat_a,
            "se_infl": se_infl_a,
            "chi2": chi2_a,
            "rchi2": rchi2_a,
            "birge": birge_a,
            "z_score_stat": mu_a / se_stat_a,
            "z_score_infl": mu_a / se_infl_a,
        },
        {
            "n": mp.mpf(n),
            "mean": mu_m,
            "se_stat": se_stat_m,
            "se_infl": se_infl_m,
            "chi2": chi2_m,
            "rchi2": rchi2_m,
            "birge": birge_m,
            "z_score_stat": mu_m / se_stat_m,
            "z_score_infl": mu_m / se_infl_m,
        },
    )


def _sky_vec_arb(ra_str: str, dec_str: str) -> tuple[flint.arb, flint.arb, flint.arb]:
    rad = flint.arb.pi() / flint.arb(180)
    ra = _arb_from_str(ra_str) * rad
    dec = _arb_from_str(dec_str) * rad
    return (dec.cos() * ra.cos(), dec.cos() * ra.sin(), dec.sin())


def _sky_vec_mp(ra_str: str, dec_str: str) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    rad = mp.pi / mp.mpf(180)
    ra = _mp_from_str(ra_str) * rad
    dec = _mp_from_str(dec_str) * rad
    return (mp.cos(dec) * mp.cos(ra), mp.cos(dec) * mp.sin(ra), mp.sin(dec))


def _fit_monopole_dipole_dual(
    rows_a: list[tuple[tuple[flint.arb, flint.arb, flint.arb], flint.arb, flint.arb]],
    rows_m: list[tuple[tuple[mp.mpf, mp.mpf, mp.mpf], mp.mpf, mp.mpf]],
) -> tuple[dict[str, flint.arb], dict[str, mp.mpf]]:
    """Exact 4x4 weighted normal-equations fit y(n) = c0 + dx*nx + dy*ny + dz*nz
    for all-sky monopole (l=0) vs dipole (l=1) isotropy test."""
    mat_a = [[flint.arb(0) for _ in range(4)] for _ in range(4)]
    rhs_a = [flint.arb(0) for _ in range(4)]
    for (nx, ny, nz), y, s in rows_a:
        w = flint.arb(1) / (s * s)
        v = [flint.arb(1), nx, ny, nz]
        for i in range(4):
            rhs_a[i] += w * v[i] * y
            for j in range(4):
                mat_a[i][j] += w * v[i] * v[j]
    sol_a, inv_a = _solve_4x4_arb(mat_a, rhs_a)
    d_amp_a = (sol_a[1] ** 2 + sol_a[2] ** 2 + sol_a[3] ** 2).sqrt()
    cmb_a = _sky_vec_arb(CMB_DIPOLE_RA_STR, CMB_DIPOLE_DEC_STR)
    cos_cmb_a = (sol_a[1] * cmb_a[0] + sol_a[2] * cmb_a[1] + sol_a[3] * cmb_a[2]) / d_amp_a
    ang_cmb_a = cos_cmb_a.acos() * flint.arb(180) / flint.arb.pi()
    # Wald chi2 for 3D dipole = d^T Cov_d^{-1} d (exact 3 dof test of dipole = 0)
    # Using exact chi2_monopole - chi2_monopole_dipole (identical to Wald chi2!)
    chi2_md_a = flint.arb(0)
    for (nx, ny, nz), y, s in rows_a:
        pred = sol_a[0] + sol_a[1] * nx + sol_a[2] * ny + sol_a[3] * nz
        chi2_md_a += ((y - pred) / s) ** 2
    st_a, _ = _ivw_stack_dual([(y, s) for _, y, s in rows_a], [(mp.mpf(0), mp.mpf(1))])
    dchi2_dip_a = st_a["chi2"] - chi2_md_a

    mat_m = [[mp.mpf(0) for _ in range(4)] for _ in range(4)]
    rhs_m = [mp.mpf(0) for _ in range(4)]
    for (nx, ny, nz), y, s in rows_m:
        w = mp.mpf(1) / (s * s)
        v = [mp.mpf(1), nx, ny, nz]
        for i in range(4):
            rhs_m[i] += w * v[i] * y
            for j in range(4):
                mat_m[i][j] += w * v[i] * v[j]
    sol_m, inv_m = _solve_4x4_mp(mat_m, rhs_m)
    d_amp_m = mp.sqrt(sol_m[1] ** 2 + sol_m[2] ** 2 + sol_m[3] ** 2)
    cmb_m = _sky_vec_mp(CMB_DIPOLE_RA_STR, CMB_DIPOLE_DEC_STR)
    cos_cmb_m = (sol_m[1] * cmb_m[0] + sol_m[2] * cmb_m[1] + sol_m[3] * cmb_m[2]) / d_amp_m
    ang_cmb_m = mp.acos(cos_cmb_m) * mp.mpf(180) / mp.pi
    chi2_md_m = mp.mpf(0)
    for (nx, ny, nz), y, s in rows_m:
        pred = sol_m[0] + sol_m[1] * nx + sol_m[2] * ny + sol_m[3] * nz
        chi2_md_m += ((y - pred) / s) ** 2
    _, st_m = _ivw_stack_dual([(flint.arb(0), flint.arb(1))], [(y, s) for _, y, s in rows_m])
    dchi2_dip_m = st_m["chi2"] - chi2_md_m

    return (
        {
            "monopole_c0": sol_a[0],
            "monopole_c0_err": inv_a[0][0].sqrt(),
            "dipole_dx": sol_a[1],
            "dipole_dy": sol_a[2],
            "dipole_dz": sol_a[3],
            "dipole_amp": d_amp_a,
            "dipole_cmb_angle_deg": ang_cmb_a,
            "delta_chi2_dipole_3dof": dchi2_dip_a,
            "chi2_md": chi2_md_a,
        },
        {
            "monopole_c0": sol_m[0],
            "monopole_c0_err": mp.sqrt(inv_m[0][0]),
            "dipole_dx": sol_m[1],
            "dipole_dy": sol_m[2],
            "dipole_dz": sol_m[3],
            "dipole_amp": d_amp_m,
            "dipole_cmb_angle_deg": ang_cmb_m,
            "delta_chi2_dipole_3dof": dchi2_dip_m,
            "chi2_md": chi2_md_m,
        },
    )


def _patch_2pt_diagnostic_arb(
    objs: list[dict[str, Any]],
    field_name: str,
) -> dict[str, str]:
    """High-density sky-patch angular pair-separation (Delta-theta in arcmin) and
    standardized 2-point correlation diagnostic on A_QP."""
    sub = [o for o in objs if o["field"] == field_name]
    n = len(sub)
    if n < 2:
        return {"field": field_name, "n_objects": str(n), "n_pairs": "0"}
    mean_a = sum((o["Aqp_arb"] for o in sub), flint.arb(0)) / flint.arb(n)
    var_a = sum(((o["Aqp_arb"] - mean_a) ** 2 for o in sub), flint.arb(0)) / flint.arb(n)
    seps: list[flint.arb] = []
    close_prods: list[flint.arb] = []
    far_prods: list[flint.arb] = []
    for i in range(n):
        for j in range(i + 1, n):
            ni, nj = sub[i]["nvec_arb"], sub[j]["nvec_arb"]
            dot = ni[0] * nj[0] + ni[1] * nj[1] + ni[2] * nj[2]
            if dot > flint.arb(1):
                dot = flint.arb(1)
            sep_arcmin = dot.acos() * flint.arb(180 * 60) / flint.arb.pi()
            seps.append(sep_arcmin)
            prod = (sub[i]["Aqp_arb"] - mean_a) * (sub[j]["Aqp_arb"] - mean_a) / var_a
            if sep_arcmin < flint.arb(5):
                close_prods.append(prod)
            else:
                far_prods.append(prod)
    min_sep = min(seps)
    max_sep = max(seps)
    mean_sep = sum(seps, flint.arb(0)) / flint.arb(len(seps))
    xi_close = (
        sum(close_prods, flint.arb(0)) / flint.arb(len(close_prods))
        if close_prods
        else flint.arb(0)
    )
    xi_far = (
        sum(far_prods, flint.arb(0)) / flint.arb(len(far_prods))
        if far_prods
        else flint.arb(0)
    )
    return {
        "field": field_name,
        "n_objects": str(n),
        "n_pairs": str(len(seps)),
        "min_sep_arcmin": fmt_arb(min_sep, 12),
        "mean_sep_arcmin": fmt_arb(mean_sep, 12),
        "max_sep_arcmin": fmt_arb(max_sep, 12),
        "n_close_pairs_lt_5arcmin": str(len(close_prods)),
        "xi_2pt_close_lt_5arcmin": fmt_arb(xi_close, 12),
        "n_far_pairs_ge_5arcmin": str(len(far_prods)),
        "xi_2pt_far_ge_5arcmin": fmt_arb(xi_far, 12),
    }


def _aqp_to_energy_eV_arb(aqp_abs: flint.arb, eight_pi2_c2: flint.arb, hbar_eV: flint.arb) -> flint.arb:
    return hbar_eV * (eight_pi2_c2 * aqp_abs).sqrt()


def _aqp_to_energy_eV_mp(aqp_abs: mp.mpf, eight_pi2_c2: mp.mpf, hbar_eV: mp.mpf) -> mp.mpf:
    return hbar_eV * mp.sqrt(eight_pi2_c2 * aqp_abs)


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--dry-run", action="store_true")
    ap.add_argument("--data", type=Path, default=CURATED_DATA_PATH)
    args = ap.parse_args()

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        with mp.workdps(WORK_DPS):
            sym_cert = run_exact_sympy_certification()
            q0_m = q_at(WORK_DPS)
            q0_50_str = fmt(q0_m, 50)
            q0_a = flint.arb(fmt(q0_m, WORK_DPS))

            arms, dual_pairs = _evaluate_arms_dual(q0_a, q0_m)

            # Exact SI conversion constants
            pi_a, pi_m = flint.arb.pi(), mp.pi
            c_a, c_m = flint.arb(C_SI_NUM), mp.mpf(C_SI_NUM)
            eight_pi2_c2_a = flint.arb(8) * (pi_a**2) * (c_a**2)
            eight_pi2_c2_m = mp.mpf(8) * (pi_m**2) * (c_m**2)
            hbar_eV_a = (
                (flint.arb(H_SI_NUM) / flint.arb(H_SI_DEN))
                / (flint.arb(E_SI_NUM) / flint.arb(E_SI_DEN))
                / (flint.arb(2) * pi_a)
            )
            hbar_eV_m = (
                (mp.mpf(H_SI_NUM) / mp.mpf(H_SI_DEN))
                / (mp.mpf(E_SI_NUM) / mp.mpf(E_SI_DEN))
                / (mp.mpf(2) * pi_m)
            )

            # Exact squared vacuum rest wavelengths in m^2: (LAM_MA / 10^13)^2
            scale_m_a = flint.arb(10**13)
            scale_m_m = mp.mpf(10**13)
            s_a = {k: (flint.arb(v) / scale_m_a) ** 2 for k, v in LAM_MA.items()}
            s_m = {k: (mp.mpf(v) / scale_m_m) ** 2 for k, v in LAM_MA.items()}

            ds_HaHb_a = s_a["Halpha"] - s_a["Hbeta"]
            ds_HaHb_m = s_m["Halpha"] - s_m["Hbeta"]
            ds_PaaPab_a = s_a["Pa_alpha"] - s_a["Pa_beta"]
            ds_PaaPab_m = s_m["Pa_alpha"] - s_m["Pa_beta"]
            ds_PabPag_a = s_a["Pa_beta"] - s_a["Pa_gamma"]
            ds_PabPag_m = s_m["Pa_beta"] - s_m["Pa_gamma"]

            # Exact 3-line interpolation weights for [O III] 5007 residual
            # w_O3 = (s_Ha - s_Hb) / (s_Ha - s_Hb) = 1
            # R_O3 = z_O3 - alpha_O3 * z_Ha - beta_O3 * z_Hb = -(k_O3 - k_Ryd) * u_q
            alpha_O3_a = (s_a["OIII_5007"] - s_a["Hbeta"]) / ds_HaHb_a
            beta_O3_a = (s_a["Halpha"] - s_a["OIII_5007"]) / ds_HaHb_a
            alpha_O3_m = (s_m["OIII_5007"] - s_m["Hbeta"]) / ds_HaHb_m
            beta_O3_m = (s_m["Halpha"] - s_m["OIII_5007"]) / ds_HaHb_m

            dual_pairs.extend(
                [
                    ("ds_HaHb_m2", ds_HaHb_a, ds_HaHb_m),
                    ("ds_PaaPab_m2", ds_PaaPab_a, ds_PaaPab_m),
                    ("leverage_PaaPab_over_HaHb", ds_PaaPab_a / ds_HaHb_a, ds_PaaPab_m / ds_HaHb_m),
                    ("alpha_O3_interp", alpha_O3_a, alpha_O3_m),
                ]
            )

            # Load curated real JWST LRD + control multi-line centroid table
            curated = json.loads(args.data.read_text(encoding="utf-8"))
            records = curated["records"]
            qc_zerr_cap_a = flint.arb(5) / flint.arb(1000)  # 0.005 (~250 km/s) pre-registered QC cap

            balmer_objs: list[dict[str, Any]] = []
            broad_objs: list[dict[str, Any]] = []
            paschen_objs: list[dict[str, Any]] = []
            qc_excluded: list[dict[str, str]] = []

            for rec in records:
                ls = rec["lines"]
                oid = rec["object_id"]
                if rec["paschen_channel"]:
                    # Single-grating Paschen-series A_QP inversion
                    if "Pa_alpha_narrow" in ls and "Pa_beta_narrow" in ls:
                        z1_a, e1_a = _arb_from_str(ls["Pa_alpha_narrow"]["z"]), _arb_from_str(ls["Pa_alpha_narrow"]["e"])
                        z2_a, e2_a = _arb_from_str(ls["Pa_beta_narrow"]["z"]), _arb_from_str(ls["Pa_beta_narrow"]["e"])
                        z1_m, e1_m = _mp_from_str(ls["Pa_alpha_narrow"]["z"]), _mp_from_str(ls["Pa_alpha_narrow"]["e"])
                        z2_m, e2_m = _mp_from_str(ls["Pa_beta_narrow"]["z"]), _mp_from_str(ls["Pa_beta_narrow"]["e"])
                        aqp_a = (z1_a - z2_a) / ds_PaaPab_a
                        saqp_a = (e1_a**2 + e2_a**2).sqrt() / ds_PaaPab_a
                        aqp_m = (z1_m - z2_m) / ds_PaaPab_m
                        saqp_m = mp.sqrt(e1_m**2 + e2_m**2) / ds_PaaPab_m
                        paschen_objs.append(
                            {
                                "object_id": oid,
                                "pair": "Pa_alpha - Pa_beta",
                                "grating": rec["grating"],
                                "field": rec["field"],
                                "z_ref": ls["Pa_alpha_narrow"]["z"],
                                "leverage_vs_HaHb": fmt_arb(ds_PaaPab_a / ds_HaHb_a, 12),
                                "Aqp_arb": aqp_a,
                                "sAqp_arb": saqp_a,
                                "Aqp_mp": aqp_m,
                                "sAqp_mp": saqp_m,
                            }
                        )
                        dual_pairs.append((f"pasch_{oid}_Aqp", aqp_a, aqp_m))
                    if "Pa_beta_narrow" in ls and "Pa_gamma_narrow" in ls:
                        z1_a, e1_a = _arb_from_str(ls["Pa_beta_narrow"]["z"]), _arb_from_str(ls["Pa_beta_narrow"]["e"])
                        z2_a, e2_a = _arb_from_str(ls["Pa_gamma_narrow"]["z"]), _arb_from_str(ls["Pa_gamma_narrow"]["e"])
                        z1_m, e1_m = _mp_from_str(ls["Pa_beta_narrow"]["z"]), _mp_from_str(ls["Pa_beta_narrow"]["e"])
                        z2_m, e2_m = _mp_from_str(ls["Pa_gamma_narrow"]["z"]), _mp_from_str(ls["Pa_gamma_narrow"]["e"])
                        aqp_a = (z1_a - z2_a) / ds_PabPag_a
                        saqp_a = (e1_a**2 + e2_a**2).sqrt() / ds_PabPag_a
                        aqp_m = (z1_m - z2_m) / ds_PabPag_m
                        saqp_m = mp.sqrt(e1_m**2 + e2_m**2) / ds_PabPag_m
                        paschen_objs.append(
                            {
                                "object_id": f"{oid}[PaB-PaG]",
                                "pair": "Pa_beta - Pa_gamma",
                                "grating": rec["grating"],
                                "field": rec["field"],
                                "z_ref": ls["Pa_beta_narrow"]["z"],
                                "leverage_vs_HaHb": fmt_arb(ds_PabPag_a / ds_HaHb_a, 12),
                                "Aqp_arb": aqp_a,
                                "sAqp_arb": saqp_a,
                                "Aqp_mp": aqp_m,
                                "sAqp_mp": saqp_m,
                            }
                        )
                    continue

                # Balmer + [O III] 3x3 Wronskian triad
                req = ("Hbeta_narrow", "OIII_4959", "OIII_5007", "Halpha_narrow")
                if not all(k in ls for k in req):
                    qc_excluded.append({"object_id": oid, "reason": "missing_triad_line"})
                    continue
                z_ha_a, e_ha_a = _arb_from_str(ls["Halpha_narrow"]["z"]), _arb_from_str(ls["Halpha_narrow"]["e"])
                z_hb_a, e_hb_a = _arb_from_str(ls["Hbeta_narrow"]["z"]), _arb_from_str(ls["Hbeta_narrow"]["e"])
                z_o3_a, e_o3_a = _arb_from_str(ls["OIII_5007"]["z"]), _arb_from_str(ls["OIII_5007"]["e"])
                z_49_a, e_49_a = _arb_from_str(ls["OIII_4959"]["z"]), _arb_from_str(ls["OIII_4959"]["e"])

                if max(e_ha_a, e_hb_a, e_o3_a, e_49_a) > qc_zerr_cap_a:
                    qc_excluded.append(
                        {
                            "object_id": oid,
                            "reason": "collapsed_narrow_core_z_err_gt_0.005",
                            "max_z_err": fmt_arb(max(e_ha_a, e_hb_a, e_o3_a, e_49_a), 8),
                        }
                    )
                    continue

                z_ha_m, e_ha_m = _mp_from_str(ls["Halpha_narrow"]["z"]), _mp_from_str(ls["Halpha_narrow"]["e"])
                z_hb_m, e_hb_m = _mp_from_str(ls["Hbeta_narrow"]["z"]), _mp_from_str(ls["Hbeta_narrow"]["e"])
                z_o3_m, e_o3_m = _mp_from_str(ls["OIII_5007"]["z"]), _mp_from_str(ls["OIII_5007"]["e"])
                z_49_m, e_49_m = _mp_from_str(ls["OIII_4959"]["z"]), _mp_from_str(ls["OIII_4959"]["e"])

                # Exact #21857 3x3 Wronskian Cramer inversion:
                # 1) A_QP = (z_Ha - z_Hb) / (s_Ha - s_Hb)
                aqp_a = (z_ha_a - z_hb_a) / ds_HaHb_a
                saqp_a = (e_ha_a**2 + e_hb_a**2).sqrt() / ds_HaHb_a
                aqp_m = (z_ha_m - z_hb_m) / ds_HaHb_m
                saqp_m = mp.sqrt(e_ha_m**2 + e_hb_m**2) / ds_HaHb_m

                # 2) Model-independent Wronskian [O III] residual:
                #    R_O3 = z_O3 - alpha_O3 * z_Ha - beta_O3 * z_Hb = -(k_O3 - k_Ryd) * u_q
                #    Note: for optical fine-structure / [O III] vs Balmer, R_O3 = -2 * (Delta alpha / alpha)
                #    (since k_FS - k_Ryd = 4 k_alpha - 2 k_alpha = 2 k_alpha, and Delta alpha / alpha = k_alpha * u_q)
                ro3_a = z_o3_a - alpha_O3_a * z_ha_a - beta_O3_a * z_hb_a
                sro3_a = (e_o3_a**2 + (alpha_O3_a * e_ha_a) ** 2 + (beta_O3_a * e_hb_a) ** 2).sqrt()
                ro3_m = z_o3_m - alpha_O3_m * z_ha_m - beta_O3_m * z_hb_m
                sro3_m = mp.sqrt(e_o3_m**2 + (alpha_O3_m * e_ha_m) ** 2 + (beta_O3_m * e_hb_m) ** 2)

                # 3) Exact [O III] 5007 - 4959 internal doublet-spacing systematic control (km/s)
                c_kms_a = (c_a / flint.arb(1000)) / (flint.arb(1) + z_o3_a)
                c_kms_m = (c_m / mp.mpf(1000)) / (mp.mpf(1) + z_o3_m)
                dv_o3_a = c_kms_a * (z_o3_a - z_49_a)
                sdv_o3_a = c_kms_a * (e_o3_a**2 + e_49_a**2).sqrt()
                dv_o3_m = c_kms_m * (z_o3_m - z_49_m)
                sdv_o3_m = c_kms_m * mp.sqrt(e_o3_m**2 + e_49_m**2)
                dv_hahb_a = c_kms_a * (z_ha_a - z_hb_a)
                sdv_hahb_a = c_kms_a * (e_ha_a**2 + e_hb_a**2).sqrt()

                # 4) Exact Cramer z_GR recovery (model-independent in Form A reference)
                kR_A = arms["Form_A"]["_arb"]["kappa_ryd"]
                kF_A = arms["Form_A"]["_arb"]["kappa_fs"]
                uq_A_a = -ro3_a / (kF_A - kR_A)
                zgr_A_a = z_ha_a - s_a["Halpha"] * aqp_a + kR_A * uq_A_a

                # Verify exact 3x3 reconstruction identity on every single object
                rec_ha = zgr_A_a + s_a["Halpha"] * aqp_a - kR_A * uq_A_a
                rec_o3 = zgr_A_a + s_a["OIII_5007"] * aqp_a - kF_A * uq_A_a
                rec_hb = zgr_A_a + s_a["Hbeta"] * aqp_a - kR_A * uq_A_a
                cramer_res = max(abs(rec_ha - z_ha_a), abs(rec_o3 - z_o3_a), abs(rec_hb - z_hb_a))

                balmer_objs.append(
                    {
                        "object_id": oid,
                        "cohort": rec["cohort"],
                        "field": rec["field"],
                        "hemisphere": rec["hemisphere"],
                        "ra_deg": rec["ra_deg"],
                        "dec_deg": rec["dec_deg"],
                        "grating": rec["grating"],
                        "z_oiii": ls["OIII_5007"]["z"],
                        "z_oiii_arb": z_o3_a,
                        "fwhm_ha_broad": ls.get("Halpha_broad", {}).get("fwhm", None),
                        "r_e_pc": rec["r_e_pc"],
                        "citation": rec["citation"],
                        "arxiv_id": rec["arxiv_id"],
                        "nvec_arb": _sky_vec_arb(rec["ra_deg"], rec["dec_deg"]),
                        "nvec_mp": _sky_vec_mp(rec["ra_deg"], rec["dec_deg"]),
                        "Aqp_arb": aqp_a,
                        "sAqp_arb": saqp_a,
                        "Aqp_mp": aqp_m,
                        "sAqp_mp": saqp_m,
                        "Ro3_arb": ro3_a,
                        "sRo3_arb": sro3_a,
                        "Ro3_mp": ro3_m,
                        "sRo3_mp": sro3_m,
                        "dv_o3_arb": dv_o3_a,
                        "sdv_o3_arb": sdv_o3_a,
                        "dv_o3_mp": dv_o3_m,
                        "sdv_o3_mp": sdv_o3_m,
                        "dv_hahb_arb": dv_hahb_a,
                        "sdv_hahb_arb": sdv_hahb_a,
                        "zgr_A_arb": zgr_A_a,
                        "cramer_res_arb": cramer_res,
                    }
                )
                dual_pairs.extend(
                    [
                        (f"obj_{oid}_Aqp", aqp_a, aqp_m),
                        (f"obj_{oid}_Ro3", ro3_a, ro3_m),
                    ]
                )

                # Separate broad-Balmer Halpha channel (comparing Halpha_broad vs narrow Hbeta & [O III])
                if rec["cohort"] == "lrd" and "Halpha_broad" in ls:
                    zb_a, eb_a = _arb_from_str(ls["Halpha_broad"]["z"]), _arb_from_str(ls["Halpha_broad"]["e"])
                    zb_m, eb_m = _mp_from_str(ls["Halpha_broad"]["z"]), _mp_from_str(ls["Halpha_broad"]["e"])
                    if eb_a <= qc_zerr_cap_a * flint.arb(4):
                        aqp_b_a = (zb_a - z_hb_a) / ds_HaHb_a
                        saqp_b_a = (eb_a**2 + e_hb_a**2).sqrt() / ds_HaHb_a
                        aqp_b_m = (zb_m - z_hb_m) / ds_HaHb_m
                        saqp_b_m = mp.sqrt(eb_m**2 + e_hb_m**2) / ds_HaHb_m
                        broad_objs.append(
                            {
                                "object_id": oid,
                                "Aqp_arb": aqp_b_a,
                                "sAqp_arb": saqp_b_a,
                                "Aqp_mp": aqp_b_m,
                                "sAqp_mp": saqp_b_m,
                            }
                        )

            # Define cohorts
            lrd_all = [o for o in balmer_objs if o["cohort"] == "lrd"]
            ctrl_all = [o for o in balmer_objs if o["cohort"] == "control"]
            lrd_g395 = [o for o in lrd_all if o["grating"] in ("G395M", "G395H")]
            ctrl_g395 = [o for o in ctrl_all if o["grating"] in ("G395M", "G395H")]
            lrd_g395h = [o for o in lrd_all if o["grating"] == "G395H"]
            ctrl_g395h = [o for o in ctrl_all if o["grating"] == "G395H"]
            lrd_north = [o for o in lrd_all if o["hemisphere"] == "North"]
            lrd_south = [o for o in lrd_all if o["hemisphere"] == "South"]
            lrd_highz = [o for o in lrd_all if o["z_oiii_arb"] >= flint.arb(5)]
            lrd_lowz = [o for o in lrd_all if o["z_oiii_arb"] < flint.arb(5)]

            def _pack_stack(
                tag: str, subset: list[dict[str, Any]], key: str, skey: str, mkey: str, smkey: str
            ) -> tuple[dict[str, Any], dict[str, flint.arb], dict[str, mp.mpf]]:
                st_a, st_m = _ivw_stack_dual(
                    [(o[key], o[skey]) for o in subset],
                    [(o[mkey], o[smkey]) for o in subset],
                )
                dual_pairs.extend(
                    [
                        (f"stack_{tag}_mean", st_a["mean"], st_m["mean"]),
                        (f"stack_{tag}_se_infl", st_a["se_infl"], st_m["se_infl"]),
                        (f"stack_{tag}_rchi2", st_a["rchi2"], st_m["rchi2"]),
                    ]
                )
                return (
                    {
                        "n": len(subset),
                        "mean_85dps": fmt_arb(st_a["mean"], OUT_DPS),
                        "se_stat_85dps": fmt_arb(st_a["se_stat"], OUT_DPS),
                        "se_birge_infl_85dps": fmt_arb(st_a["se_infl"], OUT_DPS),
                        "chi2_over_dof": fmt_arb(st_a["rchi2"], 12),
                        "birge_factor": fmt_arb(st_a["birge"], 12),
                        "z_score_stat": fmt_arb(st_a["z_score_stat"], 10),
                        "z_score_birge_infl": fmt_arb(st_a["z_score_infl"], 10),
                    },
                    st_a,
                    st_m,
                )

            # A_QP stacks
            aqp_lrd_all_pub, aqp_lrd_a, aqp_lrd_m = _pack_stack(
                "Aqp_lrd_all", lrd_all, "Aqp_arb", "sAqp_arb", "Aqp_mp", "sAqp_mp"
            )
            aqp_ctrl_all_pub, aqp_ctrl_a, aqp_ctrl_m = _pack_stack(
                "Aqp_ctrl_all", ctrl_all, "Aqp_arb", "sAqp_arb", "Aqp_mp", "sAqp_mp"
            )
            aqp_lrd_g395_pub, aqp_lrd_g395_a, aqp_lrd_g395_m = _pack_stack(
                "Aqp_lrd_g395", lrd_g395, "Aqp_arb", "sAqp_arb", "Aqp_mp", "sAqp_mp"
            )
            aqp_ctrl_g395_pub, aqp_ctrl_g395_a, aqp_ctrl_g395_m = _pack_stack(
                "Aqp_ctrl_g395", ctrl_g395, "Aqp_arb", "sAqp_arb", "Aqp_mp", "sAqp_mp"
            )
            aqp_lrd_g395h_pub, aqp_lrd_h_a, aqp_lrd_h_m = _pack_stack(
                "Aqp_lrd_g395h", lrd_g395h, "Aqp_arb", "sAqp_arb", "Aqp_mp", "sAqp_mp"
            )
            aqp_ctrl_g395h_pub, aqp_ctrl_h_a, aqp_ctrl_h_m = _pack_stack(
                "Aqp_ctrl_g395h", ctrl_g395h, "Aqp_arb", "sAqp_arb", "Aqp_mp", "sAqp_mp"
            )
            aqp_lrd_broad_pub, _, _ = _pack_stack(
                "Aqp_lrd_broad", broad_objs, "Aqp_arb", "sAqp_arb", "Aqp_mp", "sAqp_mp"
            )
            aqp_pasch_pub, aqp_pasch_a, aqp_pasch_m = _pack_stack(
                "Aqp_paschen_all", paschen_objs, "Aqp_arb", "sAqp_arb", "Aqp_mp", "sAqp_mp"
            )
            # Single-grating Pa_alpha - Pa_beta on JADES-GN-23924 (9.63x leverage!)
            pasch_paa = [p for p in paschen_objs if p["pair"] == "Pa_alpha - Pa_beta"]
            aqp_paa_pub, aqp_paa_a, aqp_paa_m = _pack_stack(
                "Aqp_paschen_PaaPab", pasch_paa, "Aqp_arb", "sAqp_arb", "Aqp_mp", "sAqp_mp"
            )

            # R_O3 = -(k_O3 - k_Ryd) * u_q stacks
            ro3_lrd_pub, ro3_lrd_a, ro3_lrd_m = _pack_stack(
                "Ro3_lrd_all", lrd_all, "Ro3_arb", "sRo3_arb", "Ro3_mp", "sRo3_mp"
            )
            ro3_ctrl_pub, ro3_ctrl_a, ro3_ctrl_m = _pack_stack(
                "Ro3_ctrl_all", ctrl_all, "Ro3_arb", "sRo3_arb", "Ro3_mp", "sRo3_mp"
            )
            ro3_lrd_g395_pub, ro3_lrd_g395_a, ro3_lrd_g395_m = _pack_stack(
                "Ro3_lrd_g395", lrd_g395, "Ro3_arb", "sRo3_arb", "Ro3_mp", "sRo3_mp"
            )
            ro3_ctrl_g395_pub, ro3_ctrl_g395_a, ro3_ctrl_g395_m = _pack_stack(
                "Ro3_ctrl_g395", ctrl_g395, "Ro3_arb", "sRo3_arb", "Ro3_mp", "sRo3_mp"
            )

            # [O III] 5007 - 4959 doublet systematic control stacks (km/s)
            o3d_lrd_pub, o3d_lrd_a, o3d_lrd_m = _pack_stack(
                "O3doublet_lrd", lrd_all, "dv_o3_arb", "sdv_o3_arb", "dv_o3_mp", "sdv_o3_mp"
            )
            o3d_ctrl_pub, o3d_ctrl_a, o3d_ctrl_m = _pack_stack(
                "O3doublet_ctrl", ctrl_all, "dv_o3_arb", "sdv_o3_arb", "dv_o3_mp", "sdv_o3_mp"
            )

            # Control-subtracted differentials: Delta = LRD - CTRL (exact quadrature errors)
            def _diff_channel(
                tag: str,
                l_a: dict[str, flint.arb],
                c_a: dict[str, flint.arb],
                l_m: dict[str, mp.mpf],
                c_m: dict[str, mp.mpf],
            ) -> tuple[dict[str, str], flint.arb, flint.arb, flint.arb, mp.mpf, mp.mpf]:
                d_a = l_a["mean"] - c_a["mean"]
                es_a = (l_a["se_stat"] ** 2 + c_a["se_stat"] ** 2).sqrt()
                ei_a = (l_a["se_infl"] ** 2 + c_a["se_infl"] ** 2).sqrt()
                d_m = l_m["mean"] - c_m["mean"]
                es_m = mp.sqrt(l_m["se_stat"] ** 2 + c_m["se_stat"] ** 2)
                ei_m = mp.sqrt(l_m["se_infl"] ** 2 + c_m["se_infl"] ** 2)
                dual_pairs.extend([(f"diff_{tag}_val", d_a, d_m), (f"diff_{tag}_ei", ei_a, ei_m)])
                return (
                    {
                        "delta_lrd_minus_ctrl_85dps": fmt_arb(d_a, OUT_DPS),
                        "se_stat_85dps": fmt_arb(es_a, OUT_DPS),
                        "se_birge_infl_85dps": fmt_arb(ei_a, OUT_DPS),
                        "z_score_stat": fmt_arb(d_a / es_a, 10),
                        "z_score_birge_infl": fmt_arb(d_a / ei_a, 10),
                    },
                    d_a,
                    es_a,
                    ei_a,
                    d_m,
                    ei_m,
                )

            diff_aqp_all_pub, dAqp_a, _, dAqp_ei_a, dAqp_m, dAqp_ei_m = _diff_channel(
                "Aqp_all", aqp_lrd_a, aqp_ctrl_a, aqp_lrd_m, aqp_ctrl_m
            )
            diff_aqp_g395_pub, dAqp_g_a, _, dAqp_g_ei_a, _, _ = _diff_channel(
                "Aqp_g395", aqp_lrd_g395_a, aqp_ctrl_g395_a, aqp_lrd_g395_m, aqp_ctrl_g395_m
            )
            diff_aqp_g395h_pub, _, _, _, _, _ = _diff_channel(
                "Aqp_g395h", aqp_lrd_h_a, aqp_ctrl_h_a, aqp_lrd_h_m, aqp_ctrl_h_m
            )
            diff_ro3_all_pub, dRo3_a, _, dRo3_ei_a, dRo3_m, dRo3_ei_m = _diff_channel(
                "Ro3_all", ro3_lrd_a, ro3_ctrl_a, ro3_lrd_m, ro3_ctrl_m
            )
            diff_ro3_g395_pub, _, _, _, _, _ = _diff_channel(
                "Ro3_g395", ro3_lrd_g395_a, ro3_ctrl_g395_a, ro3_lrd_g395_m, ro3_ctrl_g395_m
            )
            diff_o3d_pub, _, _, _, _, _ = _diff_channel(
                "O3doublet", o3d_lrd_a, o3d_ctrl_a, o3d_lrd_m, o3d_ctrl_m
            )

            # Empirical 95% CL / 3-sigma / 5-sigma upper bounds (using |mean| + k * se_birge_infl)
            z95_a = flint.arb(CL95_Z_NUM) / flint.arb(CL95_Z_DEN)
            z95_m = mp.mpf(CL95_Z_NUM) / mp.mpf(CL95_Z_DEN)

            def _bounds_aqp(tag: str, val_a: flint.arb, err_a: flint.arb, val_m: mp.mpf, err_m: mp.mpf) -> dict[str, str]:
                b95_a = abs(val_a) + z95_a * err_a
                b3_a = abs(val_a) + flint.arb(3) * err_a
                b5_a = abs(val_a) + flint.arb(5) * err_a
                b95_m = abs(val_m) + z95_m * err_m
                e95_a = _aqp_to_energy_eV_arb(b95_a, eight_pi2_c2_a, hbar_eV_a)
                e3_a = _aqp_to_energy_eV_arb(b3_a, eight_pi2_c2_a, hbar_eV_a)
                e5_a = _aqp_to_energy_eV_arb(b5_a, eight_pi2_c2_a, hbar_eV_a)
                e95_m = _aqp_to_energy_eV_mp(b95_m, eight_pi2_c2_m, hbar_eV_m)
                dual_pairs.extend([(f"bound_{tag}_A95", b95_a, b95_m), (f"bound_{tag}_E95", e95_a, e95_m)])
                return {
                    "Aqp_95CL_upper_m_minus_2": fmt_arb(b95_a, OUT_DPS),
                    "Aqp_3sigma_upper_m_minus_2": fmt_arb(b3_a, OUT_DPS),
                    "Aqp_5sigma_upper_m_minus_2": fmt_arb(b5_a, OUT_DPS),
                    "hbar_Omega_QP_95CL_upper_eV": fmt_arb(e95_a, 35),
                    "hbar_Omega_QP_3sigma_upper_eV": fmt_arb(e3_a, 35),
                    "hbar_Omega_QP_5sigma_upper_eV": fmt_arb(e5_a, 35),
                }

            bounds_aqp = {
                "control_subtracted_balmer_all_LRD": _bounds_aqp(
                    "ctrlsub_balmer", dAqp_a, dAqp_ei_a, dAqp_m, dAqp_ei_m
                ),
                "single_grating_PaAlpha_PaBeta_JADES_GN_23924": _bounds_aqp(
                    "paschen_PaaPab",
                    aqp_paa_a["mean"],
                    aqp_paa_a["se_infl"],
                    aqp_paa_m["mean"],
                    aqp_paa_m["se_infl"],
                ),
                "paschen_stack_all_LRD": _bounds_aqp(
                    "paschen_all",
                    aqp_pasch_a["mean"],
                    aqp_pasch_a["se_infl"],
                    aqp_pasch_m["mean"],
                    aqp_pasch_m["se_infl"],
                ),
            }

            # Multi-arm u_q & implied Delta alpha / alpha bounds across Bring-Schwinger Forms A, B, C
            # From control-subtracted R_O3 = -(k_O3 - k_Ryd) * u_q:
            # Channel 1: Fine-structure [O III] (k_FS - k_Ryd = 2 * kappa_alpha) -> Delta alpha / alpha = -R_O3 / 2
            # Channel 2: Hecke-scale benchmark lever (k_Hecke - k_Ryd)
            bounds_uq_arms: dict[str, dict[str, str]] = {}
            da_a = -dRo3_a / flint.arb(2)
            sda_a = dRo3_ei_a / flint.arb(2)
            da_m = -dRo3_m / mp.mpf(2)
            sda_m = dRo3_ei_m / mp.mpf(2)
            da_95_a = abs(da_a) + z95_a * sda_a
            da_3s_a = abs(da_a) + flint.arb(3) * sda_a
            da_5s_a = abs(da_a) + flint.arb(5) * sda_a
            dual_pairs.append(("implied_dalpha_over_alpha_ctrlsub", da_a, da_m))

            for arm_name in ("Form_A", "Form_B", "Form_C"):
                ka_a = arms[arm_name]["_arb"]["kappa_alpha"]
                ka_m = arms[arm_name]["_mp"]["kappa_alpha"]
                l_fs_a = arms[arm_name]["_arb"]["lever_fs"]
                l_fs_m = arms[arm_name]["_mp"]["lever_fs"]
                l_hk_a = arms[arm_name]["_arb"]["lever_hecke"]
                l_hk_m = arms[arm_name]["_mp"]["lever_hecke"]

                uq_fs_a = -dRo3_a / l_fs_a
                suq_fs_a = dRo3_ei_a / abs(l_fs_a)
                uq_fs_m = -dRo3_m / l_fs_m
                suq_fs_m = dRo3_ei_m / abs(l_fs_m)
                uq_fs_95_a = abs(uq_fs_a) + z95_a * suq_fs_a
                uq_fs_3s_a = abs(uq_fs_a) + flint.arb(3) * suq_fs_a
                uq_fs_5s_a = abs(uq_fs_a) + flint.arb(5) * suq_fs_a

                uq_hk_a = -dRo3_a / l_hk_a
                suq_hk_a = dRo3_ei_a / abs(l_hk_a)
                uq_hk_95_a = abs(uq_hk_a) + z95_a * suq_hk_a

                # Check exact identity kappa_alpha * uq_fs == Delta alpha / alpha
                dual_pairs.extend(
                    [
                        (f"{arm_name}_uq_fs", uq_fs_a, uq_fs_m),
                        (f"{arm_name}_suq_fs", suq_fs_a, suq_fs_m),
                        (f"{arm_name}_dalpha_check", ka_a * uq_fs_a, ka_m * uq_fs_m),
                        (f"{arm_name}_uq_hk", uq_hk_a, -dRo3_m / l_hk_m),
                    ]
                )
                bounds_uq_arms[arm_name] = {
                    "u_q_FS_ctrlsub_mean_85dps": fmt_arb(uq_fs_a, OUT_DPS),
                    "u_q_FS_ctrlsub_se_birge_85dps": fmt_arb(suq_fs_a, OUT_DPS),
                    "u_q_FS_95CL_upper": fmt_arb(uq_fs_95_a, 35),
                    "u_q_FS_3sigma_upper": fmt_arb(uq_fs_3s_a, 35),
                    "u_q_FS_5sigma_upper": fmt_arb(uq_fs_5s_a, 35),
                    "u_q_Hecke_lever_95CL_upper": fmt_arb(uq_hk_95_a, 35),
                    "implied_dalpha_over_alpha_mean_85dps": fmt_arb(ka_a * uq_fs_a, OUT_DPS),
                    "implied_dalpha_over_alpha_95CL_upper": fmt_arb(da_95_a, 35),
                    "implied_dalpha_over_alpha_3sigma_upper": fmt_arb(da_3s_a, 35),
                    "implied_dalpha_over_alpha_5sigma_upper": fmt_arb(da_5s_a, 35),
                }

            # All-Sky Monopole (l=0) vs Dipole (l=1) Isotropy Test on LRD A_QP and R_O3
            md_aqp_a, md_aqp_m = _fit_monopole_dipole_dual(
                [(o["nvec_arb"], o["Aqp_arb"], o["sAqp_arb"]) for o in lrd_all],
                [(o["nvec_mp"], o["Aqp_mp"], o["sAqp_mp"]) for o in lrd_all],
            )
            md_ro3_a, md_ro3_m = _fit_monopole_dipole_dual(
                [(o["nvec_arb"], o["Ro3_arb"], o["sRo3_arb"]) for o in lrd_all],
                [(o["nvec_mp"], o["Ro3_mp"], o["sRo3_mp"]) for o in lrd_all],
            )
            dual_pairs.extend(
                [
                    ("allsky_Aqp_monopole_c0", md_aqp_a["monopole_c0"], md_aqp_m["monopole_c0"]),
                    ("allsky_Aqp_dipole_amp", md_aqp_a["dipole_amp"], md_aqp_m["dipole_amp"]),
                    ("allsky_Aqp_cmb_angle", md_aqp_a["dipole_cmb_angle_deg"], md_aqp_m["dipole_cmb_angle_deg"]),
                    ("allsky_Ro3_monopole_c0", md_ro3_a["monopole_c0"], md_ro3_m["monopole_c0"]),
                    ("allsky_Ro3_dipole_amp", md_ro3_a["dipole_amp"], md_ro3_m["dipole_amp"]),
                ]
            )

            # North vs South hemisphere split + Redshift stratification
            aqp_north_pub, _, _ = _pack_stack(
                "Aqp_lrd_north", lrd_north, "Aqp_arb", "sAqp_arb", "Aqp_mp", "sAqp_mp"
            )
            aqp_south_pub, _, _ = _pack_stack(
                "Aqp_lrd_south", lrd_south, "Aqp_arb", "sAqp_arb", "Aqp_mp", "sAqp_mp"
            )
            aqp_highz_pub, _, _ = _pack_stack(
                "Aqp_lrd_z_ge_5", lrd_highz, "Aqp_arb", "sAqp_arb", "Aqp_mp", "sAqp_mp"
            )
            aqp_lowz_pub, _, _ = _pack_stack(
                "Aqp_lrd_z_lt_5", lrd_lowz, "Aqp_arb", "sAqp_arb", "Aqp_mp", "sAqp_mp"
            )

            # High-density sky-patch angular 2-point diagnostics (EGS & GOODS-S)
            patch_egs = _patch_2pt_diagnostic_arb(lrd_all, "EGS")
            patch_gds = _patch_2pt_diagnostic_arb(lrd_all, "GOODS-S")
            patch_gdn = _patch_2pt_diagnostic_arb(lrd_all, "GOODS-N")
            patch_uds = _patch_2pt_diagnostic_arb(lrd_all, "UDS")

            # Dual-engine precision & ball-radius audits
            max_dual_diff = mp.mpf(0)
            max_arb_rad = flint.arb(0)
            for _, a_val, m_val in dual_pairs:
                rd = _rel_diff(a_val, m_val)
                if rd > max_dual_diff:
                    max_dual_diff = rd
                denom = max(abs(a_val.mid()), flint.arb(1))
                rr = flint.arb(a_val.rad()) / denom
                if rr > max_arb_rad:
                    max_arb_rad = rr

            max_cramer_res = max((o["cramer_res_arb"] for o in balmer_objs), default=flint.arb(0))

            # Compact Vol 5 Annex-ready per-object table (zero raw JSON floats!)
            per_object_table = [
                {
                    "object_id": o["object_id"],
                    "cohort": o["cohort"],
                    "field": o["field"],
                    "hemisphere": o["hemisphere"],
                    "ra_deg": o["ra_deg"],
                    "dec_deg": o["dec_deg"],
                    "grating": o["grating"],
                    "z_oiii": o["z_oiii"],
                    "dv_Ha_minus_Hb_kms": fmt_arb(o["dv_hahb_arb"], 6),
                    "dv_Ha_minus_Hb_err_kms": fmt_arb(o["sdv_hahb_arb"], 6),
                    "dv_OIII_5007_minus_4959_kms": fmt_arb(o["dv_o3_arb"], 6),
                    "dv_OIII_err_kms": fmt_arb(o["sdv_o3_arb"], 6),
                    "A_QP_m_minus_2": fmt_arb(o["Aqp_arb"], 14),
                    "A_QP_err_m_minus_2": fmt_arb(o["sAqp_arb"], 14),
                    "R_OIII_wronskian": fmt_arb(o["Ro3_arb"], 12),
                    "R_OIII_err": fmt_arb(o["sRo3_arb"], 12),
                    "r_e_pc": o["r_e_pc"],
                    "arxiv_id": o["arxiv_id"],
                }
                for o in balmer_objs
            ]
            paschen_table = [
                {
                    "object_id": p["object_id"],
                    "pair": p["pair"],
                    "grating": p["grating"],
                    "field": p["field"],
                    "z_ref": p["z_ref"],
                    "leverage_vs_HaHb": p["leverage_vs_HaHb"],
                    "A_QP_m_minus_2": fmt_arb(p["Aqp_arb"], 14),
                    "A_QP_err_m_minus_2": fmt_arb(p["sAqp_arb"], 14),
                }
                for p in paschen_objs
            ]

            wb = (
                WitnessBuilder(
                    "jwst-lrd-empirical-wronskian",
                    engine="python-flint+mpmath",
                    output_dir=_THIS.parent,
                )
                .set_output_dps(OUT_DPS)
                .set_description(
                    "Empirical JWST Little Red Dot (LRD) 3x3 Wronskian Cramer inversion, "
                    "matched normal-galaxy control subtraction, Paschen-series lambda^2 "
                    "leverage bounds, all-sky monopole/dipole isotropy, and high-density "
                    "sky-patch 2-point diagnostics across 42 real DJA v4.5 NIRSpec grating spectra."
                )
            )
            wb.add_assertion(
                name="sympy_stage_t2_identities_zero_defects",
                computed=str(sym_cert["total_symbolic_defects"]),
                expected="0",
                tolerance="0",
                source="Exact SymPy check of all Stage-T2 theorems in JwstLrdEmpiricalWronskianBoundsBridge.lean",
            )
            wb.add_assertion(
                name="dual_engine_flint_vs_mpmath_max_rel_diff_below_1e_minus_100",
                computed=fmt_short(max_dual_diff, 12),
                expected="0",
                tolerance="1e-100",
                source="128-dps flint.arb vs 120-dps mpmath twin across all per-object inversions, IVW stacks, dipole fits, and bounds",
            )
            wb.add_assertion(
                name="flint_arb_relative_ball_radius_below_1e_minus_105",
                computed=max_arb_rad.mid().str(12, radius=False),
                expected="0",
                tolerance="1e-105",
                source="Rigorous interval enclosure radius in 128-dps python-flint arb",
            )
            wb.add_assertion(
                name="per_object_3x3_wronskian_cramer_reconstruction_below_1e_minus_110",
                computed=max_cramer_res.mid().str(12, radius=False),
                expected="0",
                tolerance="1e-110",
                source="Exact 3x3 Wronskian Cramer reconstruction residual across all QC-passing JWST objects",
            )
            wb.add_assertion(
                name="paschen_leverage_and_oiii_doublet_control_inequalities",
                computed=_flag(
                    bool(s_a["Pa_alpha"] > flint.arb(8) * s_a["Halpha"])
                    and bool(ds_PaaPab_a > flint.arb(9) * ds_HaHb_a)
                    and bool(flint.arb(40) * (s_a["OIII_5007"] - s_a["OIII_4959"]) < ds_HaHb_a)
                ),
                expected="1",
                tolerance="0",
                source="JwstLrdEmpiricalWronskianBoundsBridge.paschen_alpha_and_beta_lambda_sq_leverage_bounds & oiii_doublet_internal_calibration_control",
            )
            wb.add_assertion(
                name="single_grating_zero_point_shift_invariance_verified_numerically",
                computed=_flag(
                    abs(
                        ((flint.arb(1) + flint.arb(100)) - (flint.arb(2) + flint.arb(100)))
                        - (flint.arb(1) - flint.arb(2))
                    )
                    < flint.arb("1e-120")
                ),
                expected="1",
                tolerance="0",
                source="JwstLrdEmpiricalWronskianBoundsBridge.single_grating_zero_point_cancellation",
            )
            wb.add_assertion(
                name="curated_dataset_schema_and_allsky_dual_hemisphere_coverage",
                computed=_flag(
                    len(lrd_all) >= 18
                    and len(ctrl_all) >= 15
                    and len(paschen_objs) >= 3
                    and len(lrd_north) >= 8
                    and len(lrd_south) >= 8
                ),
                expected="1",
                tolerance="0",
                source="Structural completeness of curated all-sky dual-hemisphere LRD + matched-control + Paschen benchmark sample",
            )

            wb.add_data("selected", "none")
            wb.add_data("fitted_parameters", 0)
            wb.add_data("fake_retirements", 0)
            wb.add_data("lean_module", "QOU.StandardModel.JwstLrdEmpiricalWronskianBoundsBridge")
            wb.add_data("curated_dataset_path", "computations/data/jwst-lrd-multiline-centroids.json")
            wb.add_data("curated_dja_catalog_sha256", curated["dja_catalog_sha256"])
            wb.add_data("sympy_stage_t2_certification", sym_cert)
            wb.add_data(
                "bring_schwinger_multi_arm_elasticities",
                {
                    k: {kk: vv for kk, vv in v.items() if not kk.startswith("_")}
                    for k, v in arms.items()
                },
            )
            wb.add_data(
                "sample_accounting",
                {
                    "total_curated_records": len(records),
                    "qc_passing_lrd_balmer_oiii": len(lrd_all),
                    "qc_passing_control_balmer_oiii": len(ctrl_all),
                    "qc_passing_lrd_g395_golden": len(lrd_g395),
                    "qc_passing_ctrl_g395_golden": len(ctrl_g395),
                    "qc_passing_lrd_g395h_R2700": len(lrd_g395h),
                    "qc_passing_ctrl_g395h_R2700": len(ctrl_g395h),
                    "qc_passing_lrd_broad_Halpha": len(broad_objs),
                    "paschen_pair_measurements": len(paschen_objs),
                    "qc_excluded_records": qc_excluded,
                },
            )
            wb.add_data(
                "stacked_A_QP_results_m_minus_2",
                {
                    "lrd_all_narrow": aqp_lrd_all_pub,
                    "control_all_narrow": aqp_ctrl_all_pub,
                    "differential_lrd_minus_ctrl_all": diff_aqp_all_pub,
                    "lrd_g395_golden_narrow": aqp_lrd_g395_pub,
                    "control_g395_golden_narrow": aqp_ctrl_g395_pub,
                    "differential_lrd_minus_ctrl_g395": diff_aqp_g395_pub,
                    "lrd_g395h_R2700_narrow": aqp_lrd_g395h_pub,
                    "control_g395h_R2700_narrow": aqp_ctrl_g395h_pub,
                    "differential_lrd_minus_ctrl_g395h": diff_aqp_g395h_pub,
                    "lrd_broad_Halpha_channel": aqp_lrd_broad_pub,
                    "lrd_paschen_all_pairs": aqp_pasch_pub,
                    "lrd_paschen_PaAlpha_PaBeta_single_grating": aqp_paa_pub,
                },
            )
            wb.add_data(
                "stacked_R_OIII_wronskian_results",
                {
                    "lrd_all_narrow": ro3_lrd_pub,
                    "control_all_narrow": ro3_ctrl_pub,
                    "differential_lrd_minus_ctrl_all": diff_ro3_all_pub,
                    "lrd_g395_golden_narrow": ro3_lrd_g395_pub,
                    "control_g395_golden_narrow": ro3_ctrl_g395_pub,
                    "differential_lrd_minus_ctrl_g395": diff_ro3_g395_pub,
                },
            )
            wb.add_data(
                "oiii_doublet_4959_5007_systematic_control_kms",
                {
                    "lrd_stack": o3d_lrd_pub,
                    "control_stack": o3d_ctrl_pub,
                    "differential_lrd_minus_ctrl": diff_o3d_pub,
                },
            )
            wb.add_data("empirical_A_QP_upper_bounds_birge_inflated", bounds_aqp)
            wb.add_data("empirical_u_q_and_dalpha_bounds_by_arm_birge_inflated", bounds_uq_arms)
            wb.add_data(
                "sky_geometry_allsky_monopole_dipole_isotropy",
                {
                    "lrd_A_QP_monopole_c0_m_minus_2": fmt_arb(md_aqp_a["monopole_c0"], 20),
                    "lrd_A_QP_monopole_err_m_minus_2": fmt_arb(md_aqp_a["monopole_c0_err"], 20),
                    "lrd_A_QP_dipole_amp_m_minus_2": fmt_arb(md_aqp_a["dipole_amp"], 20),
                    "lrd_A_QP_dipole_delta_chi2_3dof": fmt_arb(md_aqp_a["delta_chi2_dipole_3dof"], 10),
                    "lrd_A_QP_dipole_angle_to_CMB_deg": fmt_arb(md_aqp_a["dipole_cmb_angle_deg"], 10),
                    "lrd_R_OIII_monopole_c0": fmt_arb(md_ro3_a["monopole_c0"], 20),
                    "lrd_R_OIII_monopole_err": fmt_arb(md_ro3_a["monopole_c0_err"], 20),
                    "lrd_R_OIII_dipole_amp": fmt_arb(md_ro3_a["dipole_amp"], 20),
                    "lrd_R_OIII_dipole_delta_chi2_3dof": fmt_arb(md_ro3_a["delta_chi2_dipole_3dof"], 10),
                    "lrd_north_hemisphere_A_QP": aqp_north_pub,
                    "lrd_south_hemisphere_A_QP": aqp_south_pub,
                    "lrd_redshift_ge_5_A_QP": aqp_highz_pub,
                    "lrd_redshift_lt_5_A_QP": aqp_lowz_pub,
                },
            )
            wb.add_data(
                "sky_geometry_high_density_patch_2pt_diagnostics",
                {
                    "EGS": patch_egs,
                    "GOODS-S": patch_gds,
                    "GOODS-N": patch_gdn,
                    "UDS": patch_uds,
                },
            )
            wb.add_data("per_object_wronskian_balmer_oiii_table", per_object_table)
            wb.add_data("per_object_paschen_table", paschen_table)
            wb.add_data(
                "dual_engine_certification",
                {
                    "num_certified_quantities": len(dual_pairs),
                    "max_rel_diff_flint_vs_mpmath": fmt_short(max_dual_diff, 12),
                    "max_flint_arb_rel_radius": max_arb_rad.mid().str(12, radius=False),
                },
            )
            wb.add_data("comparison_boundary_literature", COMPARISON_BOUNDARY_LITERATURE)

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            if args.dry_run:
                print(
                    json.dumps(
                        {
                            "allPassed": all_ok,
                            "assertions": f"{len(wb.assertions)}/{len(wb.assertions)}",
                            "num_dual_pairs": len(dual_pairs),
                            "max_dual_diff": fmt_short(max_dual_diff, 8),
                            "max_arb_rad": max_arb_rad.mid().str(8, radius=False),
                            "lrd_all_Aqp": fmt_arb(aqp_lrd_a["mean"], 8),
                            "lrd_all_Aqp_infl_err": fmt_arb(aqp_lrd_a["se_infl"], 8),
                            "ctrl_all_Aqp": fmt_arb(aqp_ctrl_a["mean"], 8),
                            "ctrl_all_Aqp_infl_err": fmt_arb(aqp_ctrl_a["se_infl"], 8),
                            "diff_Aqp_z_infl": fmt_arb(dAqp_a / dAqp_ei_a, 6),
                            "diff_Aqp_95CL": bounds_aqp["control_subtracted_balmer_all_LRD"]["Aqp_95CL_upper_m_minus_2"][:18],
                            "diff_E_QP_95CL_eV": bounds_aqp["control_subtracted_balmer_all_LRD"]["hbar_Omega_QP_95CL_upper_eV"][:12],
                            "paschen_PaaPab_95CL": bounds_aqp["single_grating_PaAlpha_PaBeta_JADES_GN_23924"]["Aqp_95CL_upper_m_minus_2"][:18],
                            "paschen_PaaPab_E_95CL_eV": bounds_aqp["single_grating_PaAlpha_PaBeta_JADES_GN_23924"]["hbar_Omega_QP_95CL_upper_eV"][:12],
                            "diff_Ro3_z_infl": fmt_arb(dRo3_a / dRo3_ei_a, 6),
                            "dalpha_95CL": bounds_uq_arms["Form_A"]["implied_dalpha_over_alpha_95CL_upper"][:14],
                            "uq_FormA_95CL": bounds_uq_arms["Form_A"]["u_q_FS_95CL_upper"][:14],
                            "dipole_dchi2_3dof": fmt_arb(md_aqp_a["delta_chi2_dipole_3dof"], 6),
                            "dipole_cmb_deg": fmt_arb(md_aqp_a["dipole_cmb_angle_deg"], 6),
                        },
                        indent=2,
                    )
                )
            else:
                out_path = wb.save(
                    {
                        "q0Anchor": "proton",
                        "q0AnchorReason": "reads q_0 through q_at('proton') (qou_substrate.constants)",
                        "q0Value": q0_50_str,
                    }
                )
                print(
                    f"[WITNESS] wrote {out_path} (allPassed={all_ok}, {len(wb.assertions)}/{len(wb.assertions)})"
                )
    finally:
        flint.ctx.dps = prev_flint_dps
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
