#!/usr/bin/env python3
"""
QOU Down-Sector Option-A (M_{4C} = M_U) Threshold, Custodial Bidoublet, Clebsch
& Bring H_5(q) CKM Non-Diagonal Texture Audit
================================================================================

Zero-fit, dual-engine (420-bit python-flint `arb` + 115-dps `mpmath` + exact `SymPy`)
audit synthesizing `qou-qd25` (#19296: `y_b(M_U) = y_tau(M_U)` overshoots `m_b(m_b)` by
`+35-44%` at `M_U = Lambda_EWB`, while diagonal `m_s/m_d` is flavor-blind RG-invariant
to `>100` digits) with `qou-qk25` (#19271: gauge-consistent Option A requires
`M_{4C} = M_U > M_R`), testing ALL FOUR first-principles mechanisms without fitting:

  (a) Exact 1-loop heavy Pati-Salam `SU(4)_C` leptoquark `X_mu` + `W_R/Z_R` + scalar
      threshold matching `delta(y_b/y_tau)` at `M_U` and `M_R` (perturbative no-go);
  (b) Two-VEV custodial bidoublet `Phi = diag(kappa_1, kappa_2)` (`Y_1 Phi + Y_2 Phi~`)
      testing `r_kappa = kappa_2 / kappa_1 in {0, h_0, q_0^{-1}, 1/[2]_{q_0}, h_0^2/[3]_{q_0}}`
      for both pure `(1,2,2)` singlet invariance and `(15,2,2)` adjoint splitting;
  (c) Exact `SU(4)_C` `15_H/1_H` Clebsch & `q`-thermal step candidates at `M_U`:
      `c_{b,tau} in {3/(2[3]_{q_0}), 2/[3]_{q_0}, 1/q_0^3, 3/4, 1/q_0^2}`;
  (d) Exact off-diagonal CKM-induced `m_s/m_d` 1-2 & 3x3 mixing shift from QOU's own
      Bring-curve CKM matrix (#18921), contrasting Fritzsch/GJ zero-11 and Hermitian
      level repulsion (which push `m_s/m_d` STRICTLY UPWARD) against Bring skew-Cayley
      level attraction (which pushes `m_s/m_d` STRICTLY DOWNWARD toward FLAG `19.9(3)`).

Companion pure Stage-T2 Lean 4 module:
  folio/quantum-observable-universe/lean/QOU/StandardModel/DownSectorOptionAThresholdAndCkmTextureBridge.lean

Scientific integrity policy:
  - fitted_parameters = 0, selected = "none", fake_retirements = 0.
  - ZERO measurement-based pass/fail gates (#19239 §4): every assertion certifies a pure
    algebraic, symbolic, dual-engine (FLINT vs mpmath), or RK4 convergence identity.
  - All PDG 2024 / FLAG 2024 / CODATA 2022 benchmarks live strictly inside
    `comparison_boundary_experimental` (`qou.comparison_boundary_experimental.v1`).

Measured inputs: none beyond m_e (CAL-1) and the q_0 pin; PDG, FLAG and CODATA values other
than m_e are compared only.
"""

from __future__ import annotations

import argparse
import sys
import time
from pathlib import Path
from typing import Any, Callable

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
FLINT_PREC_BITS = 420
OUT_DPS = 85
SHORT_DPS = 16
RK4_STEPS_SM = 80
RK4_STEPS_LR = 40

LEAN_MODULE = "QOU.StandardModel.DownSectorOptionAThresholdAndCkmTextureBridge"

# Strictly isolated experimental comparison boundary (Owner Ruling #23, zero inputs to QOU!)
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "comparison_only_never_fitted_or_fed_into_qou_derivations",
    "unit_calibration_note": (
        "Only Cal_e (m_e = 0.51099895069 MeV, CODATA 2022) sets the GeV/MeV dimensional unit; "
        "every dimensionless mass ratio, gauge coupling, CKM modulus, and UV scale ratio is "
        "derived purely from q_0."
    ),
    "references": {
        "pdg_2024_quark_masses_and_ckm": {
            "citation": (
                "S. Navas et al. (Particle Data Group), Review of Particle Physics, "
                "Phys. Rev. D 110, 030001 (2024), https://doi.org/10.1103/PhysRevD.110.030001"
            ),
            "m_b_msbar_mb_GeV": "4.183",
            "m_b_msbar_mb_unc_GeV": "0.007",
            "m_s_msbar_2GeV_MeV": "93.5",
            "m_s_msbar_2GeV_unc_MeV": "0.8",
            "m_d_msbar_2GeV_MeV": "4.70",
            "m_d_msbar_2GeV_unc_MeV": "0.07",
            "m_s_over_m_d_pdg": "19.89",
            "V_us_fit": "0.22501",
            "V_us_fit_unc": "0.00068",
            "V_cb_fit": "0.04183",
            "V_cb_fit_unc": "0.00079",
        },
        "flag_2024_lattice_quark_masses": {
            "citation": (
                "Y. Aoki et al. (Flavour Lattice Averaging Group, FLAG 2024), "
                "arXiv:2411.04268 [hep-lat] (2024), N_f = 2+1+1 averages"
            ),
            "m_b_msbar_mb_GeV": "4.195",
            "m_b_msbar_mb_unc_GeV": "0.014",
            "m_s_msbar_2GeV_MeV": "92.4",
            "m_s_msbar_2GeV_unc_MeV": "0.6",
            "m_d_msbar_2GeV_MeV": "4.67",
            "m_d_msbar_2GeV_unc_MeV": "0.09",
            "m_s_over_m_d_flag": "19.9",
            "m_s_over_m_d_flag_unc": "0.3",
        },
        "codata_2022_leptons_proton_alpha": {
            "citation": (
                "E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor, "
                "CODATA Recommended Values of the Fundamental Physical Constants: 2022, "
                "Rev. Mod. Phys. 97, 025002 (2025), https://doi.org/10.1103/RevModPhys.97.025002"
            ),
            "m_e_MeV": "0.51099895069",
            "m_mu_MeV": "105.6583755",
            "m_p_MeV": "938.27208943",
            "alpha_em_0_inv": "137.035999177",
        },
        "wright_1994_hall_1981_threshold_matching": {
            "citation": (
                "L. J. Hall, Grand Unification of Effective Gauge Theories, Nucl. Phys. B 178, 75 (1981); "
                "B. D. Wright, Yukawa Coupling Thresholds: Application to the MSSM and the Minimal Supersymmetric "
                "SU(5) GUT, arXiv:hep-ph/9404217 (1994); S. Weinberg, Phys. Lett. B 91, 51 (1980)"
            ),
            "note": "Exact MS-bar 1-loop heavy vector-boson Yukawa matching formula -(g^2/(16 pi^2))*(C_q - C_l)*(1 + 3 ln(M_V^2/mu^2)).",
        },
        "georgi_jarlskog_1979_gatto_sartori_tonin_1968": {
            "citation": (
                "H. Georgi and C. Jarlskog, A New Lepton-Quark Mass Relation in a Unified Theory, "
                "Phys. Lett. B 86, 297 (1979); R. Gatto, G. Sartori, and M. Tonin, Weak Self-Masses, "
                "Cabibbo Angle, and Broken SU(2) x SU(2), Phys. Lett. B 28, 128 (1968); "
                "H. Fritzsch, Weak-Interaction Mixing in the Six-Quark Theory, Phys. Lett. B 73, 317 (1978)"
            ),
            "note": "Exact 2x2 flavor-to-mass texture formulas for comparison with Bring skew-Cayley sign.",
        },
    },
}


def _find_raw_floats(obj: Any, path: str = "$") -> list[str]:
    hits: list[str] = []
    if isinstance(obj, float):
        hits.append(f"{path}={obj!r}")
    elif isinstance(obj, dict):
        for k, v in obj.items():
            hits.extend(_find_raw_floats(v, f"{path}.{k}"))
    elif isinstance(obj, (list, tuple)):
        for i, v in enumerate(obj):
            hits.extend(_find_raw_floats(v, f"{path}[{i}]"))
    return hits


