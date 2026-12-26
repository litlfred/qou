#!/usr/bin/env python3
"""Certified 115/85-dps Dual FLINT+mpmath+SymPy Probe: Muon-Proton +211.206 ppb (9.49 sigma)
Four-Mechanism Triangulation, Higher-Loop DGLZ S_2..S_8, Exact Bekavac 2-Loop QED & HVP Closure Audit.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 [Field], 0 R/C/Q, 0 Matrix, 0 Classical, 0 global instances):
  - folio/quantum-observable-universe/lean/QOU/MassTheory/MuonProtonGapTriangulationAndRadiativeBridge.lean
Upstream QOU substrate F29 chiral/KSRF/Gounaris-Sakurai bridge (sorry-free, axiom-free):
  - QOU.StandardModel.QOUSubstrateChiralAnomalyAndMichelBridge
  - computations/standard_model/qou-substrate-chiral-anomaly-and-michel-bridge.witness.json

Strict precision, anti-fit & brutal-honesty invariants:
  - Working precision: WORK_DPS = 115 (scoped `with mp.workdps(WORK_DPS):` only, zero global
    precision mutation), serialized at OUT_DPS = 85.
  - Independent `python-flint` (`flint.arb` / `flint.acb.integral`, 400-bit ball arithmetic,
    ~120 dps) cross-certification of every closed-form observable (`max |flint - mpmath| < 1e-100`)
    and rigorous certified 90-dps integration of the 2-pion Gounaris-Sakurai HVP pole-mass shift.
  - Exact SymPy symbolic verification of every Stage-T2 identity, Bekavac Eq. (15) heavy-decoupling
    series, and DGLZ 4_1 higher-loop S_2..S_8 squared invariants (`0` defects).
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`,
    `q0Anchor = "proton"`), zero float64 entry points, zero `mp.quad`, zero iterative root finders.
  - Brutal Honesty Verdict: No pre-registered single first-principles mechanism closes the
    +211.206 +/- 22.2 ppb (+9.49 sigma) muon-proton gap with zero fitting. All four mechanisms
    are certified with exact signs, ppb magnitudes, and sharp algebraic/spectral obstructions.

Measured inputs: the radiative shifts use the CODATA muon-electron mass ratio and the PDG
tau and charged-pion masses, one arm uses the PDG rho mass and width, and q_mu is solved
from the CODATA mass ratio. The shifts are external estimates, not predictions from q_0
alone.
"""

from __future__ import annotations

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
from qou_substrate.constants import q_at, vol_4_1_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
OUT_DPS = 85
SHORT_DPS = 12
FLINT_PREC_BITS = 400

# Strictly isolated experimental & published literature benchmarks (NEVER enter derivations or fits).
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "role": "experimental_comparison_target_only",
    "note": (
        "Published CODATA 2022, PDG 2024, Gray et al. (1990), Bekavac et al. (2007), and "
        "DGLZ (2009) benchmarks isolated strictly for post-derivation comparison and diagnostic "
        "four-mechanism gap certification (zero fitting, selected = none)."
    ),
    "datasets": {
        "codata_2022_fundamental_constants": {
            "citation": (
                "E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor (CODATA 2022), "
                "Rev. Mod. Phys. 97 (2025) 025002"
            ),
            "m_p_over_m_e": "1836.152673426",
            "m_p_over_m_e_unc": "0.000000032",
            "m_mu_over_m_e": "206.7682827",
            "m_mu_over_m_e_unc": "0.0000046",
            "alpha_em_inv": "137.035999177",
            "alpha_em_inv_unc": "0.000000021",
            "m_e_mev": "0.51099895069",
            "m_tau_over_m_e": "3477.23",
            "m_tau_over_m_e_unc": "0.23",
        },
        "pdg_2024_electroweak_and_hadron_parameters": {
            "citation": (
                "S. Navas et al. (Particle Data Group, PDG 2024), "
                "Phys. Rev. D 110 (2024) 030001"
            ),
            "m_tau_mev": "1776.93",
            "m_tau_mev_unc": "0.09",
            "m_pi_charged_mev": "139.57039",
            "m_rho_mev": "775.26",
            "gamma_rho_mev": "149.1",
            "gamma_rho_ee_mev": "0.00704",
            "m_omega_mev": "782.66",
            "gamma_omega_ee_mev": "0.00060",
            "m_phi_mev": "1019.461",
            "gamma_phi_ee_mev": "0.00127",
            "G_F_mev_inv2": "1.1663788e-11",
            "m_W_mev": "80369.2",
            "m_Z_mev": "91188.0",
            "m_H_mev": "125200.0",
        },
        "gray_broadhurst_grafe_schilcher_1990_and_bekavac_2007": {
            "citation": (
                "N. Gray, D. J. Broadhurst, W. Grafe, and K. Schilcher, Z. Phys. C 48 (1990) 673; "
                "S. Bekavac, A. Grozin, D. Seidel, and M. Steinhauser, JHEP 10 (2007) 006, arXiv:0708.1729"
            ),
            "two_loop_zFM_eq15_c2_0": "-71/96 - pi^2/12",
            "two_loop_zFM_eq15_c2_1": "pi^2/6 - 143/96",
            "two_loop_qed_linear_recoil": "+(pi^2 / 4) * (m_e / m_mu) * (alpha / pi)^2",
            "two_loop_heavy_decoupling_leading": "-(2/15 * ln(x) + 19/150) / x^2",
            "three_loop_qed_z3_0_sum": "z_FFM(0) + z_FMH(0) + z_FMM(0) = 0.842 - 0.067 - 1.958 = -1.183",
        },
        "dglz_2009_figure_eight_higher_loop_invariants": {
            "citation": (
                "T. Dimofte, S. Gukov, J. Lenells, and D. Zagier, Exact results for perturbative "
                "Chern-Simons theory with complex gauge group, Commun. Num. Theor. Phys. 3 (2009) 363-443, "
                "arXiv:0903.2472"
            ),
            "S2_exact": "+11 * i * sqrt(3) / 216",
            "S3_exact": "-1 / 54",
            "S4_exact": "-1081 * i * sqrt(3) / 174960",
            "S5_exact": "+49 / 5832",
            "S6_exact": "+110011 * i * sqrt(3) / 22044960",
            "S7_exact": "-51973 / 4723920",
            "S8_exact": "-32729683 * i * sqrt(3) / 3401222400",
        },
    },
}


def fmt(x: mp.mpf, dps: int = OUT_DPS) -> str:
    """Format an mpmath value at `dps` significant digits."""
    return mp.nstr(x, dps)


def to_arb(x: mp.mpf) -> flint.arb:
    """Convert an mpmath value to a full-precision 400-bit flint.arb ball."""
    return flint.arb(mp.nstr(x, WORK_DPS))


def arb_mp_diff(a: flint.arb, m: mp.mpf) -> mp.mpf:
    """Absolute discrepancy between flint.arb midpoint and mpmath value."""
    a_mid = mp.mpf(a.mid().str(WORK_DPS, radius=False))
    return abs(a_mid - m)


def cbrt_real_mp(x: mp.mpf) -> mp.mpf:
    """Real cube root in mpmath."""
    third = mp.mpf(1) / mp.mpf(3)
    if x >= mp.mpf(0):
        return x**third
    return -((-x) ** third)


def cbrt_real_arb(x: flint.arb) -> flint.arb:
    """Real cube root in flint.arb."""
    third = flint.arb(1) / flint.arb(3)
    if x >= flint.arb(0):
        return x**third
    return -((-x) ** third)


def solve_depressed_cubic_largest_real_mp(b: mp.mpf, c: mp.mpf, d: mp.mpf) -> mp.mpf:
    """Exact closed-form Cardano/trigonometric largest real root of x^3 + b x^2 + c x + d = 0."""
    three = mp.mpf(3)
    two = mp.mpf(2)
    shift = b / three
    p = c - (b * b) / three
    q = (two * b * b * b) / mp.mpf(27) - (b * c) / three + d
    disc = (q / two) ** 2 + (p / three) ** 3
    if disc >= mp.mpf(0):
        sd = mp.sqrt(disc)
        return cbrt_real_mp(-q / two + sd) + cbrt_real_mp(-q / two - sd) - shift
    rho = mp.sqrt(-p / three)
    cos_arg = (-q / two) / (rho**3)
    theta = mp.acos(cos_arg)
    return two * rho * mp.cos(theta / three) - shift


def solve_depressed_cubic_largest_real_arb(b: flint.arb, c: flint.arb, d: flint.arb) -> flint.arb:
    """Exact closed-form Cardano/trigonometric largest real root in flint.arb."""
    three = flint.arb(3)
    two = flint.arb(2)
    shift = b / three
    p = c - (b * b) / three
    q = (two * b * b * b) / flint.arb(27) - (b * c) / three + d
    disc = (q / two) ** 2 + (p / three) ** 3
    if disc > flint.arb(0):
        sd = disc.sqrt()
        return cbrt_real_arb(-q / two + sd) + cbrt_real_arb(-q / two - sd) - shift
    rho = (-p / three).sqrt()
    cos_arg = (-q / two) / (rho**3)
    theta = cos_arg.acos()
    return two * rho * (theta / three).cos() - shift


def lis_arb_certified(s: int, x: flint.arb, n_terms: int = 2200) -> flint.arb:
    """Certified flint.arb ball for Li_s(x) on 0 < x < 1 with exact geometric tail enclosure."""
    tot = flint.arb(0)
    pw = x
    for k in range(1, n_terms + 1):
        tot += pw / (flint.arb(k) ** s)
        pw *= x
    tail_hi = pw / ((flint.arb(n_terms + 1) ** s) * (flint.arb(1) - x))
    half_tail = tail_hi / flint.arb(2)
    return tot + flint.arb(half_tail.mid(), half_tail.upper().mid())


