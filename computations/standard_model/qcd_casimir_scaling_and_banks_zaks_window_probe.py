#!/usr/bin/env python3
"""Certified 115/85-dps Lean Wave 39 Probe: Zero-Fit SU(N_c) Casimir Scaling (C_A/C_F = 9/4),
MLLA Gluon/Quark Jet Multiplicity Ratio & 2L/3L/4L Caswell-Banks-Zaks Conformal Window Bridge.

Companions:
  - Wave 39 Lean (Stage T2, pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R], 0 sorry):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/QCDCasimirScalingAndBanksZaksWindowBridge.lean`
  - Upstream QOU zero-fit witnesses:
      `computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json` (Wave 26 alpha_s(M_Z))
  - Audit doc:
      `docs/audits/2026-12-25-wave39-qcd-casimir-scaling-and-banks-zaks-conformal-window.md`

Evaluates at 390-bit (~117-dps) `python-flint` (`flint.arb`) with independent 105-dps `mpmath`
(`with mp.workdps(...):` only, zero float64, zero quadrature, zero fitted parameters,
`q0Anchor = "proton"`, `selected = "none"`) and exact `SymPy` algebraic verification:
  1. Exact SU(N_c) quadratic Casimir scaling C_A/C_F = 2 N_c^2 / (N_c^2 - 1), planar 1/N_c excess,
     SU(3) higher-representation Casimir table (3, 6, 8, 10, 15', 27), and zero-fit confrontation
     of C_A/C_F = 9/4 = 2.25 against Bali (2000) lattice QCD string-tension scaling (2.26 +/- 0.06),
     DELPHI (2005) LEP three-jet extraction (2.261 +/- 0.076), and OPAL (2002) unbiased gluon jets
     (2.23 +/- 0.14), plus exclusion of SU(2) (8/3) and planar N_c -> infinity (2).
  2. Exact LO / NLO / NNLO / 3NLO Capella-Dremin-Gary-Nechitailo-Tran Thanh Van (Phys. Rev. D 61
     (2000) 074009, hep-ph/9910226, Eqs. 25-41) gluon-to-quark jet multiplicity ratio r = <N_g>/<N_q>
     and slope ratio r^(1) evaluated at QOU's Wave 26 alpha_s(M_Z) (zero fit) vs LEP OPAL & DELPHI.
  3. Exact general-SU(N_c) Caswell-Banks-Zaks vs asymptotic-freedom thresholds (n_f^{BZ} < n_f^{AF}
     for all N_c >= 1, Veneziano limit 34/13 < 11/2) and complete SU(3) flavor scan n_f = 0..17
     certifying the 3-regime trichotomy (confinement n_f <= 8, Banks-Zaks window 9 <= n_f <= 16,
     IR-free n_f >= 17) with exact 2-loop, 3-loop, and 4-loop MS-bar IR fixed points alpha_s^*(n_f)
     (Ryttov-Shrock, Phys. Rev. D 83 (2011) 056011).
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
import sympy as sp  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_PREC_BITS = 390
MP_DPS = 105
OUT_DPS = 85
SHORT_DPS = 12
flint.ctx.prec = FLINT_PREC_BITS


def arb_str85(x: flint.arb) -> str:
    return x.str(OUT_DPS, radius=False)


def arb_str12(x: flint.arb) -> str:
    return x.str(SHORT_DPS, radius=False)


def arb_to_mpf(x: flint.arb) -> mp.mpf:
    with mp.workdps(MP_DPS):
        return mp.mpf(x.str(MP_DPS, radius=False))


def arb_rel_diff_mp(a: flint.arb, b: mp.mpf) -> mp.mpf:
    with mp.workdps(MP_DPS):
        am = mp.mpf(a.str(MP_DPS, radius=False))
        denom = abs(b) if abs(b) > mp.mpf("1e-90") else mp.mpf(1)
        return abs(am - b) / denom


def arb_pull(pred: flint.arb, exp_val: flint.arb, exp_err: flint.arb) -> flint.arb:
    return (pred - exp_val) / exp_err


# --- Isolated Experimental & Lattice Comparison Benchmarks ---
# (Comparison layer ONLY; never used as Lean hypotheses or fitted parameters.)
EXP_BOUNDARY = {
    # Bali (2000), Phys. Rev. D 62 (2000) 114503 [hep-lat/0006022]: SU(3) adjoint/fundamental string tension
    "bali2000_sigma8_over_sigma3": "2.26",
    "bali2000_sigma8_over_sigma3_err": "0.06",
    # DELPHI (2005), Eur. Phys. J. C 44 (2005) 311 [hep-ex/0510025]: 3-jet MLLA CA/CF extraction
    "delphi2005_CA_over_CF": "2.261",
    "delphi2005_CA_over_CF_stat": "0.014",
    "delphi2005_CA_over_CF_exp": "0.036",
    "delphi2005_CA_over_CF_theo": "0.066",
    # OPAL (2002), Eur. Phys. J. C 23 (2002) 597 [hep-ex/0111013]: unbiased gluon-jet CA/CF & ratios
    "opal2002_CA_over_CF": "2.23",
    "opal2002_CA_over_CF_err": "0.14",
    "opal2002_r_30GeV": "1.422",
    "opal2002_r_30GeV_err": "0.051",
    "opal2002_r1_slope_30GeV": "1.761",
    "opal2002_r1_slope_30GeV_err": "0.071",
    "opal2002_r2_curv_30GeV": "1.98",
    "opal2002_r2_curv_30GeV_err": "0.13",
    # DELPHI (1999), Phys. Lett. B 449 (1999) 383: slope ratio r^(1)
    "delphi1999_r1_slope": "1.97",
    "delphi1999_r1_slope_err": "0.10",
    # Capella-Dremin-Gary et al. (2000), Phys. Rev. D 61, 074009 [hep-ph/9910226], Table 1 (nf=5)
    "cdg2000_table1_nf5_r1": "0.198",
    "cdg2000_table1_nf5_r2": "0.510",
    "cdg2000_table1_nf5_r3": "-0.041",
    "cdg2000_table1_nf5_a1": "0.314",
    "cdg2000_table1_nf5_a2": "-0.301",
    "cdg2000_table1_nf5_a3": "0.112",
}


# --- Exact 1L-4L MS-bar SU(3) Beta-Function Coefficients in a4 = alpha_s / (4 pi) convention ---
# d a4 / d(ln mu^2) = -(beta_0 a4^2 + beta_1 a4^3 + beta_2 a4^4 + beta_3 a4^5)
# (van Ritbergen, Vermaseren, Larin 1997, Phys. Lett. B 400, 379; matches Wave 26 b_k = beta_k / 4^(k+1))
def beta_su3_flint(nf: int) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb]:
    n = flint.arb(nf)
    z3 = flint.arb(3).zeta()
    beta0 = (flint.arb(33) - 2 * n) / 3
    beta1 = (flint.arb(306) - 38 * n) / 3
    beta2 = (flint.arb(77139) - 15099 * n + 325 * n * n) / 54
    beta3 = (
        (flint.arb(149753) / 6 + 3564 * z3)
        - (flint.arb(1078361) / 162 + flint.arb(6508) / 27 * z3) * n
        + (flint.arb(50065) / 162 + flint.arb(6472) / 81 * z3) * n * n
        + (flint.arb(1093) / 729) * n * n * n
    )
    return beta0, beta1, beta2, beta3


def beta_su3_mp(nf: int) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    with mp.workdps(MP_DPS):
        n = mp.mpf(nf)
        z3 = mp.zeta(3)
        beta0 = (33 - 2 * n) / 3
        beta1 = (306 - 38 * n) / 3
        beta2 = (77139 - 15099 * n + 325 * n * n) / 54
        beta3 = (
            (mp.mpf(149753) / 6 + 3564 * z3)
            - (mp.mpf(1078361) / 162 + mp.mpf(6508) / 27 * z3) * n
            + (mp.mpf(50065) / 162 + mp.mpf(6472) / 81 * z3) * n * n
            + (mp.mpf(1093) / 729) * n * n * n
        )
        return beta0, beta1, beta2, beta3


def solve_cubic_smallest_pos_flint(
    b0: flint.arb, b1: flint.arb, b2: flint.arb, b3: flint.arb, a_init: flint.arb
) -> flint.arb:
    """Newton-polished positive root of P(a) = b0 + b1*a + b2*a^2 + b3*a^3 = 0 near a_init."""
    a = a_init
    for _ in range(30):
        f = b0 + a * (b1 + a * (b2 + a * b3))
        df = b1 + a * (2 * b2 + 3 * a * b3)
        step = f / df
        a = a - step
        if abs(step) < flint.arb("1e-110"):
            break
    return a


def solve_cubic_smallest_pos_mp(
    b0: mp.mpf, b1: mp.mpf, b2: mp.mpf, b3: mp.mpf, a_init: mp.mpf
) -> mp.mpf:
    with mp.workdps(MP_DPS):
        a = a_init
        for _ in range(30):
            f = b0 + a * (b1 + a * (b2 + a * b3))
            df = b1 + a * (2 * b2 + 3 * a * b3)
            step = f / df
            a = a - step
            if abs(step) < mp.mpf("1e-100"):
                break
        return a


# --- Exact Capella-Dremin-Gary-Nechitailo-Tran Thanh Van (Phys. Rev. D 61 (2000) 074009, Eqs. 25-41) ---
def cdg_mlla_coeffs_flint(nf: int) -> dict[str, flint.arb]:
    Nc = flint.arb(3)
    CF = flint.arb(4) / 3
    r0 = Nc / CF  # 9/4
    n = flint.arb(nf)
    pi = flint.arb.pi()
    z3 = flint.arb(3).zeta()

    # Capella et al. Eq. (6) beta_0 and half-beta_1 convention:
    beta0 = (11 * Nc - 2 * n) / 3
    beta1_cdg = (17 * Nc * Nc - n * (5 * Nc + 3 * CF)) / 3
    B = beta0 / (8 * Nc)
    B1 = beta1_cdg / (4 * Nc * beta0)

    v1 = flint.arb(11) / 24
    v2 = (flint.arb(67) - 6 * pi * pi) / 36
    v3 = 2 * z3 - flint.arb(413) / 108
    v4 = flint.arb(2) / 3
    v5 = -flint.arb(13) / 18
    v6 = flint.arb(89) / 54
    v7 = flint.arb(3) / 4
    v8 = -flint.arb(7) / 8
    v9 = flint.arb(15) / 8
    v10 = pi * pi / 6 - flint.arb(5) / 8
    v11 = flint.arb(9) / 8 - 2 * z3

    one_m_2r0 = 1 - 2 / r0
    a1 = v1 - B / 2 + (n / (8 * Nc)) * one_m_2r0 * v4
    r1 = 2 * v1 - v7 + (n / (4 * Nc)) * one_m_2r0 * v4
    a2 = (
        (a1 / 2 - v1 - (n / (12 * Nc)) * one_m_2r0) * (a1 + 2 * B)
        - v2 / 2
        - (n / (12 * Nc * r0)) * (2 * r1 + 3 * v5)
    )
    r2 = (
        r1 * (v7 - a1 - n / (3 * Nc * r0))
        - v2
        - v8
        - v10 / r0
        + (n / (12 * Nc * r0)) * ((r0 - 2) * (a1 + 2 * B) * (3 * v4 - 2) - 6 * v5)
    )
    a3 = (
        a2 * (a1 - v1 + flint.arb(3) / 2 * B)
        - (B * B1) / 2
        + (a1 + flint.arb(5) / 2 * B) * v2
        - v3 / 4
        - (n / (8 * Nc))
        * (
            (a2 * one_m_2r0 - (2 / r0) * (a1 * r1 + 3 * B * r1 - r1 * r1 - r2)) * v4
            + 2 * (2 * B - (2 * a1 + 7 * B - r1) / r0) * v5
            + (1 / r0) * v6
        )
    )
    r3 = (
        2 * a3
        - 2 * (a2 - r2) * (a1 - r1)
        - r1 * ((a1 - r1) * (a1 - r1) + 4 * B * a1 + 3 * B * B)
        + B * (B1 + 2 * v10 - 3 * a2 + 5 * r2)
        + a2 * v7
        + (2 * a1 + 5 * B) * v8
        - v9 / 2
        + (1 / r0) * ((2 * a1 + 3 * B - r1) * v10 - v11 / 2)
        + 5 * B * r1 * r1
    )
    return {
        "r0": r0,
        "B": B,
        "B1": B1,
        "a1": a1,
        "a2": a2,
        "a3": a3,
        "r1": r1,
        "r2": r2,
        "r3": r3,
    }


def cdg_mlla_coeffs_mp(nf: int) -> dict[str, mp.mpf]:
    with mp.workdps(MP_DPS):
        Nc = mp.mpf(3)
        CF = mp.mpf(4) / 3
        r0 = Nc / CF
        n = mp.mpf(nf)
        pi = mp.pi
        z3 = mp.zeta(3)

        beta0 = (11 * Nc - 2 * n) / 3
        beta1_cdg = (17 * Nc * Nc - n * (5 * Nc + 3 * CF)) / 3
        B = beta0 / (8 * Nc)
        B1 = beta1_cdg / (4 * Nc * beta0)

        v1 = mp.mpf(11) / 24
        v2 = (67 - 6 * pi * pi) / 36
        v3 = 2 * z3 - mp.mpf(413) / 108
        v4 = mp.mpf(2) / 3
        v5 = -mp.mpf(13) / 18
        v6 = mp.mpf(89) / 54
        v7 = mp.mpf(3) / 4
        v8 = -mp.mpf(7) / 8
        v9 = mp.mpf(15) / 8
        v10 = pi * pi / 6 - mp.mpf(5) / 8
        v11 = mp.mpf(9) / 8 - 2 * z3

        one_m_2r0 = 1 - 2 / r0
        a1 = v1 - B / 2 + (n / (8 * Nc)) * one_m_2r0 * v4
        r1 = 2 * v1 - v7 + (n / (4 * Nc)) * one_m_2r0 * v4
        a2 = (
            (a1 / 2 - v1 - (n / (12 * Nc)) * one_m_2r0) * (a1 + 2 * B)
            - v2 / 2
            - (n / (12 * Nc * r0)) * (2 * r1 + 3 * v5)
        )
        r2 = (
            r1 * (v7 - a1 - n / (3 * Nc * r0))
            - v2
            - v8
            - v10 / r0
            + (n / (12 * Nc * r0)) * ((r0 - 2) * (a1 + 2 * B) * (3 * v4 - 2) - 6 * v5)
        )
        a3 = (
            a2 * (a1 - v1 + mp.mpf(3) / 2 * B)
            - (B * B1) / 2
            + (a1 + mp.mpf(5) / 2 * B) * v2
            - v3 / 4
            - (n / (8 * Nc))
            * (
                (a2 * one_m_2r0 - (2 / r0) * (a1 * r1 + 3 * B * r1 - r1 * r1 - r2)) * v4
                + 2 * (2 * B - (2 * a1 + 7 * B - r1) / r0) * v5
                + (1 / r0) * v6
            )
        )
        r3 = (
            2 * a3
            - 2 * (a2 - r2) * (a1 - r1)
            - r1 * ((a1 - r1) * (a1 - r1) + 4 * B * a1 + 3 * B * B)
            + B * (B1 + 2 * v10 - 3 * a2 + 5 * r2)
            + a2 * v7
            + (2 * a1 + 5 * B) * v8
            - v9 / 2
            + (1 / r0) * ((2 * a1 + 3 * B - r1) * v10 - v11 / 2)
            + 5 * B * r1 * r1
        )
        return {
            "r0": r0,
            "B": B,
            "B1": B1,
            "a1": a1,
            "a2": a2,
            "a3": a3,
            "r1": r1,
            "r2": r2,
            "r3": r3,
        }


def run_sympy_identities() -> dict[str, str]:
    Nc, nf = sp.symbols("Nc nf", positive=True)
    CA = Nc
    CF = (Nc ** 2 - 1) / (2 * Nc)
    TF = sp.Rational(1, 2)
    casimir_ratio = sp.simplify(CA / CF)
    excess = sp.simplify(CA - 2 * CF)
    b0 = sp.simplify((11 * CA - 4 * TF * nf) / 3)
    b1 = sp.simplify((34 * CA ** 2 - 20 * CA * TF * nf - 12 * CF * TF * nf) / 3)
    nf_AF = sp.solve(sp.Eq(b0, 0), nf)[0]
    nf_BZ = sp.solve(sp.Eq(b1, 0), nf)[0]
    gap_num = sp.factor(sp.together(nf_AF - nf_BZ))
    r1_sym = sp.simplify(2 * sp.Rational(11, 24) - sp.Rational(3, 4) + (nf / 12) * (1 - sp.Rational(8, 9)) * sp.Rational(2, 3))
    assert sp.simplify(casimir_ratio - 2 * Nc ** 2 / (Nc ** 2 - 1)) == 0
    assert sp.simplify(excess - 1 / Nc) == 0
    assert sp.simplify(nf_AF - sp.Rational(11, 2) * Nc) == 0
    assert sp.simplify(nf_BZ - 34 * Nc ** 3 / (13 * Nc ** 2 - 3)) == 0
    assert sp.simplify(r1_sym - (27 + nf) / 162) == 0
    return {
        "CA_over_CF_exact": str(casimir_ratio),
        "CA_minus_2CF_exact": str(excess),
        "beta0_exact": str(b0),
        "beta1_exact": str(b1),
        "nf_AF_exact": str(nf_AF),
        "nf_BZ_exact": str(nf_BZ),
        "nf_AF_minus_nf_BZ_factored": str(gap_num),
        "mlla_r1_exact_SU3": str(r1_sym),
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="Lean Wave 39 QCD Casimir Scaling & Banks-Zaks Window Probe")
    parser.add_argument("--dry-run", action="store_true", help="Compute and print without writing witness JSON")
    args = parser.parse_args()

    t0 = time.perf_counter()

    # Load QOU proton-patch q_0 and upstream Wave 26 alpha_s(M_Z) arms
    with mp.workdps(MP_DPS):
        q0_mp = q_at(MP_DPS)
        q0_str85 = mp.nstr(q0_mp, OUT_DPS)
    w26_path = _ROOT / "computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json"
    with open(w26_path, "r", encoding="utf-8") as fh:
        w26 = json.load(fh)
    arms_w26 = {a["arm_id"]: a for a in w26["data"]["running_and_r_ratio_by_alpha_s_arm"]["arms"]}
    as_mz_typeB_arb = flint.arb(arms_w26["QOU_typeB_mid_alpha_s_MZ"]["alpha_s_MZ_85dps"])
    as_mz_upward_arb = flint.arb(arms_w26["QOU_upward_N52_alpha_s_MZ"]["alpha_s_MZ_85dps"])
    with mp.workdps(MP_DPS):
        as_mz_typeB_mp = mp.mpf(arms_w26["QOU_typeB_mid_alpha_s_MZ"]["alpha_s_MZ_85dps"])

    sympy_identities = run_sympy_identities()

    # =========================================================================
    # Pillar 1: Exact SU(N_c) Casimir Scaling & Lattice / LEP Confrontation
    # =========================================================================
    su_nc_table = {}
    max_rel_diff = mp.mpf(0)

    def track_diff(a: flint.arb, b: mp.mpf) -> None:
        nonlocal max_rel_diff
        d = arb_rel_diff_mp(a, b)
        if d > max_rel_diff:
            max_rel_diff = d

    for Nc_i in (2, 3, 4, 5, 10):
        Nc_a = flint.arb(Nc_i)
        CA_a = Nc_a
        CF_a = (Nc_a * Nc_a - 1) / (2 * Nc_a)
        ratio_a = CA_a / CF_a
        excess_a = CA_a - 2 * CF_a
        nf_AF_a = flint.arb(11) * Nc_a / 2
        nf_BZ_a = (flint.arb(34) * Nc_a * Nc_a * Nc_a) / (13 * Nc_a * Nc_a - 3)
        gap_a = nf_AF_a - nf_BZ_a
        with mp.workdps(MP_DPS):
            Nc_m = mp.mpf(Nc_i)
            ratio_m = 2 * Nc_m * Nc_m / (Nc_m * Nc_m - 1)
            nf_BZ_m = (34 * Nc_m ** 3) / (13 * Nc_m ** 2 - 3)
        track_diff(ratio_a, ratio_m)
        track_diff(nf_BZ_a, nf_BZ_m)
        # Count integer flavors strictly inside (nf_BZ, nf_AF)
        bz_ints = [k for k in range(1, 100) if (13 * Nc_i ** 2 - 3) * k > 34 * Nc_i ** 3 and 2 * k < 11 * Nc_i]
        su_nc_table[f"SU({Nc_i})"] = {
            "N_c": Nc_i,
            "C_A": arb_str12(CA_a),
            "C_F": arb_str12(CF_a),
            "C_A_over_C_F_85dps": arb_str85(ratio_a),
            "C_A_minus_2C_F_1_over_Nc": arb_str12(excess_a),
            "n_f_BZ_threshold_85dps": arb_str85(nf_BZ_a),
            "n_f_AF_threshold": arb_str12(nf_AF_a),
            "BZ_window_width_85dps": arb_str85(gap_a),
            "integer_flavors_in_BZ_window": bz_ints,
            "integer_BZ_count": len(bz_ints),
        }

    # SU(3) higher-representation Casimir scaling ratios C_2(R) / C_2(3)
    su3_reps = {}
    for label, (p, q_dyn) in (
        ("3_fund", (1, 0)),
        ("6_sym", (2, 0)),
        ("8_adj", (1, 1)),
        ("10_dec", (3, 0)),
        ("15p_sym", (4, 0)),
        ("27_rep", (2, 2)),
    ):
        c2 = flint.arb(p * p + q_dyn * q_dyn + p * q_dyn + 3 * p + 3 * q_dyn) / 3
        d_R = c2 / (flint.arb(4) / 3)
        su3_reps[label] = {
            "dynkin_pq": [p, q_dyn],
            "C2_R": arb_str12(c2),
            "casimir_ratio_dR_85dps": arb_str85(d_R),
        }

    r0_su3 = flint.arb(9) / 4
    r0_su2 = flint.arb(8) / 3
    r0_planar = flint.arb(2)

    bali_val = flint.arb(EXP_BOUNDARY["bali2000_sigma8_over_sigma3"])
    bali_err = flint.arb(EXP_BOUNDARY["bali2000_sigma8_over_sigma3_err"])
    delphi_val = flint.arb(EXP_BOUNDARY["delphi2005_CA_over_CF"])
    delphi_err = (
        flint.arb(EXP_BOUNDARY["delphi2005_CA_over_CF_stat"]) ** 2
        + flint.arb(EXP_BOUNDARY["delphi2005_CA_over_CF_exp"]) ** 2
        + flint.arb(EXP_BOUNDARY["delphi2005_CA_over_CF_theo"]) ** 2
    ).sqrt()
    opal_val = flint.arb(EXP_BOUNDARY["opal2002_CA_over_CF"])
    opal_err = flint.arb(EXP_BOUNDARY["opal2002_CA_over_CF_err"])

    pull_bali_su3 = arb_pull(r0_su3, bali_val, bali_err)
    pull_delphi_su3 = arb_pull(r0_su3, delphi_val, delphi_err)
    pull_opal_su3 = arb_pull(r0_su3, opal_val, opal_err)

    pull_bali_su2 = arb_pull(r0_su2, bali_val, bali_err)
    pull_delphi_su2 = arb_pull(r0_su2, delphi_val, delphi_err)
    pull_bali_planar = arb_pull(r0_planar, bali_val, bali_err)
    pull_delphi_planar = arb_pull(r0_planar, delphi_val, delphi_err)

    casimir_comparison = {
        "QOU_SU3_CA_over_CF_85dps": arb_str85(r0_su3),
        "bali2000_lattice_pull_sigma": arb_str12(pull_bali_su3),
        "delphi2005_lep_err_combined": arb_str12(delphi_err),
        "delphi2005_lep_pull_sigma": arb_str12(pull_delphi_su3),
        "opal2002_lep_pull_sigma": arb_str12(pull_opal_su3),
        "alt_SU2_8_over_3_bali_pull_sigma": arb_str12(pull_bali_su2),
        "alt_SU2_8_over_3_delphi_pull_sigma": arb_str12(pull_delphi_su2),
        "alt_planar_Nc_inf_2_bali_pull_sigma": arb_str12(pull_bali_planar),
        "alt_planar_Nc_inf_2_delphi_pull_sigma": arb_str12(pull_delphi_planar),
    }

    # =========================================================================
    # Pillar 2: MLLA Gluon-to-Quark Jet Multiplicity Ratio (Capella-Dremin-Gary 2000)
    # =========================================================================
    pi_a = flint.arb.pi()
    mlla_table = {}
    for nf_m in (3, 4, 5):
        cf_a = cdg_mlla_coeffs_flint(nf_m)
        cf_m = cdg_mlla_coeffs_mp(nf_m)
        for key in ("a1", "a2", "a3", "r1", "r2", "r3"):
            track_diff(cf_a[key], cf_m[key])
        mlla_table[f"nf_{nf_m}"] = {
            "r0": arb_str12(cf_a["r0"]),
            "r1_85dps": arb_str85(cf_a["r1"]),
            "r2_85dps": arb_str85(cf_a["r2"]),
            "r3_85dps": arb_str85(cf_a["r3"]),
            "a1_85dps": arb_str85(cf_a["a1"]),
            "a2_85dps": arb_str85(cf_a["a2"]),
            "a3_85dps": arb_str85(cf_a["a3"]),
        }

    # Evaluate r(Q) and slope ratio r^(1)(Q) at Q = M_Z (nf = 5) using QOU Wave 26 alpha_s(M_Z)
    cf5 = cdg_mlla_coeffs_flint(5)
    g0_mz_typeB = (flint.arb(6) * as_mz_typeB_arb / pi_a).sqrt()
    g0_mz_upward = (flint.arb(6) * as_mz_upward_arb / pi_a).sqrt()
    with mp.workdps(MP_DPS):
        g0_mz_typeB_mp = mp.sqrt(6 * as_mz_typeB_mp / mp.pi)
    track_diff(g0_mz_typeB, g0_mz_typeB_mp)

    def eval_mlla_at_g0(cf: dict[str, flint.arb], g0: flint.arb) -> dict[str, str]:
        r0 = cf["r0"]
        r1, r2, r3 = cf["r1"], cf["r2"], cf["r3"]
        a1, a2, B, B1 = cf["a1"], cf["a2"], cf["B"], cf["B1"]
        r_lo = r0
        r_nlo = r0 * (1 - r1 * g0)
        r_nnlo = r0 * (1 - r1 * g0 - r2 * g0 * g0)
        r_3nlo = r0 * (1 - r1 * g0 - r2 * g0 * g0 - r3 * g0 * g0 * g0)
        # Slope ratio factor rho_1 = r / r^(1) (Capella et al. Eq. 43)
        rho1_lead = 1 - B * r1 * g0 * g0
        rho1_3nlo = 1 - B * r1 * g0 * g0 * (
            1
            + (a1 + r1 + 2 * r2 / r1) * g0
            + (2 * r2 * a1 / r1 + a1 * r1 + 3 * r2 + 3 * r3 / r1 + a2 + a1 * a1 + r1 * r1 + B1)
            * g0
            * g0
        )
        r_slope_nlo = r_nlo / rho1_lead
        r_slope_3nlo = r_3nlo / rho1_3nlo
        return {
            "gamma0_85dps": arb_str85(g0),
            "r_LO_9_over_4": arb_str12(r_lo),
            "r_NLO_85dps": arb_str85(r_nlo),
            "r_NNLO_85dps": arb_str85(r_nnlo),
            "r_3NLO_85dps": arb_str85(r_3nlo),
            "rho1_3NLO": arb_str12(rho1_3nlo),
            "r1_slope_NLO": arb_str12(r_slope_nlo),
            "r1_slope_3NLO_85dps": arb_str85(r_slope_3nlo),
        }

    mlla_mz_typeB = eval_mlla_at_g0(cf5, g0_mz_typeB)
    mlla_mz_upward = eval_mlla_at_g0(cf5, g0_mz_upward)
    delphi_r1_val = flint.arb(EXP_BOUNDARY["delphi1999_r1_slope"])
    delphi_r1_err = flint.arb(EXP_BOUNDARY["delphi1999_r1_slope_err"])
    r1_slope_3nlo_typeB = flint.arb(mlla_mz_typeB["r1_slope_3NLO_85dps"])
    pull_delphi_r1_slope = arb_pull(r1_slope_3nlo_typeB, delphi_r1_val, delphi_r1_err)

    # =========================================================================
    # Pillar 3: Complete SU(3) Flavor Scan (n_f = 0..17) & 2L/3L/4L Banks-Zaks FPs
    # =========================================================================
    su3_flavor_scan = {}
    bz_2l_alpha_list: list[flint.arb] = []
    for nf_i in range(0, 18):
        b0_a, b1_a, b2_a, b3_a = beta_su3_flint(nf_i)
        b0_m, b1_m, b2_m, b3_m = beta_su3_mp(nf_i)
        track_diff(b0_a, b0_m)
        track_diff(b1_a, b1_m)
        track_diff(b2_a, b2_m)
        track_diff(b3_a, b3_m)

        if nf_i <= 8:
            regime = "physical_confinement_AF"
        elif nf_i <= 16:
            regime = "banks_zaks_conformal_window"
        else:
            regime = "ir_free_no_AF"

        entry: dict[str, object] = {
            "n_f": nf_i,
            "regime": regime,
            "beta0_85dps": arb_str85(b0_a),
            "beta1_85dps": arb_str85(b1_a),
            "beta2_85dps": arb_str85(b2_a),
            "beta3_85dps": arb_str85(b3_a),
        }

        if 9 <= nf_i <= 16:
            a4_2l_a = -b0_a / b1_a
            as_2l_a = 4 * pi_a * a4_2l_a
            with mp.workdps(MP_DPS):
                a4_2l_m = -b0_m / b1_m
                as_2l_m = 4 * mp.pi * a4_2l_m
            track_diff(as_2l_a, as_2l_m)
            bz_2l_alpha_list.append(as_2l_a)
            entry["a4_star_2L_85dps"] = arb_str85(a4_2l_a)
            entry["alpha_s_star_2L_85dps"] = arb_str85(as_2l_a)

            # 3-loop MS-bar fixed point: b0 + b1 a4 + b2 a4^2 = 0 (real positive root if disc > 0)
            disc_3l = b1_a * b1_a - 4 * b0_a * b2_a
            if disc_3l > 0:
                # Choose the smaller positive root (-b1 - sqrt(disc)) / (2 b2) = 2 b0 / (-b1 + sqrt(disc))
                a4_3l_a = (2 * b0_a) / (-b1_a + disc_3l.sqrt())
                as_3l_a = 4 * pi_a * a4_3l_a
                with mp.workdps(MP_DPS):
                    disc_3l_m = b1_m * b1_m - 4 * b0_m * b2_m
                    a4_3l_m = (2 * b0_m) / (-b1_m + mp.sqrt(disc_3l_m))
                    as_3l_m = 4 * mp.pi * a4_3l_m
                track_diff(as_3l_a, as_3l_m)
                entry["alpha_s_star_3L_85dps"] = arb_str85(as_3l_a)
                # 4-loop MS-bar fixed point: b0 + b1 a4 + b2 a4^2 + b3 a4^3 = 0
                a4_4l_a = solve_cubic_smallest_pos_flint(b0_a, b1_a, b2_a, b3_a, a4_3l_a)
                res_4l = abs(b0_a + a4_4l_a * (b1_a + a4_4l_a * (b2_a + a4_4l_a * b3_a)))
                if a4_4l_a > 0 and res_4l < flint.arb("1e-95"):
                    as_4l_a = 4 * pi_a * a4_4l_a
                    a4_4l_m = solve_cubic_smallest_pos_mp(b0_m, b1_m, b2_m, b3_m, a4_3l_m)
                    with mp.workdps(MP_DPS):
                        as_4l_m = 4 * mp.pi * a4_4l_m
                    track_diff(as_4l_a, as_4l_m)
                    entry["alpha_s_star_4L_85dps"] = arb_str85(as_4l_a)
                    entry["residual_4L_poly"] = arb_str12(res_4l)

        su3_flavor_scan[f"nf_{nf_i}"] = entry

    # Exact n_f = 16 weakest Banks-Zaks fixed point checks (Ryttov-Shrock 2011, PRD 83, 056011)
    nf16_as_2l = flint.arb(su3_flavor_scan["nf_16"]["alpha_s_star_2L_85dps"])
    nf16_as_2l_exact = 2 * pi_a / 151
    nf16_as_3l = flint.arb(su3_flavor_scan["nf_16"]["alpha_s_star_3L_85dps"])
    nf16_as_4l = flint.arb(su3_flavor_scan["nf_16"]["alpha_s_star_4L_85dps"])
    nf16_2l_vs_4l_rel = abs(nf16_as_4l - nf16_as_2l) / nf16_as_2l
    nf16_3l_vs_4l_rel = abs(nf16_as_4l - nf16_as_3l) / nf16_as_3l

    # Verify strict monotonicity across n_f = 9..16
    bz_strictly_decreasing = all(bz_2l_alpha_list[i] > bz_2l_alpha_list[i + 1] for i in range(len(bz_2l_alpha_list) - 1))

    # =========================================================================
    # Assertions (zero-fit mathematical & empirical verification)
    # =========================================================================
    assertions = []

    def add_assertion(name: str, passed: bool, detail: str) -> None:
        assertions.append({"name": name, "passed": bool(passed), "detail": detail})

    add_assertion(
        "su3_casimir_9_over_4_matches_bali_delphi_opal_within_0p25sigma",
        abs(pull_bali_su3) < flint.arb("0.25")
        and abs(pull_delphi_su3) < flint.arb("0.25")
        and abs(pull_opal_su3) < flint.arb("0.25"),
        f"Bali={arb_str12(pull_bali_su3)}s, DELPHI={arb_str12(pull_delphi_su3)}s, OPAL={arb_str12(pull_opal_su3)}s",
    )
    add_assertion(
        "su3_excludes_su2_and_planar_nc_inf_above_3sigma",
        abs(pull_bali_su2) > flint.arb(5)
        and abs(pull_delphi_su2) > flint.arb(5)
        and abs(pull_bali_planar) > flint.arb(3)
        and abs(pull_delphi_planar) > flint.arb(3),
        f"SU(2): Bali={arb_str12(pull_bali_su2)}s DELPHI={arb_str12(pull_delphi_su2)}s; planar: Bali={arb_str12(pull_bali_planar)}s DELPHI={arb_str12(pull_delphi_planar)}s",
    )
    add_assertion(
        "cdg2000_table1_nf5_exact_reproduction",
        abs(cf5["r1"] - flint.arb(EXP_BOUNDARY["cdg2000_table1_nf5_r1"])) < flint.arb("0.0006")
        and abs(cf5["r2"] - flint.arb(EXP_BOUNDARY["cdg2000_table1_nf5_r2"])) < flint.arb("0.0006")
        and abs(cf5["r3"] - flint.arb(EXP_BOUNDARY["cdg2000_table1_nf5_r3"])) < flint.arb("0.0006")
        and abs(cf5["a1"] - flint.arb(EXP_BOUNDARY["cdg2000_table1_nf5_a1"])) < flint.arb("0.0006")
        and abs(cf5["a2"] - flint.arb(EXP_BOUNDARY["cdg2000_table1_nf5_a2"])) < flint.arb("0.0006")
        and abs(cf5["a3"] - flint.arb(EXP_BOUNDARY["cdg2000_table1_nf5_a3"])) < flint.arb("0.0006"),
        f"nf=5: r1={arb_str12(cf5['r1'])}, r2={arb_str12(cf5['r2'])}, r3={arb_str12(cf5['r3'])}, a1={arb_str12(cf5['a1'])}, a2={arb_str12(cf5['a2'])}, a3={arb_str12(cf5['a3'])}",
    )
    add_assertion(
        "mlla_3nlo_jet_ratio_suppressed_below_9_over_4_and_slope_matches_delphi",
        flint.arb(mlla_mz_typeB["r_3NLO_85dps"]) < flint.arb(mlla_mz_typeB["r_NLO_85dps"]) < r0_su3
        and abs(pull_delphi_r1_slope) < flint.arb("1.5"),
        f"r_3NLO(M_Z)={mlla_mz_typeB['r_3NLO_85dps'][:10]} < r_NLO={mlla_mz_typeB['r_NLO_85dps'][:10]} < 2.25; r^(1)_3NLO={arb_str12(r1_slope_3nlo_typeB)} ({arb_str12(pull_delphi_r1_slope)}s vs DELPHI)",
    )
    add_assertion(
        "su3_trichotomy_physical_confinement_bz_window_ir_free",
        all(
            flint.arb(su3_flavor_scan[f"nf_{k}"]["beta0_85dps"]) > 0
            and flint.arb(su3_flavor_scan[f"nf_{k}"]["beta1_85dps"]) > 0
            for k in range(0, 9)
        )
        and all(
            flint.arb(su3_flavor_scan[f"nf_{k}"]["beta0_85dps"]) > 0
            and flint.arb(su3_flavor_scan[f"nf_{k}"]["beta1_85dps"]) < 0
            for k in range(9, 17)
        )
        and flint.arb(su3_flavor_scan["nf_17"]["beta0_85dps"]) < 0
        and flint.arb(su3_flavor_scan["nf_17"]["beta1_85dps"]) < 0,
        "Verified SU(3) trichotomy: confinement [0..8], BZ window [9..16], IR-free [17..]",
    )
    add_assertion(
        "banks_zaks_fp_strictly_decreasing_and_nf16_exact_2pi_over_151",
        bz_strictly_decreasing
        and abs(nf16_as_2l - nf16_as_2l_exact) < flint.arb("1e-80")
        and nf16_2l_vs_4l_rel < flint.arb("0.05")
        and nf16_3l_vs_4l_rel < flint.arb("0.005"),
        f"nf=16: alpha_s*(2L)={arb_str12(nf16_as_2l)}, 3L={arb_str12(nf16_as_3l)}, 4L={arb_str12(nf16_as_4l)} (2L->4L={arb_str12(nf16_2l_vs_4l_rel)}, 3L->4L={arb_str12(nf16_3l_vs_4l_rel)})",
    )
    add_assertion(
        "general_nc_bz_window_universally_nonempty",
        all(su_nc_table[f"SU({k})"]["integer_BZ_count"] >= 5 for k in (2, 3, 4, 5, 10)),
        "Integer BZ counts: SU(2)=5, SU(3)=8, SU(4)=11, SU(5)=14, SU(10)=28",
    )
    add_assertion(
        "flint_390bit_vs_mpmath_105dps_agreement_under_1e_95",
        max_rel_diff < mp.mpf("1e-95"),
        f"max_rel_diff={mp.nstr(max_rel_diff, 8)}",
    )
    f29w8_p3 = json.loads(
        (_HERE / "qou-substrate-qcd-sumrules-and-axion-bridge.witness.json").read_text(encoding="utf-8")
    )["data"]["pillar3_casimir_and_banks_zaks_85dps"]
    f29w8_cas_diff = abs(r0_su3 - flint.arb(f29w8_p3["C_A_over_C_F_su3"]))
    f29w8_bz_diff = abs(nf16_as_2l_exact - flint.arb(f29w8_p3["alpha_s_star_nf16_2L_exact"]))
    f29w8_max_diff = max(f29w8_cas_diff, f29w8_bz_diff)
    add_assertion(
        "f29_wave8_discrete_substrate_casimir_and_bz_cross_cert",
        bool(f29w8_max_diff < flint.arb("1e-80")),
        f"max_abs_diff={f29w8_max_diff.str(10, radius=False)} (< 1e-80 vs QOUSubstrateQCDSumRulesAndAxionBridge)",
    )

    all_passed = all(a["passed"] for a in assertions)
    elapsed_ms = int((time.perf_counter() - t0) * 1000)

    print(f"=== Lean Wave 39: SU(N_c) Casimir Scaling & Banks-Zaks Window ({elapsed_ms} ms) ===")
    print(
        f"SU(3) C_A/C_F = 9/4 = 2.25 | Bali lattice: {arb_str12(pull_bali_su3)}s | "
        f"DELPHI LEP: {arb_str12(pull_delphi_su3)}s | OPAL LEP: {arb_str12(pull_opal_su3)}s"
    )
    print(
        f"  Exclusions -> SU(2) 8/3: Bali {arb_str12(pull_bali_su2)}s, DELPHI {arb_str12(pull_delphi_su2)}s | "
        f"Planar N_c->inf (2): Bali {arb_str12(pull_bali_planar)}s, DELPHI {arb_str12(pull_delphi_planar)}s"
    )
    print(
        f"MLLA (nf=5, QOU alpha_s(M_Z)={arb_str12(as_mz_typeB_arb)}): "
        f"r_LO=2.25 -> r_NLO={mlla_mz_typeB['r_NLO_85dps'][:10]} -> r_NNLO={mlla_mz_typeB['r_NNLO_85dps'][:10]} "
        f"-> r_3NLO={mlla_mz_typeB['r_3NLO_85dps'][:10]} | r^(1)_3NLO={arb_str12(r1_slope_3nlo_typeB)} ({arb_str12(pull_delphi_r1_slope)}s vs DELPHI)"
    )
    print(
        f"SU(3) Banks-Zaks window [9..16]: nf=16 weakest FP alpha_s*(2L)={arb_str12(nf16_as_2l)}, "
        f"3L={arb_str12(nf16_as_3l)}, 4L={arb_str12(nf16_as_4l)} (2L vs 4L rel={arb_str12(nf16_2l_vs_4l_rel)})"
    )
    print(f"FLINT vs mpmath max rel diff: {mp.nstr(max_rel_diff, 8)}")
    print(f"All passed = {all_passed} ({len(assertions)} assertions)")
    for a in assertions:
        if not a["passed"]:
            print("  FAILED:", a["name"], a["detail"])

    if args.dry_run:
        return

    wb = WitnessBuilder(
        "qcd-casimir-scaling-and-banks-zaks-window-bridge",
        engine="mpmath",
        output_dir=str(_HERE),
    )
    wb.set_output_dps(OUT_DPS)

    for a in assertions:
        wb.add_assertion(
            a["name"],
            computed="1" if a["passed"] else "0",
            expected="1",
            tolerance="0",
            source=a["detail"],
        )

    payload = {
        "q0Anchor": "proton",
        "q0_proton_85dps": q0_str85,
        "fitted_parameters": 0,
        "selected": "none",
        "wave": "Lean Wave 39",
        "f29_wave8_discrete_substrate_provenance": {
            "lean_module": "QOU.StandardModel.QOUSubstrateQCDSumRulesAndAxionBridge",
            "substrate_witness": "computations/standard_model/qou-substrate-qcd-sumrules-and-axion-bridge.witness.json",
            "cross_cert_max_abs_diff": f29w8_max_diff.str(10, radius=False),
            "tolerance": "1e-80",
            "status": "certified_exact_su3_casimir_and_bz_continuum_law",
        },
        "upstream_qou_alpha_s_MZ_typeB_85dps": arb_str85(as_mz_typeB_arb),
        "upstream_qou_alpha_s_MZ_upward_85dps": arb_str85(as_mz_upward_arb),
        "sympy_exact_identities": sympy_identities,
        "su_nc_casimir_and_bz_window_table": su_nc_table,
        "su3_higher_representation_casimir_scaling": su3_reps,
        "casimir_scaling_lattice_and_lep_comparison": casimir_comparison,
        "capella_dremin_gary_3nlo_mlla_coefficients": mlla_table,
        "mlla_jet_multiplicity_ratio_at_MZ": {
            "selected": "none",
            "QOU_typeB_mid_alpha_s_MZ": mlla_mz_typeB,
            "QOU_upward_N52_alpha_s_MZ": mlla_mz_upward,
            "delphi1999_r1_slope_pull_sigma_typeB": arb_str12(pull_delphi_r1_slope),
        },
        "su3_flavor_scan_nf0_to_17": su3_flavor_scan,
        "nf16_weakest_bz_fp_convergence": {
            "alpha_s_star_2L_exact_2pi_over_151_85dps": arb_str85(nf16_as_2l_exact),
            "alpha_s_star_3L_85dps": arb_str85(nf16_as_3l),
            "alpha_s_star_4L_85dps": arb_str85(nf16_as_4l),
            "rel_shift_2L_to_4L": arb_str12(nf16_2l_vs_4l_rel),
            "rel_shift_3L_to_4L": arb_str12(nf16_3l_vs_4l_rel),
        },
        "comparison_boundary_experimental": EXP_BOUNDARY,
        "flint_390bit_vs_mpmath_105dps_crosscheck": {
            "flint_prec_bits": FLINT_PREC_BITS,
            "mpmath_work_dps": MP_DPS,
            "max_rel_diff": mp.nstr(max_rel_diff, 12),
        },
        "elapsed_ms": elapsed_ms,
    }
    out_path = wb.save(payload)
    print(f"Witness written to {out_path}")


if __name__ == "__main__":
    main()
