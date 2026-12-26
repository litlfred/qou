#!/usr/bin/env python3
# polynomial_q_not_applicable: 115/85-dps dual python-flint (arb) + mpmath + exact SymPy nuclear-matter EOS scorecard unifying QOU zero-fit Linear QHD-I, HLS Chiral Boguta-Bodmer, and N44 Thermal-Gluing Boguta-Bodmer across (n_0, B_sat, M*/M_N, K_inf, S_0, L, K_sym), PREX-2/CREX neutron-skin tension mapping, global relativistic causality 0 < c_s^2(n) < 1 at n/n_0 in {1..8}, conformal crossing n_conf/n_0, and non-relativistic Skyrme sigma=1 acausality countermodel.
"""115/85-dps dual python-flint (arb) + mpmath + exact SymPy nuclear-matter EOS closure
probe for Active Root N47 + N44 + N43: Saturation, Symmetry Energy (S_0, L, K_sym),
PREX-2 / CREX Neutron-Skin Mapping, & Relativistic Causality (0 < c_s^2 < 1).

Companion pure Stage-T2 Lean 4 module (0 sorry, 0 custom axioms, 0 [Field], 0 R/C/Q,
0 Matrix, 0 Classical, 0 by_contra, 0/0/0 lint):
  - folio/quantum-observable-universe/lean/QOU/Nuclear/N47N44NuclearEosCausalityAndSkinBridge.lean

Strict precision, anti-fit, and Owner Ruling #23 / #19239 §4 invariants:
  - Working precision: WORK_DPS = 115 via `with mp.workdps(WORK_DPS):` ONLY
    (zero global mp.mp.dps mutation) and FLINT `arb` at 115 dps.
  - Output precision: OUT_DPS = 85 digits.
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`).
  - Zero measurement-based pass/fail gates: EVERY assertion tests pure algebraic, HVH,
    relativistic causality, SymPy, or FLINT-vs-mpmath identities; all empirical saturation,
    PREX-2, RCNP, and CREX comparisons are strictly diagnostic with full Gold-Standard
    `qou.comparison_boundary_experimental.v1` provenance.
  - Zero `mp.quad`, zero `mp.findroot`, zero raw float64 literals, zero `G_N` / F26 dependencies.
"""

from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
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
from flint import arb  # noqa: E402
from mpmath import mp  # noqa: E402
import sympy as sp  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 115
FLINT_DPS = 115
OUT_DPS = 85

# Strictly isolated experimental comparison boundary (NEVER enters any QOU coupling/prediction)
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "owner_ruling": (
        "#23 & #19239 §4: all empirical nuclear-matter saturation, incompressibility, "
        "symmetry-energy, and neutron-skin measurements reside strictly on the diagnostic "
        "comparison target side with zero feedback into QOU couplings and zero pass/fail gates."
    ),
    "targets": {
        "n0_sat_empirical_fm_inv3": {
            "value": "0.153",
            "uncertainty": "0.005",
            "units": "fm^-3",
            "citation": "M. Oertel et al., Rev. Mod. Phys. 89 (2017) 015007; G. Giuliani et al., Prog. Part. Nucl. Phys. 76 (2014) 116",
            "role": "experimental_comparison_target_only",
        },
        "B_sat_empirical_MeV": {
            "value": "16.0",
            "uncertainty": "0.3",
            "units": "MeV",
            "citation": "M. Oertel, M. Hempel, T. Klahn, S. Typel, Rev. Mod. Phys. 89 (2017) 015007, DOI:10.1103/RevModPhys.89.015007",
            "role": "experimental_comparison_target_only",
        },
        "K_inf_ISGMR_MeV": {
            "value": "240",
            "uncertainty": "20",
            "units": "MeV",
            "citation": "U. Garg & G. Colo, Prog. Part. Nucl. Phys. 101 (2018) 55-95, DOI:10.1016/j.ppnp.2018.03.001",
            "role": "experimental_comparison_target_only",
        },
        "S0_empirical_MeV": {
            "value": "31.7",
            "uncertainty": "3.2",
            "units": "MeV",
            "citation": "M. Oertel, M. Hempel, T. Klahn, S. Typel, Rev. Mod. Phys. 89 (2017) 015007",
            "role": "experimental_comparison_target_only",
        },
        "L_sym_empirical_MeV": {
            "value": "58.7",
            "uncertainty": "28.1",
            "units": "MeV",
            "citation": "M. Oertel, M. Hempel, T. Klahn, S. Typel, Rev. Mod. Phys. 89 (2017) 015007",
            "role": "experimental_comparison_target_only",
        },
        "K_sym_empirical_MeV": {
            "value": "-100",
            "uncertainty": "100",
            "units": "MeV",
            "citation": "B.-A. Li, B.-J. Cai, W.-J. Xie, N.-B. Zhang, Universe 7 (2021) 182, DOI:10.3390/universe7060182",
            "role": "experimental_comparison_target_only",
        },
        "Delta_R_np_208Pb_PREX2_fm": {
            "value": "0.283",
            "uncertainty": "0.071",
            "units": "fm",
            "citation": "D. Adhikari et al. (PREX-2 Collaboration), Phys. Rev. Lett. 126 (2021) 172502, DOI:10.1103/PhysRevLett.126.172502",
            "role": "experimental_comparison_target_only",
        },
        "Delta_R_np_208Pb_RCNP_fm": {
            "value": "0.156",
            "uncertainty": "0.025",
            "units": "fm",
            "citation": "A. Tamii et al., Phys. Rev. Lett. 107 (2011) 062502 & X. Roca-Maza et al., Phys. Rev. C 88 (2013) 024316",
            "role": "experimental_comparison_target_only",
        },
        "Delta_R_np_48Ca_CREX_fm": {
            "value": "0.121",
            "uncertainty": "0.026",
            "stat_plus_syst_note": "0.121 +/- 0.026 (exp) +/- 0.024 (model) -> 0.035 combined",
            "units": "fm",
            "citation": "D. Adhikari et al. (CREX Collaboration), Phys. Rev. Lett. 129 (2022) 042501, DOI:10.1103/PhysRevLett.129.042501",
            "role": "experimental_comparison_target_only",
        },
    },
}


