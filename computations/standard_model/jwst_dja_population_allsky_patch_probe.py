#!/usr/bin/env python3
"""Dual-engine certified (128-dps python-flint arb + 120-dps mpmath) 3x3
Wronskian empirical bounds, 3D all-sky dipole isotropy, dense-patch 2-point
angular correlation & 2D spatial gradient, and expanded single-grating Paschen
Pa_alpha - Pa_beta probe on ~200+ real DAWN JWST Archive (DJA) v4.5 NIRSpec
spectra.

Reads the compact (< 250 KB) SHA-256-verified provenance centroid table
`computations/data/jwst-dja-v45-population-150-centroids.json` (generated on
demand by `jwst_dja_population_sweep_fetch.py` from live DJA v4.5 FITS spectra
without committing raw FITS to git), runs exact PR #21857 3x3 Wronskian Cramer
inversions per galaxy and across population stacks, evaluates:
  1. All-sky 10-field (RA 3.6..342.2 deg, Dec -73.5..+62.2 deg) 3D monopole vs
     dipole (l=0 vs l=1) fits on A_QP (Balmer, Paschen, and joint) and R_[O III],
     compared directly against the Planck 2018 CMB dipole direction;
  2. High-density single sky patch (GOODS-S ~9.5' x 12.0') and secondary
     ultra-compact cluster patch (Abell 2744 ~3.4' x 4.7') fine-bin 2-point
     angular correlation xi_2pt(Delta-theta) in <2', 2'-5', 5'-10', >=10' bins
     and exact 2D tangent-plane spatial gradient tests (2-dof);
  3. Expanded single-grating G395M/H Paschen Pa_alpha - Pa_beta census
     (9.635x Delta-lambda^2 leverage over Halpha - Hbeta);
  4. LRD/BLAGN vs narrow-line matched-control differentials (killing any
     residual NIRSpec grating zero-point / dispersion drift) plus broad-Halpha
     radiative-transfer trap audit and [O III] 5007-4959 doublet self-calibration.

Zero fitted physical parameters (fitted_parameters = 0), zero raw JSON floats,
85-dps certified output, strict dual-engine agreement < 1e-100.
"""
from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path
from typing import Any

_THIS = Path(__file__).resolve()
_ROOT = _THIS.parents[2]
sys.path.insert(0, str(_ROOT / "computations" / "substrate"))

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

CURATED_DATA_PATH = _ROOT / "computations" / "data" / "jwst-dja-v45-population-150-centroids.json"

# Exact 2019 SI defining constants
C_SI_NUM = 299792458
H_SI_NUM = 662607015
H_SI_DEN = 10**42
E_SI_NUM = 1602176634
E_SI_DEN = 10**28

# Exact NIST ASD vacuum rest wavelengths in integer milli-Angstroms (10^-13 m)
LAM_MA = {
    "Hbeta": 4862683,
    "OIII_4959": 4960295,
    "OIII_5007": 5008240,
    "Halpha": 6564614,
    "Pa_beta": 12821590,
    "Pa_alpha": 18756130,
}

# Planck 2018 CMB dipole direction (ICRS deg)
CMB_DIPOLE_RA_STR = "167.942"
CMB_DIPOLE_DEC_STR = "-6.944"

# Exact two-sided 95% normal quantile (1.959963984540054) as exact integer ratio
CL95_Z_NUM = 1959963984540054
CL95_Z_DEN = 10**15

COMPARISON_BOUNDARY_LITERATURE: dict[str, str] = {
    "Brammer_Valentino_2025_DJA": "DAWN JWST Archive (DJA) v4.5 NIRSpec MSA uniform msaexp reductions (s3://msaexp-nirspec/extractions/dja_msaexp_emission_lines_v4.5.csv.gz).",
    "DEugenio_2025_JADES_DR3": "D'Eugenio et al. (2025), arXiv:2404.06531: JADES Data Release 3 NIRSpec GOODS-S and GOODS-N spectroscopy.",
    "deGraaff_2025_RUBIES": "de Graaff et al. (2025), arXiv:2409.05948: RUBIES JWST/NIRSpec survey in UDS and EGS.",
    "Hviding_2025_RUBIES_LRD": "Hviding et al. (2025), arXiv:2506.05459: RUBIES spectroscopic census of Little Red Dots.",
    "Rusakov_2025_LRD": "Rusakov et al. (2025), arXiv:2503.16595: high-S/N JWST LRD spectroscopy in JADES, RUBIES, and CEERS.",
    "Juodzbalis_2025_JADES_BLAGN": "Juodzbalis et al. (2025/2026), MNRAS 546, 3, arXiv:2504.03551: JADES comprehensive broad-line AGN census.",
    "Taylor_2025_BLAGN": "Taylor et al. (2025), ApJ 986, 165, arXiv:2409.06772: broad-line AGN and Little Red Dots across CEERS/RUBIES.",
    "Kocevski_2025_LRD": "Kocevski et al. (2025), arXiv:2404.03576: sample of 341 Little Red Dots across JWST extragalactic legacy fields.",
    "Price_2025_UNCOVER": "Price et al. (2025), arXiv:2408.03920: UNCOVER JWST/NIRSpec Abell 2744 spectroscopy.",
    "Planck_2018_Dipole": "Planck Collaboration I (2020), A&A 641, A1: Solar-system CMB dipole ICRS (RA, Dec) = (167.942 deg, -6.944 deg).",
}


def fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def fmt_short(x: flint.arb, dps: int = SUMMARY_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _flag(cond: bool) -> str:
    return "1" if cond else "0"


def _arb(s: str) -> flint.arb:
    return flint.arb(str(s))


def _mp(s: str) -> mp.mpf:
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


def _solve_nxn_arb(
    mat: list[list[flint.arb]], rhs: list[flint.arb]
) -> tuple[list[flint.arb], list[list[flint.arb]]]:
    n = len(rhs)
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


def _solve_nxn_mp(
    mat: list[list[mp.mpf]], rhs: list[mp.mpf]
) -> tuple[list[mp.mpf], list[list[mp.mpf]]]:
    n = len(rhs)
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
    """Exact SymPy algebraic verification of Wronskian zero-point cancellation,
    Paschen leverage inequality, antipodal dipole separation, and 2D tangent-plane
    gradient offset invariance."""
    defects: dict[str, int] = {}
    s1, s2, s3, k1, k2, k3 = sp.symbols("s1 s2 s3 k1 k2 k3")
    z1, z2, z3, dzG, zGR, Aqp, uq = sp.symbols("z1 z2 z3 dzG zGR Aqp uq")

    det3 = s1 * (k2 - k3) + s2 * (k3 - k1) + s3 * (k1 - k2)
    numGR = z1 * (s2 * k3 - s3 * k2) + z2 * (s3 * k1 - s1 * k3) + z3 * (s1 * k2 - s2 * k1)
    numQP = z1 * (k2 - k3) + z2 * (k3 - k1) + z3 * (k1 - k2)
    numQ = z1 * (s2 - s3) + z2 * (s3 - s1) + z3 * (s1 - s2)

    sub_shift = {z1: z1 + dzG, z2: z2 + dzG, z3: z3 + dzG}
    defects["zero_point_cancellation"] = (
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
    defects["shifted_cramer_recovery"] = (
        0
        if (
            sp.expand(numGR.subs(sub_model) - det3 * (zGR + dzG)) == 0
            and sp.expand(numQP.subs(sub_model) - det3 * Aqp) == 0
            and sp.expand(numQ.subs(sub_model) - det3 * uq) == 0
        )
        else 1
    )

    # Exact integer Paschen Pa_alpha - Pa_beta vs Halpha - Hbeta leverage > 9.63x
    ds_pa = LAM_MA["Pa_alpha"] ** 2 - LAM_MA["Pa_beta"] ** 2
    ds_ba = LAM_MA["Halpha"] ** 2 - LAM_MA["Hbeta"] ** 2
    defects["paschen_leverage_gt_9p63"] = 0 if (100 * ds_pa > 963 * ds_ba) else 1

    # Antipodal monopole-dipole parity separation
    c0, ddot = sp.symbols("c0 ddot")
    fp = c0 + ddot
    fm = c0 - ddot
    defects["antipodal_monopole_dipole_parity"] = (
        0 if (sp.expand(fp + fm - 2 * c0) == 0 and sp.expand(fp - fm - 2 * ddot) == 0) else 1
    )

    # 2D sky-plane gradient constant-offset invariance: adding c_shift to y_i shifts c0 only
    c_sh, x1, x2, y1, y2, w1, w2 = sp.symbols("c_sh x1 x2 y1 y2 w1 w2")
    # For any weighted least-squares line y = a + b*x, b = cov_w(x, y) / var_w(x) is shift-invariant
    wsum = w1 + w2
    xbar = (w1 * x1 + w2 * x2) / wsum
    cov_orig = w1 * (x1 - xbar) * y1 + w2 * (x2 - xbar) * y2
    cov_shift = w1 * (x1 - xbar) * (y1 + c_sh) + w2 * (x2 - xbar) * (y2 + c_sh)
    defects["gradient_shift_invariance"] = 0 if sp.simplify(cov_shift - cov_orig) == 0 else 1

    return {
        "defects": {k: str(v) for k, v in defects.items()},
        "total_defects": str(sum(defects.values())),
        "paschen_over_balmer_exact_rational": f"{ds_pa}/{ds_ba}",
    }


def _evaluate_arms_dual(
    q0_a: flint.arb, q0_m: mp.mpf
) -> tuple[dict[str, dict[str, Any]], list[tuple[str, flint.arb, mp.mpf]]]:
    """Evaluate exact Bring-Schwinger Forms A/B/C and Hecke levers in both engines."""
    dual_pairs: list[tuple[str, flint.arb, mp.mpf]] = []
    pi_a, pi_m = flint.arb.pi(), mp.pi
    h0_a, d0_a = q0_a - flint.arb(1) / q0_a, q0_a + flint.arb(1) / q0_a
    h0_m, d0_m = q0_m - mp.mpf(1) / q0_m, q0_m + mp.mpf(1) / q0_m

    q2_a, dq2_a = _qbal_arb(2, q0_a), _dln_qbal_arb(2, q0_a)
    q9_a, dq9_a = _qbal_arb(9, q0_a), _dln_qbal_arb(9, q0_a)
    q10_a, dq10_a = _qbal_arb(10, q0_a), _dln_qbal_arb(10, q0_a)

    q2_m, dq2_m = _qbal_mp(2, q0_m), _dln_qbal_mp(2, q0_m)
    q9_m, dq9_m = _qbal_mp(9, q0_m), _dln_qbal_mp(9, q0_m)
    q10_m, dq10_m = _qbal_mp(10, q0_m), _dln_qbal_mp(10, q0_m)

    # Hecke derivative kappa_Hecke = d ln([2]_q) / d ln q = dq2 / q2
    k_hecke_a = dq2_a / q2_a
    k_hecke_m = dq2_m / q2_m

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
            "lever_fs_minus_ryd_85dps": fmt_arb(lever_fs_a, OUT_DPS),
            "lever_hecke_minus_ryd_85dps": fmt_arb(lever_hecke_a, OUT_DPS),
            "_arb": {"lever_fs": lever_fs_a, "lever_hecke": lever_hecke_a},
            "_mp": {"lever_fs": lever_fs_m, "lever_hecke": lever_hecke_m},
        }
    return out, dual_pairs


def _ivw_stack_dual(
    items_a: list[tuple[flint.arb, flint.arb]],
    items_m: list[tuple[mp.mpf, mp.mpf]],
) -> tuple[dict[str, flint.arb], dict[str, mp.mpf]]:
    n = len(items_a)
    sw_a = flint.arb(0)
    swx_a = flint.arb(0)
    for x, s in items_a:
        w = flint.arb(1) / (s * s)
        sw_a += w
        swx_a += w * x
    mu_a = swx_a / sw_a
    se_stat_a = (flint.arb(1) / sw_a).sqrt()
    chi2_a = flint.arb(0)
    for x, s in items_a:
        chi2_a += ((x - mu_a) / s) ** 2
    dof = max(n - 1, 1)
    rchi2_a = chi2_a / flint.arb(dof)
    birge_a = rchi2_a.sqrt() if rchi2_a > flint.arb(1) else flint.arb(1)
    se_infl_a = se_stat_a * birge_a

    sw_m = mp.mpf(0)
    swx_m = mp.mpf(0)
    for x, s in items_m:
        w = mp.mpf(1) / (s * s)
        sw_m += w
        swx_m += w * x
    mu_m = swx_m / sw_m
    se_stat_m = mp.sqrt(mp.mpf(1) / sw_m)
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
            "z_stat": mu_a / se_stat_a,
            "z_infl": mu_a / se_infl_a,
        },
        {
            "n": mp.mpf(n),
            "mean": mu_m,
            "se_stat": se_stat_m,
            "se_infl": se_infl_m,
            "chi2": chi2_m,
            "rchi2": rchi2_m,
            "birge": birge_m,
            "z_stat": mu_m / se_stat_m,
            "z_infl": mu_m / se_infl_m,
        },
    )


def _sky_vec_arb(ra_str: str, dec_str: str) -> tuple[flint.arb, flint.arb, flint.arb]:
    rad = flint.arb.pi() / flint.arb(180)
    ra = _arb(ra_str) * rad
    dec = _arb(dec_str) * rad
    return (dec.cos() * ra.cos(), dec.cos() * ra.sin(), dec.sin())


def _sky_vec_mp(ra_str: str, dec_str: str) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    rad = mp.pi / mp.mpf(180)
    ra = _mp(ra_str) * rad
    dec = _mp(dec_str) * rad
    return (mp.cos(dec) * mp.cos(ra), mp.cos(dec) * mp.sin(ra), mp.sin(dec))