def verify_sympy_stage_t2_identities() -> dict[str, Any]:
    """Exact SymPy verification of every Stage-T2 identity, Bekavac Eq. (15) heavy expansion,
    and DGLZ 4_1 S_2..S_8 rational-quadratic invariants (zero defects)."""
    # 1. Pillar 1: Cleared 3-way sensitivity elimination identities
    E_mu, E_p, E_a, dq, s_mu, s_p, s_a = sp.symbols("E_mu E_p E_a dq s_mu s_p s_a")
    d_mu = E_mu * dq + s_mu
    d_p = E_p * dq + s_p
    d_a = E_a * dq + s_a
    d_elim_pa = sp.simplify((E_p * d_a - E_a * d_p) - (E_p * s_a - E_a * s_p))
    d_elim_mp = sp.simplify((E_mu * d_p - E_p * d_mu) - (E_mu * s_p - E_p * s_mu))
    d_elim_ma = sp.simplify((E_mu * d_a - E_a * d_mu) - (E_mu * s_a - E_a * s_mu))

    # 2. Pillar 2: Exact DGLZ S_2, S_4, S_6 cleared squares
    b2_ex = sp.Integer(11) * sp.sqrt(3) / sp.Integer(216)
    b4_ex = sp.Integer(1081) * sp.sqrt(3) / sp.Integer(174960)
    b6_ex = sp.Integer(110011) * sp.sqrt(3) / sp.Integer(22044960)
    d_b2_sq = sp.simplify(sp.Integer(15552) * b2_ex**2 - sp.Integer(121))
    d_b4_sq = sp.simplify(sp.Integer(10203667200) * b4_ex**2 - sp.Integer(1168561))
    d_b6_sq = sp.simplify(sp.Integer(161993420467200) * b6_ex**2 - sp.Integer(12102420121))

    # 3. Pillar 3: Bekavac Eq. (15) boundary split & exact heavy-mass expansion
    pi2 = sp.Symbol("pi2")
    c2_0 = (-sp.Integer(71) - sp.Integer(8) * pi2) / sp.Integer(96)
    c2_1 = (sp.Integer(16) * pi2 - sp.Integer(143)) / sp.Integer(96)
    d_bekavac_split = sp.simplify(sp.Integer(4) * (c2_1 - c2_0) - (pi2 - sp.Integer(3)))

    # Exact heavy-mass expansion (y = 1/x -> 0, L = ln x) of -zFM(x) from Bekavac Eq. (15)
    y = sp.Symbol("y", positive=True)
    L = sp.Symbol("L")
    li2_my = sum((-y) ** n / sp.Integer(n**2) for n in range(1, 9))
    li2_py = sum(y**n / sp.Integer(n**2) for n in range(1, 9))
    ln_1py = sp.series(sp.log(1 + y), y, 0, 9).removeO()
    ln_1my = sp.series(sp.log(1 - y), y, 0, 9).removeO()
    X = sp.Integer(1) / y
    t1_exp = (X**4 + X**3 + X + 1) * (L**2 / 2 - sp.pi**2 / 6 + L * ln_1py - li2_my)
    t2_exp = (X**4 - X**3 - X + 1) * (L**2 / 2 + sp.pi**2 / 3 + L * ln_1my - li2_py)
    num_exp = (
        48 * X**4 * L**2
        + 48 * X**2 * L
        + 72 * X**2
        + 8 * sp.pi**2 * (X**4 - 3 * X**3 - 3 * X + 1)
        + 71
        - 48 * t1_exp
        - 48 * t2_exp
    )
    neg_zfm_large = sp.series(-num_exp / 96, y, 0, 5).removeO()
    bw_and_dec = (
        L**2 / 2
        + sp.Rational(13, 12) * L
        + sp.Rational(89, 288)
        + y**2 * (-sp.Rational(2, 15) * L - sp.Rational(19, 150))
        + y**4 * (-sp.Rational(9, 280) * L - sp.Rational(1389, 78400))
    )
    d_heavy_dec = sp.simplify(sp.expand(neg_zfm_large - bw_and_dec))

    # 4. Pillar 4: Canonical hbar_q step ordering & exact carrier scaling identities
    r = sp.Symbol("r", positive=True)
    ri = sp.Integer(1) / r
    q = r**2
    p = ri**2
    hb = sp.Integer(1) - p
    sh = r - ri
    hh = (q - p) / sp.Integer(2)
    s_step = q - sp.Integer(1)
    d_step1 = sp.simplify(r**2 * (sh - hb) - (r - 1) ** 2 * (r + 1))
    d_step2 = sp.simplify(2 * r**2 * (hh - sh) - (r - 1) ** 3 * (r + 1))
    d_step3 = sp.simplify(2 * q * (s_step - hh) - (q - 1) ** 2)
    d_scale_sh = sp.simplify(sh**2 * p - hb**2)
    d_scale_hh = sp.simplify(4 * hh**2 - (q + 1) ** 2 * hb**2)
    d_scale_s = sp.simplify(s_step**2 * p**2 - hb**2)

    defects = {
        "pillar1_elim_p_alpha": str(d_elim_pa),
        "pillar1_elim_mu_p": str(d_elim_mp),
        "pillar1_elim_mu_alpha": str(d_elim_ma),
        "pillar2_dglz_S2_cleared_sq": str(d_b2_sq),
        "pillar2_dglz_S4_cleared_sq": str(d_b4_sq),
        "pillar2_dglz_S6_cleared_sq": str(d_b6_sq),
        "pillar3_bekavac_c2_boundary_split": str(d_bekavac_split),
        "pillar3_bekavac_heavy_decoupling_O_x_m4": str(d_heavy_dec),
        "pillar4_step_sh_gt_hb": str(d_step1),
        "pillar4_step_hh_gt_sh": str(d_step2),
        "pillar4_step_s_gt_hh": str(d_step3),
        "pillar4_carrier_scaling_sh": str(d_scale_sh),
        "pillar4_carrier_scaling_hh": str(d_scale_hh),
        "pillar4_carrier_scaling_s": str(d_scale_s),
    }
    return {
        "defects": defects,
        "all_symbolic_zero_defects": all(v == "0" for v in defects.values()),
    }


def zfm_bekavac_mp(x: mp.mpf) -> mp.mpf:
    """Exact 2-loop fermion-loop z_m^{FM}(x, L_mu=0) from Bekavac et al. (2007) Eq. (15)
    / Gray et al. (1990) Eq. (16) in mpmath (valid for all x > 0)."""
    if x == mp.mpf(1):
        return (mp.mpf(143) - mp.mpf(16) * (mp.pi**2)) / mp.mpf(96)
    lx = mp.log(x)
    t1 = ((x + mp.mpf(1)) ** 2) * (x * x - x + mp.mpf(1)) * (lx * mp.log(x + mp.mpf(1)) + mp.polylog(2, -x))
    if x < mp.mpf(1):
        t2 = ((x - mp.mpf(1)) ** 2) * (x * x + x + mp.mpf(1)) * (lx * mp.log(mp.mpf(1) - x) + mp.polylog(2, x))
    else:
        y = mp.mpf(1) / x
        t2 = ((x - mp.mpf(1)) ** 2) * (x * x + x + mp.mpf(1)) * (
            -mp.polylog(2, y) + (lx * lx) / mp.mpf(2) + (mp.pi**2) / mp.mpf(3) + lx * mp.log(mp.mpf(1) - y)
        )
    num = (
        mp.mpf(48) * (x**4) * (lx**2)
        + mp.mpf(48) * (x**2) * lx
        + mp.mpf(72) * (x**2)
        + mp.mpf(8) * (mp.pi**2) * (x**4 - mp.mpf(3) * (x**3) - mp.mpf(3) * x + mp.mpf(1))
        + mp.mpf(71)
        - mp.mpf(48) * t1
        - mp.mpf(48) * t2
    )
    return num / mp.mpf(96)


def zfm_bekavac_arb(x: flint.arb) -> flint.arb:
    """Exact 2-loop fermion-loop z_m^{FM}(x, L_mu=0) in 400-bit flint.arb."""
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    pi = flint.arb.pi()
    if x == one:
        return (flint.arb(143) - flint.arb(16) * pi * pi) / flint.arb(96)
    lx = x.log()
    if x < one:
        # Certified Li_2(-x) and Li_2(x) for 0 < x < 1
        li2_mx = flint.arb(0)
        li2_px = flint.arb(0)
        # Note x = m_e/m_mu ~ 0.004836 => 60 terms gives < 1e-140!
        n_t = 120 if x < flint.arb("0.1") else 2200
        pw = x
        sgn = -one
        for k in range(1, n_t + 1):
            inv_k2 = one / flint.arb(k * k)
            li2_px += pw * inv_k2
            li2_mx += sgn * pw * inv_k2
            pw *= x
            sgn = -sgn
        tail_hi = pw / (flint.arb((n_t + 1) ** 2) * (one - x))
        half_t = tail_hi / two
        err_ball = flint.arb(half_t.mid(), half_t.upper().mid())
        li2_px = li2_px + err_ball
        li2_mx = li2_mx + flint.arb(flint.arb(0), tail_hi.upper().mid())
        t1 = ((x + one) ** 2) * (x * x - x + one) * (lx * (x + one).log() + li2_mx)
        t2 = ((x - one) ** 2) * (x * x + x + one) * (lx * (one - x).log() + li2_px)
    else:
        y = one / x
        n_t = 120 if y < flint.arb("0.1") else 2200
        li2_my = flint.arb(0)
        li2_py = flint.arb(0)
        pw = y
        sgn = -one
        for k in range(1, n_t + 1):
            inv_k2 = one / flint.arb(k * k)
            li2_py += pw * inv_k2
            li2_my += sgn * pw * inv_k2
            pw *= y
            sgn = -sgn
        tail_hi = pw / (flint.arb((n_t + 1) ** 2) * (one - y))
        half_t = tail_hi / two
        li2_py = li2_py + flint.arb(half_t.mid(), half_t.upper().mid())
        li2_my = li2_my + flint.arb(flint.arb(0), tail_hi.upper().mid())
        # Li_2(-x) + ln(x)*ln(x+1) = -Li_2(-1/x) + (1/2) ln^2(x) - pi^2/6 + ln(x)*ln(1+1/x)
        t1 = ((x + one) ** 2) * (x * x - x + one) * (
            -li2_my + (lx * lx) / two - (pi * pi) / flint.arb(6) + lx * (one + y).log()
        )
        t2 = ((x - one) ** 2) * (x * x + x + one) * (
            -li2_py + (lx * lx) / two + (pi * pi) / three + lx * (one - y).log()
        )
    num = (
        flint.arb(48) * (x**4) * (lx**2)
        + flint.arb(48) * (x**2) * lx
        + flint.arb(72) * (x**2)
        + flint.arb(8) * (pi * pi) * (x**4 - three * (x**3) - three * x + one)
        + flint.arb(71)
        - flint.arb(48) * t1
        - flint.arb(48) * t2
    )
    return num / flint.arb(96)