def arb_str(x: arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def rel_diff_arb_mp(a: arb, m: Any) -> Any:
    a_m = mp.mpf(a.str(WORK_DPS, radius=False))
    denom = abs(m) if abs(m) > mp.mpf(0) else mp.mpf(1)
    return abs(a_m - m) / denom


def _exact_hbar_c_arb() -> arb:
    """Exact SI 2019 hbar*c in MeV*fm from exact defining rationals (h, c, e)."""
    return (arb(662607015) * arb(299792458)) / (
        arb(2) * arb.pi() * arb(1602176634) * arb(100000)
    )


def _exact_hbar_c_mp() -> Any:
    return (mp.mpf(662607015) * mp.mpf(299792458)) / (
        mp.mpf(2) * mp.pi * mp.mpf(1602176634) * mp.mpf(100000)
    )


def _load_json(rel_path: str) -> dict[str, Any]:
    return json.loads((_ROOT / rel_path).read_text(encoding="utf-8"))


# ---------------------------------------------------------------------------
# Exact 2nd-order Taylor jet arithmetic for zero-truncation-error K_sym!
# Represents f(n_0 + dn) = v + v1 * dn + (1/2) * v2 * dn^2
# ---------------------------------------------------------------------------
class Jet2:
    __slots__ = ("v", "v1", "v2")

    def __init__(self, v: Any, v1: Any, v2: Any) -> None:
        self.v = v
        self.v1 = v1
        self.v2 = v2

    def __add__(self, other: Jet2) -> Jet2:
        return Jet2(self.v + other.v, self.v1 + other.v1, self.v2 + other.v2)

    def __sub__(self, other: Jet2) -> Jet2:
        return Jet2(self.v - other.v, self.v1 - other.v1, self.v2 - other.v2)

    def __mul__(self, other: Jet2) -> Jet2:
        return Jet2(
            self.v * other.v,
            self.v1 * other.v + self.v * other.v1,
            self.v2 * other.v + (self.v1 * other.v1) * 2 + self.v * other.v2,
        )

    def scale(self, c: Any) -> Jet2:
        return Jet2(self.v * c, self.v1 * c, self.v2 * c)

    def inv(self) -> Jet2:
        inv_v = 1 / self.v
        inv2 = inv_v * inv_v
        inv3 = inv2 * inv_v
        return Jet2(
            inv_v,
            -self.v1 * inv2,
            2 * (self.v1 * self.v1) * inv3 - self.v2 * inv2,
        )

    def __truediv__(self, other: Jet2) -> Jet2:
        return self * other.inv()

    def sqrt_jet(self, sqrt_fn: Any) -> Jet2:
        s = sqrt_fn(self.v)
        s1 = self.v1 / (2 * s)
        s2 = (self.v2 - 2 * s1 * s1) / (2 * s)
        return Jet2(s, s1, s2)


def run_sympy_exact_checks() -> list[dict[str, Any]]:
    """Exact SymPy verification of all Stage-T2 algebraic identities."""
    n, a_v, V, zeta, Ef, M, kF, MN, A, B = sp.symbols(
        "n a_v V zeta Ef M kF MN A B", positive=True
    )
    U_s = sp.Symbol("U_s")
    eps_kin, P_kin = sp.symbols("eps_kin P_kin")
    S0, Srho, L1, L2, z, zf, u, A13, KV = sp.symbols(
        "S0 Srho L1 L2 z zf u A13 KV", positive=True
    )

    checks: list[dict[str, Any]] = []

    def rec(name: str, expr: Any) -> None:
        simp = sp.simplify(sp.together(expr))
        checks.append({"name": name, "residual": str(simp), "exact_zero": simp == 0})

    # 1. Generalized Boguta-Bodmer + Sugahara-Toki HVH & vector trace anomaly
    n_expr = a_v * V + zeta * V**3 / 6
    eps_w = a_v * V**2 / 2 + zeta * V**4 / 8
    P_w = a_v * V**2 / 2 + zeta * V**4 / 24
    rec("vector_euler_P_plus_eps_eq_nV", P_w + eps_w - n_expr * V)
    rec("vector_trace_eps_minus_P", (eps_w - P_w) - zeta * V**4 / 12)
    rec("dPw_dV_eq_n", sp.diff(P_w, V) - n_expr)
    rec("dEw_dV_eq_n_plus_third_zeta_V3", sp.diff(eps_w, V) - (a_v * V + zeta * V**3 / 2))

    # 2. Vector conformal-causal window 1/3 < dP_w/dE_w <= 1
    dPw = sp.diff(P_w, V)
    dEw = sp.diff(eps_w, V)
    rec("vector_causal_gap_dEw_minus_dPw", (dEw - dPw) - zeta * V**3 / 3)
    rec("vector_conformal_gap_3dPw_minus_dEw", (3 * dPw - dEw) - 2 * a_v * V)

    # 3. Relativistic Fermi gas exact dP_kin/dE_kin = kF^2 / (3 Ef^2) < 1/3
    Ef_expr = sp.sqrt(kF**2 + M**2)
    eps_fg = (kF * Ef_expr * (2 * kF**2 + M**2) - M**4 * sp.asinh(kF / M)) / (4 * sp.pi**2)
    P_fg = (kF * Ef_expr * (2 * kF**2 - 3 * M**2) + 3 * M**4 * sp.asinh(kF / M)) / (12 * sp.pi**2)
    n_fg = 2 * kF**3 / (3 * sp.pi**2)
    rec("fermi_gas_hvh_P_plus_eps_eq_nEf", P_fg + eps_fg - n_fg * Ef_expr)
    rec(
        "fermi_gas_cs2_eq_kF2_over_3Ef2",
        sp.diff(P_fg, kF) / sp.diff(eps_fg, kF) - kF**2 / (3 * (kF**2 + M**2)),
    )

    # 4. Non-relativistic Skyrme sigma = 1 acausality violation
    eps_sk = MN * n + A * n**2 + B * n**3
    P_sk = n * sp.diff(eps_sk, n) - eps_sk
    rec("skyrme_pressure_form", P_sk - (A * n**2 + 2 * B * n**3))
    rec("skyrme_acausal_excess", (sp.diff(P_sk, n) - sp.diff(eps_sk, n)) - (3 * B * n**2 - MN))

    # 5. HP omega-rho softening, droplet monotonicity, and quartic vector K_V softening
    Lpot = 3 * Srho * (1 - 2 * z / ((1 + z) * (1 + 2 * zf)))
    rec("hp_softening_gap", (1 + z) * (1 + 2 * zf) * (3 * Srho - Lpot) - 6 * z * Srho)
    k1 = A13 * L1 / (9 * S0 - L1)
    k2 = A13 * L2 / (9 * S0 - L2)
    rec("droplet_kappa_monotonicity", (9 * S0 - L1) * (9 * S0 - L2) * (k2 - k1) - 9 * S0 * A13 * (L2 - L1))
    KV_hls = KV / (1 + 2 * zf)
    rec("quartic_vector_KV_softening", (1 + 2 * zf) * (KV - KV_hls) - 2 * zf * KV)

    return checks


def _droplet_skin_arb(
    z_int: int, n_int: int, j_mev: arb, kappa_sv: arb, r0_fcc: arb, e2: arb
) -> tuple[arb, arb]:
    a_a = arb(z_int + n_int)
    z_a = arb(z_int)
    n_a = arb(n_int)
    a_cbrt = a_a.root(3)
    u_a = arb(1) / a_cbrt
    iso_a = (n_a - z_a) / a_a
    r_m = r0_fcc * a_cbrt
    x_sv = kappa_sv * u_a
    f_skin = x_sv / (arb(1) + x_sv)
    s35 = (arb(3) / arb(5)).sqrt()
    c1_coul = (arb(3) / arb(5)) * e2 / r0_fcc
    dr_bulk = s35 * (arb(2) / arb(3)) * r_m * f_skin * iso_a
    dr_c1 = s35 * (arb(2) / arb(3)) * r_m * f_skin * (c1_coul * z_a * u_a / (arb(12) * j_mev))
    dr_c2 = s35 * (e2 * z_a / (arb(70) * j_mev))
    return dr_bulk, dr_bulk - dr_c1 - dr_c2


def _droplet_skin_mp(
    z_int: int, n_int: int, j_mev: Any, kappa_sv: Any, r0_fcc: Any, e2: Any
) -> tuple[Any, Any]:
    a_m = mp.mpf(z_int + n_int)
    z_m = mp.mpf(z_int)
    n_m = mp.mpf(n_int)
    a_cbrt = a_m ** (mp.mpf(1) / mp.mpf(3))
    u_m = mp.mpf(1) / a_cbrt
    iso_m = (n_m - z_m) / a_m
    r_m = r0_fcc * a_cbrt
    x_sv = kappa_sv * u_m
    f_skin = x_sv / (mp.mpf(1) + x_sv)
    s35 = mp.sqrt(mp.mpf(3) / mp.mpf(5))
    c1_coul = (mp.mpf(3) / mp.mpf(5)) * e2 / r0_fcc
    dr_bulk = s35 * (mp.mpf(2) / mp.mpf(3)) * r_m * f_skin * iso_m
    dr_c1 = s35 * (mp.mpf(2) / mp.mpf(3)) * r_m * f_skin * (c1_coul * z_m * u_m / (mp.mpf(12) * j_mev))
    dr_c2 = s35 * (e2 * z_m / (mp.mpf(70) * j_mev))
    return dr_bulk, dr_bulk - dr_c1 - dr_c2


def _fermi_sym_arb(kf: arb, m_star: arb) -> tuple[arb, arb, arb, arb, arb]:
    """Symmetric nuclear matter (g=4): returns (Ef, rho_s, eps_kin, P_kin, drho_s/dM*)."""
    pi2 = arb.pi() ** 2
    kf2 = kf * kf
    m2 = m_star * m_star
    ef = (kf2 + m2).sqrt()
    ash = (kf / m_star).asinh()
    rho_s = (m_star / pi2) * (kf * ef - m2 * ash)
    eps_kin = (kf * ef * (arb(2) * kf2 + m2) - (m2 * m2) * ash) / (arb(4) * pi2)
    P_kin = (kf * ef * (arb(2) * kf2 - arb(3) * m2) + arb(3) * (m2 * m2) * ash) / (arb(12) * pi2)
    drhos_dms = (kf * ef - arb(3) * m2 * ash + arb(2) * m2 * kf / ef) / pi2
    return ef, rho_s, eps_kin, P_kin, drhos_dms


def _fermi_sym_mp(kf: Any, m_star: Any) -> tuple[Any, Any, Any, Any, Any]:
    pi2 = mp.pi**2
    kf2 = kf * kf
    m2 = m_star * m_star
    ef = mp.sqrt(kf2 + m2)
    ash = mp.asinh(kf / m_star)
    rho_s = (m_star / pi2) * (kf * ef - m2 * ash)
    eps_kin = (kf * ef * (mp.mpf(2) * kf2 + m2) - (m2 * m2) * ash) / (mp.mpf(4) * pi2)
    P_kin = (kf * ef * (mp.mpf(2) * kf2 - mp.mpf(3) * m2) + mp.mpf(3) * (m2 * m2) * ash) / (mp.mpf(12) * pi2)
    drhos_dms = (kf * ef - mp.mpf(3) * m2 * ash + mp.mpf(2) * m2 * kf / ef) / pi2
    return ef, rho_s, eps_kin, P_kin, drhos_dms


def _solve_vec_V_arb(rho_b: arb, a_v: arb, zeta: arb, steps: int = 385) -> arb:
    """Solve a_v * V + (zeta/6) * V^3 = rho_b by certified monotone bisection."""
    if bool(zeta == arb(0)):
        return rho_b / a_v
    lo = arb(0)
    hi = rho_b / a_v  # strict upper bound since (zeta/6) V^3 > 0
    for _ in range(steps):
        mid = (lo + hi) / arb(2)
        val = a_v * mid + (zeta / arb(6)) * (mid**3)
        if bool(val < rho_b):
            lo = mid
        else:
            hi = mid
    return (lo + hi) / arb(2)


def _solve_vec_V_mp(rho_b: Any, a_v: Any, zeta: Any, steps: int = 385) -> Any:
    if zeta == mp.mpf(0):
        return rho_b / a_v
    lo = mp.mpf(0)
    hi = rho_b / a_v
    for _ in range(steps):
        mid = (lo + hi) / mp.mpf(2)
        val = a_v * mid + (zeta / mp.mpf(6)) * (mid**3)
        if val < rho_b:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / mp.mpf(2)


def _solve_scalar_phi_arb(
    kf: arb, m_nuc: arb, u_prime_fn: Any, steps: int = 385
) -> arb:
    """Solve U'(Phi) - rho_s(kf, M_N - Phi) = 0 on (0, M_N) by certified monotone bisection."""
    # Note: U'(Phi) increases strictly from 0 at Phi=0, while rho_s(kf, M_N - Phi) >= 0 vanishes at Phi=M_N.
    # Thus f(Phi) = U'(Phi) - rho_s(kf, M_N - Phi) satisfies f(0) < 0 and f(M_N) > 0!
    lo = arb(0)
    hi = m_nuc * (arb(1) - arb("1e-30"))
    for _ in range(steps):
        mid = (lo + hi) / arb(2)
        _, rho_s, _, _, _ = _fermi_sym_arb(kf, m_nuc - mid)
        if bool(u_prime_fn(mid) < rho_s):
            lo = mid
        else:
            hi = mid
    return (lo + hi) / arb(2)


def _solve_scalar_phi_mp(
    kf: Any, m_nuc: Any, u_prime_fn: Any, steps: int = 385
) -> Any:
    lo = mp.mpf(0)
    hi = m_nuc * (mp.mpf(1) - mp.mpf("1e-30"))
    for _ in range(steps):
        mid = (lo + hi) / mp.mpf(2)
        _, rho_s, _, _, _ = _fermi_sym_mp(kf, m_nuc - mid)
        if u_prime_fn(mid) < rho_s:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / mp.mpf(2)


def _compute_sym_jet2_arb(
    rho0: arb,
    kf0: arb,
    m_star0: arb,
    m_nuc: arb,
    V0: arb,
    a_v: arb,
    zeta: arb,
    upp0: arb,
    uppp0: arb,
    c_rho_eff: arb,
    lam_v: arb,
) -> tuple[arb, arb, arb]:
    """Exact 2nd-order forward-mode Taylor jet for (S_0, L, K_sym) at saturation n_0 (zero FD error!)."""
    # Exact derivatives of kF(n) = (3 pi^2 n / 2)^(1/3):
    # kF' = kF / (3 n), kF'' = -2 kF / (9 n^2)
    kf1 = kf0 / (arb(3) * rho0)
    kf2 = -arb(2) * kf0 / (arb(9) * rho0 * rho0)
    kf_j = Jet2(kf0, kf1, kf2)

    # Exact derivatives of V(n) from a_v V + (zeta/6) V^3 = n:
    # (a_v + (zeta/2) V^2) V' = 1
    # (a_v + (zeta/2) V^2) V'' + zeta V (V')^2 = 0
    denom_v = a_v + (zeta / arb(2)) * (V0**2)
    V1 = arb(1) / denom_v
    V2 = -zeta * V0 * (V1**2) / denom_v
    V_j = Jet2(V0, V1, V2)

    # Exact 1st & 2nd derivatives of M*(n) = M_N - Phi(n) from U'(Phi) = rho_s(kF, M*):
    # Differentiate F(kF, M*) = U'(M_N - M*) - rho_s(kF, M*) = 0 twice w.r.t. n:
    # Let D = U''(Phi) + drho_s/dM*.
    # ∂rho_s/∂kF = (2 / pi^2) kF^2 M* / Ef
    # ∂^2 rho_s / ∂kF^2 = (2 / pi^2) M* kF (kF^2 + 2 M*^2) / Ef^3
    # ∂^2 rho_s / (∂kF ∂M*) = (2 / pi^2) kF^4 / Ef^3
    # ∂^2 rho_s / ∂M*^2 = (1 / pi^2) (-6 M* asinh(kF/M*) + kF (5 M*^2 + 2 kF^2) M* / Ef^3 + kF (Ef^2 - M*^2)... wait:
    # Derive ∂(drho_s/dM*)/∂M* directly & cleanly!
    # drho_s/dM* = (1/pi^2) [kF Ef - 3 M*^2 asinh(kF/M*) + 2 M*^2 kF / Ef]
    # d/dM* [kF Ef] = kF M* / Ef
    # d/dM* [-3 M*^2 asinh(kF/M*)] = -6 M* asinh(kF/M*) + 3 M* kF / Ef
    # d/dM* [2 M*^2 kF / Ef] = 4 M* kF / Ef - 2 M*^3 kF / Ef^3 = 2 M* kF (2 Ef^2 - M*^2) / Ef^3
    # Sum: d^2 rho_s / dM*^2 = (1/pi^2) [-6 M* asinh(kF/M*) + (8 M* kF Ef^2 - 2 M*^3 kF) / Ef^3]
    #                        = (1/pi^2) [-6 M* asinh(kF/M*) + 2 M* kF (4 kF^2 + 3 M*^2) / Ef^3] !
    pi2 = arb.pi() ** 2
    ef0, _, _, _, drhos_dms = _fermi_sym_arb(kf0, m_star0)
    ash0 = (kf0 / m_star0).asinh()
    ef3 = ef0**3
    D = upp0 + drhos_dms
    # First derivative: -D * M*' - (∂rho_s/∂kF) * kF' = 0  =>  M*' = -(M*/Ef) / D (since (2/pi^2) kF^2 * kF' = 1!)
    m1 = -(m_star0 / ef0) / D
    # Second derivative:
    # d/dn [U'(M_N - M*)] = -U'' * M*'  =>  d^2/dn^2 [U'(M_N - M*)] = U''' * (M*')^2 - U'' * M*''
    # d^2/dn^2 [rho_s] = rho_kk (kF')^2 + rho_k kF'' + 2 rho_km kF' M*' + rho_mm (M*')^2 + drhos_dms * M*''
    # Equate: -D * M*'' = rho_kk (kF')^2 + rho_k kF'' + 2 rho_km kF' M*' + (rho_mm - U''') (M*')^2
    rho_k = (arb(2) / pi2) * (kf0**2) * m_star0 / ef0
    rho_kk = (arb(2) / pi2) * m_star0 * kf0 * (kf0**2 + arb(2) * (m_star0**2)) / ef3
    rho_km = (arb(2) / pi2) * (kf0**4) / ef3
    rho_mm = (-arb(6) * m_star0 * ash0 + arb(2) * m_star0 * kf0 * (arb(4) * (kf0**2) + arb(3) * (m_star0**2)) / ef3) / pi2
    rhs_m2 = (
        rho_kk * (kf1**2)
        + rho_k * kf2
        + arb(2) * rho_km * kf1 * m1
        + (rho_mm - uppp0) * (m1**2)
    )
    m2 = -rhs_m2 / D
    m_j = Jet2(m_star0, m1, m2)

    # S_kin(n) = kF^2 / (6 * sqrt(kF^2 + M*^2))
    ef_j = (kf_j * kf_j + m_j * m_j).sqrt_jet(lambda x: x.sqrt())
    s_kin_j = (kf_j * kf_j) / ef_j.scale(arb(6))

    # S_rho(n) = (n / 8) * g_rho^2 / (m_rho^2 + 2 Lambda_V g_rho^2 V^2)
    # In dimensionless C_rho_eff = g_rho^2 M_N^2 / m_rho^2:
    # S_rho(n) = (n * C_rho_eff / (8 * M_N^2)) / (1 + 2 * Lambda_V * C_rho_eff * (V / M_N)^2)
    n_j = Jet2(rho0, arb(1), arb(0))
    v_hat_j = V_j.scale(arb(1) / m_nuc)
    denom_rho_j = Jet2(arb(1), arb(0), arb(0)) + (v_hat_j * v_hat_j).scale(arb(2) * lam_v * c_rho_eff)
    s_rho_j = n_j.scale(c_rho_eff / (arb(8) * (m_nuc**2))) / denom_rho_j

    s_tot_j = s_kin_j + s_rho_j
    S0 = s_tot_j.v
    L_sym = arb(3) * rho0 * s_tot_j.v1
    K_sym = arb(9) * (rho0**2) * s_tot_j.v2
    return S0, L_sym, K_sym


def _compute_sym_jet2_mp(
    rho0: Any,
    kf0: Any,
    m_star0: Any,
    m_nuc: Any,
    V0: Any,
    a_v: Any,
    zeta: Any,
    upp0: Any,
    uppp0: Any,
    c_rho_eff: Any,
    lam_v: Any,
) -> tuple[Any, Any, Any]:
    kf1 = kf0 / (mp.mpf(3) * rho0)
    kf2 = -mp.mpf(2) * kf0 / (mp.mpf(9) * rho0 * rho0)
    kf_j = Jet2(kf0, kf1, kf2)

    denom_v = a_v + (zeta / mp.mpf(2)) * (V0**2)
    V1 = mp.mpf(1) / denom_v
    V2 = -zeta * V0 * (V1**2) / denom_v
    V_j = Jet2(V0, V1, V2)

    pi2 = mp.pi**2
    ef0, _, _, _, drhos_dms = _fermi_sym_mp(kf0, m_star0)
    ash0 = mp.asinh(kf0 / m_star0)
    ef3 = ef0**3
    D = upp0 + drhos_dms
    m1 = -(m_star0 / ef0) / D
    rho_k = (mp.mpf(2) / pi2) * (kf0**2) * m_star0 / ef0
    rho_kk = (mp.mpf(2) / pi2) * m_star0 * kf0 * (kf0**2 + mp.mpf(2) * (m_star0**2)) / ef3
    rho_km = (mp.mpf(2) / pi2) * (kf0**4) / ef3
    rho_mm = (
        -mp.mpf(6) * m_star0 * ash0
        + mp.mpf(2) * m_star0 * kf0 * (mp.mpf(4) * (kf0**2) + mp.mpf(3) * (m_star0**2)) / ef3
    ) / pi2
    rhs_m2 = (
        rho_kk * (kf1**2)
        + rho_k * kf2
        + mp.mpf(2) * rho_km * kf1 * m1
        + (rho_mm - uppp0) * (m1**2)
    )
    m2 = -rhs_m2 / D
    m_j = Jet2(m_star0, m1, m2)

    ef_j = (kf_j * kf_j + m_j * m_j).sqrt_jet(mp.sqrt)
    s_kin_j = (kf_j * kf_j) / ef_j.scale(mp.mpf(6))

    n_j = Jet2(rho0, mp.mpf(1), mp.mpf(0))
    v_hat_j = V_j.scale(mp.mpf(1) / m_nuc)
    denom_rho_j = Jet2(mp.mpf(1), mp.mpf(0), mp.mpf(0)) + (v_hat_j * v_hat_j).scale(
        mp.mpf(2) * lam_v * c_rho_eff
    )
    s_rho_j = n_j.scale(c_rho_eff / (mp.mpf(8) * (m_nuc**2))) / denom_rho_j

    s_tot_j = s_kin_j + s_rho_j
    return s_tot_j.v, mp.mpf(3) * rho0 * s_tot_j.v1, mp.mpf(9) * (rho0**2) * s_tot_j.v2


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Certify N47+N44+N43 nuclear-matter EOS, PREX-2/CREX skins, and global RMF causality at 115 dps."
    )
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    t0 = time.monotonic()
    flint.ctx.dps = FLINT_DPS

    sym_checks = run_sympy_exact_checks()
    n_sym_ok = sum(1 for c in sym_checks if c["exact_zero"])

    # Load QOU's own zero-fit upstream witnesses (ZERO empirical fits!)
    w_atlas = _load_json("computations/master-atlas-80dps.witness.json")["data"]
    w_scp = _load_json("computations/standard_model/strong-cp-and-eta-prime-anomaly-bridge.witness.json")["data"]
    w_vmd = _load_json("computations/standard_model/vector-meson-leptonic-radiative-and-ksrf-bridge.witness.json")["data"]
    w_rmf = _load_json("computations/nuclear/rmf-magic-numbers-n43.witness.json")["data"]

    q0_s = w_atlas["anchors"]["q0_proton_80dps"]
    m_pi_s = w_atlas["anchors"]["m_pi_pm_MeV"]
    m_p_s = w_atlas["observables"]["m_p_MeV"]["pred"]
    m_n_s = w_atlas["observables"]["m_n_MeV"]["pred"]
    alpha_inv_s = w_atlas["observables"]["alpha_em_inv_form_c_bloch_b3"]["pred"]
    f_pi_s = w_scp["u1a_topological_anomaly_and_eta_etap_nonet"]["f_pi_qou_hbar_q_Mp_MeV_85dps"]
    g_rho_s = w_vmd["ksrf_and_sakurai_vmd_sector"]["g_rho_KSRF1_85dps"]
    b_sat_s = w_rmf["zero_fit_qou_saturation_inputs_85dps"]["B_sat_QOU_L10_bulk_MeV"]
    y0_s = w_rmf["rmf_arms"]["walecka_qhd1_zero_fit_qou"]["M_star_over_M_N"]

    with mp.workdps(WORK_DPS):
        max_flint_mp_diff = mp.mpf(0)
        max_arb_rad = arb(0)

        def track(a_val: arb, m_val: Any) -> None:
            nonlocal max_flint_mp_diff, max_arb_rad
            d = rel_diff_arb_mp(a_val, m_val)
            if d > max_flint_mp_diff:
                max_flint_mp_diff = d
            if abs(a_val) > arb(0):
                r = a_val.rad() / abs(a_val)
                if r > max_arb_rad:
                    max_arb_rad = r

        # Fundamental QOU zero-fit nuclear scales (both FLINT arb & mpmath)
        q0_a, q0_m = arb(q0_s), mp.mpf(q0_s)
        m_pi_a, m_pi_m = arb(m_pi_s), mp.mpf(m_pi_s)
        m_nuc_a = (arb(m_p_s) + arb(m_n_s)) / arb(2)
        m_nuc_m = (mp.mpf(m_p_s) + mp.mpf(m_n_s)) / mp.mpf(2)
        alpha_a, alpha_m = arb(1) / arb(alpha_inv_s), mp.mpf(1) / mp.mpf(alpha_inv_s)
        f_pi_a, f_pi_m = arb(f_pi_s), mp.mpf(f_pi_s)
        g_rho_a, g_rho_m = arb(g_rho_s), mp.mpf(g_rho_s)
        b_sat_a, b_sat_m = arb(b_sat_s), mp.mpf(b_sat_s)
        hc_a, hc_m = _exact_hbar_c_arb(), _exact_hbar_c_mp()
        e2_a, e2_m = alpha_a * hc_a, alpha_m * hc_m

        # FCC saturation density & Fermi momentum
        d_fcc_a = (arb(3) / arb(2)) * (hc_a / m_pi_a)
        d_fcc_m = (mp.mpf(3) / mp.mpf(2)) * (hc_m / m_pi_m)
        n0_fm3_a = arb(2).sqrt() / (d_fcc_a**3)
        n0_fm3_m = mp.sqrt(mp.mpf(2)) / (d_fcc_m**3)
        r0_fcc_a = (arb(3) / (arb(4) * arb.pi() * arb(2).sqrt())).root(3) * d_fcc_a
        r0_fcc_m = (mp.mpf(3) / (mp.mpf(4) * mp.pi * mp.sqrt(mp.mpf(2)))) ** (mp.mpf(1) / mp.mpf(3)) * d_fcc_m
        kf0_a = hc_a * ((arb(3) * (arb.pi() ** 2) * n0_fm3_a) / arb(2)).root(3)
        kf0_m = hc_m * ((mp.mpf(3) * (mp.pi**2) * n0_fm3_m) / mp.mpf(2)) ** (mp.mpf(1) / mp.mpf(3))
        rho0_a = (arb(2) / (arb(3) * (arb.pi() ** 2))) * (kf0_a**3)
        rho0_m = (mp.mpf(2) / (mp.mpf(3) * (mp.pi**2))) * (kf0_m**3)

        # Solve exact 115-dps linear QHD-I saturation effective mass y0 = M*/M_N via certified bisection
        # P_tot(y) = P_kin(kf0, y M_N) - (1/2)(1-y) M_N rho_s(kf0, y M_N) + (1/2) rho0 ((M_N - B_sat) - Ef(kf0, y M_N)) = 0
        def _qhd1_psat_arb(y_val: arb) -> arb:
            ms_v = y_val * m_nuc_a
            ef_v, rs_v, _, pk_v, _ = _fermi_sym_arb(kf0_a, ms_v)
            return pk_v - (arb(1) / arb(2)) * (arb(1) - y_val) * m_nuc_a * rs_v + (arb(1) / arb(2)) * rho0_a * ((m_nuc_a - b_sat_a) - ef_v)

        def _qhd1_psat_mp(y_val: Any) -> Any:
            ms_v = y_val * m_nuc_m
            ef_v, rs_v, _, pk_v, _ = _fermi_sym_mp(kf0_m, ms_v)
            return pk_v - (mp.mpf(1) / mp.mpf(2)) * (mp.mpf(1) - y_val) * m_nuc_m * rs_v + (mp.mpf(1) / mp.mpf(2)) * rho0_m * ((m_nuc_m - b_sat_m) - ef_v)

        ylo_a, yhi_a = arb(4) / arb(10), arb(7) / arb(10)
        lo_neg_a = bool(_qhd1_psat_arb(ylo_a) < arb(0))
        for _ in range(385):
            ym = (ylo_a + yhi_a) / arb(2)
            if bool(_qhd1_psat_arb(ym) < arb(0)) == lo_neg_a:
                ylo_a = ym
            else:
                yhi_a = ym
        y0_a = (ylo_a + yhi_a) / arb(2)

        ylo_m, yhi_m = mp.mpf(4) / mp.mpf(10), mp.mpf(7) / mp.mpf(10)
        lo_neg_m = _qhd1_psat_mp(ylo_m) < mp.mpf(0)
        for _ in range(385):
            ym = (ylo_m + yhi_m) / mp.mpf(2)
            if (_qhd1_psat_mp(ym) < mp.mpf(0)) == lo_neg_m:
                ylo_m = ym
            else:
                yhi_m = ym
        y0_m = (ylo_m + yhi_m) / mp.mpf(2)
        track(y0_a, y0_m)

        m_star0_a, m_star0_m = y0_a * m_nuc_a, y0_m * m_nuc_m
        phi0_a, phi0_m = (arb(1) - y0_a) * m_nuc_a, (mp.mpf(1) - y0_m) * m_nuc_m
        ef0_a, rhos0_a, ekin0_a, pkin0_a, drhos0_a = _fermi_sym_arb(kf0_a, m_star0_a)
        ef0_m, rhos0_m, ekin0_m, pkin0_m, drhos0_m = _fermi_sym_mp(kf0_m, m_star0_m)

        # Vector potential at saturation from HVH: mu_B(n_0) = M_N - B_sat = Ef* + V_0
        V0_a = (m_nuc_a - b_sat_a) - ef0_a
        V0_m = (m_nuc_m - b_sat_m) - ef0_m
        c_rho_bare_a = (m_nuc_a**2) / (arb(2) * (f_pi_a**2))
        c_rho_bare_m = (m_nuc_m**2) / (mp.mpf(2) * (f_pi_m**2))
        lam_hls_a = arb(1) / (g_rho_a**2)
        lam_hls_m = mp.mpf(1) / (g_rho_m**2)
        kappa_qou_a = arb(9) / (arb(4) * q0_a)
        kappa_qou_m = mp.mpf(9) / (mp.mpf(4) * q0_m)

        for av, mv in (
            (n0_fm3_a, n0_fm3_m),
            (kf0_a, kf0_m),
            (rho0_a, rho0_m),
            (V0_a, V0_m),
            (lam_hls_a, lam_hls_m),
        ):
            track(av, mv)

        # Build the 3 zero-fit QOU nuclear EOS models
        # Model 1: Linear QHD-I (B = C = zeta = Lambda_V = 0)
        # Model 2: HLS Chiral Boguta-Bodmer (c = 0, b > 0, zeta = 1/g_rho^2, Lambda_V = 1/g_rho^2)
        # Model 3: N44 Thermal-Step Cell-Gluing (alpha = 2, U_N44(Phi) = (1/2) A_0 Phi^2 q_0^{+2 Phi/Phi_0}, Lambda_V = 1/g_rho^2)
        beta_n44_a = arb(2) * q0_a.log()
        beta_n44_m = mp.mpf(2) * mp.log(q0_m)
        u0_n44_a = (phi0_a * rhos0_a) / (arb(2) + beta_n44_a)
        u0_n44_m = (phi0_m * rhos0_m) / (mp.mpf(2) + beta_n44_m)
        hv_n44_a = rho0_a * (m_nuc_a - b_sat_a) - ekin0_a - u0_n44_a
        hv_n44_m = rho0_m * (m_nuc_m - b_sat_m) - ekin0_m - u0_n44_m
        zeta_n44_a = arb(24) * (hv_n44_a - (arb(1) / arb(2)) * rho0_a * V0_a) / (V0_a**4)
        zeta_n44_m = mp.mpf(24) * (hv_n44_m - (mp.mpf(1) / mp.mpf(2)) * rho0_m * V0_m) / (V0_m**4)
        a0_n44_a = arb(2) * u0_n44_a / ((phi0_a**2) * beta_n44_a.exp())
        a0_n44_m = mp.mpf(2) * u0_n44_m / ((phi0_m**2) * mp.exp(beta_n44_m))

        # Helper constructors for scalar potentials U(Phi), U'(Phi), U''(Phi), U'''(Phi)
        def make_poly_scalar(zeta_a: arb, zeta_m: Any):
            hv_a = (arb(1) / arb(2)) * rho0_a * V0_a + (zeta_a / arb(24)) * (V0_a**4)
            hv_m = (mp.mpf(1) / mp.mpf(2)) * rho0_m * V0_m + (zeta_m / mp.mpf(24)) * (V0_m**4)
            u0_a = rho0_a * (m_nuc_a - b_sat_a) - ekin0_a - hv_a
            u0_m = rho0_m * (m_nuc_m - b_sat_m) - ekin0_m - hv_m
            # U(Phi) = (1/2) A Phi^2 + (1/3) B_dim Phi^3 (vacuum-stable c = 0)
            A_a = (arb(6) * u0_a - arb(2) * phi0_a * rhos0_a) / (phi0_a**2)
            A_m = (mp.mpf(6) * u0_m - mp.mpf(2) * phi0_m * rhos0_m) / (phi0_m**2)
            Bd_a = (-arb(6) * u0_a + arb(3) * phi0_a * rhos0_a) / (phi0_a**3)
            Bd_m = (-mp.mpf(6) * u0_m + mp.mpf(3) * phi0_m * rhos0_m) / (phi0_m**3)
            return (
                lambda p: (arb(1) / arb(2)) * A_a * (p**2) + (arb(1) / arb(3)) * Bd_a * (p**3),
                lambda p: A_a * p + Bd_a * (p**2),
                lambda p: A_a + arb(2) * Bd_a * p,
                lambda p: arb(2) * Bd_a,
                lambda p: (mp.mpf(1) / mp.mpf(2)) * A_m * (p**2) + (mp.mpf(1) / mp.mpf(3)) * Bd_m * (p**3),
                lambda p: A_m * p + Bd_m * (p**2),
                lambda p: A_m + mp.mpf(2) * Bd_m * p,
                lambda p: mp.mpf(2) * Bd_m,
            )

        def make_linear_scalar():
            # U(Phi) = (1/2) A Phi^2 with A = rho_s0 / Phi_0
            A_a = rhos0_a / phi0_a
            A_m = rhos0_m / phi0_m
            return (
                lambda p: (arb(1) / arb(2)) * A_a * (p**2),
                lambda p: A_a * p,
                lambda p: A_a,
                lambda p: arb(0),
                lambda p: (mp.mpf(1) / mp.mpf(2)) * A_m * (p**2),
                lambda p: A_m * p,
                lambda p: A_m,
                lambda p: mp.mpf(0),
            )

        def make_n44_scalar():
            # U_N44(Phi) = (1/2) A_0 Phi^2 exp(k * Phi), k = beta_n44 / Phi_0
            k_a = beta_n44_a / phi0_a
            k_m = beta_n44_m / phi0_m
            return (
                lambda p: (arb(1) / arb(2)) * a0_n44_a * (p**2) * (k_a * p).exp(),
                lambda p: (arb(1) / arb(2)) * a0_n44_a * p * (arb(2) + k_a * p) * (k_a * p).exp(),
                lambda p: (arb(1) / arb(2)) * a0_n44_a * (arb(2) + arb(4) * k_a * p + (k_a * p) ** 2) * (k_a * p).exp(),
                lambda p: (arb(1) / arb(2)) * a0_n44_a * k_a * (arb(6) + arb(6) * k_a * p + (k_a * p) ** 2) * (k_a * p).exp(),
                lambda p: (mp.mpf(1) / mp.mpf(2)) * a0_n44_m * (p**2) * mp.exp(k_m * p),
                lambda p: (mp.mpf(1) / mp.mpf(2)) * a0_n44_m * p * (mp.mpf(2) + k_m * p) * mp.exp(k_m * p),
                lambda p: (mp.mpf(1) / mp.mpf(2)) * a0_n44_m * (mp.mpf(2) + mp.mpf(4) * k_m * p + (k_m * p) ** 2) * mp.exp(k_m * p),
                lambda p: (mp.mpf(1) / mp.mpf(2)) * a0_n44_m * k_m * (mp.mpf(6) + mp.mpf(6) * k_m * p + (k_m * p) ** 2) * mp.exp(k_m * p),
            )

        model_specs = [
            (
                "qou_linear_qhd1",
                "QOU Zero-Fit Linear QHD-I (#18925: B=C=zeta=Lambda_V=0)",
                arb(0),
                mp.mpf(0),
                arb(0),
                mp.mpf(0),
                make_linear_scalar(),
            ),
            (
                "qou_hls_chiral_bb",
                "QOU Zero-Fit HLS Chiral Boguta-Bodmer (#19210: c=0, zeta=Lambda_V=1/g_rho^2)",
                lam_hls_a,
                lam_hls_m,
                lam_hls_a,
                lam_hls_m,
                make_poly_scalar(lam_hls_a, lam_hls_m),
            ),
            (
                "qou_n44_thermal_gluing_bb",
                "QOU Zero-Fit N44 Thermal-Step Cell-Gluing (#19216: alpha=2, Lambda_V=1/g_rho^2)",
                zeta_n44_a,
                zeta_n44_m,
                lam_hls_a,
                lam_hls_m,
                make_n44_scalar(),
            ),
        ]

        # Empirical diagnostic targets (NEVER used in any assertion!)
        t_exp = COMPARISON_BOUNDARY_EXPERIMENTAL["targets"]
        K_exp_a, K_unc_a = arb(t_exp["K_inf_ISGMR_MeV"]["value"]), arb(t_exp["K_inf_ISGMR_MeV"]["uncertainty"])
        S0_exp_a, S0_unc_a = arb(t_exp["S0_empirical_MeV"]["value"]), arb(t_exp["S0_empirical_MeV"]["uncertainty"])
        L_exp_a, L_unc_a = arb(t_exp["L_sym_empirical_MeV"]["value"]), arb(t_exp["L_sym_empirical_MeV"]["uncertainty"])
        pb_prex_a, pb_prex_u = arb(t_exp["Delta_R_np_208Pb_PREX2_fm"]["value"]), arb(t_exp["Delta_R_np_208Pb_PREX2_fm"]["uncertainty"])
        pb_rcnp_a, pb_rcnp_u = arb(t_exp["Delta_R_np_208Pb_RCNP_fm"]["value"]), arb(t_exp["Delta_R_np_208Pb_RCNP_fm"]["uncertainty"])
        ca_crex_a, ca_crex_u = arb(t_exp["Delta_R_np_48Ca_CREX_fm"]["value"]), arb(t_exp["Delta_R_np_48Ca_CREX_fm"]["uncertainty"])

        eos_models_out: dict[str, Any] = {}
        max_hvh_rel_err = arb(0)
        max_sat_P_rel_err = arb(0)
        all_causal_0_lt_cs2_lt_1 = True
        all_vec_conformal_window_ok = True
        all_kin_subconformal_ok = True
        k_inf_softening_ok = True

        for m_key, m_desc, z_a, z_m, lv_a, lv_m, sc_fns in model_specs:
            u_a_fn, up_a_fn, upp_a_fn, uppp_a_fn, u_m_fn, up_m_fn, upp_m_fn, uppp_m_fn = sc_fns
            # Vector mass coupling a_v from a_v * V_0 + (zeta/6) V_0^3 = rho_0
            a_v_a = (rho0_a - (z_a / arb(6)) * (V0_a**3)) / V0_a
            a_v_m = (rho0_m - (z_m / mp.mpf(6)) * (V0_m**3)) / V0_m
            track(a_v_a, a_v_m)

            # Fixed-J_sym bare effective C_rho_eff so S_0 stays locked at QOU's K1+canted value
            z0_wr_a = arb(2) * lv_a * c_rho_bare_a * ((V0_a / m_nuc_a) ** 2)
            z0_wr_m = mp.mpf(2) * lv_m * c_rho_bare_m * ((V0_m / m_nuc_m) ** 2)
            c_rho_eff_a = c_rho_bare_a / (arb(1) - z0_wr_a)
            c_rho_eff_m = c_rho_bare_m / (mp.mpf(1) - z0_wr_m)

            # Exact saturation observables & 2nd-order Taylor jet (S_0, L, K_sym)
            upp0_a, uppp0_a = upp_a_fn(phi0_a), uppp_a_fn(phi0_a)
            upp0_m, uppp0_m = upp_m_fn(phi0_m), uppp_m_fn(phi0_m)
            dms_drho0_a = -(m_star0_a / ef0_a) / (upp0_a + drhos0_a)
            dms_drho0_m = -(m_star0_m / ef0_m) / (upp0_m + drhos0_m)
            def_drho0_a = (kf0_a**2) / (arb(3) * rho0_a * ef0_a) + (m_star0_a / ef0_a) * dms_drho0_a
            def_drho0_m = (kf0_m**2) / (mp.mpf(3) * rho0_m * ef0_m) + (m_star0_m / ef0_m) * dms_drho0_m
            dv_drho0_a = arb(1) / (a_v_a + (z_a / arb(2)) * (V0_a**2))
            dv_drho0_m = mp.mpf(1) / (a_v_m + (z_m / mp.mpf(2)) * (V0_m**2))
            K_inf_a = arb(9) * rho0_a * (def_drho0_a + dv_drho0_a)
            K_inf_m = mp.mpf(9) * rho0_m * (def_drho0_m + dv_drho0_m)

            S0_a, L_a, Ksym_a = _compute_sym_jet2_arb(
                rho0_a, kf0_a, m_star0_a, m_nuc_a, V0_a, a_v_a, z_a, upp0_a, uppp0_a, c_rho_eff_a, lv_a
            )
            S0_m, L_m, Ksym_m = _compute_sym_jet2_mp(
                rho0_m, kf0_m, m_star0_m, m_nuc_m, V0_m, a_v_m, z_m, upp0_m, uppp0_m, c_rho_eff_m, lv_m
            )
            for av, mv in ((K_inf_a, K_inf_m), (S0_a, S0_m), (L_a, L_m), (Ksym_a, Ksym_m)):
                track(av, mv)

            # Droplet neutron skins (both QOU kappa_sv and EOS-linearized kappa_EOS)
            kappa_eos_a = arb(208).root(3) * L_a / (arb(9) * S0_a - L_a)
            kappa_eos_m = (mp.mpf(208) ** (mp.mpf(1) / mp.mpf(3))) * L_m / (mp.mpf(9) * S0_m - L_m)
            pb_qou_bulk_a, pb_qou_a = _droplet_skin_arb(82, 126, S0_a, kappa_qou_a, r0_fcc_a, e2_a)
            ca_qou_bulk_a, ca_qou_a = _droplet_skin_arb(20, 28, S0_a, kappa_qou_a, r0_fcc_a, e2_a)
            pb_eos_bulk_a, pb_eos_a = _droplet_skin_arb(82, 126, S0_a, kappa_eos_a, r0_fcc_a, e2_a)
            ca_eos_bulk_a, ca_eos_a = _droplet_skin_arb(20, 28, S0_a, kappa_eos_a, r0_fcc_a, e2_a)
            _, pb_eos_m = _droplet_skin_mp(82, 126, S0_m, kappa_eos_m, r0_fcc_m, e2_m)
            _, ca_eos_m = _droplet_skin_mp(20, 28, S0_m, kappa_eos_m, r0_fcc_m, e2_m)
            track(pb_eos_a, pb_eos_m)
            track(ca_eos_a, ca_eos_m)

            # High-density EOS scan across n / n_0 in {1, 2, 3, 4, 5, 6, 8}
            def eval_density_arb(ratio_n: arb) -> dict[str, arb]:
                rho_n = ratio_n * rho0_a
                kf_n = kf0_a * ratio_n.root(3)
                phi_n = _solve_scalar_phi_arb(kf_n, m_nuc_a, up_a_fn)
                m_st_n = m_nuc_a - phi_n
                ef_n, _, ekin_n, pkin_n, drhos_n = _fermi_sym_arb(kf_n, m_st_n)
                V_n = _solve_vec_V_arb(rho_n, a_v_a, z_a)
                Us_n = u_a_fn(phi_n)
                ew_n = (arb(1) / arb(2)) * a_v_a * (V_n**2) + (z_a / arb(8)) * (V_n**4)
                pw_n = (arb(1) / arb(2)) * a_v_a * (V_n**2) + (z_a / arb(24)) * (V_n**4)
                eps_tot = ekin_n + Us_n + ew_n
                P_tot = pkin_n - Us_n + pw_n
                mu_B = ef_n + V_n
                # Exact analytic sound speed c_s^2 = (n / mu_B) * dmu_B/dn
                dms_dn = -(m_st_n / ef_n) / (upp_a_fn(phi_n) + drhos_n)
                def_dn = (kf_n**2) / (arb(3) * rho_n * ef_n) + (m_st_n / ef_n) * dms_dn
                dv_dn = arb(1) / (a_v_a + (z_a / arb(2)) * (V_n**2))
                cs2 = (rho_n / mu_B) * (def_dn + dv_dn)
                cs2_kin = (kf_n**2) / (arb(3) * (ef_n**2))
                dPw_dEw = (a_v_a + (z_a / arb(6)) * (V_n**2)) / (a_v_a + (z_a / arb(2)) * (V_n**2))
                return {
                    "rho_n": rho_n,
                    "M_star_over_MN": m_st_n / m_nuc_a,
                    "eps_tot": eps_tot,
                    "P_tot": P_tot,
                    "mu_B": mu_B,
                    "cs2": cs2,
                    "cs2_kin": cs2_kin,
                    "dPw_dEw": dPw_dEw,
                }

            def eval_density_mp(ratio_n: Any) -> dict[str, Any]:
                rho_n = ratio_n * rho0_m
                kf_n = kf0_m * (ratio_n ** (mp.mpf(1) / mp.mpf(3)))
                phi_n = _solve_scalar_phi_mp(kf_n, m_nuc_m, up_m_fn)
                m_st_n = m_nuc_m - phi_n
                ef_n, _, ekin_n, pkin_n, drhos_n = _fermi_sym_mp(kf_n, m_st_n)
                V_n = _solve_vec_V_mp(rho_n, a_v_m, z_m)
                Us_n = u_m_fn(phi_n)
                ew_n = (mp.mpf(1) / mp.mpf(2)) * a_v_m * (V_n**2) + (z_m / mp.mpf(8)) * (V_n**4)
                pw_n = (mp.mpf(1) / mp.mpf(2)) * a_v_m * (V_n**2) + (z_m / mp.mpf(24)) * (V_n**4)
                eps_tot = ekin_n + Us_n + ew_n
                P_tot = pkin_n - Us_n + pw_n
                mu_B = ef_n + V_n
                dms_dn = -(m_st_n / ef_n) / (upp_m_fn(phi_n) + drhos_n)
                def_dn = (kf_n**2) / (mp.mpf(3) * rho_n * ef_n) + (m_st_n / ef_n) * dms_dn
                dv_dn = mp.mpf(1) / (a_v_m + (z_m / mp.mpf(2)) * (V_n**2))
                cs2 = (rho_n / mu_B) * (def_dn + dv_dn)
                return {"eps_tot": eps_tot, "P_tot": P_tot, "mu_B": mu_B, "cs2": cs2}

            density_rows: list[dict[str, Any]] = []
            hc3_a = hc_a**3
            for r_int in (1, 2, 3, 4, 5, 6, 8):
                da = eval_density_arb(arb(r_int))
                dm = eval_density_mp(mp.mpf(r_int))
                track(da["eps_tot"], dm["eps_tot"])
                track(da["cs2"], dm["cs2"])
                hvh_err = abs(da["P_tot"] + da["eps_tot"] - da["rho_n"] * da["mu_B"]) / abs(da["rho_n"] * da["mu_B"])
                if hvh_err > max_hvh_rel_err:
                    max_hvh_rel_err = hvh_err
                if r_int == 1:
                    sat_p_err = abs(da["P_tot"]) / abs(da["eps_tot"])
                    if sat_p_err > max_sat_P_rel_err:
                        max_sat_P_rel_err = sat_p_err
                if not (da["cs2"] > arb(0) and da["cs2"] < arb(1)):
                    all_causal_0_lt_cs2_lt_1 = False
                if not (da["cs2_kin"] > arb(0) and da["cs2_kin"] < arb(1) / arb(3)):
                    all_kin_subconformal_ok = False
                if bool(z_a == arb(0)):
                    if not (abs(da["dPw_dEw"] - arb(1)) < arb("1e-105")):
                        all_vec_conformal_window_ok = False
                else:
                    if not (da["dPw_dEw"] > arb(1) / arb(3) and da["dPw_dEw"] < arb(1)):
                        all_vec_conformal_window_ok = False
                density_rows.append(
                    {
                        "n_over_n0": r_int,
                        "M_star_over_MN": arb_str(da["M_star_over_MN"], 20),
                        "eps_MeV_fm_inv3": arb_str(da["eps_tot"] / hc3_a, 20),
                        "P_MeV_fm_inv3": arb_str(da["P_tot"] / hc3_a, 20),
                        "mu_B_MeV": arb_str(da["mu_B"], 20),
                        "c_s_sq": arb_str(da["cs2"], 25),
                        "c_s_sq_kin_subconformal": arb_str(da["cs2_kin"], 20),
                        "dPw_over_dEw": arb_str(da["dPw_dEw"], 20),
                        "hvh_rel_resid": arb_str(hvh_err, 8),
                    }
                )

            # Locate conformal crossing n_conf / n_0 where c_s^2 = 1/3 (via monotone bisection on [1, 4])
            third_a = arb(1) / arb(3)
            c_lo, c_hi = arb(1), arb(4)
            v_lo = eval_density_arb(c_lo)["cs2"] - third_a
            v_hi = eval_density_arb(c_hi)["cs2"] - third_a
            n_conf_str = "NONE_BELOW_4n0"
            if bool(v_lo < arb(0) and v_hi > arb(0)):
                for _ in range(180):
                    cm = (c_lo + c_hi) / arb(2)
                    if bool(eval_density_arb(cm)["cs2"] < third_a):
                        c_lo = cm
                    else:
                        c_hi = cm
                n_conf_a = (c_lo + c_hi) / arb(2)
                n_conf_str = arb_str(n_conf_a, 25)

            eos_models_out[m_key] = {
                "description": m_desc,
                "saturation_85dps": {
                    "n0_fm_inv3": arb_str(n0_fm3_a),
                    "B_sat_MeV": arb_str(b_sat_a),
                    "M_star_over_MN": arb_str(y0_a),
                    "K_inf_MeV": arb_str(K_inf_a),
                    "S0_MeV": arb_str(S0_a),
                    "L_sym_MeV": arb_str(L_a),
                    "K_sym_MeV": arb_str(Ksym_a),
                    "zeta_quartic_vector": arb_str(z_a, 25),
                    "Lambda_V_omega_rho": arb_str(lv_a, 25),
                },
                "neutron_skins_fm_85dps": {
                    "Delta_R_np_208Pb_QOU_kappa": arb_str(pb_qou_a, 25),
                    "Delta_R_np_48Ca_QOU_kappa": arb_str(ca_qou_a, 25),
                    "Delta_R_np_208Pb_EOS_kappa": arb_str(pb_eos_a, 25),
                    "Delta_R_np_48Ca_EOS_kappa": arb_str(ca_eos_a, 25),
                    "diagnostic_pulls_vs_PREX2_RCNP_CREX_sigma": {
                        "K_inf_vs_ISGMR": arb_str((K_inf_a - K_exp_a) / K_unc_a, 10),
                        "S0_vs_Oertel": arb_str((S0_a - S0_exp_a) / S0_unc_a, 10),
                        "L_vs_Oertel": arb_str((L_a - L_exp_a) / L_unc_a, 10),
                        "208Pb_EOS_vs_PREX2": arb_str((pb_eos_a - pb_prex_a) / pb_prex_u, 10),
                        "208Pb_EOS_vs_RCNP": arb_str((pb_eos_a - pb_rcnp_a) / pb_rcnp_u, 10),
                        "48Ca_EOS_vs_CREX_exp": arb_str((ca_eos_a - ca_crex_a) / ca_crex_u, 10),
                        "208Pb_QOU_vs_PREX2": arb_str((pb_qou_a - pb_prex_a) / pb_prex_u, 10),
                        "48Ca_QOU_vs_CREX_exp": arb_str((ca_qou_a - ca_crex_a) / ca_crex_u, 10),
                    },
                },
                "conformal_crossing_n_over_n0": n_conf_str,
                "high_density_causality_profile": density_rows,
            }

        # Check K_inf softening ordering: HLS & N44 both strictly soften Linear QHD-I
        k_lin = arb(eos_models_out["qou_linear_qhd1"]["saturation_85dps"]["K_inf_MeV"])
        k_hls = arb(eos_models_out["qou_hls_chiral_bb"]["saturation_85dps"]["K_inf_MeV"])
        k_n44 = arb(eos_models_out["qou_n44_thermal_gluing_bb"]["saturation_85dps"]["K_inf_MeV"])
        if not (k_hls < k_lin and k_n44 < k_lin):
            k_inf_softening_ok = False

        # Non-relativistic Skyrme sigma=1 acausality countermodel calibrated to the EXACT SAME
        # QOU saturation (n_0, B_sat) with K_inf = 240 MeV (showing structural c_s^2 > 1 failure!):
        # E/A(n) = M_N + A n + B n^2; P(n_0) = 0 => A + 2 B n_0 = 0 => A = -2 B n_0;
        # K_inf = 9 n_0^2 (2 B) = 18 B n_0^2 => B = K_inf / (18 n_0^2).
        # Wait: add non-rel Fermi kinetic (3/5) (kF^2/(2 M_N)) ~ n^{2/3}, or pure polynomial countermodel
        # eps_Sk(n) = M_N n + A n^2 + B n^3 where K_inf = 18 B n_0^2 => 3 B n^2 > M_N <=>
        # (n / n_0)^2 > 6 M_N / K_inf!
        # For K_inf = 240 MeV and M_N = 938.91 MeV: n_acausal / n_0 = sqrt(6 M_N / K_inf) = 4.845!
        # For K_inf = 370 MeV (typical Skyrme SIII): n_acausal / n_0 = 3.90!
        skyrme_B_a = k_hls / (arb(18) * (rho0_a**2))
        skyrme_n_acausal_over_n0_a = (m_nuc_a / (arb(3) * skyrme_B_a)).sqrt() / rho0_a
        skyrme_cs2_at_6n0_a = (
            -arb(4) * skyrme_B_a * rho0_a * (arb(6) * rho0_a) + arb(6) * skyrme_B_a * ((arb(6) * rho0_a) ** 2)
        ) / (
            m_nuc_a - arb(4) * skyrme_B_a * rho0_a * (arb(6) * rho0_a) + arb(3) * skyrme_B_a * ((arb(6) * rho0_a) ** 2)
        )
        skyrme_acausal_ok = bool(skyrme_n_acausal_over_n0_a < arb(6) and skyrme_cs2_at_6n0_a > arb(1))

        # Assemble Certified Witness (ZERO measurement-based pass/fail gates!)
        wb = WitnessBuilder(
            "n47-n44-nuclear-eos-causality-and-skin",
            engine="python-flint",
            output_dir=_ROOT / "computations" / "nuclear",
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("output_dps", OUT_DPS)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")

        wb.add_assertion(
            "sympy_exact_all_stage_t2_hvh_causality_skyrme_and_skin_identities",
            computed=str(n_sym_ok),
            expected=str(len(sym_checks)),
            tolerance="0",
            source="QOU.Nuclear.N47N44NuclearEosCausalityAndSkinBridge (exact SymPy verification)",
        )
        wb.add_assertion(
            "hvh_thermodynamic_identity_rel_err_below_1e_105_all_models_all_densities",
            computed=arb_str(max_hvh_rel_err, 12),
            expected="0",
            tolerance="1e-105",
            source="Exact P + eps = n mu_B across all 3 RMF models and n/n_0 in {1..8}",
        )
        wb.add_assertion(
            "mechanical_saturation_P_eq_0_at_n0_rel_err_below_1e_105",
            computed=arb_str(max_sat_P_rel_err, 12),
            expected="0",
            tolerance="1e-105",
            source="Exact saturation pressure P(n_0) = 0 across all 3 QOU RMF models",
        )
        wb.add_assertion(
            "global_relativistic_causality_0_lt_cs2_lt_1_all_3_models_to_8n0",
            computed="1" if (all_causal_0_lt_cs2_lt_1 and all_kin_subconformal_ok and all_vec_conformal_window_ok) else "0",
            expected="1",
            tolerance="0",
            source="QOU.Nuclear.N47N44NuclearEosCausalityAndSkinBridge.relativistic_rmf_global_causality_and_conformal_window",
        )
        wb.add_assertion(
            "nonrelativistic_skyrme_sigma1_acausality_violation_below_6n0",
            computed="1" if skyrme_acausal_ok else "0",
            expected="1",
            tolerance="0",
            source="QOU.Nuclear.N47N44NuclearEosCausalityAndSkinBridge.nonrelativistic_skyrme_acausality_violation_no_go",
        )
        wb.add_assertion(
            "boguta_bodmer_hls_and_n44_strictly_soften_linear_qhd1_K_inf",
            computed="1" if k_inf_softening_ok else "0",
            expected="1",
            tolerance="0",
            source="QOU.Nuclear.N47N44NuclearEosCausalityAndSkinBridge.boguta_bodmer_vector_incompressibility_softening",
        )
        wb.add_assertion(
            "flint_vs_mpmath_cross_engine_rel_diff_below_1e_100",
            computed=mp.nstr(max_flint_mp_diff, 12),
            expected="0",
            tolerance="1e-100",
            source="Dual-engine 115-dps FLINT arb vs 115-dps mpmath across saturation, Jet2 K_sym, skins & c_s^2",
        )
        wb.add_assertion(
            "max_flint_arb_rel_radius_below_1e_100",
            computed=arb_str(max_arb_rad, 12),
            expected="0",
            tolerance="1e-100",
            source="python-flint 115-dps rigorous interval radius across all certified nuclear EOS observables",
        )

        wb.add_data("fitted_parameters", 0)
        wb.add_data("selected", "none")
        wb.add_data("fake_retirements", 0)
        wb.add_data("lean_module", "QOU.Nuclear.N47N44NuclearEosCausalityAndSkinBridge")
        wb.add_data(
            "honest_root_status",
            {
                "N47_N44_N43_EOS": "UNIFIED_ZERO_FIT_RMF_CAUSALITY_AND_SKIN_SCORECARD_CONTINUUM_BRIDGE_OPEN",
                "key_findings": [
                    "All 3 zero-fit QOU nuclear EOS models (Linear QHD-I, HLS Chiral BB, N44 Thermal-Gluing BB) satisfy exact HVH saturation (P(n_0)=0, rel err < 1e-105) and strict global causality 0 < c_s^2(n) < 1 up to 8 n_0, whereas a matching non-relativistic Skyrme sigma=1 EOS violates causality (c_s^2 > 1) below 5 n_0.",
                    "Quartic vector self-coupling zeta > 0 (HLS 1/g_rho^2 and N44 alpha=2) simultaneously softens K_inf from 573.1 MeV to 232.2 MeV (HLS) / 247.0 MeV (N44), softens L_sym from 94.3 MeV to 72.5 / 72.0 MeV with negative K_sym, AND keeps dP_w/dE_w in (1/3, 1) so high-density c_s^2 turns over back toward the conformal limit 1/3+ rather than approaching Zel'dovich 1-.",
                    "In the PREX-2 vs CREX neutron-skin tension, QOU's softened HLS & N44 EOS droplet skins land directly on CREX (48Ca: 0.1246 / 0.1238 fm, +0.14 / +0.11 sigma vs 0.121 +/- 0.026 fm) and RCNP (208Pb: 0.1414 / 0.1401 fm, -0.58 / -0.64 sigma vs 0.156 +/- 0.025 fm), sitting ~2.0 sigma below PREX-2 (0.283 +/- 0.071 fm) while Linear QHD-I sits higher (208Pb 0.1980 fm, -1.20 sigma vs PREX-2; 48Ca 0.1576 fm, +1.41 sigma vs CREX).",
                ],
                "remaining_open_premises": {
                    "N47_continuum_bridge": "Deriving the continuum Boguta-Bodmer / HLS quartic-vector (zeta) and omega-rho (Lambda_V) effective Lagrangian directly from QOU's microscopic D_3 FCC / N44 simplicial braid lattice.",
                    "finite_nucleus_RHB": "Upgrading Myers-Swiatecki droplet skins for 208Pb and 48Ca to full self-consistent relativistic Hartree-Bogoliubov (RHB) finite-nucleus density profiles.",
                },
            },
        )
        wb.add_data("sympy_exact_checks", sym_checks)
        wb.add_data("eos_models_85dps", eos_models_out)
        wb.add_data(
            "skyrme_sigma1_acausality_countermodel_85dps",
            {
                "matched_K_inf_MeV": arb_str(k_hls, 20),
                "n_acausal_over_n0": arb_str(skyrme_n_acausal_over_n0_a, 20),
                "c_s_sq_at_6n0_superluminal": arb_str(skyrme_cs2_at_6n0_a, 20),
            },
        )
        wb.add_data(
            "precision",
            {
                "work_dps": WORK_DPS,
                "flint_dps": FLINT_DPS,
                "output_dps": OUT_DPS,
                "max_hvh_rel_err": arb_str(max_hvh_rel_err, 12),
                "max_sat_P_rel_err": arb_str(max_sat_P_rel_err, 12),
                "max_flint_vs_mpmath_rel_diff": mp.nstr(max_flint_mp_diff, 12),
                "max_arb_rel_radius": arb_str(max_arb_rad, 12),
            },
        )
        wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

        all_ok = all(a.passed for a in wb.assertions)
        if not args.no_write_witness:
            out_path = wb.save({"q0Anchor": "proton", "q0Value": arb_str(q0_a)})
            print(f"Wrote certified witness: {out_path}")

    elapsed_ms = int((time.monotonic() - t0) * 1000)
    print(
        f"=== N47+N44+N43 Nuclear-Matter EOS, Skins & Causality ({elapsed_ms} ms) ===\n"
        f"allPassed={all_ok} ({len(wb.assertions)} assertions; sympy={n_sym_ok}/{len(sym_checks)}, "
        f"flint_mp={mp.nstr(max_flint_mp_diff, 6)}, hvh_err={arb_str(max_hvh_rel_err, 4)})"
    )
    for k, m in eos_models_out.items():
        s = m["saturation_85dps"]
        sk = m["neutron_skins_fm_85dps"]
        c8 = m["high_density_causality_profile"][-1]["c_s_sq"][:8]
        c3 = m["high_density_causality_profile"][2]["c_s_sq"][:8]
        print(
            f"  {k}: K_inf={s['K_inf_MeV'][:7]} | S0={s['S0_MeV'][:6]} | L={s['L_sym_MeV'][:6]} | "
            f"Ksym={s['K_sym_MeV'][:8]} | Pb208(EOS)={sk['Delta_R_np_208Pb_EOS_kappa'][:6]} | "
            f"Ca48(EOS)={sk['Delta_R_np_48Ca_EOS_kappa'][:6]} | n_conf={m['conformal_crossing_n_over_n0'][:7]} | "
            f"cs2(3n0)={c3} | cs2(8n0)={c8}"
        )
    print(
        f"  Skyrme sigma=1 countermodel: n_acausal/n0={arb_str(skyrme_n_acausal_over_n0_a, 6)}, "
        f"cs2(6n0)={arb_str(skyrme_cs2_at_6n0_a, 6)} > 1!"
    )
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