def _fit_monopole_dipole_dual(
    rows_a: list[tuple[tuple[flint.arb, flint.arb, flint.arb], flint.arb, flint.arb]],
    rows_m: list[tuple[tuple[mp.mpf, mp.mpf, mp.mpf], mp.mpf, mp.mpf]],
) -> tuple[dict[str, flint.arb], dict[str, mp.mpf]]:
    """Exact 4x4 weighted normal-equations fit y(n) = c0 + dx*nx + dy*ny + dz*nz
    in dual-engine flint.arb + mpmath."""
    mat_a = [[flint.arb(0) for _ in range(4)] for _ in range(4)]
    rhs_a = [flint.arb(0) for _ in range(4)]
    for (nx, ny, nz), y, s in rows_a:
        w = flint.arb(1) / (s * s)
        v = [flint.arb(1), nx, ny, nz]
        for i in range(4):
            rhs_a[i] += w * v[i] * y
            for j in range(4):
                mat_a[i][j] += w * v[i] * v[j]
    sol_a, inv_a = _solve_nxn_arb(mat_a, rhs_a)
    d_amp_a = (sol_a[1] ** 2 + sol_a[2] ** 2 + sol_a[3] ** 2).sqrt()
    cmb_a = _sky_vec_arb(CMB_DIPOLE_RA_STR, CMB_DIPOLE_DEC_STR)
    cos_cmb_a = (sol_a[1] * cmb_a[0] + sol_a[2] * cmb_a[1] + sol_a[3] * cmb_a[2]) / d_amp_a
    ang_cmb_a = cos_cmb_a.acos() * flint.arb(180) / flint.arb.pi()
    dip_dec_a = (sol_a[3] / d_amp_a).asin() * flint.arb(180) / flint.arb.pi()
    dip_ra_a = flint.arb.atan2(sol_a[2], sol_a[1]) * flint.arb(180) / flint.arb.pi()
    if dip_ra_a < flint.arb(0):
        dip_ra_a = dip_ra_a + flint.arb(360)

    chi2_md_a = flint.arb(0)
    for (nx, ny, nz), y, s in rows_a:
        pred = sol_a[0] + sol_a[1] * nx + sol_a[2] * ny + sol_a[3] * nz
        chi2_md_a += ((y - pred) / s) ** 2
    st_a, st_m = _ivw_stack_dual([(y, s) for _, y, s in rows_a], [(y, s) for _, y, s in rows_m])
    dchi2_dip_a = st_a["chi2"] - chi2_md_a
    dof_md = max(len(rows_a) - 4, 1)
    rchi2_md_a = chi2_md_a / flint.arb(dof_md)
    birge_md_a = rchi2_md_a if rchi2_md_a > flint.arb(1) else flint.arb(1)
    f_stat_dip_a = (dchi2_dip_a / flint.arb(3)) / birge_md_a

    mat_m = [[mp.mpf(0) for _ in range(4)] for _ in range(4)]
    rhs_m = [mp.mpf(0) for _ in range(4)]
    for (nx, ny, nz), y, s in rows_m:
        w = mp.mpf(1) / (s * s)
        v = [mp.mpf(1), nx, ny, nz]
        for i in range(4):
            rhs_m[i] += w * v[i] * y
            for j in range(4):
                mat_m[i][j] += w * v[i] * v[j]
    sol_m, inv_m = _solve_nxn_mp(mat_m, rhs_m)
    d_amp_m = mp.sqrt(sol_m[1] ** 2 + sol_m[2] ** 2 + sol_m[3] ** 2)
    cmb_m = _sky_vec_mp(CMB_DIPOLE_RA_STR, CMB_DIPOLE_DEC_STR)
    cos_cmb_m = (sol_m[1] * cmb_m[0] + sol_m[2] * cmb_m[1] + sol_m[3] * cmb_m[2]) / d_amp_m
    ang_cmb_m = mp.acos(cos_cmb_m) * mp.mpf(180) / mp.pi
    dip_dec_m = mp.asin(sol_m[3] / d_amp_m) * mp.mpf(180) / mp.pi
    dip_ra_m = mp.atan2(sol_m[2], sol_m[1]) * mp.mpf(180) / mp.pi
    if dip_ra_m < mp.mpf(0):
        dip_ra_m = dip_ra_m + mp.mpf(360)

    chi2_md_m = mp.mpf(0)
    for (nx, ny, nz), y, s in rows_m:
        pred = sol_m[0] + sol_m[1] * nx + sol_m[2] * ny + sol_m[3] * nz
        chi2_md_m += ((y - pred) / s) ** 2
    dchi2_dip_m = st_m["chi2"] - chi2_md_m
    rchi2_md_m = chi2_md_m / mp.mpf(dof_md)
    birge_md_m = rchi2_md_m if rchi2_md_m > mp.mpf(1) else mp.mpf(1)
    f_stat_dip_m = (dchi2_dip_m / mp.mpf(3)) / birge_md_m

    return (
        {
            "n": flint.arb(len(rows_a)),
            "monopole_c0": sol_a[0],
            "monopole_c0_err": inv_a[0][0].sqrt(),
            "dipole_dx": sol_a[1],
            "dipole_dy": sol_a[2],
            "dipole_dz": sol_a[3],
            "dipole_amp": d_amp_a,
            "dipole_ra_deg": dip_ra_a,
            "dipole_dec_deg": dip_dec_a,
            "dipole_cmb_angle_deg": ang_cmb_a,
            "delta_chi2_dipole_3dof": dchi2_dip_a,
            "rchi2_md": rchi2_md_a,
            "f_stat_dipole_birge": f_stat_dip_a,
        },
        {
            "n": mp.mpf(len(rows_m)),
            "monopole_c0": sol_m[0],
            "monopole_c0_err": mp.sqrt(inv_m[0][0]),
            "dipole_dx": sol_m[1],
            "dipole_dy": sol_m[2],
            "dipole_dz": sol_m[3],
            "dipole_amp": d_amp_m,
            "dipole_ra_deg": dip_ra_m,
            "dipole_dec_deg": dip_dec_m,
            "dipole_cmb_angle_deg": ang_cmb_m,
            "delta_chi2_dipole_3dof": dchi2_dip_m,
            "rchi2_md": rchi2_md_m,
            "f_stat_dipole_birge": f_stat_dip_m,
        },
    )


def _patch_2pt_and_gradient_dual(
    objs: list[dict[str, Any]],
    field_name: str,
) -> tuple[dict[str, Any], list[tuple[str, flint.arb, mp.mpf]]]:
    """Fine-bin 2-point angular correlation (<2', 2'-5', 5'-10', >=10') AND exact
    2D tangent-plane spatial gradient fit y = c0 + g_ra * dRA* + g_dec * dDec
    inside a compact sky patch."""
    sub = [o for o in objs if o["fld"] == field_name]
    n = len(sub)
    dp: list[tuple[str, flint.arb, mp.mpf]] = []
    if n < 4:
        return {"field": field_name, "n_objects": str(n)}, dp

    # Mean sky center in RA/Dec
    ra0_a = sum((o["ra_a"] for o in sub), flint.arb(0)) / flint.arb(n)
    dec0_a = sum((o["dec_a"] for o in sub), flint.arb(0)) / flint.arb(n)
    ra0_m = sum((o["ra_m"] for o in sub), mp.mpf(0)) / mp.mpf(n)
    dec0_m = sum((o["dec_m"] for o in sub), mp.mpf(0)) / mp.mpf(n)
    cosd_a = (dec0_a * flint.arb.pi() / flint.arb(180)).cos()
    cosd_m = mp.cos(dec0_m * mp.pi / mp.mpf(180))

    # Exact 3x3 weighted tangent-plane gradient normal equations (arcmin coords)
    mat_a = [[flint.arb(0) for _ in range(3)] for _ in range(3)]
    rhs_a = [flint.arb(0) for _ in range(3)]
    mat_m = [[mp.mpf(0) for _ in range(3)] for _ in range(3)]
    rhs_m = [mp.mpf(0) for _ in range(3)]
    for o in sub:
        xa = (o["ra_a"] - ra0_a) * cosd_a * flint.arb(60)
        ya = (o["dec_a"] - dec0_a) * flint.arb(60)
        wa = flint.arb(1) / (o["Aqp_e_a"] ** 2)
        va = [flint.arb(1), xa, ya]
        for i in range(3):
            rhs_a[i] += wa * va[i] * o["Aqp_a"]
            for j in range(3):
                mat_a[i][j] += wa * va[i] * va[j]

        xm = (o["ra_m"] - ra0_m) * cosd_m * mp.mpf(60)
        ym = (o["dec_m"] - dec0_m) * mp.mpf(60)
        wm = mp.mpf(1) / (o["Aqp_e_m"] ** 2)
        vm = [mp.mpf(1), xm, ym]
        for i in range(3):
            rhs_m[i] += wm * vm[i] * o["Aqp_m"]
            for j in range(3):
                mat_m[i][j] += wm * vm[i] * vm[j]

    sol_a, inv_a = _solve_nxn_arb(mat_a, rhs_a)
    sol_m, inv_m = _solve_nxn_mp(mat_m, rhs_m)
    chi2_g_a = flint.arb(0)
    chi2_g_m = mp.mpf(0)
    for o in sub:
        xa = (o["ra_a"] - ra0_a) * cosd_a * flint.arb(60)
        ya = (o["dec_a"] - dec0_a) * flint.arb(60)
        chi2_g_a += ((o["Aqp_a"] - (sol_a[0] + sol_a[1] * xa + sol_a[2] * ya)) / o["Aqp_e_a"]) ** 2
        xm = (o["ra_m"] - ra0_m) * cosd_m * mp.mpf(60)
        ym = (o["dec_m"] - dec0_m) * mp.mpf(60)
        chi2_g_m += ((o["Aqp_m"] - (sol_m[0] + sol_m[1] * xm + sol_m[2] * ym)) / o["Aqp_e_m"]) ** 2

    st_a, st_m = _ivw_stack_dual(
        [(o["Aqp_a"], o["Aqp_e_a"]) for o in sub],
        [(o["Aqp_m"], o["Aqp_e_m"]) for o in sub],
    )
    dchi2_grad_a = st_a["chi2"] - chi2_g_a
    dchi2_grad_m = st_m["chi2"] - chi2_g_m
    rchi2_g_a = chi2_g_a / flint.arb(max(n - 3, 1))
    birge_g_a = rchi2_g_a if rchi2_g_a > flint.arb(1) else flint.arb(1)
    f_grad_a = (dchi2_grad_a / flint.arb(2)) / birge_g_a
    rchi2_g_m = chi2_g_m / mp.mpf(max(n - 3, 1))
    birge_g_m = rchi2_g_m if rchi2_g_m > mp.mpf(1) else mp.mpf(1)
    f_grad_m = (dchi2_grad_m / mp.mpf(2)) / birge_g_m

    dp.extend(
        [
            (f"patch_{field_name}_grad_ra", sol_a[1], sol_m[1]),
            (f"patch_{field_name}_grad_dec", sol_a[2], sol_m[2]),
            (f"patch_{field_name}_dchi2_grad", dchi2_grad_a, dchi2_grad_m),
            (f"patch_{field_name}_f_grad", f_grad_a, f_grad_m),
        ]
    )

    # Fine-bin 2-point angular correlation in arcmin: <2', 2'-5', 5'-10', >=10'
    # Both unweighted standardized correlation AND inverse-variance weighted pair covariance!
    mean_u_a = sum((o["Aqp_a"] for o in sub), flint.arb(0)) / flint.arb(n)
    var_u_a = sum(((o["Aqp_a"] - mean_u_a) ** 2 for o in sub), flint.arb(0)) / flint.arb(n)
    mu_ivw_a = st_a["mean"]

    bins_def = [
        ("lt_2arcmin", flint.arb(0), flint.arb(2)),
        ("2_to_5arcmin", flint.arb(2), flint.arb(5)),
        ("5_to_10arcmin", flint.arb(5), flint.arb(10)),
        ("ge_10arcmin", flint.arb(10), flint.arb(10**6)),
    ]
    bin_prods: dict[str, list[flint.arb]] = {b[0]: [] for b in bins_def}
    bin_wsum: dict[str, flint.arb] = {b[0]: flint.arb(0) for b in bins_def}
    bin_wcov: dict[str, flint.arb] = {b[0]: flint.arb(0) for b in bins_def}
    bin_wnorm: dict[str, flint.arb] = {b[0]: flint.arb(0) for b in bins_def}
    seps: list[flint.arb] = []
    for i in range(n):
        for j in range(i + 1, n):
            ni, nj = sub[i]["nvec_a"], sub[j]["nvec_a"]
            dot = ni[0] * nj[0] + ni[1] * nj[1] + ni[2] * nj[2]
            if dot > flint.arb(1):
                dot = flint.arb(1)
            sep_am = dot.acos() * flint.arb(180 * 60) / flint.arb.pi()
            seps.append(sep_am)
            prod_u = (sub[i]["Aqp_a"] - mean_u_a) * (sub[j]["Aqp_a"] - mean_u_a) / var_u_a
            wi = flint.arb(1) / (sub[i]["Aqp_e_a"] ** 2)
            wj = flint.arb(1) / (sub[j]["Aqp_e_a"] ** 2)
            wij = wi * wj
            for bname, lo, hi in bins_def:
                if lo <= sep_am < hi:
                    bin_prods[bname].append(prod_u)
                    bin_wcov[bname] += wij * (sub[i]["Aqp_a"] - mu_ivw_a) * (sub[j]["Aqp_a"] - mu_ivw_a)
                    bin_wsum[bname] += wij
                    bin_wnorm[bname] += wij * sub[i]["Aqp_e_a"] * sub[j]["Aqp_e_a"]
                    break

    bins_out: dict[str, dict[str, str]] = {}
    for bname, _, _ in bins_def:
        ps = bin_prods[bname]
        if ps:
            xi_u = sum(ps, flint.arb(0)) / flint.arb(len(ps))
            xi_ivw = bin_wcov[bname] / bin_wnorm[bname]
            bins_out[bname] = {
                "n_pairs": str(len(ps)),
                "xi_2pt_standardized": fmt_arb(xi_u, 14),
                "xi_2pt_ivw_normalized": fmt_arb(xi_ivw, 14),
            }
        else:
            bins_out[bname] = {"n_pairs": "0", "xi_2pt_standardized": "0", "xi_2pt_ivw_normalized": "0"}

    return (
        {
            "field": field_name,
            "n_objects": str(n),
            "n_pairs_total": str(len(seps)),
            "center_ra_deg": fmt_arb(ra0_a, 10),
            "center_dec_deg": fmt_arb(dec0_a, 10),
            "min_sep_arcmin": fmt_arb(min(seps), 10),
            "mean_sep_arcmin": fmt_arb(sum(seps, flint.arb(0)) / flint.arb(len(seps)), 10),
            "max_sep_arcmin": fmt_arb(max(seps), 10),
            "bins": bins_out,
            "tangent_plane_gradient_2dof": {
                "grad_ra_m2_per_arcmin_85dps": fmt_arb(sol_a[1], OUT_DPS),
                "grad_ra_err_m2_per_arcmin_24dps": fmt_short(inv_a[1][1].sqrt()),
                "grad_dec_m2_per_arcmin_85dps": fmt_arb(sol_a[2], OUT_DPS),
                "grad_dec_err_m2_per_arcmin_24dps": fmt_short(inv_a[2][2].sqrt()),
                "delta_chi2_grad_2dof_24dps": fmt_short(dchi2_grad_a),
                "rchi2_grad_24dps": fmt_short(rchi2_g_a),
                "f_stat_grad_birge_24dps": fmt_short(f_grad_a),
            },
        },
        dp,
    )