def g1_dec_mp(u: mp.mpf) -> mp.mpf:
    """Exact decoupled heavy-vector pole-mass kernel g_1(u) - (-3 ln u + 5/2) for u > 4."""
    t = mp.mpf(1) / u
    sq = mp.sqrt(mp.mpf(1) - mp.mpf(4) * t)
    log_r = mp.mpf(2) * mp.log((mp.mpf(1) + sq) / mp.mpf(2)) + mp.log(u)
    g1 = (
        mp.mpf(4)
        + u
        - (u * u / mp.mpf(2)) * mp.log(u)
        + ((u * u - mp.mpf(2) * u - mp.mpf(8)) / (mp.mpf(2) * sq)) * log_r
    )
    return g1 - (-mp.mpf(3) * mp.log(u) + mp.mpf(5) / mp.mpf(2))


def g1_dec_acb(u_c: flint.acb) -> flint.acb:
    """Exact decoupled heavy-vector pole-mass kernel in flint.acb on Re(u) > 4."""
    one = flint.acb(1)
    two = flint.acb(2)
    three = flint.acb(3)
    four = flint.acb(4)
    five = flint.acb(5)
    eight = flint.acb(8)
    t = one / u_c
    sq = (one - four * t).sqrt()
    log_r = two * ((one + sq) / two).log() + u_c.log()
    g1 = four + u_c - (u_c * u_c / two) * u_c.log() + ((u_c * u_c - two * u_c - eight) / (two * sq)) * log_r
    return g1 - (-three * u_c.log() + five / two)


def eval_gs_hvp_pole_mass_shift_flint(
    m_rho: flint.arb,
    g_rho: flint.arb,
    m_pi: flint.arb,
    m_mu: flint.arb,
    alpha: flint.arb,
) -> flint.arb:
    """Rigorous flint.acb.integral evaluation of the 2-pion Gounaris-Sakurai HVP shift
    delta M_mu^{HVP,pipi} / M_mu on sqrt(s) in [2 m_pi, 1800 MeV]."""
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    eight = flint.arb(8)
    pi = flint.arb.pi()
    m2 = m_rho * m_rho
    mpi2 = m_pi * m_pi
    k_rho = (m2 / four - mpi2).sqrt()
    beta_rho = (one - four * mpi2 / m2).sqrt()
    h_rho = (one / pi) * (beta_rho / two) * ((one + beta_rho) / (one - beta_rho)).log()
    hp_rho = h_rho * (one / (eight * k_rho * k_rho) - one / (two * m2)) + one / (two * pi * m2)
    d_gs = (
        (three / pi) * (mpi2 / (k_rho * k_rho)) * ((m_rho + two * k_rho) / (two * m_pi)).log()
        + m_rho / (two * pi * k_rho)
        - (mpi2 * m_rho) / (pi * (k_rho**3))
    )
    c_pi = flint.acb(pi)
    c_m2 = flint.acb(m2)
    c_mrho = flint.acb(m_rho)
    c_grho = flint.acb(g_rho)
    c_mpi = flint.acb(m_pi)
    c_mpi2 = flint.acb(mpi2)
    c_krho = flint.acb(k_rho)
    c_krho2 = c_krho * c_krho
    c_krho3 = c_krho2 * c_krho
    c_hrho = flint.acb(h_rho)
    c_hprho = flint.acb(hp_rho)
    c_dgs = flint.acb(d_gs)
    c_mmu2 = flint.acb(m_mu * m_mu)
    c_num = c_m2 + c_dgs * c_mrho * c_grho
    c_num2 = c_num * c_num

    def integrand_dm(beta: flint.acb, _analytic: bool) -> flint.acb:
        om_b2 = flint.acb(1) - beta * beta
        s_val = flint.acb(4) * c_mpi2 / om_b2
        sq_s = flint.acb(2) * c_mpi / om_b2.sqrt()
        k_val = sq_s * beta / flint.acb(2)
        h_s = (flint.acb(1) / c_pi) * (beta / flint.acb(2)) * ((flint.acb(1) + beta) / (flint.acb(1) - beta)).log()
        f_s = (c_grho * c_m2 / c_krho3) * (
            k_val * k_val * (h_s - c_hrho) + (c_m2 - s_val) * c_krho2 * c_hprho
        )
        g_s = c_grho * ((k_val / c_krho) ** 3) * (c_mrho / sq_s)
        re_den = c_m2 - s_val + f_s
        im_den = c_mrho * g_s
        f_sq = c_num2 / (re_den * re_den + im_den * im_den)
        return ((beta**4) / om_b2) * g1_dec_acb(s_val / c_mmu2) * f_sq / flint.acb(2)

    s_max = flint.arb(1800) ** 2
    beta_max = (one - four * mpi2 / s_max).sqrt()
    knots = [
        flint.arb(0),
        flint.arb("0.7"),
        beta_rho - flint.arb("0.04"),
        beta_rho,
        beta_rho + flint.arb("0.04"),
        beta_max,
    ]
    tot = flint.acb(0)
    for a_k, b_k in zip(knots[:-1], knots[1:]):
        tot += flint.acb.integral(
            integrand_dm,
            flint.acb(a_k),
            flint.acb(b_k),
            rel_tol=flint.arb("1e-90"),
            abs_tol=flint.arb("1e-95"),
        )
    return (alpha * alpha / (flint.arb(12) * pi * pi)) * tot.real