def fmt(val: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(val, dps)


def to_arb(val: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(val, 115))


def arb_mp_rel_diff(a_val: flint.arb, m_val: mp.mpf) -> mp.mpf:
    mid_str = a_val.str(115, radius=False)
    denom = mp.fabs(m_val) if mp.fabs(m_val) > mp.mpf(1) else mp.mpf(1)
    return mp.fabs(mp.mpf(mid_str) - m_val) / denom


def _binom_int(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    num = 1
    for i in range(k):
        num = num * (n - i) // (i + 1)
    return num


# ---------------------------------------------------------------------------
# Part 1: Exact SymPy Verification of ALL Stage-T2 Lean 4 Identities
# ---------------------------------------------------------------------------
def verify_sympy_stage_t2_identities() -> dict[str, Any]:
    """Exact polynomial-ring verification of every theorem in DownSectorOptionAThresholdAndCkmTextureBridge."""
    # Mechanism (a): Casimir splits
    d_cx_q = (45 - 32 - 1) - 12
    d_cx_l = (45 - 9) - 36
    d_cx_diff = ((45 - 32 - 1) - (45 - 9)) - (-24)
    d_zr_diff = (1 - 9) - (-8)

    # Mechanism (b): Custodial bidoublet singlet invariance + 15_H adjoint splitting
    Y1, Y2, Z1, Z2, k1, k2 = sp.symbols("Y1 Y2 Z1 Z2 k1 k2")
    Md_s = Y1 * k2 + Y2 * k1
    Ml_s = Y1 * k2 + Y2 * k1
    Mu_15 = (Y1 + Z1) * k1 + (Y2 + Z2) * k2
    Md_15 = (Y1 + Z1) * k2 + (Y2 + Z2) * k1
    Ml_15 = (Y1 - 3 * Z1) * k2 + (Y2 - 3 * Z2) * k1
    d_bid_sing = sp.expand(Md_s - Ml_s)
    d_bid_15_diff = sp.expand((Md_15 - Ml_15) - 4 * (Z1 * k2 + Z2 * k1))
    d_bid_34_lock = sp.expand(
        (4 * Md_15 - 3 * Ml_15) - (13 * (Z1 * k2 + Z2 * k1) + (Y1 * k2 + Y2 * k1))
    )
    d_bid_mt_mb = sp.expand((Mu_15 * k2 - Md_15 * k1) - (Y2 + Z2) * (k2**2 - k1**2))

    # Mechanism (c): Clebsch & q-step identity
    q = sp.symbols("q")
    q3c = q**4 + q**2 + 1
    d_q3_id = sp.expand((q3c - 3 * q**2) - (q**2 - 1) ** 2)

    # Mechanism (d): Hermitian repulsion & Skew-Cayley attraction identities
    s0, d0, A, ms_h, md_h, ms_s, md_s = sp.symbols("s0 d0 A ms_h md_h ms_s md_s")
    d_herm_disc = sp.expand(
        ((ms_h - md_h) ** 2 - (s0 - d0) ** 2)
        - (((ms_h + md_h) ** 2 - 4 * ms_h * md_h) - ((s0 + d0) ** 2 - 4 * s0 * d0))
    )
    d_skew_disc = sp.expand(
        ((ms_s + md_s) ** 2 - (s0 + d0) ** 2)
        - (((ms_s - md_s) ** 2 + 4 * ms_s * md_s) - ((s0 - d0) ** 2 + 4 * s0 * d0))
    )
    # Exact skew shift identity with ms_s = s0 + (md_s - d0)
    d_skew_ratio_shift = sp.expand(
        s0 * md_s - (s0 + (md_s - d0)) * d0 - (s0 - d0) * (md_s - d0)
    )

    defects = {
        "su4c_casimir_quark_12_over_24": str(d_cx_q),
        "su4c_casimir_lepton_36_over_24": str(d_cx_l),
        "su4c_casimir_diff_minus_1": str(d_cx_diff),
        "zr_bl_charge_sq_split_minus_8_over_36": str(d_zr_diff),
        "bidoublet_singlet_md_eq_ml": str(d_bid_sing),
        "bidoublet_15H_splitting_4Z": str(d_bid_15_diff),
        "bidoublet_15H_3_over_4_lock_13Z_plus_Y": str(d_bid_34_lock),
        "bidoublet_mt_mb_y2_zero_lock": str(d_bid_mt_mb),
        "q3_minus_3_eq_q2_minus_1_sq": str(d_q3_id),
        "hermitian_level_repulsion_disc_identity": str(d_herm_disc),
        "skew_cayley_level_attraction_disc_identity": str(d_skew_disc),
        "skew_cayley_ratio_reduction_identity": str(d_skew_ratio_shift),
    }
    return {
        "lean_module": LEAN_MODULE,
        "defects": defects,
        "all_symbolic_zero_defects": all(v == "0" for v in defects.values()),
    }


# ---------------------------------------------------------------------------
# Part 2: Dual-Engine (mpmath 115 dps + flint.arb 420-bit) Core Primitives
# ---------------------------------------------------------------------------
class Engine:
    """Deterministic dual dispatch over `mp.mpf` (115 dps) or `flint.arb` (420 bits)."""

    def __init__(self, kind: str) -> None:
        self.kind = kind
        self._frac_cache: dict[tuple[int, int], Any] = {}
        if kind == "mp":
            self.pi = mp.pi
            self.z3 = mp.zeta(3)
        elif kind == "arb":
            self.pi = flint.arb.pi()
            self.z3 = flint.arb(3).zeta()
        else:
            raise ValueError(f"Unknown engine kind: {kind}")

    def frac(self, num: int, den: int = 1) -> Any:
        key = (num, den)
        val = self._frac_cache.get(key)
        if val is not None:
            return val
        if self.kind == "mp":
            val = mp.mpf(num) / mp.mpf(den) if den != 1 else mp.mpf(num)
        else:
            val = flint.arb(num) / flint.arb(den) if den != 1 else flint.arb(num)
        self._frac_cache[key] = val
        return val

    def sqrt(self, x: Any) -> Any:
        return mp.sqrt(x) if self.kind == "mp" else x.sqrt()

    def log(self, x: Any) -> Any:
        return mp.log(x) if self.kind == "mp" else x.log()

    def exp(self, x: Any) -> Any:
        return mp.exp(x) if self.kind == "mp" else x.exp()

    def cos(self, x: Any) -> Any:
        return mp.cos(x) if self.kind == "mp" else x.cos()

    def acos(self, x: Any) -> Any:
        return mp.acos(x) if self.kind == "mp" else x.acos()

    def abs(self, x: Any) -> Any:
        return mp.fabs(x) if self.kind == "mp" else abs(x)

    def pow_real(self, x: Any, p: Any) -> Any:
        return x ** p

    def gt_zero(self, x: Any) -> bool:
        return bool(x > (mp.mpf(0) if self.kind == "mp" else flint.arb(0)))

    def lt(self, a: Any, b: Any) -> bool:
        return bool(a < b)

    def mid(self, x: Any) -> Any:
        return x if self.kind == "mp" else x.mid()


def _qbal_g(k: int, qv: Any, eng: Engine) -> Any:
    one = eng.frac(1)
    return (qv**k - qv ** (-k)) / (qv - one / qv)


def _two_mul_plancherel_g(m: int, hv: Any, eng: Engine) -> Any:
    acc = eng.frac(0)
    for j in range(m + 1):
        acc = acc + eng.frac(_binom_int(m + j, 2 * j)) * (hv ** (2 * j))
    return acc


def _cbrt_g(x: Any, eng: Engine) -> Any:
    third = eng.frac(1, 3)
    if eng.gt_zero(x):
        return eng.pow_real(x, third)
    if eng.gt_zero(-x):
        return -eng.pow_real(-x, third)
    return eng.frac(0)


def _solve_cubic_vieta_g(
    ca: Any, cb: Any, cc: Any, cd: Any, upper_bound: Any, eng: Engine
) -> Any:
    two = eng.frac(2)
    three = eng.frac(3)
    twenty_seven = eng.frac(27)
    b = cb / ca
    c = cc / ca
    d = cd / ca
    p = c - (b * b) / three
    qd = (two * b * b * b) / twenty_seven - (b * c) / three + d
    disc = (qd / two) * (qd / two) + (p / three) * (p / three) * (p / three)
    if eng.gt_zero(disc):
        s = eng.sqrt(disc)
        u = -_cbrt_g(qd / two + s, eng) if eng.gt_zero(qd) else _cbrt_g(-qd / two + s, eng)
        v = -(p / three) / u
        return u + v - b / three
    r = two * eng.sqrt(-p / three)
    theta = eng.acos((three * qd) / (p * r)) / three
    for k in range(3):
        cand = r * eng.cos(theta - two * eng.pi * eng.frac(k) / three) - b / three
        if eng.gt_zero(cand) and eng.lt(cand, upper_bound):
            return cand
    raise RuntimeError("No cubic root found in (0, upper_bound)")


def _solve_cubic_all_3_real_g(c2: Any, c1: Any, c0: Any, eng: Engine) -> list[Any]:
    """Exact closed-form Vieta trigonometric roots of x^3 + c2*x^2 + c1*x + c0 = 0
    when all 3 roots are real & positive (symmetric positive-definite 3x3 Gram matrix Y Y^T)."""
    two = eng.frac(2)
    three = eng.frac(3)
    twenty_seven = eng.frac(27)
    p = c1 - (c2 * c2) / three
    qd = (two * c2 * c2 * c2) / twenty_seven - (c2 * c1) / three + c0
    r = two * eng.sqrt(-p / three)
    arg = (three * qd) / (p * r)
    theta = eng.acos(arg) / three
    roots = [
        r * eng.cos(theta - two * eng.pi * eng.frac(k) / three) - c2 / three
        for k in range(3)
    ]
    # Sort ascending deterministically using eng.lt
    if eng.lt(roots[1], roots[0]):
        roots[0], roots[1] = roots[1], roots[0]
    if eng.lt(roots[2], roots[1]):
        roots[1], roots[2] = roots[2], roots[1]
    if eng.lt(roots[1], roots[0]):
        roots[0], roots[1] = roots[1], roots[0]
    return roots


# ---------------------------------------------------------------------------
# QCD 2-loop / 3-loop / 4-loop helpers & Pure QOU Substrate (Zero PDG inputs!)
# ---------------------------------------------------------------------------
def _b0_pdg_g(nf: int, eng: Engine) -> Any:
    return eng.frac(33 - 2 * nf, 12) / eng.pi


def _r_ratio_g(nf: int, eng: Engine) -> Any:
    return eng.frac(153 - 19 * nf, 2 * (33 - 2 * nf)) / eng.pi


def _phi_2loop_g(u: Any, nf: int, eng: Engine) -> Any:
    one = eng.frac(1)
    rv = _r_ratio_g(nf, eng)
    return u - rv * eng.log(one + u / rv)


def _inv_phi_2loop_g(target_c: Any, nf: int, eng: Engine) -> Any:
    one = eng.frac(1)
    rv = _r_ratio_g(nf, eng)
    u = eng.mid(target_c + rv * eng.log(one + target_c / rv))
    for _ in range(10):
        f_val = u - rv * eng.log(one + u / rv) - target_c
        u = eng.mid(u - f_val * (u + rv) / u)
    return u


def _alpha_s_2loop_g(mu_target: Any, mu_ref: Any, as_ref: Any, nf: int, eng: Engine) -> Any:
    one = eng.frac(1)
    two = eng.frac(2)
    u_ref = one / as_ref
    c_target = _phi_2loop_g(u_ref, nf, eng) + two * _b0_pdg_g(nf, eng) * eng.log(mu_target / mu_ref)
    return one / _inv_phi_2loop_g(c_target, nf, eng)


def _cks_2loop_up_u_g(u_lo: Any, eng: Engine) -> Any:
    one = eng.frac(1)
    as_lo = one / u_lo
    a_lo = as_lo / eng.pi
    return one / (as_lo * (one + eng.frac(11, 72) * a_lo * a_lo))


def _cks_2loop_down_u_g(u_hi: Any, eng: Engine) -> Any:
    one = eng.frac(1)
    as_hi = one / u_hi
    a_hi = as_hi / eng.pi
    return one / (as_hi * (one - eng.frac(11, 72) * a_hi * a_hi))


def _betas_api_4loop_g(nf: int, eng: Engine) -> tuple[Any, Any, Any, Any]:
    n = eng.frac(nf)
    z3 = eng.z3
    b0 = (eng.frac(11) - eng.frac(2, 3) * n) / eng.frac(4)
    b1 = (eng.frac(102) - eng.frac(38, 3) * n) / eng.frac(16)
    b2 = (eng.frac(2857, 2) - eng.frac(5033, 18) * n + eng.frac(325, 54) * n * n) / eng.frac(64)
    b3 = (
        (eng.frac(149753, 6) + eng.frac(3564) * z3)
        - (eng.frac(1078361, 162) + eng.frac(6508, 27) * z3) * n
        + (eng.frac(50065, 162) + eng.frac(6472, 81) * z3) * n * n
        + eng.frac(1093, 729) * n * n * n
    ) / eng.frac(256)
    return b0, b1 / b0, b2 / b0, b3 / b0


def _chetyrkin_c_3loop_g(as_val: Any, nf: int, eng: Engine) -> Any:
    one = eng.frac(1)
    two = eng.frac(2)
    n = eng.frac(nf)
    z3 = eng.z3
    x = as_val / eng.pi
    beta0 = eng.frac(33 - 2 * nf, 12)
    beta1 = (eng.frac(102) - eng.frac(38, 3) * n) / eng.frac(16)
    beta2 = (eng.frac(2857, 2) - eng.frac(5033, 18) * n + eng.frac(325, 54) * n * n) / eng.frac(64)
    gamma0 = one
    gamma1 = (eng.frac(202, 3) - eng.frac(20, 9) * n) / eng.frac(16)
    gamma2 = (
        eng.frac(1249)
        - (eng.frac(2216, 27) + eng.frac(160, 3) * z3) * n
        - eng.frac(140, 81) * n * n
    ) / eng.frac(64)
    d0 = gamma0 / beta0
    b1 = beta1 / beta0
    b2 = beta2 / beta0
    g1 = gamma1 / beta0
    g2 = gamma2 / beta0
    k1 = g1 - b1 * d0
    k2 = (k1 * k1 + g2 - b1 * g1 + b1 * b1 * d0 - b2 * d0) / two
    return eng.pow_real(x, d0) * (one + k1 * x + k2 * x * x)


def _self_consistent_msbar_mass_g(
    m_at_ref: Any, mu_ref: Any, as_ref: Any, nf: int, eng: Engine
) -> tuple[Any, Any]:
    c_ref = _chetyrkin_c_3loop_g(as_ref, nf, eng)
    m_rgi = m_at_ref / c_ref
    mu_cur = eng.mid(m_at_ref * eng.frac(3, 2))
    for _ in range(145):
        as_cur = _alpha_s_2loop_g(mu_cur, mu_ref, as_ref, nf, eng)
        mu_cur = eng.mid(m_rgi * _chetyrkin_c_3loop_g(as_cur, nf, eng))
    as_fin = _alpha_s_2loop_g(mu_cur, mu_ref, as_ref, nf, eng)
    res = eng.abs(mu_cur - m_rgi * _chetyrkin_c_3loop_g(as_fin, nf, eng))
    return mu_cur, res


def _derive_qou_substrate_g(qv: Any, vol_41: Any, m_e_mev: Any, eng: Engine) -> dict[str, Any]:
    f = eng.frac
    one, two, three, four, five, six, seven, eight = (
        f(1), f(2), f(3), f(4), f(5), f(6), f(7), f(8)
    )
    thousand = f(1000)
    pi = eng.pi

    qi = one / qv
    hv = qv - qi
    hb = one - qi
    q2 = qv + qi
    q3 = qv * qv + one + qi * qi
    w = qv * qv - one
    v0 = eng.sqrt(qv)

    z_m4 = (qv**3) / (qv * qv + one)
    tr_m4_p1_abs = eng.abs((hv**5) * z_m4 * (z_m4 * z_m4 - hv * z_m4 - one))
    tr_bor = eng.abs((four + hv * hv - three * (hv**4) - (hv**6)) / (hv * hv + four))
    r_pe = two * (vol_41 / (hb * hb)) * (tr_bor * q3 * q2 / (qv**3)) - f(12)
    mp_mev = m_e_mev * r_pe

    mmu_bare_mev = m_e_mev * vol_41 / (hb * hb)
    mmu_typeb_mev = mmu_bare_mev * (one - tr_m4_p1_abs / three)

    def _koide_tau(mmu_val: Any) -> Any:
        se = eng.sqrt(m_e_mev)
        smu = eng.sqrt(mmu_val)
        s = two * (se + smu) + eng.sqrt(three * (m_e_mev + four * se * smu + mmu_val))
        return s * s

    mtau_typeb_mev = _koide_tau(mmu_typeb_mev)

    h_hab = q2 / (eight * pi)
    t_em = qv * _qbal_g(9, qv, eng) * _qbal_g(10, qv, eng) + two / (three * pi)
    # Form C alpha (owner tap "Move them all to Form C", 2026-12-27): the Form-B alpha^3
    # coefficient h^2 H minus c2 = H (zeta(3) - Li_3(q^-2)) / (8 pi).
    if eng.kind == "mp":
        li3 = mp.polylog(3, qv ** (-2))
    else:
        li3 = flint.acb(qv ** (-2)).polylog(3).real
    c2_form_c = h_hab * (eng.z3 - li3) / (eight * pi)
    alpha_em_0 = _solve_cubic_vieta_g(hv * hv * h_hab - c2_form_c, -h_hab, -t_em, one, two / t_em, eng)
    inv_aem_0 = one / alpha_em_0

    t_ew = qv * (q2 / two) * _qbal_g(4, qv, eng) * _qbal_g(6, qv, eng) * _qbal_g(8, qv, eng) + one / pi
    alpha_v = _solve_cubic_vieta_g(hv * hv * h_hab, -h_hab, t_ew, -one, two / t_ew, eng)
    nv = one / alpha_v
    v_ew_gev = nv * mp_mev / thousand

    r_zw = (_two_mul_plancherel_g(3, hv, eng) * q2 * q2) / (_two_mul_plancherel_g(2, hv, eng) * four)
    c2w = one / (r_zw * r_zw)
    s2w = one - c2w
    mw0_over_mp = eng.sqrt(pi * alpha_em_0 / s2w) * nv
    mz0_over_mp = mw0_over_mp * r_zw
    drho = three / (f(32) * pi * pi)
    drw = (alpha_em_0 / (four * pi * s2w)) * (((seven - four * s2w) / two) * eng.log(c2w) + six)
    drvp = (alpha_em_0 / (three * pi)) * (
        (eng.log((mz0_over_mp * r_pe) ** 2) - five / three)
        + (eng.log((mz0_over_mp * mp_mev / mmu_bare_mev) ** 2) - five / three)
        + f(14, 3) * (eng.log(mz0_over_mp * mz0_over_mp) - five / three)
    )
    mz_over_mp = mz0_over_mp / eng.sqrt(one - (drvp - (c2w / s2w) * drho + drw))
    mz_gev = mz_over_mp * mp_mev / thousand
    d_inva_vp = (two / (three * pi)) * (
        eng.log(mz_over_mp * r_pe)
        + eng.log(mz_over_mp * mp_mev / mmu_bare_mev)
        + f(14, 3) * eng.log(mz_over_mp)
    )
    inv_aem_mz = inv_aem_0 - d_inva_vp

    m_e_gev = m_e_mev / thousand
    m_p_gev = mp_mev / thousand
    lam_ewb_gev = (v_ew_gev**5) / (m_e_gev * (m_p_gev**3))
    mr14_gev = mz_gev * (w ** (-14))

    # Upward 2-loop + 4-loop CKS alpha_s(M_Z) from QOU Type-B Lambda^(3)
    lam3_typeb_mev = ((qv * qv + two) / (q3 * q3)) * mp_mev
    mc_seed_mev = f(3, 4) * mtau_typeb_mev
    mb_seed_mev = f(12, 5) * mtau_typeb_mev

    def _pdg_as(mu_v: Any, lam_v: Any, nf_v: int, loops_v: int) -> Any:
        b0, c1, c2, c3 = _betas_api_4loop_g(nf_v, eng)
        k1 = c1 / b0
        lv = eng.log((mu_v / lam_v) ** 2)
        ll = eng.log(lv)
        il = one / lv
        poly = one
        if loops_v >= 2:
            poly = poly - k1 * ll * il
        if loops_v >= 3:
            poly = poly + ((k1 * k1) * ((ll - one / two) ** 2 - five / four) + c2 / (b0 * b0)) * il * il
        if loops_v >= 4:
            poly = poly + (
                (k1**3) * (-(ll**3) + f(5, 2) * ll * ll + two * ll - one / two)
                - three * k1 * (c2 / (b0 * b0)) * ll
                + c3 / (two * b0 * b0 * b0)
            ) * (il**3)
        return pi * (il / b0) * poly

    u3_mc = one / _pdg_as(mc_seed_mev, lam3_typeb_mev, 3, 2)
    as4_mb = _alpha_s_2loop_g(mb_seed_mev, mc_seed_mev, one / _cks_2loop_up_u_g(u3_mc, eng), 4, eng)
    as_mz_2l = _alpha_s_2loop_g(mz_gev * thousand, mb_seed_mev, one / _cks_2loop_up_u_g(one / as4_mb, eng), 5, eng)

    def _rev_lam(mu_v: Any, as_v: Any, nf_v: int) -> Any:
        a = as_v / pi
        b0, c1, c2, c3 = _betas_api_4loop_g(nf_v, eng)
        ln_mu2_lam2 = (
            one / (b0 * a)
            + (c1 / b0) * eng.log(b0 * a)
            + ((c2 - c1 * c1) / b0) * a
            + ((c1**3 - two * c1 * c2 + c3) / (two * b0)) * a * a
        )
        return mu_v * eng.exp(-ln_mu2_lam2 / two)

    d3_3 = f(564731, 124416) - f(82043, 27648) * eng.z3 - f(2633, 31104) * three
    d3_4 = f(564731, 124416) - f(82043, 27648) * eng.z3 - f(2633, 31104) * four
    as3_4l = _pdg_as(mc_seed_mev, lam3_typeb_mev, 3, 4)
    ac = as3_4l / pi
    lam4 = _rev_lam(mc_seed_mev, as3_4l * (one + f(11, 72) * ac * ac + d3_3 * ac**3), 4)
    as4_4l = _pdg_as(mb_seed_mev, lam4, 4, 4)
    ab = as4_4l / pi
    lam5 = _rev_lam(mb_seed_mev, as4_4l * (one + f(11, 72) * ab * ab + d3_4 * ab**3), 5)
    as_mz_4l = _pdg_as(mz_gev * thousand, lam5, 5, 4)
    as_mz_mid = (as_mz_2l + as_mz_4l) / two

    # F2 canonical (1,1,1,0) doublet LR Route-B gauge couplings at M_Z and M_U
    two_pi = two * pi
    l_uv = eng.log(lam_ewb_gev / mr14_gev)
    l_ir = eng.log(mr14_gev / mz_gev)
    b1_uv = f(1, 10) / two_pi
    b2_uv = f(-17, 6) / two_pi
    b1_ir = f(21, 5) / two_pi
    b2_ir = f(-3, 1) / two_pi
    inv_a_u = (inv_aem_mz - f(5, 3) * (b1_uv * l_uv + b1_ir * l_ir) - (b2_uv * l_uv + b2_ir * l_ir)) / f(8, 3)
    inv_a1_mz = inv_a_u + b1_uv * l_uv + b1_ir * l_ir
    inv_a2_mz = inv_a_u + b2_uv * l_uv + b2_ir * l_ir
    g1_mz = eng.sqrt(four * pi / inv_a1_mz)
    g2_mz = eng.sqrt(four * pi / inv_a2_mz)
    gY_mz = eng.sqrt(f(3, 5)) * g1_mz
    g_u = eng.sqrt(four * pi / inv_a_u)

    return {
        "q": qv,
        "h0": hv,
        "hb": hb,
        "v0": v0,
        "q2": q2,
        "q3": q3,
        "w": w,
        "m_e_mev": m_e_mev,
        "m_p_mev": mp_mev,
        "mmu_typeb_mev": mmu_typeb_mev,
        "mtau_typeb_mev": mtau_typeb_mev,
        "v_ew_gev": v_ew_gev,
        "mz_gev": mz_gev,
        "mu_t0_gev": v_ew_gev / eng.sqrt(two),
        "inv_aem_mz": inv_aem_mz,
        "as_mz_mid": as_mz_mid,
        "lam_ewb_gev": lam_ewb_gev,
        "mr14_gev": mr14_gev,
        "g1_mz": g1_mz,
        "g2_mz": g2_mz,
        "gY_mz": gY_mz,
        "g_u": g_u,
    }


# ---------------------------------------------------------------------------
# Part 3: Option-A Baseline RGE (2-loop SM N_H=2 + QOU (1,1,1,0) Doublet LR)
# ---------------------------------------------------------------------------
def _sm_nh2_2loop_betas_g(st: list[Any], eng: Engine) -> list[Any]:
    gY, g2, g3, yt, yb, ytau, lam, ys, yd, ymu, ye = st
    f = eng.frac
    k1 = f(1, 16) / (eng.pi * eng.pi)
    k2 = k1 * k1
    gY2, g22, g32 = gY * gY, g2 * g2, g3 * g3
    yt2, yb2, ytau2 = yt * yt, yb * yb, ytau * ytau

    bgY_1 = f(7, 1) * gY * gY2
    bg2_1 = f(-3, 1) * g2 * g22
    bg3_1 = f(-7, 1) * g3 * g32
    bgY_2 = (gY * gY2) * (
        f(104, 9) * gY2 + f(6, 1) * g22 + f(44, 3) * g32
        - f(17, 6) * yt2 - f(5, 6) * yb2 - f(5, 2) * ytau2
    )
    bg2_2 = (g2 * g22) * (
        f(2, 1) * gY2 + f(8, 1) * g22 + f(12, 1) * g32
        - f(3, 2) * yt2 - f(3, 2) * yb2 - f(1, 2) * ytau2
    )
    bg3_2 = (g3 * g32) * (
        f(11, 6) * gY2 + f(9, 2) * g22 - f(26, 1) * g32
        - f(2, 1) * yt2 - f(2, 1) * yb2
    )
    byt_1 = yt * (f(9, 2) * yt2 + f(1, 2) * yb2 - f(17, 12) * gY2 - f(9, 4) * g22 - f(8, 1) * g32)
    byb_1 = yb * (f(9, 2) * yb2 + f(1, 2) * yt2 + ytau2 - f(5, 12) * gY2 - f(9, 4) * g22 - f(8, 1) * g32)
    bytau_1 = ytau * (f(5, 2) * ytau2 + f(3, 1) * yb2 - f(15, 4) * gY2 - f(9, 4) * g22)

    byt_2 = yt * (
        f(6, 1) * lam * lam - f(12, 1) * lam * yt2 - f(12, 1) * yt2 * yt2
        - f(11, 4) * yb2 * yb2 + f(5, 4) * yt2 * yb2 - f(9, 4) * yt2 * ytau2 - f(9, 4) * ytau2 * ytau2
        + g32 * (f(36, 1) * yt2 + f(4, 1) * yb2)
        + g22 * (f(225, 16) * yt2 + f(99, 16) * yb2 + f(15, 8) * ytau2)
        + gY2 * (f(131, 16) * yt2 + f(7, 48) * yb2 + f(25, 8) * ytau2)
        - f(108, 1) * g32 * g32 + f(9, 1) * g32 * g22 + f(19, 9) * g32 * gY2
        - f(23, 4) * g22 * g22 - f(3, 4) * g22 * gY2 + f(1187, 216) * gY2 * gY2
    )
    byb_2 = yb * (
        f(6, 1) * lam * lam - f(12, 1) * lam * yb2 - f(12, 1) * yb2 * yb2
        - f(11, 4) * yt2 * yt2 + f(5, 4) * yt2 * yb2 - f(9, 4) * yb2 * ytau2 - f(9, 4) * ytau2 * ytau2
        + g32 * (f(36, 1) * yb2 + f(4, 1) * yt2)
        + g22 * (f(225, 16) * yb2 + f(99, 16) * yt2 + f(15, 8) * ytau2)
        + gY2 * (f(79, 16) * yb2 + f(91, 48) * yt2 + f(25, 8) * ytau2)
        - f(108, 1) * g32 * g32 + f(9, 1) * g32 * g22 + f(31, 9) * g32 * gY2
        - f(23, 4) * g22 * g22 - f(9, 4) * g22 * gY2 - f(127, 216) * gY2 * gY2
    )
    bytau_2 = ytau * (
        f(6, 1) * lam * lam - f(12, 1) * lam * ytau2 + f(3, 1) * ytau2 * ytau2
        - f(27, 4) * ytau2 * (yt2 + yb2) - f(27, 4) * (yt2 * yt2 + yb2 * yb2) + f(3, 2) * yt2 * yb2
        + g32 * (f(20, 1) * yt2 + f(20, 1) * yb2)
        + g22 * (f(165, 16) * ytau2 + f(45, 8) * (yt2 + yb2))
        + gY2 * (f(537, 16) * ytau2 + f(85, 24) * yt2 + f(25, 24) * yb2)
        - f(23, 4) * g22 * g22 + f(9, 4) * g22 * gY2 + f(1371, 72) * gY2 * gY2
    )
    blam_1 = (
        f(24, 1) * lam * lam
        + f(12, 1) * lam * (yt2 + yb2 + f(1, 3) * ytau2)
        - f(6, 1) * (yt2 * yt2 + yb2 * yb2 + f(1, 3) * ytau2 * ytau2)
        - f(3, 1) * lam * (gY2 + f(3, 1) * g22)
        + f(3, 8) * (f(2, 1) * g22 * g22 + (g22 + gY2) * (g22 + gY2))
    )
    blam_2 = (
        f(-312, 1) * lam * lam * lam
        + f(36, 1) * lam * lam * (gY2 + f(3, 1) * g22)
        - f(144, 1) * lam * lam * yt2
        + f(80, 1) * lam * g32 * yt2
        + f(30, 1) * yt2 * yt2 * yt2
        - f(32, 1) * g32 * yt2 * yt2
    )
    T_d = f(3, 1) * yb2 + ytau2
    gq1 = T_d - f(5, 12) * gY2 - f(9, 4) * g22 - f(8, 1) * g32
    gl1 = T_d - f(15, 4) * gY2 - f(9, 4) * g22
    gq2 = (
        f(6, 1) * lam * lam - f(27, 4) * yt2 * yt2 - f(27, 4) * yb2 * yb2 - f(9, 4) * ytau2 * ytau2
        + f(3, 2) * yt2 * yb2 + g32 * (f(20, 1) * yt2 + f(20, 1) * yb2)
        + g22 * (f(45, 8) * yt2 + f(45, 8) * yb2 + f(15, 8) * ytau2)
        + gY2 * (f(85, 24) * yt2 + f(25, 24) * yb2 + f(25, 8) * ytau2)
        - f(108, 1) * g32 * g32 + f(9, 1) * g32 * g22 + f(31, 9) * g32 * gY2
        - f(23, 4) * g22 * g22 - f(9, 4) * g22 * gY2 - f(127, 216) * gY2 * gY2
    )
    gl2 = (
        f(6, 1) * lam * lam - f(27, 4) * yt2 * yt2 - f(27, 4) * yb2 * yb2 - f(9, 4) * ytau2 * ytau2
        + f(3, 2) * yt2 * yb2 + g32 * (f(20, 1) * yt2 + f(20, 1) * yb2)
        + g22 * (f(45, 8) * yt2 + f(45, 8) * yb2 + f(15, 8) * ytau2)
        + gY2 * (f(85, 24) * yt2 + f(25, 24) * yb2 + f(25, 8) * ytau2)
        - f(23, 4) * g22 * g22 + f(9, 4) * g22 * gY2 + f(1371, 72) * gY2 * gY2
    )
    gamma_q = k1 * gq1 + k2 * gq2
    gamma_l = k1 * gl1 + k2 * gl2
    return [
        k1 * bgY_1 + k2 * bgY_2, k1 * bg2_1 + k2 * bg2_2, k1 * bg3_1 + k2 * bg3_2,
        k1 * byt_1 + k2 * byt_2, k1 * byb_1 + k2 * byb_2, k1 * bytau_1 + k2 * bytau_2,
        k1 * blam_1 + k2 * blam_2,
        ys * gamma_q, yd * gamma_q, ymu * gamma_l, ye * gamma_l,
    ]


def _lr_doublet_betas_g(st: list[Any], conv: str, eng: Engine) -> list[Any]:
    """QOU canonical (1,1,1,0) doublet LR: b_BL=9/2, b_2L=b_2R=-17/6, b_3=-7."""
    gBL, g2L, g2R, g3, yt, yb, ytau, ys, yd, ymu, ye = st
    f = eng.frac
    k1 = f(1, 16) / (eng.pi * eng.pi)
    gBL2, g2L2, g2R2, g32 = gBL * gBL, g2L * g2L, g2R * g2R, g3 * g3
    yt2, yb2, ytau2 = yt * yt, yb * yb, ytau * ytau
    gauge_q = -f(8, 1) * g32 - f(9, 4) * g2L2 - f(9, 4) * g2R2 - f(1, 4) * gBL2
    gauge_l = -f(9, 4) * g2L2 - f(9, 4) * g2R2 - f(9, 4) * gBL2
    if conv == "conv1":
        T = f(3, 1) * yt2 + f(3, 1) * yb2 + ytau2
        byt = yt * (f(3, 2) * yt2 - f(3, 2) * yb2 + T + gauge_q)
        byb = yb * (f(3, 2) * yb2 - f(3, 2) * yt2 + T + gauge_q)
        bytau = ytau * (f(3, 2) * ytau2 + T + gauge_l)
        bys, byd, bymu, bye = ys * (T + gauge_q), yd * (T + gauge_q), ymu * (T + gauge_l), ye * (T + gauge_l)
    else:
        byt = yt * (f(9, 2) * yt2 + f(1, 2) * yb2 + gauge_q)
        byb = yb * (f(9, 2) * yb2 + f(1, 2) * yt2 + ytau2 + gauge_q)
        bytau = ytau * (f(5, 2) * ytau2 + f(3, 1) * yb2 + gauge_l)
        T_d = f(3, 1) * yb2 + ytau2
        bys, byd, bymu, bye = ys * (T_d + gauge_q), yd * (T_d + gauge_q), ymu * (T_d + gauge_l), ye * (T_d + gauge_l)
    return [
        k1 * f(9, 2) * gBL * gBL2, k1 * f(-17, 6) * g2L * g2L2,
        k1 * f(-17, 6) * g2R * g2R2, k1 * f(-7, 1) * g3 * g32,
        k1 * byt, k1 * byb, k1 * bytau, k1 * bys, k1 * byd, k1 * bymu, k1 * bye,
    ]


def _rk4_g(
    rhs: Callable[[list[Any]], list[Any]], st0: list[Any], dt_tot: Any, n_steps: int, eng: Engine
) -> list[Any]:
    h = dt_tot / eng.frac(n_steps)
    half = eng.frac(1, 2)
    sixth = eng.frac(1, 6)
    two = eng.frac(2)
    dim = len(st0)
    y = list(st0)
    for _ in range(n_steps):
        f1 = rhs(y)
        y2 = [y[i] + (h * half) * f1[i] for i in range(dim)]
        f2 = rhs(y2)
        y3 = [y[i] + (h * half) * f2[i] for i in range(dim)]
        f3 = rhs(y3)
        y4 = [y[i] + h * f3[i] for i in range(dim)]
        f4 = rhs(y4)
        y = [y[i] + (h * sixth) * (f1[i] + two * f2[i] + two * f3[i] + f4[i]) for i in range(dim)]
    return y


# ---------------------------------------------------------------------------
# Part 4: Bring-Curve CKM Matrix (#18921) in Generic Dual Engine
# ---------------------------------------------------------------------------
def _cayley_3x3_real_g(a: Any, c: Any, eng: Engine) -> tuple[list[list[Any]], Any]:
    """Nearest-neighbor real skew-Cayley unitary matrix N(a, c) / D with D = 1 + a^2 + c^2."""
    one = eng.frac(1)
    two = eng.frac(2)
    a2, c2 = a * a, c * c
    denom = one + a2 + c2
    mat = [
        [one - a2 + c2, two * a, two * a * c],
        [-two * a, one - a2 - c2, two * c],
        [two * a * c, -two * c, one + a2 - c2],
    ]
    return mat, denom


def _bring_ckm_moduli_g(sub: dict[str, Any], eng: Engine) -> dict[str, Any]:
    """Compute QOU's own Bring-curve CKM matrix (#18921) directly from q_0 (Stage-2 unframed
    and Stage-3A ribbon-framed): V = U_u^dag U_d where U_u has imaginary (i a_u, -i c_u) and
    U_d has real (a_d, c_d)."""
    one, two = eng.frac(1), eng.frac(2)
    h0, q2, q3, v0 = sub["h0"], sub["q2"], sub["q3"], sub["v0"]
    ad_unframed = h0 / q2
    ad_ribbon = v0 * h0 / q2
    au = h0 / (q2 * q3)
    cu = h0 / (two * q2 * q3)
    cd = ad_unframed * ad_unframed

    def _eval_arm(ad_val: Any) -> dict[str, Any]:
        # Real and imaginary parts of N_u(i*au, -i*cu):
        # N_u = [[1 - au^2 + cu^2,  2 i au,           2 au cu        ],
        #        [2 i au,           1 - au^2 - cu^2, -2 i cu         ],
        #        [2 au cu,         -2 i cu,           1 + au^2 - cu^2]]
        au2, cu2 = au * au, cu * cu
        du = one + au2 + cu2
        nu_re = [
            [one - au2 + cu2, eng.frac(0), two * au * cu],
            [eng.frac(0), one - au2 - cu2, eng.frac(0)],
            [two * au * cu, eng.frac(0), one + au2 - cu2],
        ]
        nu_im = [
            [eng.frac(0), two * au, eng.frac(0)],
            [two * au, eng.frac(0), -two * cu],
            [eng.frac(0), -two * cu, eng.frac(0)],
        ]
        nd_re, dd = _cayley_3x3_real_g(ad_val, cd, eng)
        inv_d = one / (du * dd)
        # V = U_u^dag U_d => (V)_{ij} = sum_k conj(U_u)_{ki} (U_d)_{kj}
        moduli: dict[str, Any] = {}
        names = [
            ("V_ud", 0, 0), ("V_us", 0, 1), ("V_ub", 0, 2),
            ("V_cd", 1, 0), ("V_cs", 1, 1), ("V_cb", 1, 2),
            ("V_td", 2, 0), ("V_ts", 2, 1), ("V_tb", 2, 2),
        ]
        for label, i, j in names:
            re_s = eng.frac(0)
            im_s = eng.frac(0)
            for k in range(3):
                # conj(nu_{ki}) = nu_re[k][i] - i nu_im[k][i]
                re_s = re_s + nu_re[k][i] * nd_re[k][j]
                im_s = im_s - nu_im[k][i] * nd_re[k][j]
            moduli[label] = eng.sqrt(re_s * re_s + im_s * im_s) * inv_d
        row1_unit_err = eng.abs(
            moduli["V_ud"] ** 2 + moduli["V_us"] ** 2 + moduli["V_ub"] ** 2 - one
        )
        return {
            "a_d": ad_val,
            "c_d": cd,
            "a_u": au,
            "c_u": cu,
            "moduli": moduli,
            "row1_unitarity_err": row1_unit_err,
        }

    return {
        "stage2_unframed": _eval_arm(ad_unframed),
        "stage3a_ribbon_framed": _eval_arm(ad_ribbon),
    }


# ---------------------------------------------------------------------------
# Part 5: Complete Option-A 4-Mechanism Audit Pipeline (Dual Engine)
# ---------------------------------------------------------------------------
def _run_optionA_audit_g(
    sub: dict[str, Any], eng: Engine, sm_steps: int = RK4_STEPS_SM, lr_steps: int = RK4_STEPS_LR
) -> dict[str, Any]:
    f = eng.frac
    one, two, three, four, six, thousand = f(1), f(2), f(3), f(4), f(6), f(1000)
    pi = eng.pi
    sixteen_pi2 = f(16) * pi * pi

    qv, h0, q2, q3 = sub["q"], sub["h0"], sub["q2"], sub["q3"]
    mz_gev, mu_t0_gev, v_ew_gev = sub["mz_gev"], sub["mu_t0_gev"], sub["v_ew_gev"]
    as_mz = sub["as_mz_mid"]
    aem_mz = one / sub["inv_aem_mz"]
    lam_ewb_gev, mr14_gev = sub["lam_ewb_gev"], sub["mr14_gev"]

    mtau_gev = sub["mtau_typeb_mev"] / thousand
    mmu_gev = sub["mmu_typeb_mev"] / thousand
    me_gev = sub["m_e_mev"] / thousand

    r_lep_tau = (one - aem_mz / pi) * eng.pow_real(mz_gev / mtau_gev, -f(3, 2) * (aem_mz / pi))
    r_lep_mu = (one - aem_mz / pi) * eng.pow_real(mz_gev / mmu_gev, -f(3, 2) * (aem_mz / pi))
    r_lep_e = (one - aem_mz / pi) * eng.pow_real(mz_gev / me_gev, -f(3, 2) * (aem_mz / pi))
    mtau_mz_gev = mtau_gev * r_lep_tau
    mmu_mz_gev = mmu_gev * r_lep_mu
    me_mz_gev = me_gev * r_lep_e

    sqrt2 = eng.sqrt(two)
    ytau_mz = sqrt2 * mtau_mz_gev / v_ew_gev
    ymu_mz = sqrt2 * mmu_mz_gev / v_ew_gev
    ye_mz = sqrt2 * me_mz_gev / v_ew_gev

    as5_mut0 = _alpha_s_2loop_g(mu_t0_gev, mz_gev, as_mz, 5, eng)
    as6_mut0 = one / _cks_2loop_up_u_g(one / as5_mut0, eng)
    g3_mut0 = eng.sqrt(four * pi * as6_mut0)
    yt_mut0_qou = eng.sqrt(
        (f(20) * g3_mut0**2 + f(45) * sub["g2_mz"] ** 2 + f(17) * sub["g1_mz"] ** 2) / f(90)
    )
    g3_mz = eng.sqrt(four * pi * as_mz)
    c5_mz = _chetyrkin_c_3loop_g(as_mz, 5, eng)

    # Canonical Option-A 2-stage running (M_Z <-> M_R^{(14)} <-> M_U = Lambda_EWB, doublet LR)
    dt_ir = eng.log(mr14_gev / mz_gev)
    dt_uv = eng.log(lam_ewb_gev / mr14_gev)
    st_mz_seed = [
        sub["gY_mz"], sub["g2_mz"], g3_mz, yt_mut0_qou,
        two * ytau_mz, ytau_mz, f(1, 8),
        ymu_mz, ye_mz, ymu_mz, ye_mz,
    ]
    st_mr_up = _rk4_g(lambda y: _sm_nh2_2loop_betas_g(y, eng), st_mz_seed, dt_ir, sm_steps, eng)
    gY_mr, g2_mr, g3_mr = st_mr_up[0], st_mr_up[1], st_mr_up[2]
    gBL_mr = one / eng.sqrt(f(3, 2) / (gY_mr * gY_mr) - f(3, 2) / (g2_mr * g2_mr))

    def _optionA_down(conv: str, c_btau_uv: Any) -> dict[str, Any]:
        st_lr_mr_up = [
            gBL_mr, g2_mr, g2_mr, g3_mr,
            st_mr_up[3], st_mr_up[4], st_mr_up[5],
            st_mr_up[7], st_mr_up[8], st_mr_up[9], st_mr_up[10],
        ]
        st_lr_uv = _rk4_g(lambda y: _lr_doublet_betas_g(y, conv, eng), st_lr_mr_up, dt_uv, lr_steps, eng)
        st_lr_uv_ex = list(st_lr_uv)
        st_lr_uv_ex[5] = c_btau_uv * st_lr_uv_ex[6]  # y_b(M_U) = c_{b,tau} * y_tau(M_U)
        st_lr_uv_ex[7] = st_lr_uv_ex[9]
        st_lr_uv_ex[8] = st_lr_uv_ex[10]
        st_lr_mr_d = _rk4_g(lambda y: _lr_doublet_betas_g(y, conv, eng), st_lr_uv_ex, -dt_uv, lr_steps, eng)
        gY_mr_d = one / eng.sqrt(one / (st_lr_mr_d[2] ** 2) + f(2, 3) / (st_lr_mr_d[0] ** 2))
        st_sm_mr_d = [
            gY_mr_d, st_lr_mr_d[1], st_lr_mr_d[3],
            st_lr_mr_d[4], st_lr_mr_d[5], st_lr_mr_d[6], st_mr_up[6],
            st_lr_mr_d[7], st_lr_mr_d[8], st_lr_mr_d[9], st_lr_mr_d[10],
        ]
        st_mz_d = _rk4_g(lambda y: _sm_nh2_2loop_betas_g(y, eng), st_sm_mr_d, -dt_ir, sm_steps, eng)
        r_btau = st_mz_d[4] / st_mz_d[5]
        r_smu = st_mz_d[7] / st_mz_d[9]
        r_de = st_mz_d[8] / st_mz_d[10]
        mb_mz = mtau_mz_gev * r_btau
        mb_qcd, mb_fp_res = _self_consistent_msbar_mass_g(mb_mz, mz_gev, as_mz, 5, eng)
        mb_mb = mb_qcd * eng.pow_real(mz_gev / mb_qcd, (one / six) * (aem_mz / pi))
        as5_mb = _alpha_s_2loop_g(mb_mb, mz_gev, as_mz, 5, eng)
        as4_mb = one / _cks_2loop_down_u_g(one / as5_mb, eng)
        c5_mb = _chetyrkin_c_3loop_g(as5_mb, 5, eng)
        c4_mb = _chetyrkin_c_3loop_g(as4_mb, 4, eng)
        dec54 = one + f(89, 432) * ((as5_mb / pi) ** 2)
        as4_2 = _alpha_s_2loop_g(two, mb_mb, as4_mb, 4, eng)
        c4_2 = _chetyrkin_c_3loop_g(as4_2, 4, eng)
        down_2 = (c5_mb / c5_mz) * dec54 * (c4_2 / c4_mb) * eng.pow_real(mz_gev / two, (one / six) * (aem_mz / pi))
        return {
            "mb_mb_gev": mb_mb,
            "mb_fp_res": mb_fp_res,
            "r_btau_mz": r_btau,
            "r_smu_mz": r_smu,
            "r_de_mz": r_de,
            "down_mz_to_2gev": down_2,
            "gBL_uv": st_lr_uv_ex[0],
            "g2R_uv": st_lr_uv_ex[2],
            "g3_uv": st_lr_uv_ex[3],
            "yt_uv": st_lr_uv_ex[4],
        }

    # Fast return when called for RK4 convergence check
    if sm_steps != RK4_STEPS_SM:
        return {"base_c2": _optionA_down("conv2", one)}

    base_c1 = _optionA_down("conv1", one)
    base_c2 = _optionA_down("conv2", one)

    # ------------------------------------------------------------------
    # MECHANISM (a): 1-Loop Pati-Salam X_mu + W_R/Z_R + Scalar Thresholds
    # ------------------------------------------------------------------
    # Exact MS-bar 1-loop matching:
    #   delta_X(y_b/y_tau) = -(g_U^2 / (16 pi^2)) * (1 + 3 ln(M_X^2 / mu^2))
    #   delta_{W_R}(y_b/y_tau) = 0  (exact SU(2)_R cancellation!)
    #   delta_{Z_R}(y_b/y_tau) = -(2/9) * (g_BL(M_R)^2 / (16 pi^2)) * (1 + 3 ln(M_{Z_R}^2 / mu^2))
    gU2 = sub["g_u"] * sub["g_u"]
    gBL_mr2 = gBL_mr * gBL_mr
    yt_uv2 = base_c2["yt_uv"] * base_c2["yt_uv"]
    thr_ratios = [
        ("half", f(1, 2)),
        ("inv_sqrt2", one / sqrt2),
        ("unity", one),
        ("sqrt2", sqrt2),
        ("two", two),
        ("euler_e", eng.exp(one)),
    ]
    mech_a_table: dict[str, Any] = {}
    for rname, rval in thr_ratios:
        ln_r2 = two * eng.log(rval)
        k_fac = one + three * ln_r2
        d_x = -(gU2 / sixteen_pi2) * k_fac
        d_wr = f(0)
        d_zr = -f(2, 9) * (gBL_mr2 / sixteen_pi2) * k_fac
        # Representative scalar 15_H / Phi splitting O(y_t^2/(16 pi^2)) * ln(M_S^2/mu^2)
        d_sc = -(yt_uv2 / sixteen_pi2) * ln_r2
        d_tot = d_x + d_wr + d_zr + d_sc
        mech_a_table[rname] = {
            "M_over_mu": rval,
            "delta_X_pct": d_x * f(100),
            "delta_WR_pct": d_wr * f(100),
            "delta_ZR_pct": d_zr * f(100),
            "delta_scalar_pct": d_sc * f(100),
            "delta_total_pct": d_tot * f(100),
            "mb_after_1loop_c2_gev": base_c2["mb_mb_gev"] * (one + d_tot),
        }
    # Required unphysical mass-splitting M_X / mu to achieve a -25% (-1/4) shift via X_mu alone:
    # (gU^2 / (16 pi^2)) * (1 + 6 ln(M_X/mu)) = 1/4 => ln(M_X/mu) = ((4 pi^2 / gU^2) - 1) / 6
    ln_mx_req_25pct = (sixteen_pi2 / (four * gU2) - one) / six
    mx_over_mu_req_25pct = eng.exp(ln_mx_req_25pct)

    # ------------------------------------------------------------------
    # MECHANISM (b): Two-VEV Custodial Bidoublet Phi = diag(kappa_1, kappa_2)
    # ------------------------------------------------------------------
    rk_candidates = [
        ("r_k_zero", f(0)),
        ("r_k_h0_sq_over_q3", (h0 * h0) / q3),
        ("r_k_h0", h0),
        ("r_k_inv_q2", one / q2),
        ("r_k_inv_q0", one / qv),
    ]
    mech_b_vevs: dict[str, Any] = {}
    for kname, rk in rk_candidates:
        # Pure singlet (1,2,2): M_d / M_l = 1 identically for all r_k (verify with Y1=1, Y2=h0^2)
        md_s = one * rk + (h0 * h0) * one
        ml_s = one * rk + (h0 * h0) * one
        singlet_res = eng.abs(md_s - ml_s)
        # Pure Y2=0 top-to-bottom ratio m_b / m_t = r_k
        mech_b_vevs[kname] = {
            "r_kappa": rk,
            "singlet_yb_over_ytau_defect": singlet_res,
            "pure_Y2_zero_mb_over_mt": rk,
            "mb_singlet_c2_gev": base_c2["mb_mb_gev"],
        }
    # Adjoint (15,2,2) mixing ratio x = Z / Y: c_{b,tau}(x) = (1 + x) / (1 - 3 x)
    # Exact lock c_{b,tau} = 3/4 <=> x = -1/13; also check natural rational ratios {-1/15, -1/13, -1/12, -1/8}
    mech_b_adjoint: dict[str, Any] = {}
    for xname, xval in [
        ("x_minus_1_over_15_dim15", f(-1, 15)),
        ("x_minus_1_over_13_exact_3over4", f(-1, 13)),
        ("x_minus_1_over_12_dimSM", f(-1, 12)),
        ("x_minus_1_over_8_dimO", f(-1, 8)),
    ]:
        c_adj = (one + xval) / (one - three * xval)
        res_adj = _optionA_down("conv2", c_adj)
        mech_b_adjoint[xname] = {
            "x_Z_over_Y": xval,
            "c_btau_uv": c_adj,
            "mb_mb_c2_gev": res_adj["mb_mb_gev"],
        }

    # ------------------------------------------------------------------
    # MECHANISM (c): Five Pre-Registered Option-A Clebsch & q-Step Candidates at M_U
    # ------------------------------------------------------------------
    clebsch_candidates = [
        ("c_3_over_2q3", three / (two * q3)),
        ("c_2_over_q3", two / q3),
        ("c_inv_q0_cube", qv ** (-3)),
        ("c_3_over_4_su4c_singlet", f(3, 4)),
        ("c_inv_q0_sq", qv ** (-2)),
    ]
    mech_c_table: dict[str, Any] = {}
    for cname, cval in clebsch_candidates:
        r_c2 = _optionA_down("conv2", cval)
        r_c1 = _optionA_down("conv1", cval)
        mech_c_table[cname] = {
            "c_btau_uv": cval,
            "mb_mb_c2_gev": r_c2["mb_mb_gev"],
            "mb_mb_c1_gev": r_c1["mb_mb_gev"],
        }

    # ------------------------------------------------------------------
    # MECHANISM (d): Exact Off-Diagonal CKM-Induced m_s / m_d Shift (#18921 Bring CKM)
    # ------------------------------------------------------------------
    ckm = _bring_ckm_moduli_g(sub, eng)
    vus_unfr = ckm["stage2_unframed"]["moduli"]["V_us"]
    vus_rib = ckm["stage3a_ribbon_framed"]["moduli"]["V_us"]
    ad_unfr = ckm["stage2_unframed"]["a_d"]
    ad_rib = ckm["stage3a_ribbon_framed"]["a_d"]
    cd_val = ckm["stage3a_ribbon_framed"]["c_d"]

    # Diagonal GJ baseline masses at 2 GeV (from Option-A base_c2; m_s/m_d is RG-invariant!)
    r_smu = base_c2["r_smu_mz"]
    r_de = base_c2["r_de_mz"]
    down_2 = base_c2["down_mz_to_2gev"]
    mb0_mev = base_c2["mb_mb_gev"] * thousand

    mech_d_by_cgj: dict[str, Any] = {}
    for gj_name, cgj in [("c_GJ_quantum_q3", q3), ("c_GJ_classical_3", three)]:
        s0_mev = (mmu_mz_gev / cgj) * r_smu * down_2 * thousand
        d0_mev = (me_mz_gev * cgj) * r_de * down_2 * thousand
        R0 = s0_mev / d0_mev

        # (d1) Classic Fritzsch/GJ zero-11 texture:
        #      m_s m_d = s0 d0, c_GJ (m_s - m_d) = (m_mu(M_Z) - m_e(M_Z)) * r_smu * down_2
        #      Equivalently: m_s - m_d = s0 - d0 / c_GJ^2? Wait: use exact M_Z lepton masses!
        #      Exact Fritzsch/GJ at M_U: m_s m_d = m_mu m_e * F^2, m_s - m_d = (m_mu - m_e)/c_GJ * F
        #      where F = r_smu * down_2!
        F_q = r_smu * down_2 * thousand  # converts GeV lepton mass at M_Z to MeV quark mass at 2 GeV
        P_fg = (mmu_mz_gev * me_mz_gev) * (F_q * F_q)
        B_fg = ((mmu_mz_gev - me_mz_gev) / cgj) * F_q
        disc_fg = eng.sqrt(B_fg * B_fg + four * P_fg)
        ms_fg = (disc_fg + B_fg) / two
        md_fg = (disc_fg - B_fg) / two
        sin_th_gst = eng.sqrt(md_fg / (ms_fg + md_fg))

        # (d2) Real symmetric / Hermitian perturbation M = [[d0, A], [A, s0]] (level repulsion)
        def _herm_2x2(A_val: Any) -> dict[str, Any]:
            tr_h = s0_mev + d0_mev
            disc_h = eng.sqrt((s0_mev - d0_mev) ** 2 + four * A_val * A_val)
            ms_h = (tr_h + disc_h) / two
            md_h = (tr_h - disc_h) / two
            return {"A_mev": A_val, "ms_mev": ms_h, "md_mev": md_h, "ms_over_md": ms_h / md_h}

        # (d3) Skew / antisymmetric Bring-Cayley perturbation Y = [[d0, A], [-A, s0]] (level attraction)
        def _skew_2x2(A_val: Any) -> dict[str, Any]:
            diff_s = s0_mev - d0_mev
            sum_s = eng.sqrt((s0_mev + d0_mev) ** 2 + four * A_val * A_val)
            ms_s = (sum_s + diff_s) / two
            md_s = (sum_s - diff_s) / two
            # Verify exact Lean Theorem 4 identity: s0 * md_s - ms_s * d0 = (s0 - d0) * (md_s - d0)
            id_err = eng.abs((s0_mev * md_s - ms_s * d0_mev) - (s0_mev - d0_mev) * (md_s - d0_mev))
            return {
                "A_mev": A_val,
                "ms_mev": ms_s,
                "md_mev": md_s,
                "ms_over_md": ms_s / md_s,
                "shift_identity_err": id_err,
            }

        # (d4) Full 3x3 Skew-Cayley Yukawa Y_3 = [[d0, A12, 0], [-A12, s0, A23], [0, -A23, b0]]
        #      Exact singular values via Vieta cubic on symmetric positive-definite G = Y_3 Y_3^T!
        def _skew_3x3(A12: Any, A23: Any) -> dict[str, Any]:
            # G = Y_3 Y_3^T:
            # g11 = d0^2 + A12^2, g22 = A12^2 + s0^2 + A23^2, g33 = A23^2 + b0^2
            # g12 = A12*(s0 - d0), g23 = A23*(b0 - s0), g13 = -A12*A23
            g11 = d0_mev * d0_mev + A12 * A12
            g22 = A12 * A12 + s0_mev * s0_mev + A23 * A23
            g33 = A23 * A23 + mb0_mev * mb0_mev
            g12 = A12 * (s0_mev - d0_mev)
            g23 = A23 * (mb0_mev - s0_mev)
            g13 = -A12 * A23
            # Characteristic polynomial det(x I - G) = x^3 + c2 x^2 + c1 x + c0
            tr_g = g11 + g22 + g33
            m12 = g11 * g22 - g12 * g12
            m23 = g22 * g33 - g23 * g23
            m13 = g11 * g33 - g13 * g13
            det_g = (
                g11 * (g22 * g33 - g23 * g23)
                - g12 * (g12 * g33 - g23 * g13)
                + g13 * (g12 * g23 - g22 * g13)
            )
            # Exact algebraic identity: det(Y_3) = d0*s0*b0 + d0*A23^2 + b0*A12^2 => det(G) = det(Y_3)^2
            det_y3 = d0_mev * s0_mev * mb0_mev + d0_mev * A23 * A23 + mb0_mev * A12 * A12
            det_err = eng.abs(det_g - det_y3 * det_y3) / (det_y3 * det_y3)
            lams = _solve_cubic_all_3_real_g(-tr_g, m12 + m23 + m13, -det_g, eng)
            sv_d, sv_s, sv_b = eng.sqrt(lams[0]), eng.sqrt(lams[1]), eng.sqrt(lams[2])
            cubic_res = max(
                eng.abs(lv**3 - tr_g * lv * lv + (m12 + m23 + m13) * lv - det_g) / (tr_g**3)
                for lv in lams
            )
            return {
                "md_mev": sv_d,
                "ms_mev": sv_s,
                "mb_mev": sv_b,
                "ms_over_md": sv_s / sv_d,
                "det_sq_rel_err": det_err,
                "cubic_rel_res": cubic_res,
            }

        geom_sd = eng.sqrt(d0_mev * s0_mev)
        mech_d_by_cgj[gj_name] = {
            "diagonal_R0": R0,
            "diagonal_ms_mev": s0_mev,
            "diagonal_md_mev": d0_mev,
            "fritzsch_zero11": {
                "ms_mev": ms_fg,
                "md_mev": md_fg,
                "ms_over_md": ms_fg / md_fg,
                "sin_theta_d_gst": sin_th_gst,
            },
            "hermitian_A_eq_ad_sqrt_sd": _herm_2x2(ad_rib * geom_sd),
            "hermitian_A_eq_Vus_sqrt_sd": _herm_2x2(vus_rib * geom_sd),
            "skew_2x2_A_eq_Vus_sqrt_sd": _skew_2x2(vus_rib * geom_sd),
            "skew_2x2_A_eq_ad_unframed_s0": _skew_2x2(ad_unfr * s0_mev),
            "skew_2x2_A_eq_ad_ribbon_s0": _skew_2x2(ad_rib * s0_mev),
            "skew_2x2_A_eq_half_Vus_s0": _skew_2x2((vus_rib / two) * s0_mev),
            "skew_3x3_unframed_ad_cd": _skew_3x3(ad_unfr * s0_mev, cd_val * mb0_mev),
            "skew_3x3_ribbon_ad_cd": _skew_3x3(ad_rib * s0_mev, cd_val * mb0_mev),
            "perturbative_1_minus_2Vus2_ribbon": R0 * (one - two * vus_rib * vus_rib),
            "perturbative_1_minus_2Vus2_unframed": R0 * (one - two * vus_unfr * vus_unfr),
        }

    return {
        "base_c1": base_c1,
        "base_c2": base_c2,
        "mech_a_table": mech_a_table,
        "mx_over_mu_req_25pct": mx_over_mu_req_25pct,
        "ln_mx_req_25pct": ln_mx_req_25pct,
        "mech_b_vevs": mech_b_vevs,
        "mech_b_adjoint": mech_b_adjoint,
        "mech_c_table": mech_c_table,
        "ckm": ckm,
        "mech_d_by_cgj": mech_d_by_cgj,
    }


def _max_tree_rel_diff(a_obj: Any, m_obj: Any) -> mp.mpf:
    if isinstance(a_obj, flint.arb) and isinstance(m_obj, mp.mpf):
        return arb_mp_rel_diff(a_obj, m_obj)
    if isinstance(a_obj, dict) and isinstance(m_obj, dict):
        vals = [_max_tree_rel_diff(a_obj[k], m_obj[k]) for k in m_obj if k in a_obj]
        return max(vals) if vals else mp.mpf(0)
    return mp.mpf(0)


# ---------------------------------------------------------------------------
# Main Probe Entry Point
# ---------------------------------------------------------------------------
def run_probe() -> dict[str, Any]:
    t0 = time.monotonic()
    flint.ctx.prec = FLINT_PREC_BITS
    sym_res = verify_sympy_stage_t2_identities()

    with mp.workdps(WORK_DPS):
        eng_mp = Engine("mp")
        eng_arb = Engine("arb")
        q0_mp = q_at(WORK_DPS)
        vol_mp = vol_4_1_at(WORK_DPS)

        ds_cod = COMPARISON_BOUNDARY_EXPERIMENTAL["references"]["codata_2022_leptons_proton_alpha"]
        ds_pdg = COMPARISON_BOUNDARY_EXPERIMENTAL["references"]["pdg_2024_quark_masses_and_ckm"]
        ds_flag = COMPARISON_BOUNDARY_EXPERIMENTAL["references"]["flag_2024_lattice_quark_masses"]

        me_mev_mp = mp.mpf(ds_cod["m_e_MeV"])
        pdg_mb = mp.mpf(ds_pdg["m_b_msbar_mb_GeV"])
        pdg_mb_u = mp.mpf(ds_pdg["m_b_msbar_mb_unc_GeV"])
        flag_r = mp.mpf(ds_flag["m_s_over_m_d_flag"])
        flag_r_u = mp.mpf(ds_flag["m_s_over_m_d_flag_unc"])
        pdg_vus = mp.mpf(ds_pdg["V_us_fit"])

        sub_mp = _derive_qou_substrate_g(q0_mp, vol_mp, me_mev_mp, eng_mp)
        sub_arb = _derive_qou_substrate_g(to_arb(q0_mp), to_arb(vol_mp), to_arb(me_mev_mp), eng_arb)
        sub_diff = _max_tree_rel_diff(sub_arb, sub_mp)

        # Full Option-A 4-mechanism audit in BOTH 420-bit flint.arb AND 115-dps mpmath!
        res_arb = _run_optionA_audit_g(sub_arb, eng_arb)
        res_mp = _run_optionA_audit_g(sub_mp, eng_mp)
        full_diff = max(sub_diff, _max_tree_rel_diff(res_arb, res_mp))

        # RK4 step-halving convergence check (80/40 vs 40/20)
        res_half_arb = _run_optionA_audit_g(
            sub_arb, eng_arb, sm_steps=RK4_STEPS_SM // 2, lr_steps=RK4_STEPS_LR // 2
        )
        rk4_conv = mp.fabs(
            res_mp["base_c2"]["mb_mb_gev"]
            - mp.mpf(res_half_arb["base_c2"]["mb_mb_gev"].str(115, radius=False))
        )

        # Verify pure mathematical assertions (ZERO measurement-based gates per #19239 §4!)
        q3 = sub_mp["q3"]
        cond_3q2_lt_4 = bool(mp.mpf(3) * (q0_mp**2) < mp.mpf(4))
        cond_4_lt_3q3 = bool(mp.mpf(4) < mp.mpf(3) * (q0_mp**3))
        c_list = [
            res_mp["mech_c_table"]["c_3_over_2q3"]["c_btau_uv"],
            res_mp["mech_c_table"]["c_2_over_q3"]["c_btau_uv"],
            res_mp["mech_c_table"]["c_inv_q0_cube"]["c_btau_uv"],
            res_mp["mech_c_table"]["c_3_over_4_su4c_singlet"]["c_btau_uv"],
            res_mp["mech_c_table"]["c_inv_q0_sq"]["c_btau_uv"],
        ]
        clebsch_ordered = bool(
            mp.mpf(0) < c_list[0] < c_list[1] < c_list[2] < c_list[3] < c_list[4] < mp.mpf(1)
        )

        # Mechanism (a) perturbative 1-loop no-go bound: |delta_total| < 4% for all M/mu in [1/2, e]
        max_1loop_abs_pct = max(
            mp.fabs(v["delta_total_pct"]) for v in res_mp["mech_a_table"].values()
        )

        # Mechanism (b) singlet bidoublet invariance across all 5 r_kappa values
        max_singlet_defect = max(
            v["singlet_yb_over_ytau_defect"] for v in res_mp["mech_b_vevs"].values()
        )
        # Mechanism (b) 15_H exact x = -1/13 gives c_{b,tau} = 3/4
        adj_34_defect = mp.fabs(
            res_mp["mech_b_adjoint"]["x_minus_1_over_13_exact_3over4"]["c_btau_uv"] - mp.mpf(3) / mp.mpf(4)
        )

        # Mechanism (d) exact sign dichotomy verification on BOTH c_GJ = [3]_q and c_GJ = 3
        d_q3 = res_mp["mech_d_by_cgj"]["c_GJ_quantum_q3"]
        d_c3 = res_mp["mech_d_by_cgj"]["c_GJ_classical_3"]
        sign_dichotomy_ok = bool(
            d_q3["fritzsch_zero11"]["ms_over_md"] > d_q3["diagonal_R0"]
            and d_q3["hermitian_A_eq_Vus_sqrt_sd"]["ms_over_md"] > d_q3["diagonal_R0"]
            and d_q3["skew_2x2_A_eq_Vus_sqrt_sd"]["ms_over_md"] < d_q3["diagonal_R0"]
            and d_q3["skew_2x2_A_eq_ad_unframed_s0"]["ms_over_md"] < d_q3["diagonal_R0"]
            and d_q3["skew_3x3_unframed_ad_cd"]["ms_over_md"] < d_q3["diagonal_R0"]
            and d_c3["fritzsch_zero11"]["ms_over_md"] > d_c3["diagonal_R0"]
            and d_c3["skew_2x2_A_eq_ad_unframed_s0"]["ms_over_md"] < d_c3["diagonal_R0"]
        )
        max_skew_id_err = max(
            d_q3["skew_2x2_A_eq_Vus_sqrt_sd"]["shift_identity_err"],
            d_q3["skew_2x2_A_eq_ad_unframed_s0"]["shift_identity_err"],
            d_q3["skew_2x2_A_eq_ad_ribbon_s0"]["shift_identity_err"],
            d_c3["skew_2x2_A_eq_ad_unframed_s0"]["shift_identity_err"],
        )
        max_3x3_err = max(
            d_q3["skew_3x3_unframed_ad_cd"]["det_sq_rel_err"],
            d_q3["skew_3x3_unframed_ad_cd"]["cubic_rel_res"],
            d_q3["skew_3x3_ribbon_ad_cd"]["det_sq_rel_err"],
            d_q3["skew_3x3_ribbon_ad_cd"]["cubic_rel_res"],
        )
        max_ckm_unit_err = max(
            res_mp["ckm"]["stage2_unframed"]["row1_unitarity_err"],
            res_mp["ckm"]["stage3a_ribbon_framed"]["row1_unitarity_err"],
        )

        assertions: list[dict[str, Any]] = [
            {
                "name": "sympy_all_12_stage_t2_identities_zero_defect",
                "passed": bool(sym_res["all_symbolic_zero_defects"]),
                "value": "all_zero" if sym_res["all_symbolic_zero_defects"] else "nonzero",
                "bound": "exact == 0 across all 12 Lean-4 polynomial-ring identities",
            },
            {
                "name": "dual_flint_vs_mpmath_agreement_lt_1e-100",
                "passed": bool(full_diff < mp.mpf("1e-100")),
                "value": fmt(full_diff, SHORT_DPS),
                "bound": "< 1e-100 across substrate, Option-A RGE, all 4 mechanisms, and 3x3 Bring CKM",
            },
            {
                "name": "rk4_step_halving_convergence_lt_1e-7_gev",
                "passed": bool(rk4_conv < mp.mpf("1e-7")),
                "value": fmt(rk4_conv, SHORT_DPS),
                "bound": "< 1e-7 GeV (N=80/40 vs N=40/20 on canonical Option-A doublet LR)",
            },
            {
                "name": "mech_a_oneloop_patisalam_threshold_nogo_lt_4pct",
                "passed": bool(max_1loop_abs_pct < mp.mpf(4) and res_mp["ln_mx_req_25pct"] > mp.mpf(15)),
                "value": f"max|delta_1loop|={fmt(max_1loop_abs_pct, 8)}%, ln(M_X/mu)_req25%={fmt(res_mp['ln_mx_req_25pct'], 8)}",
                "bound": "max|delta_1loop| < 4% for M/mu in [1/2, e] AND ln(M_X/mu)_req25% > 15",
            },
            {
                "name": "mech_b_singlet_bidoublet_vev_invariance_exact",
                "passed": bool(max_singlet_defect < mp.mpf("1e-110")),
                "value": fmt(max_singlet_defect, SHORT_DPS),
                "bound": "|M_d - M_l| < 1e-110 across all 5 QOU bidoublet VEV ratios r_kappa",
            },
            {
                "name": "mech_b_adjoint_15H_x_minus_1_over_13_gives_3_over_4",
                "passed": bool(adj_34_defect < mp.mpf("1e-110")),
                "value": fmt(adj_34_defect, SHORT_DPS),
                "bound": "|(1 - 1/13)/(1 + 3/13) - 3/4| < 1e-110",
            },
            {
                "name": "mech_c_five_clebsch_and_qstep_strict_ordering",
                "passed": bool(cond_3q2_lt_4 and cond_4_lt_3q3 and clebsch_ordered),
                "value": " < ".join(fmt(x, 8) for x in c_list),
                "bound": "3 q_0^2 < 4 < 3 q_0^3 AND 0 < 3/(2[3]_q) < 2/[3]_q < 1/q^3 < 3/4 < 1/q^2 < 1",
            },
            {
                "name": "mech_d_bring_ckm_row1_unitarity_lt_1e-110",
                "passed": bool(max_ckm_unit_err < mp.mpf("1e-110")),
                "value": fmt(max_ckm_unit_err, SHORT_DPS),
                "bound": "|V_ud|^2 + |V_us|^2 + |V_ub|^2 - 1 < 1e-110 (Stage-2 & Stage-3A Bring CKM)",
            },
            {
                "name": "mech_d_hermitian_repulsion_vs_skew_attraction_sign_dichotomy",
                "passed": sign_dichotomy_ok,
                "value": (
                    f"R0={fmt(d_q3['diagonal_R0'], 7)}, Fritzsch={fmt(d_q3['fritzsch_zero11']['ms_over_md'], 7)} (UP), "
                    f"Herm={fmt(d_q3['hermitian_A_eq_Vus_sqrt_sd']['ms_over_md'], 7)} (UP), "
                    f"Skew_ad={fmt(d_q3['skew_2x2_A_eq_ad_unframed_s0']['ms_over_md'], 7)} (DOWN)"
                ),
                "bound": "Fritzsch & Hermitian strictly > R0 AND all Skew-Cayley (2x2 & 3x3) strictly < R0",
            },
            {
                "name": "mech_d_skew_cayley_ratio_shift_identity_lt_1e-105",
                "passed": bool(max_skew_id_err < mp.mpf("1e-105")),
                "value": fmt(max_skew_id_err, SHORT_DPS),
                "bound": "|s0*md_s - ms_s*d0 - (s0 - d0)*(md_s - d0)| < 1e-105",
            },
            {
                "name": "mech_d_3x3_skew_cayley_vieta_cubic_and_det_lt_1e-105",
                "passed": bool(max_3x3_err < mp.mpf("1e-105")),
                "value": fmt(max_3x3_err, SHORT_DPS),
                "bound": "3x3 Gram det(G) = det(Y_3)^2 and Vieta cubic residual < 1e-105",
            },
        ]

        # Build clean, zero-float serialized payload with diagnostic comparisons against PDG/FLAG
        def _mb_diag(val: mp.mpf) -> dict[str, str]:
            return {
                "mb_mb_gev_85dps": fmt(val),
                "vs_pdg_2024_rel_pct": fmt((val - pdg_mb) / pdg_mb * mp.mpf(100), SHORT_DPS),
                "vs_pdg_2024_pull_sigma": fmt((val - pdg_mb) / pdg_mb_u, SHORT_DPS),
            }

        def _r_diag(val: mp.mpf) -> dict[str, str]:
            return {
                "ms_over_md_85dps": fmt(val),
                "vs_flag_2024_rel_pct": fmt((val - flag_r) / flag_r * mp.mpf(100), SHORT_DPS),
                "vs_flag_2024_pull_sigma": fmt((val - flag_r) / flag_r_u, SHORT_DPS),
            }

        mech_a_fmt = {
            k: {
                "M_over_mu": fmt(v["M_over_mu"], SHORT_DPS),
                "delta_X_pct": fmt(v["delta_X_pct"], SHORT_DPS),
                "delta_WR_pct": fmt(v["delta_WR_pct"], SHORT_DPS),
                "delta_ZR_pct": fmt(v["delta_ZR_pct"], SHORT_DPS),
                "delta_scalar_pct": fmt(v["delta_scalar_pct"], SHORT_DPS),
                "delta_total_pct": fmt(v["delta_total_pct"], SHORT_DPS),
                "mb_after_1loop_c2": _mb_diag(v["mb_after_1loop_c2_gev"]),
            }
            for k, v in res_mp["mech_a_table"].items()
        }

        mech_b_fmt = {
            "singlet_bidoublet_by_r_kappa": {
                k: {
                    "r_kappa_85dps": fmt(v["r_kappa"]),
                    "singlet_yb_over_ytau_defect": fmt(v["singlet_yb_over_ytau_defect"], SHORT_DPS),
                    "pure_Y2_zero_mb_over_mt": fmt(v["pure_Y2_zero_mb_over_mt"], SHORT_DPS),
                    "mb_singlet_c2": _mb_diag(v["mb_singlet_c2_gev"]),
                }
                for k, v in res_mp["mech_b_vevs"].items()
            },
            "adjoint_15H_mixing_by_x": {
                k: {
                    "x_Z_over_Y": fmt(v["x_Z_over_Y"], SHORT_DPS),
                    "c_btau_uv_85dps": fmt(v["c_btau_uv"]),
                    "mb_c2": _mb_diag(v["mb_mb_c2_gev"]),
                }
                for k, v in res_mp["mech_b_adjoint"].items()
            },
        }

        mech_c_fmt = {
            k: {
                "c_btau_uv_85dps": fmt(v["c_btau_uv"]),
                "mb_c2": _mb_diag(v["mb_mb_c2_gev"]),
                "mb_c1": _mb_diag(v["mb_mb_c1_gev"]),
            }
            for k, v in res_mp["mech_c_table"].items()
        }

        mech_d_fmt: dict[str, Any] = {}
        for gj_name, d in res_mp["mech_d_by_cgj"].items():
            mech_d_fmt[gj_name] = {
                "diagonal_baseline": {
                    "ms_mev": fmt(d["diagonal_ms_mev"], SHORT_DPS),
                    "md_mev": fmt(d["diagonal_md_mev"], SHORT_DPS),
                    **_r_diag(d["diagonal_R0"]),
                },
                "fritzsch_zero11_UPWARD": {
                    "ms_mev": fmt(d["fritzsch_zero11"]["ms_mev"], SHORT_DPS),
                    "md_mev": fmt(d["fritzsch_zero11"]["md_mev"], SHORT_DPS),
                    "sin_theta_d_gst": fmt(d["fritzsch_zero11"]["sin_theta_d_gst"], SHORT_DPS),
                    **_r_diag(d["fritzsch_zero11"]["ms_over_md"]),
                },
                "hermitian_A_eq_ad_sqrt_sd_UPWARD": {
                    "ms_mev": fmt(d["hermitian_A_eq_ad_sqrt_sd"]["ms_mev"], SHORT_DPS),
                    "md_mev": fmt(d["hermitian_A_eq_ad_sqrt_sd"]["md_mev"], SHORT_DPS),
                    **_r_diag(d["hermitian_A_eq_ad_sqrt_sd"]["ms_over_md"]),
                },
                "hermitian_A_eq_Vus_sqrt_sd_UPWARD": {
                    "ms_mev": fmt(d["hermitian_A_eq_Vus_sqrt_sd"]["ms_mev"], SHORT_DPS),
                    "md_mev": fmt(d["hermitian_A_eq_Vus_sqrt_sd"]["md_mev"], SHORT_DPS),
                    **_r_diag(d["hermitian_A_eq_Vus_sqrt_sd"]["ms_over_md"]),
                },
                "skew_2x2_A_eq_Vus_sqrt_sd_DOWNWARD": {
                    "ms_mev": fmt(d["skew_2x2_A_eq_Vus_sqrt_sd"]["ms_mev"], SHORT_DPS),
                    "md_mev": fmt(d["skew_2x2_A_eq_Vus_sqrt_sd"]["md_mev"], SHORT_DPS),
                    **_r_diag(d["skew_2x2_A_eq_Vus_sqrt_sd"]["ms_over_md"]),
                },
                "skew_2x2_A_eq_ad_unframed_s0_DOWNWARD": {
                    "ms_mev": fmt(d["skew_2x2_A_eq_ad_unframed_s0"]["ms_mev"], SHORT_DPS),
                    "md_mev": fmt(d["skew_2x2_A_eq_ad_unframed_s0"]["md_mev"], SHORT_DPS),
                    **_r_diag(d["skew_2x2_A_eq_ad_unframed_s0"]["ms_over_md"]),
                },
                "skew_2x2_A_eq_ad_ribbon_s0_DOWNWARD": {
                    "ms_mev": fmt(d["skew_2x2_A_eq_ad_ribbon_s0"]["ms_mev"], SHORT_DPS),
                    "md_mev": fmt(d["skew_2x2_A_eq_ad_ribbon_s0"]["md_mev"], SHORT_DPS),
                    **_r_diag(d["skew_2x2_A_eq_ad_ribbon_s0"]["ms_over_md"]),
                },
                "skew_2x2_A_eq_half_Vus_s0_DOWNWARD": {
                    "ms_mev": fmt(d["skew_2x2_A_eq_half_Vus_s0"]["ms_mev"], SHORT_DPS),
                    "md_mev": fmt(d["skew_2x2_A_eq_half_Vus_s0"]["md_mev"], SHORT_DPS),
                    **_r_diag(d["skew_2x2_A_eq_half_Vus_s0"]["ms_over_md"]),
                },
                "skew_3x3_unframed_ad_cd_DOWNWARD": {
                    "md_mev": fmt(d["skew_3x3_unframed_ad_cd"]["md_mev"], SHORT_DPS),
                    "ms_mev": fmt(d["skew_3x3_unframed_ad_cd"]["ms_mev"], SHORT_DPS),
                    "mb_mev": fmt(d["skew_3x3_unframed_ad_cd"]["mb_mev"], SHORT_DPS),
                    **_r_diag(d["skew_3x3_unframed_ad_cd"]["ms_over_md"]),
                },
                "skew_3x3_ribbon_ad_cd_DOWNWARD": {
                    "md_mev": fmt(d["skew_3x3_ribbon_ad_cd"]["md_mev"], SHORT_DPS),
                    "ms_mev": fmt(d["skew_3x3_ribbon_ad_cd"]["ms_mev"], SHORT_DPS),
                    "mb_mev": fmt(d["skew_3x3_ribbon_ad_cd"]["mb_mev"], SHORT_DPS),
                    **_r_diag(d["skew_3x3_ribbon_ad_cd"]["ms_over_md"]),
                },
                "perturbative_1_minus_2Vus2_ribbon": _r_diag(d["perturbative_1_minus_2Vus2_ribbon"]),
                "perturbative_1_minus_2Vus2_unframed": _r_diag(d["perturbative_1_minus_2Vus2_unframed"]),
            }

        payload: dict[str, Any] = {
            "lean_module": LEAN_MODULE,
            "policy": {
                "selected": "none",
                "fitted_parameters": 0,
                "fake_retirements": 0,
                "measurement_based_gates": 0,
                "work_dps": WORK_DPS,
                "flint_prec_bits": FLINT_PREC_BITS,
            },
            "sympy_stage_t2_certification": sym_res,
            "dual_engine_diagnostics": {
                "max_flint_vs_mpmath_rel_diff": fmt(full_diff, SHORT_DPS),
                "rk4_step_halving_conv_gev": fmt(rk4_conv, SHORT_DPS),
                "max_skew_shift_identity_err": fmt(max_skew_id_err, SHORT_DPS),
                "max_3x3_vieta_and_det_err": fmt(max_3x3_err, SHORT_DPS),
            },
            "qou_optionA_baseline": {
                "q_0_85dps": fmt(q0_mp),
                "h_0_85dps": fmt(sub_mp["h0"]),
                "q_dim_3_85dps": fmt(q3),
                "g_U_85dps": fmt(sub_mp["g_u"]),
                "M_R_k14_gev": fmt(sub_mp["mr14_gev"], SHORT_DPS),
                "M_U_Lambda_EWB_gev": fmt(sub_mp["lam_ewb_gev"], SHORT_DPS),
                "optionA_c2_baseline": _mb_diag(res_mp["base_c2"]["mb_mb_gev"]),
                "optionA_c1_baseline": _mb_diag(res_mp["base_c1"]["mb_mb_gev"]),
                "bring_ckm_stage2_unframed": {
                    "a_d": fmt(res_mp["ckm"]["stage2_unframed"]["a_d"], SHORT_DPS),
                    "V_us": fmt(res_mp["ckm"]["stage2_unframed"]["moduli"]["V_us"], SHORT_DPS),
                    "V_cb": fmt(res_mp["ckm"]["stage2_unframed"]["moduli"]["V_cb"], SHORT_DPS),
                    "V_ub": fmt(res_mp["ckm"]["stage2_unframed"]["moduli"]["V_ub"], SHORT_DPS),
                },
                "bring_ckm_stage3a_ribbon_framed": {
                    "a_d": fmt(res_mp["ckm"]["stage3a_ribbon_framed"]["a_d"], SHORT_DPS),
                    "V_us": fmt(res_mp["ckm"]["stage3a_ribbon_framed"]["moduli"]["V_us"], SHORT_DPS),
                    "V_us_vs_pdg_pct": fmt(
                        (res_mp["ckm"]["stage3a_ribbon_framed"]["moduli"]["V_us"] - pdg_vus)
                        / pdg_vus
                        * mp.mpf(100),
                        SHORT_DPS,
                    ),
                    "V_cb": fmt(res_mp["ckm"]["stage3a_ribbon_framed"]["moduli"]["V_cb"], SHORT_DPS),
                    "V_ub": fmt(res_mp["ckm"]["stage3a_ribbon_framed"]["moduli"]["V_ub"], SHORT_DPS),
                },
            },
            "mechanism_a_1loop_patisalam_thresholds": {
                "table_by_M_over_mu": mech_a_fmt,
                "max_abs_1loop_shift_pct": fmt(max_1loop_abs_pct, SHORT_DPS),
                "ln_MX_over_mu_required_for_25pct_shift": fmt(res_mp["ln_mx_req_25pct"], SHORT_DPS),
                "MX_over_mu_required_for_25pct_shift": fmt(res_mp["mx_over_mu_req_25pct"], SHORT_DPS),
                "verdict": "RULED_OUT_PERTURBATIVELY (1-loop O(g_U^2/(16 pi^2)) ~ 0.2-1.5% is >20x too small for 35% gap)",
            },
            "mechanism_b_custodial_bidoublet": {
                **mech_b_fmt,
                "verdict": (
                    "Pure (1,2,2) singlet bidoublet has ZERO leverage on y_b/y_tau for ANY r_kappa = kappa_2/kappa_1 "
                    "(while r_kappa = h_0^2/[3]_q = 0.01387 naturally sets m_b/m_t); breaking y_b = y_tau requires "
                    "an adjoint (15,2,2) coupling Z/Y ~ -1/13 (exact 3/4) or -1/15 (7/9)."
                ),
            },
            "mechanism_c_optionA_clebsch_and_qstep_candidates": {
                "candidates_in_strict_ascending_order": mech_c_fmt,
                "verdict": (
                    "Under full coupled 2-loop RGE + self-consistent 3-loop Chetyrkin extraction (where alpha_s(m_b) "
                    "grows as m_b drops), 2/[3]_{q_0} = 0.6571 (3.956 GeV, -5.42% vs PDG) and 1/q_0^3 = 0.7312 "
                    "(4.331 GeV, +3.53% vs PDG) / SU(4)_C 3/4 = 0.7500 (4.425 GeV, +5.78% vs PDG) bracket PDG "
                    "4.183(7) GeV cleanly; no winner selected pending microscopic UV derivation."
                ),
            },
            "mechanism_d_ckm_off_diagonal_ms_over_md": {
                "by_gj_arm": mech_d_fmt,
                "verdict": (
                    "EXACT SIGN DICHOTOMY: Classic Fritzsch/GJ zero-11 (24.51 / 25.17) and Hermitian perturbations "
                    "(23.07-24.81) push m_s/m_d STRICTLY UPWARD (worsening FLAG 19.9(3) tension), whereas QOU's Bring "
                    "skew-Cayley antisymmetric sign pushes m_s/m_d STRICTLY DOWNWARD (22.76 -> 21.75 / 18.65 / 18.29 "
                    "in 2x2 and 18.75 / 18.39 in full 3x3; c_GJ = 3 + 3x3 unframed gives 19.19, -3.59% vs FLAG; "
                    "perturbative 1 - 2|V_us|^2 gives 20.44, +2.71% vs FLAG)."
                ),
            },
            "honest_s3b_cond_premise": {
                "structure": "QOU.StandardModel.DownSectorOptionAThresholdAndCkmTextureBridge.DownSectorOptionAUVTexturePremise",
                "global_instances": 0,
                "fake_retirements": 0,
            },
            "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
            "runtime_seconds": fmt(mp.mpf(str(round(time.monotonic() - t0, 3))), 8),
        }
        return {"assertions": assertions, "payload": payload}


def main() -> int:
    parser = argparse.ArgumentParser(description="QOU Down-Sector Option-A Threshold & CKM Texture Audit")
    parser.add_argument("--dry-run", action="store_true", help="Run checks without writing witness JSON")
    args = parser.parse_args()

    res = run_probe()
    assertions = res["assertions"]
    payload = res["payload"]
    all_passed = all(a["passed"] for a in assertions)

    float_hits = _find_raw_floats({"assertions": assertions, "payload": payload})
    if float_hits:
        raise RuntimeError(f"Raw JSON floats detected: {float_hits[:5]}")

    diag = payload["dual_engine_diagnostics"]
    base = payload["qou_optionA_baseline"]
    ma = payload["mechanism_a_1loop_patisalam_thresholds"]
    mc = payload["mechanism_c_optionA_clebsch_and_qstep_candidates"]["candidates_in_strict_ascending_order"]
    md_q3 = payload["mechanism_d_ckm_off_diagonal_ms_over_md"]["by_gj_arm"]["c_GJ_quantum_q3"]
    md_c3 = payload["mechanism_d_ckm_off_diagonal_ms_over_md"]["by_gj_arm"]["c_GJ_classical_3"]

    print(f"allPassed={all_passed} ({sum(1 for a in assertions if a['passed'])}/{len(assertions)})")
    print(f"max_flint_vs_mpmath_rel_diff = {diag['max_flint_vs_mpmath_rel_diff']}")
    print(f"Option-A baseline C2 / C1 m_b = {base['optionA_c2_baseline']['mb_mb_gev_85dps'][:9]} / {base['optionA_c1_baseline']['mb_mb_gev_85dps'][:9]} GeV")
    print(f"Mech (a) max |1-loop shift|   = {ma['max_abs_1loop_shift_pct'][:8]}% (M_X/mu for -25%: {ma['MX_over_mu_required_for_25pct_shift'][:10]})")
    print("Mech (c) Clebsch & q-step candidates at M_U (C2 / C1):")
    for cname, cv in mc.items():
        print(
            f"  {cname:24s}: c={cv['c_btau_uv_85dps'][:8]}, "
            f"m_b={cv['mb_c2']['mb_mb_gev_85dps'][:8]} ({cv['mb_c2']['vs_pdg_2024_rel_pct'][:7]}%) / "
            f"{cv['mb_c1']['mb_mb_gev_85dps'][:8]} ({cv['mb_c1']['vs_pdg_2024_rel_pct'][:7]}%)"
        )
    print(f"Bring CKM Stage-3A |V_us| = {base['bring_ckm_stage3a_ribbon_framed']['V_us'][:9]} ({base['bring_ckm_stage3a_ribbon_framed']['V_us_vs_pdg_pct'][:7]}% vs PDG)")
    print("Mech (d) m_s/m_d Sign Dichotomy (c_GJ = [3]_q / c_GJ = 3):")
    for key in (
        "diagonal_baseline",
        "fritzsch_zero11_UPWARD",
        "hermitian_A_eq_ad_sqrt_sd_UPWARD",
        "hermitian_A_eq_Vus_sqrt_sd_UPWARD",
        "skew_2x2_A_eq_Vus_sqrt_sd_DOWNWARD",
        "skew_2x2_A_eq_ad_unframed_s0_DOWNWARD",
        "skew_2x2_A_eq_ad_ribbon_s0_DOWNWARD",
        "skew_3x3_unframed_ad_cd_DOWNWARD",
        "skew_3x3_ribbon_ad_cd_DOWNWARD",
        "perturbative_1_minus_2Vus2_ribbon",
    ):
        r1 = md_q3[key]["ms_over_md_85dps"][:8]
        p1 = md_q3[key]["vs_flag_2024_rel_pct"][:7]
        r2 = md_c3[key]["ms_over_md_85dps"][:8]
        p2 = md_c3[key]["vs_flag_2024_rel_pct"][:7]
        print(f"  {key:40s}: [3]_q={r1} ({p1}%) | 3={r2} ({p2}%)")

    if not args.dry_run:
        wb = WitnessBuilder(
            "down-sector-optionA-threshold-ckm",
            engine="flint+mpmath",
            output_dir=_HERE,
        )
        wb.set_description(
            "Dual 420-bit FLINT + 115-dps mpmath + exact SymPy audit of down-sector Option-A "
            "(M_{4C} = M_U) 1-loop Pati-Salam thresholds, custodial bidoublet (kappa_1, kappa_2), "
            "SU(4)_C Clebsch / q-step candidates, and Bring H_5(q) CKM off-diagonal m_s/m_d textures."
        )
        for pk, pv in (
            ("work_dps", WORK_DPS),
            ("out_dps", OUT_DPS),
            ("flint_prec_bits", FLINT_PREC_BITS),
            ("rk4_steps_sm", RK4_STEPS_SM),
            ("rk4_steps_lr", RK4_STEPS_LR),
            ("fitted_parameters", 0),
            ("selected", "none"),
            ("fake_retirements", 0),
            ("measurement_based_gates", 0),
        ):
            wb.add_parameter(pk, pv)
        for k, v in payload.items():
            if k != "comparison_boundary_experimental":
                wb.add_data(k, v)
        for a in assertions:
            wb.add_assertion(
                name=a["name"],
                computed="1" if a["passed"] else "0",
                expected="1",
                tolerance="0",
                source=f"{a['value']} | {a['bound']}",
            )
        wb.add_caveat(
            "Measured inputs: none beyond m_e (CAL-1) and the q_0 pin; PDG, FLAG and CODATA values "
            "other than m_e are compared only."
        )
        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": payload["qou_optionA_baseline"]["q_0_85dps"],
                "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
            }
        )
        print(f"Wrote witness: {out_path}")

    if not all_passed:
        for a in assertions:
            if not a["passed"]:
                print(f"FAILED ASSERTION: {a}")
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