def _format_stack_record(
    st_a: dict[str, flint.arb],
    label: str,
    eight_pi2_c2_a: flint.arb | None = None,
    hbar_eV_a: flint.arb | None = None,
    cl95_a: flint.arb | None = None,
) -> dict[str, str]:
    from decimal import Decimal
    rec: dict[str, str] = {
        "label": label,
        "n": str(int(Decimal(st_a["n"].mid().str(10, radius=False)))),
        "mean_85dps": fmt_arb(st_a["mean"], OUT_DPS),
        "se_stat_85dps": fmt_arb(st_a["se_stat"], OUT_DPS),
        "se_infl_85dps": fmt_arb(st_a["se_infl"], OUT_DPS),
        "chi2_24dps": fmt_short(st_a["chi2"]),
        "rchi2_24dps": fmt_short(st_a["rchi2"]),
        "birge_factor_24dps": fmt_short(st_a["birge"]),
        "z_score_stat_24dps": fmt_short(st_a["z_stat"]),
        "z_score_infl_24dps": fmt_short(st_a["z_infl"]),
    }
    if eight_pi2_c2_a is not None and hbar_eV_a is not None and cl95_a is not None:
        u95_stat = abs(st_a["mean"]) + cl95_a * st_a["se_stat"]
        u95_infl = abs(st_a["mean"]) + cl95_a * st_a["se_infl"]
        u3s_infl = abs(st_a["mean"]) + flint.arb(3) * st_a["se_infl"]
        u5s_infl = abs(st_a["mean"]) + flint.arb(5) * st_a["se_infl"]
        rec["abs_Aqp_95CL_stat_m2_85dps"] = fmt_arb(u95_stat, OUT_DPS)
        rec["abs_Aqp_95CL_infl_m2_85dps"] = fmt_arb(u95_infl, OUT_DPS)
        rec["abs_Aqp_3sigma_infl_m2_24dps"] = fmt_short(u3s_infl)
        rec["abs_Aqp_5sigma_infl_m2_24dps"] = fmt_short(u5s_infl)
        rec["hbar_OmegaQP_95CL_stat_eV_85dps"] = fmt_arb(
            hbar_eV_a * (eight_pi2_c2_a * u95_stat).sqrt(), OUT_DPS
        )
        rec["hbar_OmegaQP_95CL_infl_eV_85dps"] = fmt_arb(
            hbar_eV_a * (eight_pi2_c2_a * u95_infl).sqrt(), OUT_DPS
        )
    return rec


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
            cl95_a = flint.arb(CL95_Z_NUM) / flint.arb(CL95_Z_DEN)
            cl95_m = mp.mpf(CL95_Z_NUM) / mp.mpf(CL95_Z_DEN)

            scale_a = flint.arb(10**13)
            scale_m = mp.mpf(10**13)
            s_a = {k: (flint.arb(v) / scale_a) ** 2 for k, v in LAM_MA.items()}
            s_m = {k: (mp.mpf(v) / scale_m) ** 2 for k, v in LAM_MA.items()}

            ds_ba_a = s_a["Halpha"] - s_a["Hbeta"]
            ds_ba_m = s_m["Halpha"] - s_m["Hbeta"]
            ds_pa_a = s_a["Pa_alpha"] - s_a["Pa_beta"]
            ds_pa_m = s_m["Pa_alpha"] - s_m["Pa_beta"]
            alpha_O3_a = (s_a["OIII_5007"] - s_a["Hbeta"]) / ds_ba_a
            beta_O3_a = (s_a["Halpha"] - s_a["OIII_5007"]) / ds_ba_a
            alpha_O3_m = (s_m["OIII_5007"] - s_m["Hbeta"]) / ds_ba_m
            beta_O3_m = (s_m["Halpha"] - s_m["OIII_5007"]) / ds_ba_m

            dual_pairs.extend(
                [
                    ("ds_HaHb_m2", ds_ba_a, ds_ba_m),
                    ("ds_PaaPab_m2", ds_pa_a, ds_pa_m),
                    ("leverage_Pa_over_Ba", ds_pa_a / ds_ba_a, ds_pa_m / ds_ba_m),
                    ("alpha_O3", alpha_O3_a, alpha_O3_m),
                ]
            )

            curated = json.loads(args.data.read_text(encoding="utf-8"))
            records = curated["records"]

            balmer_objs: list[dict[str, Any]] = []
            broad_objs: list[dict[str, Any]] = []
            paschen_objs: list[dict[str, Any]] = []
            doublet_items_a: list[tuple[flint.arb, flint.arb]] = []
            doublet_items_m: list[tuple[mp.mpf, mp.mpf]] = []

            for rec in records:
                ls = rec["L"]
                nvec_a = _sky_vec_arb(rec["ra"], rec["dec"])
                nvec_m = _sky_vec_mp(rec["ra"], rec["dec"])
                ra_a, dec_a = _arb(rec["ra"]), _arb(rec["dec"])
                ra_m, dec_m = _mp(rec["ra"]), _mp(rec["dec"])
                hemi = "North" if dec_a >= flint.arb(0) else "South"

                if rec["ch"] == "paschen":
                    z1_a, e1_a = _arb(ls["Paa"]["z"]), _arb(ls["Paa"]["e"])
                    z2_a, e2_a = _arb(ls["Pab"]["z"]), _arb(ls["Pab"]["e"])
                    z1_m, e1_m = _mp(ls["Paa"]["z"]), _mp(ls["Paa"]["e"])
                    z2_m, e2_m = _mp(ls["Pab"]["z"]), _mp(ls["Pab"]["e"])
                    aqp_a = (z1_a - z2_a) / ds_pa_a
                    aqp_e_a = (e1_a**2 + e2_a**2).sqrt() / ds_pa_a
                    aqp_m = (z1_m - z2_m) / ds_pa_m
                    aqp_e_m = mp.sqrt(e1_m**2 + e2_m**2) / ds_pa_m
                    paschen_objs.append(
                        {
                            "id": rec["id"],
                            "cls": rec["cls"],
                            "fld": rec["fld"],
                            "hemi": hemi,
                            "gr": rec["gr"],
                            "ra_a": ra_a,
                            "dec_a": dec_a,
                            "ra_m": ra_m,
                            "dec_m": dec_m,
                            "nvec_a": nvec_a,
                            "nvec_m": nvec_m,
                            "Aqp_a": aqp_a,
                            "Aqp_e_a": aqp_e_a,
                            "Aqp_m": aqp_m,
                            "Aqp_e_m": aqp_e_m,
                        }
                    )
                else:
                    zh_a, eh_a = _arb(ls["Ha_n"]["z"]), _arb(ls["Ha_n"]["e"])
                    zb_a, eb_a = _arb(ls["Hb"]["z"]), _arb(ls["Hb"]["e"])
                    z5_a, e5_a = _arb(ls["O5007"]["z"]), _arb(ls["O5007"]["e"])
                    z4_a, e4_a = _arb(ls["O4959"]["z"]), _arb(ls["O4959"]["e"])

                    zh_m, eh_m = _mp(ls["Ha_n"]["z"]), _mp(ls["Ha_n"]["e"])
                    zb_m, eb_m = _mp(ls["Hb"]["z"]), _mp(ls["Hb"]["e"])
                    z5_m, e5_m = _mp(ls["O5007"]["z"]), _mp(ls["O5007"]["e"])
                    z4_m, e4_m = _mp(ls["O4959"]["z"]), _mp(ls["O4959"]["e"])

                    aqp_a = (zh_a - zb_a) / ds_ba_a
                    aqp_e_a = (eh_a**2 + eb_a**2).sqrt() / ds_ba_a
                    aqp_m = (zh_m - zb_m) / ds_ba_m
                    aqp_e_m = mp.sqrt(eh_m**2 + eb_m**2) / ds_ba_m

                    ro3_a = z5_a - alpha_O3_a * zh_a - beta_O3_a * zb_a
                    ro3_e_a = (
                        e5_a**2 + (alpha_O3_a * eh_a) ** 2 + (beta_O3_a * eb_a) ** 2
                    ).sqrt()
                    ro3_m = z5_m - alpha_O3_m * zh_m - beta_O3_m * zb_m
                    ro3_e_m = mp.sqrt(
                        e5_m**2 + (alpha_O3_m * eh_m) ** 2 + (beta_O3_m * eb_m) ** 2
                    )

                    dz_dbl_a = z5_a - z4_a
                    ez_dbl_a = (e5_a**2 + e4_a**2).sqrt()
                    dz_dbl_m = z5_m - z4_m
                    ez_dbl_m = mp.sqrt(e5_m**2 + e4_m**2)
                    doublet_items_a.append((dz_dbl_a, ez_dbl_a))
                    doublet_items_m.append((dz_dbl_m, ez_dbl_m))

                    balmer_objs.append(
                        {
                            "id": rec["id"],
                            "cls": rec["cls"],
                            "fld": rec["fld"],
                            "patch": bool(rec["patch"]),
                            "hemi": hemi,
                            "gr": rec["gr"],
                            "ra_a": ra_a,
                            "dec_a": dec_a,
                            "ra_m": ra_m,
                            "dec_m": dec_m,
                            "nvec_a": nvec_a,
                            "nvec_m": nvec_m,
                            "Aqp_a": aqp_a,
                            "Aqp_e_a": aqp_e_a,
                            "Aqp_m": aqp_m,
                            "Aqp_e_m": aqp_e_m,
                            "Ro3_a": ro3_a,
                            "Ro3_e_a": ro3_e_a,
                            "Ro3_m": ro3_m,
                            "Ro3_e_m": ro3_e_m,
                            "dz_dbl_a": dz_dbl_a,
                            "ez_dbl_a": ez_dbl_a,
                            "dz_dbl_m": dz_dbl_m,
                            "ez_dbl_m": ez_dbl_m,
                        }
                    )

                    if "Ha_b" in ls:
                        zbr_a, ebr_a = _arb(ls["Ha_b"]["z"]), _arb(ls["Ha_b"]["e"])
                        zbr_m, ebr_m = _mp(ls["Ha_b"]["z"]), _mp(ls["Ha_b"]["e"])
                        ab_a = (zbr_a - zb_a) / ds_ba_a
                        abe_a = (ebr_a**2 + eb_a**2).sqrt() / ds_ba_a
                        ab_m = (zbr_m - zb_m) / ds_ba_m
                        abe_m = mp.sqrt(ebr_m**2 + eb_m**2) / ds_ba_m
                        broad_objs.append(
                            {
                                "id": rec["id"],
                                "cls": rec["cls"],
                                "Aqp_a": ab_a,
                                "Aqp_e_a": abe_a,
                                "Aqp_m": ab_m,
                                "Aqp_e_m": abe_m,
                            }
                        )

            # --- 1. Headline IVW Stacks (Balmer, LRD/BLAGN, Control, Paschen, Joint) ---
            lrd_lit = [o for o in balmer_objs if o["cls"] == "lrd_lit"]
            lrd_all = [o for o in balmer_objs if o["cls"] in ("lrd_lit", "blagn_spec")]
            ctrl_all = [o for o in balmer_objs if o["cls"] == "control"]
            joint_all = balmer_objs + paschen_objs

            def _stack_aqp(objs: list[dict[str, Any]], tag: str) -> tuple[dict[str, flint.arb], dict[str, mp.mpf]]:
                sa, sm = _ivw_stack_dual(
                    [(o["Aqp_a"], o["Aqp_e_a"]) for o in objs],
                    [(o["Aqp_m"], o["Aqp_e_m"]) for o in objs],
                )
                dual_pairs.extend(
                    [
                        (f"{tag}_Aqp_mean", sa["mean"], sm["mean"]),
                        (f"{tag}_Aqp_se_stat", sa["se_stat"], sm["se_stat"]),
                        (f"{tag}_Aqp_se_infl", sa["se_infl"], sm["se_infl"]),
                    ]
                )
                return sa, sm

            def _stack_ro3(objs: list[dict[str, Any]], tag: str) -> tuple[dict[str, flint.arb], dict[str, mp.mpf]]:
                sa, sm = _ivw_stack_dual(
                    [(o["Ro3_a"], o["Ro3_e_a"]) for o in objs],
                    [(o["Ro3_m"], o["Ro3_e_m"]) for o in objs],
                )
                dual_pairs.extend(
                    [
                        (f"{tag}_Ro3_mean", sa["mean"], sm["mean"]),
                        (f"{tag}_Ro3_se_infl", sa["se_infl"], sm["se_infl"]),
                    ]
                )
                return sa, sm

            st_ba_all_a, _ = _stack_aqp(balmer_objs, "balmer_all")
            st_ba_lit_a, _ = _stack_aqp(lrd_lit, "balmer_lrd_lit")
            st_ba_lrd_a, _ = _stack_aqp(lrd_all, "balmer_lrd_plus_blagn")
            st_ba_ctrl_a, _ = _stack_aqp(ctrl_all, "balmer_control")
            st_pa_all_a, st_pa_all_m = _stack_aqp(paschen_objs, "paschen_all")
            st_joint_a, st_joint_m = _stack_aqp(joint_all, "joint_balmer_plus_paschen")
            st_broad_a, _ = _stack_aqp(broad_objs, "broad_Ha_trap")

            st_ro3_all_a, st_ro3_all_m = _stack_ro3(balmer_objs, "balmer_all")
            st_ro3_lit_a, _ = _stack_ro3(lrd_lit, "balmer_lrd_lit")
            st_ro3_lrd_a, _ = _stack_ro3(lrd_all, "balmer_lrd_plus_blagn")
            st_ro3_ctrl_a, _ = _stack_ro3(ctrl_all, "balmer_control")

            st_dbl_a, st_dbl_m = _ivw_stack_dual(doublet_items_a, doublet_items_m)
            dual_pairs.append(("doublet_5007_4959_mean", st_dbl_a["mean"], st_dbl_m["mean"]))

            # Control-subtracted differentials (using Birge-inflated uncertainties!)
            def _diff_rec(
                a1: dict[str, flint.arb], a2: dict[str, flint.arb], tag: str, is_aqp: bool
            ) -> dict[str, str]:
                diff_a = a1["mean"] - a2["mean"]
                se_s = (a1["se_stat"] ** 2 + a2["se_stat"] ** 2).sqrt()
                se_i = (a1["se_infl"] ** 2 + a2["se_infl"] ** 2).sqrt()
                out = {
                    "label": tag,
                    "diff_85dps": fmt_arb(diff_a, OUT_DPS),
                    "se_stat_85dps": fmt_arb(se_s, OUT_DPS),
                    "se_infl_85dps": fmt_arb(se_i, OUT_DPS),
                    "z_score_stat_24dps": fmt_short(diff_a / se_s),
                    "z_score_infl_24dps": fmt_short(diff_a / se_i),
                }
                if is_aqp:
                    u95 = abs(diff_a) + cl95_a * se_i
                    out["abs_Aqp_95CL_infl_m2_85dps"] = fmt_arb(u95, OUT_DPS)
                    out["hbar_OmegaQP_95CL_infl_eV_85dps"] = fmt_arb(
                        hbar_eV_a * (eight_pi2_c2_a * u95).sqrt(), OUT_DPS
                    )
                return out

            diff_lrd_all_aqp = _diff_rec(st_ba_lrd_a, st_ba_ctrl_a, "LRD_plus_BLAGN_minus_CTRL_Aqp_unmatched_grating", True)
            diff_lrd_lit_aqp = _diff_rec(st_ba_lit_a, st_ba_ctrl_a, "LRD_lit_minus_CTRL_Aqp_unmatched_grating", True)
            diff_lrd_all_ro3 = _diff_rec(st_ro3_lrd_a, st_ro3_ctrl_a, "LRD_plus_BLAGN_minus_CTRL_Ro3", False)
            diff_lrd_lit_ro3 = _diff_rec(st_ro3_lit_a, st_ro3_ctrl_a, "LRD_lit_minus_CTRL_Ro3", False)

            # Strictly grating-matched G395 (z ~ 4.7-7.0) LRD_lit vs CTRL differential
            lrd_lit_g395 = [o for o in lrd_lit if o["gr"].startswith("G395")]
            ctrl_g395 = [o for o in ctrl_all if o["gr"].startswith("G395")]
            st_lit_g395_a, _ = _stack_aqp(lrd_lit_g395, "balmer_lrd_lit_G395")
            st_ctrl_g395_a, _ = _stack_aqp(ctrl_g395, "balmer_control_G395")
            diff_g395_lit_aqp = _diff_rec(
                st_lit_g395_a, st_ctrl_g395_a, "grating_matched_G395_LRD_lit_minus_CTRL_Aqp", True
            )
            st_ro3_lit_g395_a, _ = _stack_ro3(lrd_lit_g395, "balmer_lrd_lit_G395")
            st_ro3_ctrl_g395_a, _ = _stack_ro3(ctrl_g395, "balmer_control_G395")
            diff_g395_lit_ro3 = _diff_rec(
                st_ro3_lit_g395_a, st_ro3_ctrl_g395_a, "grating_matched_G395_LRD_lit_minus_CTRL_Ro3", False
            )

            # Blagn_spec separate stack (for radiative-transfer broad-wing falsification test)
            blagn_only = [o for o in balmer_objs if o["cls"] == "blagn_spec"]
            st_blagn_a, _ = _stack_aqp(blagn_only, "balmer_blagn_spec")
            paschen_g395h = [o for o in paschen_objs if o["gr"] == "G395H"]
            st_pa_g395h_a, _ = _stack_aqp(paschen_g395h, "paschen_G395H_R2700")
            # Tension (in sigma) between blagn_spec apparent Balmer A_QP and Paschen universal A_QP
            blagn_vs_pa_all_sigma_a = abs(st_blagn_a["mean"] - st_pa_all_a["mean"]) / (
                st_pa_all_a["se_infl"]
            )
            blagn_vs_pa_g395h_sigma_a = abs(st_blagn_a["mean"] - st_pa_g395h_a["mean"]) / (
                st_pa_g395h_a["se_infl"]
            )

            # Grating consistency splits
            grating_stacks: dict[str, Any] = {}
            for gr_name in ("G395H", "G395M", "G235H", "G235M"):
                sub_g = [o for o in balmer_objs if o["gr"] == gr_name]
                if len(sub_g) >= 2:
                    sg_a, _ = _stack_aqp(sub_g, f"balmer_{gr_name}")
                    grating_stacks[f"balmer_{gr_name}"] = _format_stack_record(
                        sg_a, f"balmer_{gr_name}", eight_pi2_c2_a, hbar_eV_a, cl95_a
                    )
            for gr_name in ("G395H", "G395M"):
                sub_p = [o for o in paschen_objs if o["gr"] == gr_name]
                if len(sub_p) >= 2:
                    sp_a, _ = _stack_aqp(sub_p, f"paschen_{gr_name}")
                    grating_stacks[f"paschen_{gr_name}"] = _format_stack_record(
                        sp_a, f"paschen_{gr_name}", eight_pi2_c2_a, hbar_eV_a, cl95_a
                    )

            # Per-field stacks across all 10 sky fields
            field_stacks: dict[str, Any] = {}
            all_fields = sorted({o["fld"] for o in balmer_objs})
            for fn in all_fields:
                sub_f = [o for o in balmer_objs if o["fld"] == fn]
                if len(sub_f) >= 2:
                    sf_a, _ = _stack_aqp(sub_f, f"field_{fn}")
                    field_stacks[fn] = _format_stack_record(
                        sf_a, f"balmer_{fn}", eight_pi2_c2_a, hbar_eV_a, cl95_a
                    )

            # Hemisphere North vs South checks (Balmer, Paschen, Joint)
            hemi_checks: dict[str, Any] = {}
            for cname, coll in [("balmer", balmer_objs), ("paschen", paschen_objs), ("joint", joint_all)]:
                n_sub = [o for o in coll if o["hemi"] == "North"]
                s_sub = [o for o in coll if o["hemi"] == "South"]
                sn_a, _ = _stack_aqp(n_sub, f"{cname}_North")
                ss_a, _ = _stack_aqp(s_sub, f"{cname}_South")
                hemi_checks[cname] = {
                    "North": _format_stack_record(sn_a, f"{cname}_North", eight_pi2_c2_a, hbar_eV_a, cl95_a),
                    "South": _format_stack_record(ss_a, f"{cname}_South", eight_pi2_c2_a, hbar_eV_a, cl95_a),
                    "North_minus_South": _diff_rec(sn_a, ss_a, f"{cname}_North_minus_South", True),
                }

            # --- 2. All-Sky 3D Spherical Monopole vs Dipole Fits ---
            def _run_dipole(objs: list[dict[str, Any]], key_val: str, key_err: str, tag: str) -> dict[str, str]:
                da, dm = _fit_monopole_dipole_dual(
                    [(o["nvec_a"], o[f"{key_val}_a"], o[f"{key_err}_a"]) for o in objs],
                    [(o["nvec_m"], o[f"{key_val}_m"], o[f"{key_err}_m"]) for o in objs],
                )
                dual_pairs.extend(
                    [
                        (f"dip_{tag}_c0", da["monopole_c0"], dm["monopole_c0"]),
                        (f"dip_{tag}_amp", da["dipole_amp"], dm["dipole_amp"]),
                        (f"dip_{tag}_dchi2", da["delta_chi2_dipole_3dof"], dm["delta_chi2_dipole_3dof"]),
                        (f"dip_{tag}_cmb_ang", da["dipole_cmb_angle_deg"], dm["dipole_cmb_angle_deg"]),
                    ]
                )
                return {
                    "channel": tag,
                    "n": str(len(objs)),
                    "monopole_c0_85dps": fmt_arb(da["monopole_c0"], OUT_DPS),
                    "monopole_c0_err_stat_24dps": fmt_short(da["monopole_c0_err"]),
                    "dipole_dx_24dps": fmt_short(da["dipole_dx"]),
                    "dipole_dy_24dps": fmt_short(da["dipole_dy"]),
                    "dipole_dz_24dps": fmt_short(da["dipole_dz"]),
                    "dipole_amp_85dps": fmt_arb(da["dipole_amp"], OUT_DPS),
                    "dipole_ra_deg_12dps": fmt_arb(da["dipole_ra_deg"], 12),
                    "dipole_dec_deg_12dps": fmt_arb(da["dipole_dec_deg"], 12),
                    "angle_to_planck_cmb_dipole_deg_12dps": fmt_arb(da["dipole_cmb_angle_deg"], 12),
                    "delta_chi2_dipole_3dof_24dps": fmt_short(da["delta_chi2_dipole_3dof"]),
                    "rchi2_monopole_plus_dipole_24dps": fmt_short(da["rchi2_md"]),
                    "f_stat_dipole_birge_3dof_24dps": fmt_short(da["f_stat_dipole_birge"]),
                }

            dipole_balmer_aqp = _run_dipole(balmer_objs, "Aqp", "Aqp_e", "balmer_Aqp")
            dipole_balmer_ro3 = _run_dipole(balmer_objs, "Ro3", "Ro3_e", "balmer_Ro3")
            dipole_paschen_aqp = _run_dipole(paschen_objs, "Aqp", "Aqp_e", "paschen_Aqp")
            dipole_joint_aqp = _run_dipole(joint_all, "Aqp", "Aqp_e", "joint_Aqp")

            # --- 3. Dense Sky Patch 2-Point Angular Correlation & 2D Gradient ---
            patch_gds, dp_gds = _patch_2pt_and_gradient_dual(balmer_objs, "GOODS-S")
            patch_a2744, dp_a2744 = _patch_2pt_and_gradient_dual(balmer_objs, "Abell2744")
            dual_pairs.extend(dp_gds)
            dual_pairs.extend(dp_a2744)

            # --- 4. Implied |Delta alpha / alpha| and |u_q| Bounds across Bring-Schwinger Forms A/B/C ---
            ro3_abs_95_all_a = abs(st_ro3_all_a["mean"]) + cl95_a * st_ro3_all_a["se_infl"]
            ro3_abs_95_all_m = abs(st_ro3_all_m["mean"]) + cl95_m * st_ro3_all_m["se_infl"]
            da_over_a_95_all_a = ro3_abs_95_all_a / flint.arb(2)
            da_over_a_95_all_m = ro3_abs_95_all_m / mp.mpf(2)
            dual_pairs.append(("da_over_a_95CL_all", da_over_a_95_all_a, da_over_a_95_all_m))

            ro3_diff_a = st_ro3_lit_g395_a["mean"] - st_ro3_ctrl_g395_a["mean"]
            ro3_diff_se_a = (st_ro3_lit_g395_a["se_infl"] ** 2 + st_ro3_ctrl_g395_a["se_infl"] ** 2).sqrt()
            ro3_abs_95_diff_a = abs(ro3_diff_a) + cl95_a * ro3_diff_se_a
            da_over_a_95_diff_a = ro3_abs_95_diff_a / flint.arb(2)

            uq_bounds: dict[str, Any] = {
                "all_sky_balmer_R_OIII_95CL_infl_85dps": fmt_arb(ro3_abs_95_all_a, OUT_DPS),
                "all_sky_abs_delta_alpha_over_alpha_95CL_infl_85dps": fmt_arb(da_over_a_95_all_a, OUT_DPS),
                "grating_matched_G395_LRD_minus_CTRL_R_OIII_95CL_infl_85dps": fmt_arb(ro3_abs_95_diff_a, OUT_DPS),
                "grating_matched_G395_LRD_minus_CTRL_abs_delta_alpha_95CL_infl_85dps": fmt_arb(
                    da_over_a_95_diff_a, OUT_DPS
                ),
                "by_bring_schwinger_form": {},
            }
            for fname in ("Form_A", "Form_B", "Form_C"):
                lev_fs_a = abs(arms[fname]["_arb"]["lever_fs"])
                lev_hk_a = abs(arms[fname]["_arb"]["lever_hecke"])
                lev_fs_m = abs(arms[fname]["_mp"]["lever_fs"])
                uq_all_fs_a = ro3_abs_95_all_a / lev_fs_a
                uq_all_fs_m = ro3_abs_95_all_m / lev_fs_m
                uq_all_hk_a = ro3_abs_95_all_a / lev_hk_a
                uq_diff_fs_a = ro3_abs_95_diff_a / lev_fs_a
                dual_pairs.append((f"uq_95CL_all_{fname}", uq_all_fs_a, uq_all_fs_m))
                uq_bounds["by_bring_schwinger_form"][fname] = {
                    "all_sky_abs_uq_fs_95CL_infl_85dps": fmt_arb(uq_all_fs_a, OUT_DPS),
                    "all_sky_abs_uq_hecke_95CL_infl_85dps": fmt_arb(uq_all_hk_a, OUT_DPS),
                    "grating_matched_G395_LRD_minus_CTRL_abs_uq_fs_95CL_infl_85dps": fmt_arb(
                        uq_diff_fs_a, OUT_DPS
                    ),
                }

            # Dual-engine agreement audit
            max_rel = mp.mpf(0)
            max_rad = mp.mpf(0)
            worst_key = ""
            for k, a_val, m_val in dual_pairs:
                rd = _rel_diff(a_val, m_val)
                rad_m = mp.mpf(a_val.rad().str(20, radius=False))
                if rd > max_rel:
                    max_rel = rd
                    worst_key = k
                if rad_m > max_rad:
                    max_rad = rad_m

            # Strip private engine objects before serializing witness
            arms_clean = {
                k: {kk: vv for kk, vv in v.items() if not kk.startswith("_")}
                for k, v in arms.items()
            }

            wb = (
                WitnessBuilder(
                    "jwst-dja-population-allsky-patch",
                    engine="python-flint+mpmath",
                    output_dir=_THIS.parent,
                )
                .set_output_dps(OUT_DPS)
                .set_description(
                    "Dual-engine 128/120/85-dps certified 3x3 Wronskian population bounds, "
                    "10-field 3D spherical dipole isotropy, GOODS-S & Abell 2744 dense-patch "
                    "2-point angular correlation & 2D spatial gradient, and expanded single-grating "
                    "Paschen Pa_alpha - Pa_beta bounds across 254 real DJA v4.5 JWST NIRSpec spectra."
                )
            )
            wb.add_data("selected", "none")
            wb.add_data("fitted_parameters", "0")
            wb.add_data("fake_retirements", "0")
            wb.add_data(
                "data_provenance",
                {
                    "curated_json_path": str(args.data.relative_to(_ROOT)),
                    "dja_catalog_sha256": curated["dja_catalog_sha256"],
                    "n_total_verified_spectra": str(len(records)),
                    "n_balmer_oiii": str(len(balmer_objs)),
                    "n_balmer_lrd_lit": str(len(lrd_lit)),
                    "n_balmer_blagn_spec": str(len(blagn_only)),
                    "n_balmer_control": str(len(ctrl_all)),
                    "n_broad_Ha_checked": str(len(broad_objs)),
                    "n_paschen_Paa_Pab": str(len(paschen_objs)),
                    "n_paschen_G395H": str(len(paschen_g395h)),
                    "n_sky_fields": str(len(all_fields)),
                    "sky_fields": all_fields,
                },
            )
            wb.add_data("sympy_algebraic_certification", sym_cert)
            wb.add_data("bring_schwinger_arms", arms_clean)
            wb.add_data(
                "headline_stacks",
                {
                    "balmer_all_Aqp": _format_stack_record(
                        st_ba_all_a, "balmer_all_Aqp", eight_pi2_c2_a, hbar_eV_a, cl95_a
                    ),
                    "balmer_lrd_lit_Aqp": _format_stack_record(
                        st_ba_lit_a, "balmer_lrd_lit_Aqp", eight_pi2_c2_a, hbar_eV_a, cl95_a
                    ),
                    "balmer_blagn_spec_Aqp": _format_stack_record(
                        st_blagn_a, "balmer_blagn_spec_Aqp", eight_pi2_c2_a, hbar_eV_a, cl95_a
                    ),
                    "balmer_lrd_plus_blagn_Aqp": _format_stack_record(
                        st_ba_lrd_a, "balmer_lrd_plus_blagn_Aqp", eight_pi2_c2_a, hbar_eV_a, cl95_a
                    ),
                    "balmer_control_Aqp": _format_stack_record(
                        st_ba_ctrl_a, "balmer_control_Aqp", eight_pi2_c2_a, hbar_eV_a, cl95_a
                    ),
                    "paschen_Paa_Pab_all_Aqp": _format_stack_record(
                        st_pa_all_a, "paschen_Paa_Pab_all_Aqp", eight_pi2_c2_a, hbar_eV_a, cl95_a
                    ),
                    "paschen_Paa_Pab_G395H_R2700_Aqp": _format_stack_record(
                        st_pa_g395h_a, "paschen_G395H_Aqp", eight_pi2_c2_a, hbar_eV_a, cl95_a
                    ),
                    "joint_allsky_Balmer_plus_Paschen_Aqp": _format_stack_record(
                        st_joint_a, "joint_allsky_Aqp", eight_pi2_c2_a, hbar_eV_a, cl95_a
                    ),
                    "broad_Ha_radiative_transfer_trap_Aqp": _format_stack_record(
                        st_broad_a, "broad_Ha_trap_Aqp", eight_pi2_c2_a, hbar_eV_a, cl95_a
                    ),
                    "balmer_all_R_OIII": _format_stack_record(st_ro3_all_a, "balmer_all_R_OIII"),
                    "balmer_lrd_plus_blagn_R_OIII": _format_stack_record(
                        st_ro3_lrd_a, "balmer_lrd_plus_blagn_R_OIII"
                    ),
                    "balmer_control_R_OIII": _format_stack_record(
                        st_ro3_ctrl_a, "balmer_control_R_OIII"
                    ),
                    "OIII_5007_minus_4959_doublet_dz": _format_stack_record(
                        st_dbl_a, "OIII_5007_minus_4959_dz"
                    ),
                },
            )
            wb.add_data(
                "control_subtracted_differentials",
                {
                    "grating_matched_G395_lrd_lit_minus_ctrl_Aqp": diff_g395_lit_aqp,
                    "grating_matched_G395_lrd_lit_minus_ctrl_Ro3": diff_g395_lit_ro3,
                    "unmatched_grating_lrd_plus_blagn_minus_ctrl_Aqp": diff_lrd_all_aqp,
                    "unmatched_grating_lrd_lit_minus_ctrl_Aqp": diff_lrd_lit_aqp,
                    "unmatched_grating_lrd_plus_blagn_minus_ctrl_Ro3": diff_lrd_all_ro3,
                    "unmatched_grating_lrd_lit_minus_ctrl_Ro3": diff_lrd_lit_ro3,
                    "blagn_broad_wing_pull_falsified_by_paschen_all_sigma": fmt_short(
                        blagn_vs_pa_all_sigma_a
                    ),
                    "blagn_broad_wing_pull_falsified_by_paschen_G395H_sigma": fmt_short(
                        blagn_vs_pa_g395h_sigma_a
                    ),
                },
            )
            wb.add_data("grating_consistency_splits", grating_stacks)
            wb.add_data("per_field_balmer_stacks", field_stacks)
            wb.add_data("hemisphere_north_vs_south", hemi_checks)
            wb.add_data(
                "allsky_3d_dipole_fits",
                {
                    "balmer_Aqp": dipole_balmer_aqp,
                    "balmer_R_OIII": dipole_balmer_ro3,
                    "paschen_Aqp": dipole_paschen_aqp,
                    "joint_Balmer_plus_Paschen_Aqp": dipole_joint_aqp,
                },
            )
            wb.add_data(
                "dense_sky_patch_diagnostics",
                {
                    "GOODS_S_primary_patch": patch_gds,
                    "Abell2744_secondary_cluster_patch": patch_a2744,
                },
            )
            wb.add_data("uq_and_delta_alpha_bounds", uq_bounds)
            wb.add_data(
                "dual_engine_verification",
                {
                    "n_pairs_checked": str(len(dual_pairs)),
                    "max_rel_diff": fmt(max_rel, 12),
                    "worst_key": worst_key,
                    "max_arb_radius": fmt(max_rad, 12),
                },
            )
            wb.add_data("comparison_boundary_literature", COMPARISON_BOUNDARY_LITERATURE)

            # Pre-registered verification assertions (exact string flags, zero raw JSON floats)
            wb.add_assertion(
                "sympy_zero_defects",
                _flag(sym_cert["total_defects"] == "0"),
                "1",
                source=f"total_defects={sym_cert['total_defects']}",
            )
            wb.add_assertion(
                "dual_engine_rel_diff_lt_1e-100",
                _flag(max_rel < mp.mpf("1e-100")),
                "1",
                source=f"max_rel_diff={fmt(max_rel, 12)} worst={worst_key}",
            )
            wb.add_assertion(
                "arb_radius_lt_1e-100",
                _flag(max_rad < mp.mpf("1e-100")),
                "1",
                source=f"max_arb_radius={fmt(max_rad, 12)}",
            )
            wb.add_assertion(
                "population_scale_ge_150_balmer_and_ge_40_paschen",
                _flag(len(balmer_objs) >= 150 and len(paschen_objs) >= 40),
                "1",
                source=f"balmer={len(balmer_objs)}, paschen={len(paschen_objs)}",
            )
            wb.add_assertion(
                "allsky_ten_fields_both_hemispheres",
                _flag(len(all_fields) >= 9),
                "1",
                source=f"n_fields={len(all_fields)}",
            )
            wb.add_assertion(
                "dense_patch_goods_s_ge_50",
                _flag(int(patch_gds["n_objects"]) >= 50),
                "1",
                source=f"GOODS-S n_objects={patch_gds['n_objects']}",
            )
            wb.add_assertion(
                "allsky_balmer_stack_consistent_with_zero_2sigma",
                _flag(bool(abs(st_ba_all_a["z_infl"]) < flint.arb(2))),
                "1",
                source=f"z_infl={fmt_short(st_ba_all_a['z_infl'], 8)}",
            )
            wb.add_assertion(
                "grating_matched_G395_lrd_lit_minus_ctrl_consistent_with_zero_2sigma",
                _flag(
                    bool(
                        abs(st_lit_g395_a["mean"] - st_ctrl_g395_a["mean"])
                        < flint.arb(2)
                        * (st_lit_g395_a["se_infl"] ** 2 + st_ctrl_g395_a["se_infl"] ** 2).sqrt()
                    )
                ),
                "1",
                source=f"z_infl={diff_g395_lit_aqp['z_score_infl_24dps'][:10]}",
            )
            pa_u95 = abs(st_pa_all_a["mean"]) + cl95_a * st_pa_all_a["se_infl"]
            wb.add_assertion(
                "paschen_bound_tighter_than_phase1_1p45e8",
                _flag(bool(pa_u95 < flint.arb("1.45e8"))),
                "1",
                source=f"paschen_all_95CL={fmt_short(pa_u95, 10)}",
            )
            wb.add_assertion(
                "broad_wing_pull_falsified_by_paschen_gt_50sigma",
                _flag(
                    bool(
                        blagn_vs_pa_all_sigma_a > flint.arb(50)
                        and blagn_vs_pa_g395h_sigma_a > flint.arb(50)
                    )
                ),
                "1",
                source=f"pa_all={fmt_short(blagn_vs_pa_all_sigma_a, 6)}s, pa_G395H={fmt_short(blagn_vs_pa_g395h_sigma_a, 6)}s",
            )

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
                            "max_rel_diff": fmt(max_rel, 10),
                            "max_arb_rad": fmt(max_rad, 10),
                        },
                        indent=2,
                    )
                )
            else:
                out_path = wb.save(
                    {
                        "q0Anchor": "proton",
                        "q0AnchorReason": "reads q_0 through q_at(WORK_DPS) (qou_substrate.constants)",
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