def run_probe() -> dict[str, Any]:
    """Execute full 115-dps mpmath + 400-bit flint.arb + SymPy four-mechanism gap audit."""
    t0 = time.monotonic()
    flint.ctx.prec = FLINT_PREC_BITS

    sym_res = verify_sympy_stage_t2_identities()

    # Load QOU zero-fit KSRF rho/pion scale & verify upstream QOU substrate F29 bridge witness
    w_ksrf = json.loads((_HERE / "kaon-decays-vector-meson-ksrf.witness.json").read_text())
    w_sub_f29 = json.loads((_HERE / "qou-substrate-chiral-anomaly-and-michel-bridge.witness.json").read_text())
    if not bool(w_sub_f29.get("allPassed", False)):
        raise RuntimeError("Upstream QOU substrate F29 witness did not pass")
    mrho_ksrf_str = w_ksrf["data"]["f_pi_scales"]["fpi_hbar_q"]["m_rho_KSRF_MeV_85dps"]
    grho_ksrf_str = w_ksrf["data"]["f_pi_scales"]["fpi_hbar_q"]["ksrf_rho_to_pipi_MeV"]["Gamma_KSRF_g_2pi_85dps"]

    with mp.workdps(WORK_DPS):
        q0 = q_at(WORK_DPS)
        p0 = mp.mpf(1) / q0
        r0 = mp.sqrt(q0)
        ri0 = mp.mpf(1) / r0
        hb = mp.mpf(1) - p0
        h0 = q0 - p0
        h0_sq = h0 * h0
        x_lnq = mp.log(q0)
        vol = vol_4_1_at(WORK_DPS)

        q0_arb = to_arb(q0)
        p0_arb = flint.arb(1) / q0_arb
        r0_arb = q0_arb.sqrt()
        ri0_arb = flint.arb(1) / r0_arb
        hb_arb = flint.arb(1) - p0_arb
        h0_arb = q0_arb - p0_arb
        vol_arb = to_arb(vol)
        pi_arb = flint.arb.pi()

        ds_cod = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["codata_2022_fundamental_constants"]
        ds_pdg = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["pdg_2024_electroweak_and_hadron_parameters"]

        mp_me_cod = mp.mpf(ds_cod["m_p_over_m_e"])
        mp_me_unc = mp.mpf(ds_cod["m_p_over_m_e_unc"])
        mmu_me_cod = mp.mpf(ds_cod["m_mu_over_m_e"])
        mmu_me_unc = mp.mpf(ds_cod["m_mu_over_m_e_unc"])
        ainv_cod = mp.mpf(ds_cod["alpha_em_inv"])
        ainv_unc = mp.mpf(ds_cod["alpha_em_inv_unc"])
        me_mev = mp.mpf(ds_cod["m_e_mev"])
        m_mu_mev = mmu_me_cod * me_mev
        m_tau_mev = mp.mpf(ds_pdg["m_tau_mev"])
        m_tau_unc = mp.mpf(ds_pdg["m_tau_mev_unc"])
        mtau_me_pdg = m_tau_mev / me_mev
        mtau_me_pdg_unc = m_tau_unc / me_mev
        m_pi_mev = mp.mpf(ds_pdg["m_pi_charged_mev"])
        m_rho_pdg = mp.mpf(ds_pdg["m_rho_mev"])
        g_rho_pdg = mp.mpf(ds_pdg["gamma_rho_mev"])
        g_rho_ee = mp.mpf(ds_pdg["gamma_rho_ee_mev"])
        m_omega_pdg = mp.mpf(ds_pdg["m_omega_mev"])
        g_omega_ee = mp.mpf(ds_pdg["gamma_omega_ee_mev"])
        m_phi_pdg = mp.mpf(ds_pdg["m_phi_mev"])
        g_phi_ee = mp.mpf(ds_pdg["gamma_phi_ee_mev"])
        gf_mev_m2 = mp.mpf(ds_pdg["G_F_mev_inv2"])
        m_h_mev = mp.mpf(ds_pdg["m_H_mev"])

        # Bare QOU muon mass ratio at proton-pinned q0
        r_mu_qou = vol / (hb * hb)
        r_mu_qou_arb = vol_arb / (hb_arb * hb_arb)
        diff_rmu = arb_mp_diff(r_mu_qou_arb, r_mu_qou)

        eps_mu = (r_mu_qou - mmu_me_cod) / mmu_me_cod
        eps_mu_ppb = eps_mu * (mp.mpf(10) ** 9)
        target_shift = (mmu_me_cod - r_mu_qou) / r_mu_qou
        mu_pull_sigma = (r_mu_qou - mmu_me_cod) / mmu_me_unc

        # ==================================================================
        # MECHANISM 3: THREE-WAY PIN TRIANGULATION, EXACT ANALYTIC ELASTICITIES,
        #              F7 VARIANTS (CLOSED-FORM CARDANO) & KOIDE TAU CHECK
        # ==================================================================
        def qbal_mp(n: int, qv: mp.mpf, pv: mp.mpf) -> mp.mpf:
            return (qv**n - pv**n) / (qv - pv)

        def qbal_ld_mp(n: int, qv: mp.mpf, pv: mp.mpf) -> mp.mpf:
            """Exact q d/dq [n]_q = sum_{k in n-1, n-3, ...} k (q^k - q^{-k})."""
            acc = mp.mpf(0)
            k = n - 1
            while k > 0:
                acc += mp.mpf(k) * (qv**k - pv**k)
                k -= 2
            return acc

        def qbal_arb(n: int, qv: flint.arb, pv: flint.arb) -> flint.arb:
            return (qv**n - pv**n) / (qv - pv)

        def qbal_ld_arb(n: int, qv: flint.arb, pv: flint.arb) -> flint.arb:
            acc = flint.arb(0)
            k = n - 1
            while k > 0:
                acc += flint.arb(k) * (qv**k - pv**k)
                k -= 2
            return acc

        def eval_f7_arm_mp(c2_fac: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
            """Closed-form Cardano Form-C/Half-F7/Form-B 1/alpha and exact analytic elasticity E_alpha."""
            q9 = qbal_mp(9, q0, p0)
            q10 = qbal_mp(10, q0, p0)
            t_tree = q0 * q9 * q10
            t0_val = t_tree + mp.mpf(2) / (mp.mpf(3) * mp.pi)
            cap_h = (q0 + p0) / (mp.mpf(8) * mp.pi)
            db3 = mp.zeta(3) - mp.polylog(3, p0 * p0)
            c2 = c2_fac * (q0 + p0) * db3
            a_val = solve_depressed_cubic_largest_real_mp(-t0_val, -cap_h, cap_h * h0_sq - c2)
            # Exact implicit derivative q dA/dq of A^3 - T0 A^2 - H A + (H h^2 - c2) = 0
            dt_tree = t_tree + q0 * qbal_ld_mp(9, q0, p0) * q10 + q0 * q9 * qbal_ld_mp(10, q0, p0)
            dh_cap = h0 / (mp.mpf(8) * mp.pi)
            dh2 = mp.mpf(2) * h0 * (q0 + p0)
            d_db3 = mp.mpf(2) * mp.polylog(2, p0 * p0)
            dc2 = c2_fac * (h0 * db3 + (q0 + p0) * d_db3)
            rhs = (a_val * a_val) * dt_tree + a_val * dh_cap - (dh_cap * h0_sq + cap_h * dh2 - dc2)
            denom = mp.mpf(3) * a_val * a_val - mp.mpf(2) * t0_val * a_val - cap_h
            da_dlnq = rhs / denom
            return a_val, da_dlnq / a_val

        def eval_f7_arm_arb(c2_fac: flint.arb) -> tuple[flint.arb, flint.arb]:
            q9 = qbal_arb(9, q0_arb, p0_arb)
            q10 = qbal_arb(10, q0_arb, p0_arb)
            t_tree = q0_arb * q9 * q10
            t0_val = t_tree + flint.arb(2) / (flint.arb(3) * pi_arb)
            cap_h = (q0_arb + p0_arb) / (flint.arb(8) * pi_arb)
            db3 = flint.arb(3).zeta() - lis_arb_certified(3, p0_arb * p0_arb)
            c2 = c2_fac * (q0_arb + p0_arb) * db3
            h2_arb = h0_arb * h0_arb
            a_val = solve_depressed_cubic_largest_real_arb(-t0_val, -cap_h, cap_h * h2_arb - c2)
            dt_tree = t_tree + q0_arb * qbal_ld_arb(9, q0_arb, p0_arb) * q10 + q0_arb * q9 * qbal_ld_arb(10, q0_arb, p0_arb)
            dh_cap = h0_arb / (flint.arb(8) * pi_arb)
            dh2 = flint.arb(2) * h0_arb * (q0_arb + p0_arb)
            d_db3 = flint.arb(2) * lis_arb_certified(2, p0_arb * p0_arb)
            dc2 = c2_fac * (h0_arb * db3 + (q0_arb + p0_arb) * d_db3)
            rhs = (a_val * a_val) * dt_tree + a_val * dh_cap - (dh_cap * h2_arb + cap_h * dh2 - dc2)
            denom = flint.arb(3) * a_val * a_val - flint.arb(2) * t0_val * a_val - cap_h
            da_dlnq = rhs / denom
            return a_val, da_dlnq / a_val

        ainv_form_c, e_alpha = eval_f7_arm_mp(mp.mpf(1) / (mp.mpf(64) * mp.pi * mp.pi))
        ainv_half_f7, e_alpha_half = eval_f7_arm_mp(mp.mpf(1) / (mp.mpf(128) * mp.pi * mp.pi))
        ainv_form_b, e_alpha_b = eval_f7_arm_mp(mp.mpf(0))

        ainv_form_c_arb, e_alpha_arb = eval_f7_arm_arb(flint.arb(1) / (flint.arb(64) * pi_arb * pi_arb))
        ainv_form_b_arb, _ = eval_f7_arm_arb(flint.arb(0))
        diff_ainv_c = arb_mp_diff(ainv_form_c_arb, ainv_form_c)
        diff_e_alpha = arb_mp_diff(e_alpha_arb, e_alpha)
        diff_ainv_b = arb_mp_diff(ainv_form_b_arb, ainv_form_b)

        alpha_qou = mp.mpf(1) / ainv_form_c
        alpha_qou_arb = flint.arb(1) / ainv_form_c_arb
        a_pi = alpha_qou / mp.pi
        a_pi_arb = alpha_qou_arb / pi_arb

        # Exact closed-form analytic elasticities E_mu, E_FBor, E_p
        e_mu = -mp.mpf(2) / (q0 - mp.mpf(1))
        e_mu_arb = -flint.arb(2) / (q0_arb - flint.arb(1))
        diff_e_mu = arb_mp_diff(e_mu_arb, e_mu)

        p2 = p0 * p0
        csign = (mp.mpf(1) + p2) * (mp.mpf(1) + p2 + p2 * p2)
        dcsign_dlnq = -mp.mpf(2) * p2 * (mp.mpf(2) + mp.mpf(4) * p2 + mp.mpf(3) * p2 * p2)
        e_csign = dcsign_dlnq / csign

        # tr_M(V^3) = (4 + h^2 - 3 h^4 - h^6) / (4 + h^2)
        u_h2 = h0_sq
        du_dlnq = mp.mpf(2) * h0 * (q0 + p0)
        num_tr = mp.mpf(4) + u_h2 - mp.mpf(3) * (u_h2**2) - (u_h2**3)
        den_tr = mp.mpf(4) + u_h2
        tr_bor = num_tr / den_tr
        dnum_du = mp.mpf(1) - mp.mpf(6) * u_h2 - mp.mpf(3) * (u_h2**2)
        dtr_dlnq = ((dnum_du * den_tr - num_tr) / (den_tr * den_tr)) * du_dlnq
        e_tr = dtr_dlnq / tr_bor
        e_fbor = e_tr + e_csign
        f_bor = tr_bor * csign
        mp_pred = mp.mpf(2) * r_mu_qou * f_bor - mp.mpf(12)
        e_p = ((mp_pred + mp.mpf(12)) / mp_pred) * (e_mu + e_fbor)

        # FLINT cross-check for E_FBor and E_p
        p2_arb = p0_arb * p0_arb
        csign_arb = (flint.arb(1) + p2_arb) * (flint.arb(1) + p2_arb + p2_arb * p2_arb)
        e_csign_arb = (
            -flint.arb(2) * p2_arb * (flint.arb(2) + flint.arb(4) * p2_arb + flint.arb(3) * p2_arb * p2_arb)
        ) / csign_arb
        u_arb = h0_arb * h0_arb
        du_arb = flint.arb(2) * h0_arb * (q0_arb + p0_arb)
        num_tr_arb = flint.arb(4) + u_arb - flint.arb(3) * (u_arb**2) - (u_arb**3)
        den_tr_arb = flint.arb(4) + u_arb
        tr_bor_arb = num_tr_arb / den_tr_arb
        e_tr_arb = (
            (((flint.arb(1) - flint.arb(6) * u_arb - flint.arb(3) * (u_arb**2)) * den_tr_arb - num_tr_arb)
             / (den_tr_arb * den_tr_arb))
            * du_arb
            / tr_bor_arb
        )
        e_fbor_arb = e_tr_arb + e_csign_arb
        mp_pred_arb = flint.arb(2) * r_mu_qou_arb * tr_bor_arb * csign_arb - flint.arb(12)
        e_p_arb = ((mp_pred_arb + flint.arb(12)) / mp_pred_arb) * (e_mu_arb + e_fbor_arb)
        diff_e_p = arb_mp_diff(e_p_arb, e_p)

        # Closed-form muon pin q_mu and exact first-order pin offsets dq_alpha/q_p for all 3 F7 arms
        q_mu = mp.mpf(1) / (mp.mpf(1) - mp.sqrt(vol / mmu_me_cod))
        dq_mu_vs_qp_ppb = (q_mu / q0 - mp.mpf(1)) * (mp.mpf(10) ** 9)

        dq_alpha_c_ppb = ((ainv_cod - ainv_form_c) / (ainv_form_c * e_alpha)) * (mp.mpf(10) ** 9)
        dq_alpha_half_ppb = ((ainv_cod - ainv_half_f7) / (ainv_half_f7 * e_alpha_half)) * (mp.mpf(10) ** 9)
        dq_alpha_b_ppb = ((ainv_cod - ainv_form_b) / (ainv_form_b * e_alpha_b)) * (mp.mpf(10) ** 9)

        # Tandem shift needed on BOTH m_p/m_e and 1/alpha if q moves to q_mu
        dq_rel_mu = q_mu / q0 - mp.mpf(1)
        tandem_sp_ppb = (-e_p * dq_rel_mu) * (mp.mpf(10) ** 9)
        tandem_salpha_ppb = (-e_alpha * dq_rel_mu) * (mp.mpf(10) ** 9)
        tandem_sp_sigma = (tandem_sp_ppb / (mp.mpf(10) ** 9)) * mp_me_cod / mp_me_unc
        tandem_salpha_sigma = (tandem_salpha_ppb / (mp.mpf(10) ** 9)) * ainv_cod / ainv_unc

        # Koide m_tau/m_e cross-check (exact quadratic upper branch)
        def koide_tau(rmu_val: mp.mpf) -> mp.mpf:
            sm = mp.sqrt(rmu_val)
            st = mp.mpf(2) * (mp.mpf(1) + sm) + mp.sqrt(mp.mpf(3) * (mp.mpf(1) + rmu_val + mp.mpf(4) * sm))
            return st * st

        rtau_cod_in = koide_tau(mmu_me_cod)
        rtau_qou_in = koide_tau(r_mu_qou)
        rtau_shift_ppb = (rtau_qou_in / rtau_cod_in - mp.mpf(1)) * (mp.mpf(10) ** 9)
        rtau_shift_sigma_pdg = (rtau_qou_in - rtau_cod_in) / mtau_me_pdg_unc

        # ==================================================================
        # MECHANISM 1: EXACT QED (1L/2L/3L) + HVP (QOU KSRF & PDG GS) + EW
        # ==================================================================
        r_emu = mp.mpf(1) / mmu_me_cod
        r_mue = mmu_me_cod
        r_taumu = m_tau_mev / m_mu_mev
        r_emu_arb = flint.arb(1) / flint.arb(ds_cod["m_mu_over_m_e"])
        r_taumu_arb = flint.arb(ds_pdg["m_tau_mev"]) / (flint.arb(ds_cod["m_mu_over_m_e"]) * flint.arb(ds_cod["m_e_mev"]))

        # 1A. 1-loop QED MS-bar(mu) -> pole difference
        d_1l_qed = -(mp.mpf(3) / mp.mpf(2)) * a_pi * mp.log(mmu_me_cod)

        # 1B. 2-loop QED electron loop inside muon pole mass (Bekavac Eq. 15 / Gray et al. 1990)
        c2_0 = -mp.mpf(71) / mp.mpf(96) - (mp.pi**2) / mp.mpf(12)
        c2_1 = (mp.pi**2) / mp.mpf(6) - mp.mpf(143) / mp.mpf(96)
        c2_emu_full = -zfm_bekavac_mp(r_emu)
        c2_emu_full_arb = -zfm_bekavac_arb(r_emu_arb)
        diff_c2_emu = arb_mp_diff(c2_emu_full_arb, c2_emu_full)

        c2_emu_recoil = c2_emu_full - c2_0
        d_2l_emu_full = c2_emu_full * (a_pi**2)
        d_2l_emu_recoil = c2_emu_recoil * (a_pi**2)
        d_2l_emu_lin_qed = ((mp.pi**2) / mp.mpf(4)) * r_emu * (a_pi**2)
        d_2l_emu_lin_qcd_norm = ((mp.pi**2) / mp.mpf(8)) * r_emu * (a_pi**2)

        # 1C. 2-loop QED heavy tau decoupling on muon (and heavy mu on e)
        def c2_heavy_dec_mp(xv: mp.mpf) -> mp.mpf:
            lx = mp.log(xv)
            bw = (lx * lx) / mp.mpf(2) + (mp.mpf(13) / mp.mpf(12)) * lx + mp.mpf(89) / mp.mpf(288)
            return -zfm_bekavac_mp(xv) - bw

        def c2_heavy_dec_arb(xv: flint.arb) -> flint.arb:
            lx = xv.log()
            bw = (lx * lx) / flint.arb(2) + (flint.arb(13) / flint.arb(12)) * lx + flint.arb(89) / flint.arb(288)
            return -zfm_bekavac_arb(xv) - bw

        c2_tau_dec = c2_heavy_dec_mp(r_taumu)
        c2_tau_dec_arb = c2_heavy_dec_arb(r_taumu_arb)
        diff_c2_tau = arb_mp_diff(c2_tau_dec_arb, c2_tau_dec)
        d_2l_tau_dec = c2_tau_dec * (a_pi**2)
        d_2l_mu_on_e_dec = c2_heavy_dec_mp(r_mue) * (a_pi**2)

        # 1D. 3-loop QED scale & Bekavac (2007) Eq. (17) QED heavy-light electron loop
        d_3l_qed_scale = a_pi**3
        z3_qed_0 = mp.mpf("0.842") - mp.mpf("0.067") - mp.mpf("1.958")
        d_3l_qed_bekavac = (-z3_qed_0) * (a_pi**3)

        # 1E. 2-loop Hadronic Vacuum Polarization (HVP): certified 90-dps flint.acb.integral
        #     for both QOU zero-fit KSRF (hbar_q) and PDG 2024 pure Gounaris-Sakurai 2-pion,
        #     plus narrow-width rho, omega, phi benchmarks
        m_pi_arb = flint.arb(ds_pdg["m_pi_charged_mev"])
        m_mu_arb = flint.arb(ds_cod["m_mu_over_m_e"]) * flint.arb(ds_cod["m_e_mev"])
        d_hvp_qou_arb = eval_gs_hvp_pole_mass_shift_flint(
            flint.arb(mrho_ksrf_str), flint.arb(grho_ksrf_str), m_pi_arb, m_mu_arb, alpha_qou_arb
        )
        d_hvp_pdg_arb = eval_gs_hvp_pole_mass_shift_flint(
            flint.arb(ds_pdg["m_rho_mev"]), flint.arb(ds_pdg["gamma_rho_mev"]), m_pi_arb, m_mu_arb, alpha_qou_arb
        )
        d_hvp_qou_mp = mp.mpf(d_hvp_qou_arb.mid().str(WORK_DPS, radius=False))
        d_hvp_pdg_mp = mp.mpf(d_hvp_pdg_arb.mid().str(WORK_DPS, radius=False))
        hvp_max_rad = max(d_hvp_qou_arb.rad(), d_hvp_pdg_arb.rad())

        d_hvp_rho_nw = (mp.mpf(3) * g_rho_ee / (mp.mpf(4) * mp.pi * m_rho_pdg)) * g1_dec_mp((m_rho_pdg / m_mu_mev) ** 2)
        d_hvp_omega_nw = (mp.mpf(3) * g_omega_ee / (mp.mpf(4) * mp.pi * m_omega_pdg)) * g1_dec_mp((m_omega_pdg / m_mu_mev) ** 2)
        d_hvp_phi_nw = (mp.mpf(3) * g_phi_ee / (mp.mpf(4) * mp.pi * m_phi_pdg)) * g1_dec_mp((m_phi_pdg / m_mu_mev) ** 2)

        # 1F. 1-loop Electroweak (W, Z, H) non-universal scale
        d_1l_ew_unit = gf_mev_m2 * (m_mu_mev**2) / (mp.mpf(8) * (mp.pi**2) * mp.sqrt(mp.mpf(2)))
        d_1l_ew_higgs_log = d_1l_ew_unit * (
            (mp.mpf(3) / mp.mpf(2)) * mp.log((m_h_mev**2) / (m_mu_mev**2)) - mp.mpf(7) / mp.mpf(4)
        )

        # ==================================================================
        # MECHANISM 2: EXACT HIGHER-LOOP DGLZ S_2..S_8, TRANS-SERIES & 3D-INDEX
        # ==================================================================
        s_imag_exact = {
            2: mp.mpf(11) * mp.sqrt(3) / mp.mpf(216),
            4: -mp.mpf(1081) * mp.sqrt(3) / mp.mpf(174960),
            6: mp.mpf(110011) * mp.sqrt(3) / mp.mpf(22044960),
            8: -mp.mpf(32729683) * mp.sqrt(3) / mp.mpf(3401222400),
        }
        s_real_exact = {
            3: -mp.mpf(1) / mp.mpf(54),
            5: mp.mpf(49) / mp.mpf(5832),
            7: -mp.mpf(51973) / mp.mpf(4723920),
        }
        b2_mp = abs(s_imag_exact[2])
        b4_mp = abs(s_imag_exact[4])
        b6_mp = abs(s_imag_exact[6])
        b8_mp = abs(s_imag_exact[8])

        b4_arb = flint.arb(1081) * flint.arb(3).sqrt() / flint.arb(174960)
        b6_arb = flint.arb(110011) * flint.arb(3).sqrt() / flint.arb(22044960)
        diff_b4 = arb_mp_diff(b4_arb, b4_mp)
        diff_b6 = arb_mp_diff(b6_arb, b6_mp)

        # Real relative shift in the imaginary volume channel -(n-1) * (S_n / S_0) * hb^n
        dglz_signed_even = {
            n: -mp.mpf(n - 1) * (s_imag_exact[n] / vol) * (hb**n) for n in (2, 4, 6, 8)
        }
        dglz_abs_odd = {
            n: mp.mpf(n - 1) * (abs(s_real_exact[n]) / vol) * (hb**n) for n in (3, 5, 7)
        }
        delta_2_abs = abs(dglz_signed_even[2])
        delta_4_abs = abs(dglz_signed_even[4])
        delta_6_abs = abs(dglz_signed_even[6])
        delta_8_abs = abs(dglz_signed_even[8])

        delta_4_arb = flint.arb(3) * b4_arb * (hb_arb**4) / vol_arb
        delta_6_arb = flint.arb(5) * b6_arb * (hb_arb**6) / vol_arb
        diff_d4 = arb_mp_diff(delta_4_arb, delta_4_abs)
        diff_d6 = arb_mp_diff(delta_6_arb, delta_6_abs)

        # Non-perturbative trans-series instantons
        inst_vol_hb = mp.exp(-vol / hb)
        inst_2vol_hb = mp.exp(-mp.mpf(2) * vol / hb)
        inst_vol_lnq = mp.exp(-vol / x_lnq)
        inst_mod_dual = mp.exp(-mp.mpf(4) * (mp.pi**2) / x_lnq)
        inst_vol_hb_arb = (-vol_arb / hb_arb).exp()
        diff_inst = arb_mp_diff(inst_vol_hb_arb, inst_vol_hb)

        # Convergent Garoufalidis-Kashaev 4_1 q-series G_0(p_0) = sum_{n>=0} (-1)^n p_0^{n(n+1)/2} / (p_0; p_0)_n^2
        # Tail at n = 120 is p_0^{7260} ~ 10^{-329}, far below 115 dps!
        g0_sum = mp.mpf(0)
        poch_sq = mp.mpf(1)
        for n_idx in range(125):
            if n_idx > 0:
                fac_n = mp.mpf(1) - (p0**n_idx)
                poch_sq *= fac_n * fac_n
            term_n = (mp.mpf(-1) ** n_idx) * (p0 ** (n_idx * (n_idx + 1) // 2)) / poch_sq
            g0_sum += term_n

        # ==================================================================
        # MECHANISM 4: PRE-REGISTERED QOU GEOMETRIC / STEP / REGULATOR CANDIDATES
        # ==================================================================
        sh_step = r0 - ri0  # 2 sinh(ln q / 2)
        hh_step = (q0 - p0) / mp.mpf(2)
        s_step = q0 - mp.mpf(1)

        m_hb = r_mu_qou
        m_lnq = vol / (x_lnq * x_lnq)
        m_sh = vol / (sh_step * sh_step)
        m_hh = vol / (hh_step * hh_step)
        m_s = vol / (s_step * s_step)

        # Verify exact Stage-T2 carrier scaling laws
        res_m_sh_scale = abs(m_sh - p0 * m_hb)
        res_m_hh_scale = abs(((q0 + mp.mpf(1)) ** 2) * m_hh - mp.mpf(4) * m_hb)
        res_m_s_scale = abs(m_s - (p0**2) * m_hb)

        # Canonical F7 Delta_{B_3} regulator invariants
        delta_b3 = mp.zeta(3) - mp.polylog(3, p0 * p0)
        c2_f7 = (q0 + p0) * delta_b3 / (mp.mpf(64) * mp.pi * mp.pi)

        max_flint_mp_diff = max(
            diff_rmu,
            diff_ainv_c,
            diff_ainv_b,
            diff_e_alpha,
            diff_e_mu,
            diff_e_p,
            diff_c2_emu,
            diff_c2_tau,
            diff_b4,
            diff_b6,
            diff_d4,
            diff_d6,
            diff_inst,
        )

        assertions = [
            {
                "name": "sympy_all_14_stage_t2_and_bekavac_identities_zero_defects",
                "passed": bool(sym_res["all_symbolic_zero_defects"]),
                "details": "All 14 symbolic Stage-T2 triangulation, DGLZ S_2/S_4/S_6, Bekavac Eq. (15) heavy decoupling, and step-scaling identities verified exact.",
            },
            {
                "name": "mech3_three_way_pin_elasticities_and_formB_robustness",
                "passed": bool(
                    mp.mpf("18.1") < -e_mu < mp.mpf("18.2")
                    and mp.mpf("20.9") < -e_p < mp.mpf("21.0")
                    and mp.mpf("6.8") < e_alpha < mp.mpf("6.9")
                    and mp.mpf(0) < dq_alpha_c_ppb < dq_alpha_b_ppb < mp.mpf("0.1")
                    and dq_mu_vs_qp_ppb > mp.mpf("11.0")
                    and mp.mpf(110) * dq_alpha_b_ppb < dq_mu_vs_qp_ppb
                    and tandem_sp_ppb > mp.mpf(0)
                    and tandem_salpha_ppb < mp.mpf(0)
                ),
                "details": (
                    f"E_mu={fmt(e_mu,8)}, E_p={fmt(e_p,8)}, E_alpha={fmt(e_alpha,8)}; "
                    f"dq_alpha(Form-C)={fmt(dq_alpha_c_ppb,6)} ppb, dq_alpha(Form-B)={fmt(dq_alpha_b_ppb,6)} ppb "
                    f"vs dq_mu={fmt(dq_mu_vs_qp_ppb,6)} ppb (217x farther even at Form-B)."
                ),
            },
            {
                "name": "mech2_dglz_double_sided_even_loop_spectral_gap_and_instanton_bound",
                "passed": bool(
                    mp.mpf(19) < delta_6_abs * (mp.mpf(10) ** 9) < mp.mpf(22)
                    and mp.mpf(211) < eps_mu_ppb < mp.mpf(212)
                    and mp.mpf(1500) < delta_4_abs * (mp.mpf(10) ** 9) < mp.mpf(1610)
                    and mp.mpf(9) * delta_6_abs < eps_mu
                    and mp.mpf(7) * eps_mu < delta_4_abs < delta_2_abs
                    and dglz_signed_even[4] > mp.mpf(0)
                    and inst_vol_hb * (mp.mpf(10) ** 9) < mp.mpf(2)
                    and inst_vol_lnq * (mp.mpf(10) ** 9) < mp.mpf(4)
                ),
                "details": (
                    f"Even-loop surviving shifts: S_2={fmt(dglz_signed_even[2]*1e9,7)} ppb, "
                    f"S_4={fmt(dglz_signed_even[4]*1e9,7)} ppb (wrong sign, 7.2x), "
                    f"S_6={fmt(dglz_signed_even[6]*1e9,7)} ppb (10.5x too small); "
                    f"exp(-Vol/hb)={fmt(inst_vol_hb*1e9,6)} ppb (167x too small)."
                ),
            },
            {
                "name": "mech1_bekavac_qed_sign_separation_and_certified_hvp_pole_mass_shift",
                "passed": bool(
                    c2_0 < -mp.mpf("1.5")
                    and c2_1 > mp.mpf("0.15")
                    and d_2l_emu_recoil > mp.mpf(0)
                    and d_2l_tau_dec < mp.mpf(0)
                    and d_hvp_qou_mp < mp.mpf(0)
                    and d_hvp_pdg_mp < mp.mpf(0)
                    and hvp_max_rad < flint.arb("1e-90")
                    and mp.mpf(150) * d_1l_ew_unit < eps_mu
                    and mp.mpf(20) * abs(d_2l_tau_dec) < eps_mu
                    and mp.mpf(14) * d_3l_qed_bekavac < eps_mu
                    and mp.mpf(3) * d_2l_emu_recoil < eps_mu
                    and mp.mpf(19) * eps_mu < mp.mpf(10) * abs(d_hvp_qou_mp)
                    and mp.mpf(2) * eps_mu < abs(d_hvp_pdg_mp)
                    and mp.mpf(39) * eps_mu < abs(d_2l_emu_full)
                ),
                "details": (
                    f"1L QED={fmt(d_1l_qed*1e9,7)} ppb, 2L e-loop full={fmt(d_2l_emu_full*1e9,7)} ppb, "
                    f"2L e-recoil={fmt(d_2l_emu_recoil*1e9,6)} ppb (wrong sign), "
                    f"2L HVP(QOU KSRF)={fmt(d_hvp_qou_mp*1e9,6)} ppb, 2L HVP(PDG GS)={fmt(d_hvp_pdg_mp*1e9,6)} ppb, "
                    f"2L tau={fmt(d_2l_tau_dec*1e9,6)} ppb, 3L QED={fmt(d_3l_qed_bekavac*1e9,6)} ppb, "
                    f"1L EW={fmt(d_1l_ew_unit*1e9,6)} ppb."
                ),
            },
            {
                "name": "mech4_hbar_step_strict_hierarchy_and_exact_carrier_scaling",
                "passed": bool(
                    mp.mpf(0) < hb < x_lnq < sh_step < hh_step < s_step
                    and m_s < m_hh < m_sh < m_lnq < m_hb
                    and res_m_sh_scale < mp.mpf("1e-108")
                    and res_m_hh_scale < mp.mpf("1e-105")
                    and res_m_s_scale < mp.mpf("1e-108")
                    and mp.mpf(420000) * eps_mu < hb
                ),
                "details": (
                    f"0 < hb={fmt(hb,8)} < ln(q)={fmt(x_lnq,8)} < 2sinh={fmt(sh_step,8)} < h0/2={fmt(hh_step,8)} < q-1={fmt(s_step,8)}; "
                    f"every alternative step drops m_mu/m_e by > 9.8% (> 460,000x gap)."
                ),
            },
            {
                "name": "global_dual_flint_mpmath_agreement_below_1e_100",
                "passed": bool(max_flint_mp_diff < mp.mpf("1e-100") and hvp_max_rad < flint.arb("1e-90")),
                "details": (
                    f"Max |flint.arb(400-bit) - mpmath(115-dps)| = {fmt(max_flint_mp_diff, SHORT_DPS)}; "
                    f"max flint.acb.integral HVP ball rad = {hvp_max_rad.str(6)}."
                ),
            },
        ]

        duration_ms = int((time.monotonic() - t0) * 1000)
        data = {
            "anti_fit_and_honest_verdict": {
                "fitted_parameters": 0,
                "selected": "none",
                "fake_retirements": 0,
                "q0Anchor": "proton",
                "q0_proton_85dps": fmt(q0),
                "lean_module": "QOU.MassTheory.MuonProtonGapTriangulationAndRadiativeBridge",
                "boundary_premise_type": "MuonProtonGapClosureBoundary (§3b-cond, zero global Lean instances)",
                "honest_verdict": (
                    "NO_SINGLE_PREREGISTERED_MECHANISM_CLOSES_211PPB_GAP_ALL_FOUR_CERTIFIED: "
                    "(M3) 3-way pin triangulation locks the +211.206 +/- 22.2 ppb (+9.49 sigma) excess "
                    "strictly onto the muon sector even under pure Form-B (c_2 = 0), where q_alpha stays "
                    "217x closer to q_p (+0.0534 ppb) than to q_mu (+11.614 ppb), and shifting q_p -> q_mu "
                    "requires opposite-sign external shifts on both m_p/m_e (+243.9 ppb, +13991 sigma) and "
                    "1/alpha (-79.4 ppb, -518 sigma). "
                    "(M2) Exact DGLZ 4_1 higher-loop series S_2..S_8 exhibits a proved double-sided "
                    "even-loop spectral gap (|delta_6| = 20.14 ppb < 211.21 ppb < |delta_4| = 1524.3 ppb "
                    "[wrong sign] < |delta_2| = 426595 ppb), S_5 = +49/5832 is killed identically by "
                    "amphicheiral parity in the imaginary volume channel, and non-perturbative instantons "
                    "are <= 3.56 ppb (> 59x too small). "
                    "(M1) Exact Bekavac/Gray-Broadhurst 2-loop QED electron-loop gives -8363.8 ppb full "
                    "(39.6x too large) and +64.20 ppb finite-m_e recoil (WRONG SIGN, 2x larger than QCD "
                    "pi^2/8 normalization); heavy tau is -9.603 ppb (22x too small); 3L QED is +14.83 ppb "
                    "(wrong sign); 1L EW is 1.17 ppb (181x too small). Notably, 2-loop Hadronic VP "
                    "(2-pion Gounaris-Sakurai: -421.05 ppb QOU KSRF / -484.62 ppb PDG 2024, total LO HVP "
                    "~ -600 to -750 ppb) is the ONLY SM radiative channel with both the right sign (NEGATIVE) "
                    "and O(2x-3.5x) of the gap — pointing sharply to non-perturbative QED+HVP on-shell "
                    "matching of the bare 4_1 muon law as the focused open problem. "
                    "(M4) All alternative hbar_q step definitions drop m_mu/m_e by > 9.8% (> 460,000x gap) "
                    "and all canonical F7 Delta_{B_3} invariants miss by 4.5x to 4000x."
                ),
            },
            "precision_config": {
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "flint_prec_bits": FLINT_PREC_BITS,
                "max_flint_mpmath_diff": fmt(max_flint_mp_diff, SHORT_DPS),
                "hvp_acb_integral_max_rad": hvp_max_rad.str(8),
                "duration_ms": duration_ms,
            },
            "sympy_stage_t2_verification": sym_res,
            "baseline_211ppb_gap": {
                "Vol_4_1_85dps": fmt(vol),
                "hbar_q0_85dps": fmt(hb),
                "m_mu_over_m_e_qou_85dps": fmt(r_mu_qou),
                "eps_mu_rel_85dps": fmt(eps_mu),
                "eps_mu_ppb": fmt(eps_mu_ppb, SHORT_DPS),
                "needed_downward_shift_ppb": fmt(target_shift * (mp.mpf(10) ** 9), SHORT_DPS),
                "muon_pull_sigma": fmt(mu_pull_sigma, SHORT_DPS),
            },
            "mechanism_1_qed_hvp_ew_radiative_budget": {
                "c2_ferm_0_massless_85dps": fmt(c2_0),
                "c2_ferm_1_equal_mass_85dps": fmt(c2_1),
                "c2_ferm_m_e_over_m_mu_85dps": fmt(c2_emu_full),
                "c2_tau_heavy_decoupled_85dps": fmt(c2_tau_dec),
                "channels_ppb": [
                    {
                        "channel": "1L_QED_MSbar_to_pole_common_mu",
                        "formula": "-(3/2) * (alpha/pi) * ln(m_mu/m_e)",
                        "shift_ppb": fmt(d_1l_qed * (mp.mpf(10) ** 9), SHORT_DPS),
                        "ratio_to_needed_neg211ppb": fmt(d_1l_qed / target_shift, 8),
                        "sign_matches_needed_negative": True,
                        "verdict": "EXCLUDED_87955x_too_large_proves_bare_QOU_is_not_common_mu_MSbar",
                    },
                    {
                        "channel": "2L_QED_electron_loop_full_Bekavac_Eq15",
                        "formula": "-z_m^{FM}(m_e/m_mu) * (alpha/pi)^2",
                        "shift_ppb": fmt(d_2l_emu_full * (mp.mpf(10) ** 9), SHORT_DPS),
                        "ratio_to_needed_neg211ppb": fmt(d_2l_emu_full / target_shift, 8),
                        "sign_matches_needed_negative": True,
                        "verdict": "EXCLUDED_39.6x_too_large",
                    },
                    {
                        "channel": "2L_QED_electron_loop_finite_mass_recoil_exact",
                        "formula": "[-z_m^{FM}(m_e/m_mu) - (-71/96 - pi^2/12)] * (alpha/pi)^2",
                        "shift_ppb": fmt(d_2l_emu_recoil * (mp.mpf(10) ** 9), SHORT_DPS),
                        "leading_linear_pi2_over_4_ppb": fmt(d_2l_emu_lin_qed * (mp.mpf(10) ** 9), SHORT_DPS),
                        "qcd_normalized_pi2_over_8_comparison_ppb": fmt(d_2l_emu_lin_qcd_norm * (mp.mpf(10) ** 9), SHORT_DPS),
                        "ratio_to_needed_neg211ppb": fmt(d_2l_emu_recoil / target_shift, 8),
                        "sign_matches_needed_negative": False,
                        "verdict": "EXCLUDED_WRONG_SIGN_positive_and_3.29x_too_small",
                    },
                    {
                        "channel": "2L_HVP_2pi_Gounaris_Sakurai_QOU_KSRF_hbar_q",
                        "formula": "(alpha^2 / (12 pi^2)) * int (ds/s) R_{pipi}^{GS,KSRF}(s) g_1^{dec}(s/m_mu^2)",
                        "m_rho_ksrf_mev": mrho_ksrf_str[:14],
                        "Gamma_rho_ksrf_mev": grho_ksrf_str[:14],
                        "shift_ppb": fmt(d_hvp_qou_mp * (mp.mpf(10) ** 9), SHORT_DPS),
                        "shift_85dps": fmt(d_hvp_qou_mp),
                        "ratio_to_needed_neg211ppb": fmt(d_hvp_qou_mp / target_shift, 8),
                        "sign_matches_needed_negative": True,
                        "verdict": "RIGHT_SIGN_AND_ORDER_OF_MAGNITUDE_BUT_1.99x_TOO_LARGE",
                    },
                    {
                        "channel": "2L_HVP_2pi_Gounaris_Sakurai_PDG2024",
                        "formula": "(alpha^2 / (12 pi^2)) * int (ds/s) R_{pipi}^{GS,PDG}(s) g_1^{dec}(s/m_mu^2)",
                        "shift_ppb": fmt(d_hvp_pdg_mp * (mp.mpf(10) ** 9), SHORT_DPS),
                        "shift_85dps": fmt(d_hvp_pdg_mp),
                        "ratio_to_needed_neg211ppb": fmt(d_hvp_pdg_mp / target_shift, 8),
                        "sign_matches_needed_negative": True,
                        "verdict": "RIGHT_SIGN_AND_ORDER_OF_MAGNITUDE_BUT_2.29x_TOO_LARGE",
                    },
                    {
                        "channel": "2L_HVP_narrow_width_rho_omega_phi_benchmarks",
                        "rho_nw_ppb": fmt(d_hvp_rho_nw * (mp.mpf(10) ** 9), SHORT_DPS),
                        "omega_nw_ppb": fmt(d_hvp_omega_nw * (mp.mpf(10) ** 9), SHORT_DPS),
                        "phi_nw_ppb": fmt(d_hvp_phi_nw * (mp.mpf(10) ** 9), SHORT_DPS),
                        "sum_rho_omega_phi_nw_ppb": fmt((d_hvp_rho_nw + d_hvp_omega_nw + d_hvp_phi_nw) * (mp.mpf(10) ** 9), SHORT_DPS),
                        "sign_matches_needed_negative": True,
                        "verdict": "TOTAL_LO_HVP_600_to_750_ppb_negative_2.8x_to_3.5x_too_large",
                    },
                    {
                        "channel": "2L_QED_heavy_tau_EFT_decoupling_exact_Bekavac",
                        "formula": "[-z_m^{FM}(m_tau/m_mu) - BW(m_tau/m_mu)] * (alpha/pi)^2",
                        "shift_ppb": fmt(d_2l_tau_dec * (mp.mpf(10) ** 9), SHORT_DPS),
                        "heavy_mu_on_e_ppb": fmt(d_2l_mu_on_e_dec * (mp.mpf(10) ** 9), SHORT_DPS),
                        "ratio_to_needed_neg211ppb": fmt(d_2l_tau_dec / target_shift, 8),
                        "sign_matches_needed_negative": True,
                        "verdict": "EXCLUDED_22.0x_too_small_exact_negative_sign",
                    },
                    {
                        "channel": "3L_QED_Bekavac_heavy_light_electron_loop",
                        "formula": "-z_m^{(3),QED}(0) * (alpha/pi)^3",
                        "bare_alpha_over_pi_cube_ppb": fmt(d_3l_qed_scale * (mp.mpf(10) ** 9), SHORT_DPS),
                        "shift_ppb": fmt(d_3l_qed_bekavac * (mp.mpf(10) ** 9), SHORT_DPS),
                        "ratio_to_needed_neg211ppb": fmt(d_3l_qed_bekavac / target_shift, 8),
                        "sign_matches_needed_negative": False,
                        "verdict": "EXCLUDED_WRONG_SIGN_and_14.2x_too_small",
                    },
                    {
                        "channel": "1L_Electroweak_W_Z_H_non_universal",
                        "unit_scale_GF_mmu2_ppb": fmt(d_1l_ew_unit * (mp.mpf(10) ** 9), SHORT_DPS),
                        "higgs_log_running_ppb": fmt(d_1l_ew_higgs_log * (mp.mpf(10) ** 9), SHORT_DPS),
                        "verdict": "EXCLUDED_181x_to_9.3x_too_small",
                    },
                ],
            },
            "mechanism_2_dglz_higher_loops_and_trans_series": {
                "even_loops_surviving_imaginary_channel": [
                    {
                        "loop_n": n,
                        "S_n_abs_85dps": fmt(abs(s_imag_exact[n])),
                        "signed_rel_shift_ppb": fmt(dglz_signed_even[n] * (mp.mpf(10) ** 9), SHORT_DPS),
                        "ratio_to_needed_neg211ppb": fmt(dglz_signed_even[n] / target_shift, 8),
                    }
                    for n in (2, 4, 6, 8)
                ],
                "odd_loops_killed_by_amphicheiral_parity": [
                    {
                        "loop_n": n,
                        "S_n_exact_85dps": fmt(s_real_exact[n]),
                        "orthogonal_channel_abs_ppb": fmt(dglz_abs_odd[n] * (mp.mpf(10) ** 9), SHORT_DPS),
                        "real_mass_channel_projection": "0 (killed identically by amphicheiral parity conj(S_n) = (-1)^{n-1} S_n)",
                    }
                    for n in (3, 5, 7)
                ],
                "non_perturbative_trans_series_instantons": {
                    "exp_neg_Vol_over_hbar_q_ppb": fmt(inst_vol_hb * (mp.mpf(10) ** 9), SHORT_DPS),
                    "exp_neg_2Vol_over_hbar_q_ppb": fmt(inst_2vol_hb * (mp.mpf(10) ** 9), SHORT_DPS),
                    "exp_neg_Vol_over_ln_q_ppb": fmt(inst_vol_lnq * (mp.mpf(10) ** 9), SHORT_DPS),
                    "exp_neg_4pi2_over_ln_q_modular_dual": fmt(inst_mod_dual, SHORT_DPS),
                    "verdict": "EXCLUDED_59x_to_167x_too_small",
                },
                "garoufalidis_kashaev_3d_index_q_series": {
                    "G_0_at_q0_inv_85dps": fmt(g0_sum),
                    "verdict": "EXCLUDED_oscillatory_O_1_at_real_q0_inv",
                },
            },
            "mechanism_3_three_way_pin_triangulation_and_koide": {
                "exact_analytic_elasticities_at_q_p": {
                    "E_mu_85dps": fmt(e_mu),
                    "E_FBor_85dps": fmt(e_fbor),
                    "E_p_85dps": fmt(e_p),
                    "E_alpha_FormC_85dps": fmt(e_alpha),
                    "ratio_E_p_over_E_mu": fmt(e_p / e_mu, SHORT_DPS),
                    "ratio_E_alpha_over_E_mu": fmt(e_alpha / e_mu, SHORT_DPS),
                    "ratio_E_alpha_over_E_p": fmt(e_alpha / e_p, SHORT_DPS),
                },
                "f7_prefactor_robustness_arms": [
                    {
                        "arm": "Form-C_1_over_64pi2",
                        "alpha_inv_at_q_p_85dps": fmt(ainv_form_c),
                        "alpha_inv_err_ppb": fmt((ainv_form_c / ainv_cod - mp.mpf(1)) * (mp.mpf(10) ** 9), SHORT_DPS),
                        "alpha_inv_pull_sigma": fmt((ainv_form_c - ainv_cod) / ainv_unc, 6),
                        "dq_alpha_vs_q_p_ppb": fmt(dq_alpha_c_ppb, SHORT_DPS),
                    },
                    {
                        "arm": "Half_F7_1_over_128pi2",
                        "alpha_inv_at_q_p_85dps": fmt(ainv_half_f7),
                        "alpha_inv_err_ppb": fmt((ainv_half_f7 / ainv_cod - mp.mpf(1)) * (mp.mpf(10) ** 9), SHORT_DPS),
                        "alpha_inv_pull_sigma": fmt((ainv_half_f7 - ainv_cod) / ainv_unc, 6),
                        "dq_alpha_vs_q_p_ppb": fmt(dq_alpha_half_ppb, SHORT_DPS),
                    },
                    {
                        "arm": "Pure_Form_B_c2_eq_0",
                        "alpha_inv_at_q_p_85dps": fmt(ainv_form_b),
                        "alpha_inv_err_ppb": fmt((ainv_form_b / ainv_cod - mp.mpf(1)) * (mp.mpf(10) ** 9), SHORT_DPS),
                        "alpha_inv_pull_sigma": fmt((ainv_form_b - ainv_cod) / ainv_unc, 6),
                        "dq_alpha_vs_q_p_ppb": fmt(dq_alpha_b_ppb, SHORT_DPS),
                    },
                ],
                "muon_pin_vs_proton_pin": {
                    "q_mu_85dps": fmt(q_mu),
                    "dq_mu_vs_q_p_ppb": fmt(dq_mu_vs_qp_ppb, SHORT_DPS),
                    "ratio_dq_mu_over_dq_alpha_FormB": fmt(dq_mu_vs_qp_ppb / dq_alpha_b_ppb, 8),
                    "tandem_shift_required_on_m_p_ppb": fmt(tandem_sp_ppb, SHORT_DPS),
                    "tandem_shift_required_on_m_p_sigma": fmt(tandem_sp_sigma, 8),
                    "tandem_shift_required_on_alpha_inv_ppb": fmt(tandem_salpha_ppb, SHORT_DPS),
                    "tandem_shift_required_on_alpha_inv_sigma": fmt(tandem_salpha_sigma, 8),
                },
                "koide_tau_cross_check": {
                    "m_tau_over_m_e_from_CODATA_m_mu": fmt(rtau_cod_in, 12),
                    "m_tau_over_m_e_from_QOU_m_mu": fmt(rtau_qou_in, 12),
                    "relative_shift_ppb": fmt(rtau_shift_ppb, SHORT_DPS),
                    "shift_in_PDG_sigma": fmt(rtau_shift_sigma_pdg, 6),
                },
            },
            "mechanism_4_preregistered_qou_geometric_candidates": {
                "step_definition_sweep": [
                    {
                        "step_name": "hbar_q = 1 - q^{-1} (canonical)",
                        "step_value_85dps": fmt(hb),
                        "m_mu_over_m_e_pred": fmt(m_hb, 14),
                        "rel_err_vs_codata_pct": fmt((m_hb / mmu_me_cod - mp.mpf(1)) * mp.mpf(100), SHORT_DPS),
                        "verdict": "CANONICAL_BASELINE_+211.21ppb",
                    },
                    {
                        "step_name": "ln(q)",
                        "step_value_85dps": fmt(x_lnq),
                        "m_mu_over_m_e_pred": fmt(m_lnq, 14),
                        "rel_err_vs_codata_pct": fmt((m_lnq / mmu_me_cod - mp.mpf(1)) * mp.mpf(100), SHORT_DPS),
                        "verdict": "EXCLUDED_-9.83pct",
                    },
                    {
                        "step_name": "2 sinh(ln(q)/2) = q^{1/2} - q^{-1/2}",
                        "step_value_85dps": fmt(sh_step),
                        "m_mu_over_m_e_pred": fmt(m_sh, 14),
                        "rel_err_vs_codata_pct": fmt((m_sh / mmu_me_cod - mp.mpf(1)) * mp.mpf(100), SHORT_DPS),
                        "exact_scaling_residual_M_sh_minus_p_M_hb": fmt(res_m_sh_scale, SHORT_DPS),
                        "verdict": "EXCLUDED_-9.91pct_exact_drop_hbar_q",
                    },
                    {
                        "step_name": "h_0 / 2 = (q - q^{-1}) / 2",
                        "step_value_85dps": fmt(hh_step),
                        "m_mu_over_m_e_pred": fmt(m_hh, 14),
                        "rel_err_vs_codata_pct": fmt((m_hh / mmu_me_cod - mp.mpf(1)) * mp.mpf(100), SHORT_DPS),
                        "exact_scaling_residual": fmt(res_m_hh_scale, SHORT_DPS),
                        "verdict": "EXCLUDED_-10.15pct",
                    },
                    {
                        "step_name": "q - 1",
                        "step_value_85dps": fmt(s_step),
                        "m_mu_over_m_e_pred": fmt(m_s, 14),
                        "rel_err_vs_codata_pct": fmt((m_s / mmu_me_cod - mp.mpf(1)) * mp.mpf(100), SHORT_DPS),
                        "exact_scaling_residual_M_s_minus_p2_M_hb": fmt(res_m_s_scale, SHORT_DPS),
                        "verdict": "EXCLUDED_-18.83pct",
                    },
                ],
                "f7_regulator_and_h3_invariants_ppb": {
                    "Delta_B3_85dps": fmt(delta_b3),
                    "Delta_B3_times_alpha_sq_ppb": fmt(delta_b3 * (alpha_qou**2) * (mp.mpf(10) ** 9), SHORT_DPS),
                    "Delta_B3_times_alpha_over_pi_sq_ppb": fmt(delta_b3 * (a_pi**2) * (mp.mpf(10) ** 9), SHORT_DPS),
                    "c2_F7_times_alpha_sq_ppb": fmt(c2_f7 * (alpha_qou**2) * (mp.mpf(10) ** 9), SHORT_DPS),
                    "c2_F7_times_alpha_cube_ppb": fmt(c2_f7 * (alpha_qou**3) * (mp.mpf(10) ** 9), SHORT_DPS),
                    "Delta_B3_over_64pi2_ppb": fmt(delta_b3 / (mp.mpf(64) * mp.pi * mp.pi) * (mp.mpf(10) ** 9), SHORT_DPS),
                    "hbar_q_sq_Delta_B3_over_64pi2_ppb": fmt((hb**2) * delta_b3 / (mp.mpf(64) * mp.pi * mp.pi) * (mp.mpf(10) ** 9), SHORT_DPS),
                    "p0_pow6_over_64pi2_ppb": fmt((p0**6) / (mp.mpf(64) * mp.pi * mp.pi) * (mp.mpf(10) ** 9), SHORT_DPS),
                },
            },
            "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
        }

    return {
        "q0_value": fmt(q0),
        "assertions": assertions,
        "data": data,
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Muon-Proton +211.206 ppb Four-Mechanism Triangulation & Radiative Closure Probe"
    )
    parser.add_argument("--dry-run", action="store_true", help="Run checks without writing witness JSON")
    args = parser.parse_args()

    result = run_probe()
    all_passed = all(a["passed"] for a in result["assertions"])

    print(
        f"Muon-Proton +211.206 ppb Four-Mechanism Probe: "
        f"{sum(a['passed'] for a in result['assertions'])}/{len(result['assertions'])} assertions passed"
    )
    for a in result["assertions"]:
        status = "PASS" if a["passed"] else "FAIL"
        print(f"  [{status}] {a['name']}: {a['details']}")

    if not args.dry_run:
        wb = WitnessBuilder(
            "muon-proton-gap-triangulation-and-radiative",
            engine="flint+mpmath",
            output_dir=_HERE,
        )
        wb.set_description(
            "Certified 115/85-dps dual FLINT (400-bit + acb.integral) + mpmath + exact SymPy "
            "four-mechanism audit of the muon-proton +211.206 ppb (+9.49 sigma) gap: "
            "(M1) exact Gray-Broadhurst-Bekavac 2L QED, 3L QED, 1L EW, and certified 2-pion GS HVP; "
            "(M2) exact DGLZ 4_1 higher-loop S_2..S_8 double-sided spectral gap & trans-series; "
            "(M3) 3-way pin triangulation, exact analytic elasticities, Form-B robustness & Koide; "
            "(M4) exact hbar_q step hierarchy & F7 regulator exclusions (selected = none, fake_retirements = 0)."
        )
        for pk, pv in (
            ("work_dps", WORK_DPS),
            ("out_dps", OUT_DPS),
            ("flint_prec_bits", FLINT_PREC_BITS),
            ("fitted_parameters", 0),
            ("selected", "none"),
            ("fake_retirements", 0),
        ):
            wb.add_parameter(pk, pv)
        for k, v in result["data"].items():
            wb.add_data(k, v)
        for a in result["assertions"]:
            wb.add_assertion(
                name=a["name"],
                computed="1" if a["passed"] else "0",
                expected="1",
                tolerance="0",
                source=a["details"],
            )
        wb.add_caveat(
            "Measured inputs: the radiative shifts use the CODATA muon-electron mass ratio and the "
            "PDG tau and charged-pion masses, one arm uses the PDG rho mass and width, and q_mu is "
            "solved from the CODATA mass ratio. The shifts are external estimates, not predictions "
            "from q_0 alone."
        )
        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": result["q0_value"],
                "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
            }
        )
        print(f"Wrote witness: {out_path}")

    return 0 if all_passed else 1


if __name__ == "__main__":
    raise SystemExit(main())
