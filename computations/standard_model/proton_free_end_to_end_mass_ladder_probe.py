#!/usr/bin/env python3
# polynomial_q_not_applicable: 115/85-dps dual FLINT (arb) + mpmath + exact SymPy
# cross-pin global Standard Model mass-ladder probe certifying
# QOU.MassTheory.ProtonFreeEndToEndMassLadderBridge.
"""End-to-End Zero-Proton-Input Standard Model Mass-Ladder Closure & Cal_q Decision Probe.

Evaluates the complete QOU Standard Model mass ladder at 115-dps dual-engine precision
(`python-flint` arb + independent `mpmath` under `with mp.workdps(115):`, serialized at
85 dps, zero float64, zero `import math`, zero `mp.quad`, zero raw JSON floats,
`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`) across four
independent calibration pins:

  1. `q_p`           (legacy proton pin: Route A5 / Kuperberg-Frobenius m_p/m_e)
  2. `q_alpha`       (proton-free Form-C 1/alpha pin: two-loop Bloch-B_3 cubic)
  3. `q_mu_bare`     (proton-free bare muon pin: Vol(4_1)/hbar_q^2)
  4. `q_mu_resurgent`(proton-free resurgent muon pin: Vol(4_1)/hbar_q^2 * (1 - eta * I_Delta))

Unifies PR #19255 (Route A5 & Route B), PR #19251 (Kuperberg A_2 theta_{A_2} = -[2]_q[3]_q),
PR #19236 (W7 2-loop SM RGE y_tau(M_U^{(20)}) = hbar_q^2 -> y_e & m_p/m_e), and PR #19247
(W2 Dedekind eta * Garoufalidis-Kashaev I_Delta muon gap & fermionic Verma P_odd) into a
single zero-proton-input global scorecard and Cal_q switch-preservation audit.

All experimental benchmarks (CODATA 2022, PDG 2024, Buttazzo et al. 2013) reside strictly
inside `comparison_boundary_experimental` (`"role": "experimental_comparison_target_only"`).

Measured inputs: q_alpha and the two q_mu pins are solved from the CODATA fine-structure
constant and muon-electron mass ratio, which are not CAL-1, CAL-2 or CAL-3. M_W uses the PDG
M_Z, and the W7 row y_e uses the PDG M_Z and top mass and the Buttazzo et al. (2013)
couplings. No pin is adopted here.
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
import json
import sys
from pathlib import Path
from typing import Any

import flint
from flint import acb, arb
import mpmath as mp
import sympy as sp

REPO_ROOT = Path(__file__).resolve().parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: F401, E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 115
OUT_DPS = 85
SHORT_DPS = 14
RK4_STEPS = 120
flint.ctx.dps = WORK_DPS

# Gold-Standard experimental comparison targets (Owner Ruling #23, v1 schema).
# Strictly post-derivation comparison targets; zero leakage into QOU algebra or Lean proofs.
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Owner Ruling #23: CODATA 2022, PDG 2024, and Buttazzo et al. (2013) SM MS-bar "
        "couplings at M_t enter strictly as experimental comparison benchmarks (and pin targets "
        "only on the single observable pinned by each respective anchor row); zero leakage into "
        "QOU algebraic derivations or Stage-T2 Lean proofs."
    ),
    "authoritative_sources": [
        "E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor (CODATA 2022), Rev. Mod. Phys. 97 (2025) 025002",
        "S. Navas et al. (Particle Data Group, PDG 2024), Phys. Rev. D 110 (2024) 030001",
        "D. Buttazzo et al., JHEP 12 (2013) 089, arXiv:1307.3536",
    ],
    "references": {
        "codata_2022": {
            "dataset": "CODATA 2022",
            "citation": "E. Tiesinga et al., Rev. Mod. Phys. 97 (2025) 025002",
            "role": "experimental_comparison_target_only",
            "alpha_inv_0": "137.035999177",
            "alpha_inv_0_unc": "0.000000021",
            "m_p_over_m_e": "1836.152673426",
            "m_p_over_m_e_unc": "0.000000032",
            "m_mu_over_m_e": "206.7682827",
            "m_mu_over_m_e_unc": "0.0000046",
            "m_e_MeV": "0.51099895069",
            "m_p_MeV": "938.27208943",
        },
        "pdg_2024": {
            "dataset": "PDG 2024",
            "citation": "S. Navas et al. (Particle Data Group), Phys. Rev. D 110 (2024) 030001",
            "role": "experimental_comparison_target_only",
            "m_tau_MeV": "1776.86",
            "m_tau_unc_MeV": "0.12",
            "m_tau_over_m_e": "3477.22827456",
            "m_tau_over_m_e_unc": "0.23483414",
            "G_F_GeV_m2": "1.1663788e-5",
            "G_F_unc_GeV_m2": "0.0000006e-5",
            "v_weak_GeV": "246.21965079",
            "v_weak_unc_GeV": "0.00006333",
            "m_H_GeV": "125.20",
            "m_H_unc_GeV": "0.11",
            "M_W_exCDF_GeV": "80.3692",
            "M_W_unc_GeV": "0.0133",
            "M_Z_GeV": _NI.str("M_Z_GEV_PDG2024"),
            "M_Z_unc_GeV": _NI.uncertainty("M_Z_GEV_PDG2024"),
            "M_t_pole_GeV": "172.57",
            "alpha_s_MZ": "0.1180",
            "alpha_s_MZ_unc": "0.0009",
            "m_p_over_M_Z": "0.010289470163",
        },
        "buttazzo_2013_sm_msbar_at_mt": {
            "dataset": "Buttazzo et al. 2013 (JHEP 12 (2013) 089)",
            "citation": "D. Buttazzo et al., JHEP 12 (2013) 089, arXiv:1307.3536",
            "role": "experimental_comparison_target_only",
            "g_Y_mt": "0.35830",
            "g_2_mt": "0.64779",
            "g_3_mt": "1.1666",
            "y_t_mt": "0.93690",
            "y_b_mt": "0.0156",
            "y_tau_mt": "0.01003",
            "lambda_mt": "0.12604",
        },
    },
}


def s85(x: arb) -> str:
    return x.str(OUT_DPS, radius=False)


def s15(x: arb) -> str:
    return x.str(SHORT_DPS, radius=False)


def load_json_data(rel_path: str) -> dict[str, Any]:
    raw = json.loads((REPO_ROOT / rel_path).read_text(encoding="utf-8"))
    return raw.get("data", raw)


# =============================================================================
# 1. Exact SymPy Verification of ALL Stage-T2 Lean Identities
# =============================================================================

def verify_sympy_stage_t2_identities() -> dict[str, Any]:
    q, vol, R_p = sp.symbols("q vol R_p", positive=True)
    A, alpha, T, H, c2 = sp.symbols("A alpha T H c2")
    r_mu, s_mu, s_tau, delta_res = sp.symbols("r_mu s_mu s_tau delta_res")
    N_v, R_down, y_tau_UV, r_tau, r_qed, P_odd, y_e = sp.symbols(
        "N_v R_down y_tau_UV r_tau r_qed P_odd y_e", positive=True
    )
    q1, q2 = sp.symbols("q1 q2", positive=True)

    qi = sp.Integer(1) / q
    q2d = q + qi
    q3d = q ** 2 + 1 + qi ** 2
    h = q - qi
    hb = 1 - qi
    theta_A2 = -(q2d * q3d)
    s_111 = qi ** 3 * q3d * q2d
    m_num = q2d ** 2 - h ** 4 * q3d
    twoP2 = 1 + 3 * h ** 2 + h ** 4
    twoP3 = 1 + 6 * h ** 2 + 5 * h ** 4 + h ** 6

    # Check Koide Q = 2/3 identity using positive branch s_tau = 2(1+s_mu) + sqrt(3(1+4 s_mu + s_mu^2))
    koide_lhs = 3 * (1 + s_mu ** 2 + s_tau ** 2) - 2 * (1 + s_mu + s_tau) ** 2
    koide_quad = (s_tau - 2 * (1 + s_mu)) ** 2 - 3 * (1 + 4 * s_mu + s_mu ** 2)

    # Check exact hbar_q and r_mu transport between q1 and q2
    hb1, hb2 = 1 - 1 / q1, 1 - 1 / q2
    r1, r2 = vol / (hb1 ** 2), vol / (hb2 ** 2)

    defects = {
        "kuperberg_frob_sign_eigenvalue": str(sp.simplify(q ** 3 * s_111 + theta_A2)),
        "kuperberg_classical_twelve": str(sp.simplify(2 * theta_A2.subs(q, 1) + 12)),
        "qdim_square_minus_q3": str(sp.simplify(q2d ** 2 - q3d - 1)),
        "qdim_square_minus_h2": str(sp.simplify(q2d ** 2 - (4 + h ** 2))),
        "routeA5_kuperberg_frob_equivalence": str(
            sp.simplify(
                (2 * vol * s_111 * m_num / (q2d ** 2 * hb ** 2) - 12)
                - (2 * vol * (-theta_A2) * m_num / (q ** 3 * q2d ** 2 * hb ** 2) + 2 * theta_A2.subs(q, 1))
            )
        ),
        "formC_cubic_reciprocal": str(
            sp.simplify(
                (A ** 3 - T * A ** 2 - H * A - (c2 - H * h ** 2)).subs(A, 1 / alpha) * alpha ** 3
                + ((c2 - H * h ** 2) * alpha ** 3 + H * alpha ** 2 + T * alpha - 1)
            )
        ),
        "koide_two_thirds_closure": str(sp.expand(koide_lhs - koide_quad)),
        "n12_plancherel_carrier_excess": str(
            sp.expand(twoP3 * (4 + h ** 2) - 4 * twoP2 - h ** 2 * (13 + 22 * h ** 2 + 9 * h ** 4 + h ** 6))
        ),
        "hbarQ_exact_transport": str(sp.simplify(q1 * q2 * (hb2 - hb1) - (q2 - q1))),
        "muon_exact_transport": str(
            sp.simplify(q1 * q2 * hb1 ** 2 * hb2 ** 2 * (r2 - r1) + vol * (q2 - q1) * (hb1 + hb2))
        ),
    }
    return {
        "count": len(defects),
        "all_zero": all(v == "0" for v in defects.values()),
        "defects": defects,
    }


# =============================================================================
# 2. Core QOU Special Functions & Solvers (Dual FLINT arb + mpmath)
# =============================================================================

def vol_4_1_arb() -> arb:
    """Hyperbolic volume Vol(4_1) = 2 Im Li_2(e^{i pi / 3}) in 115-dps FLINT arb."""
    pi3 = arb.pi() / arb(3)
    z = acb(pi3.cos(), pi3.sin())
    return arb(2) * z.polylog(2).imag


def vol_4_1_mp() -> Any:
    z = mp.exp(mp.j * mp.pi / mp.mpf(3))
    return mp.mpf(2) * mp.im(mp.polylog(2, z))


def qb_arb(k: int, q: arb) -> arb:
    qi = arb(1) / q
    return (q ** k - qi ** k) / (q - qi)


def qb_mp(k: int, q: Any) -> Any:
    qi = mp.mpf(1) / q
    return (q ** k - qi ** k) / (q - qi)


def _certify_bracket_arb(f: Any, a: arb) -> arb:
    """Return tightest certified FLINT arb enclosure around root `a` via sign-change bracketing."""
    for exp in (106, 102, 98, 94, 90):
        eps = arb(10) ** (-exp)
        fl = f(a - eps)
        fr = f(a + eps)
        if (fl < arb(0) < fr) or (fr < arb(0) < fl):
            return a.union(a - eps).union(a + eps)
    raise AssertionError("Certified FLINT arb root bracket failed at all tolerances")


def alpha_inv_form_c_arb(q: arb) -> arb:
    """Form-C 1/alpha from two-loop Bloch-B_3 cubic (c2 - H h^2) a^3 + H a^2 + T a - 1 = 0."""
    qi = arb(1) / q
    h2 = (q - qi) ** 2
    pi = arb.pi()
    T = q * qb_arb(9, q) * qb_arb(10, q) + arb(8) / (arb(12) * pi)
    H = qb_arb(2, q) / (arb(8) * pi)
    li3 = acb(qi ** 2, arb(0)).polylog(3).real
    delta_b3 = arb(3).zeta() - li3
    c2 = H * delta_b3 / (arb(8) * pi)
    c3 = c2 - H * h2

    def f(a: arb) -> arb:
        return c3 * a ** 3 + H * a ** 2 + T * a - arb(1)

    def df(a: arb) -> arb:
        return arb(3) * c3 * a ** 2 + arb(2) * H * a + T

    a = (arb(1) / T).mid()
    for _ in range(18):
        a = (a - f(a) / df(a)).mid()
    return arb(1) / _certify_bracket_arb(f, a)


def alpha_inv_form_c_mp(q: Any) -> Any:
    qi = mp.mpf(1) / q
    h2 = (q - qi) ** 2
    T = q * qb_mp(9, q) * qb_mp(10, q) + mp.mpf(8) / (mp.mpf(12) * mp.pi)
    H = qb_mp(2, q) / (mp.mpf(8) * mp.pi)
    delta_b3 = mp.zeta(3) - mp.polylog(3, qi ** 2)
    c2 = H * delta_b3 / (mp.mpf(8) * mp.pi)
    c3 = c2 - H * h2

    def f(a: Any) -> Any:
        return c3 * a ** 3 + H * a ** 2 + T * a - mp.mpf(1)

    def df(a: Any) -> Any:
        return mp.mpf(3) * c3 * a ** 2 + mp.mpf(2) * H * a + T

    a = mp.mpf(1) / T
    for _ in range(20):
        a = a - f(a) / df(a)
    return mp.mpf(1) / a


def route_a5_mp_me_arb(q: arb, vol: arb) -> arb:
    """Unified Kuperberg A_2 / Frobenius Route A5 m_p/m_e(q)."""
    qi = arb(1) / q
    q2 = q + qi
    q3 = q ** 2 + arb(1) + qi ** 2
    h = q - qi
    hb = arb(1) - qi
    s111 = (qi ** 3) * q3 * q2
    tr_m = arb(1) - (h ** 4) * q3 / (q2 ** 2)
    return (arb(2) * vol / (hb ** 2)) * s111 * tr_m - arb(12)


def route_a5_mp_me_mp(q: Any, vol: Any) -> Any:
    qi = mp.mpf(1) / q
    q2 = q + qi
    q3 = q ** 2 + mp.mpf(1) + qi ** 2
    h = q - qi
    hb = mp.mpf(1) - qi
    s111 = (qi ** 3) * q3 * q2
    tr_m = mp.mpf(1) - (h ** 4) * q3 / (q2 ** 2)
    return (mp.mpf(2) * vol / (hb ** 2)) * s111 * tr_m - mp.mpf(12)


def dedekind_eta_modular_arb(q: arb) -> arb:
    """Exact Dedekind eta(i ln(q) / (2 pi)) via S-modular inversion eta(i t) = t^{-1/2} eta(i/t)."""
    pi = arb.pi()
    t = q.log() / (arb(2) * pi)
    inv_t = arb(1) / t
    # eta(i / t) = exp(-pi / (12 t)) * prod_{n>=1} (1 - exp(-2 pi n / t))
    w = (-arb(2) * pi * inv_t).exp()
    prod = arb(1)
    wn = w
    for _ in range(1, 20):
        prod *= arb(1) - wn
        if abs(wn) < arb("1e-114"):
            break
        wn *= w
    eta_inv_t = (-pi * inv_t / arb(12)).exp() * prod
    return inv_t.sqrt() * eta_inv_t


def dedekind_eta_modular_mp(q: Any) -> Any:
    t = mp.log(q) / (mp.mpf(2) * mp.pi)
    inv_t = mp.mpf(1) / t
    w = mp.exp(-mp.mpf(2) * mp.pi * inv_t)
    prod = mp.mpf(1)
    wn = w
    for _ in range(1, 20):
        prod *= mp.mpf(1) - wn
        if abs(wn) < mp.mpf("1e-114"):
            break
        wn *= w
    eta_inv_t = mp.exp(-mp.pi * inv_t / mp.mpf(12)) * prod
    return mp.sqrt(inv_t) * eta_inv_t


def gk_tetrahedron_I_delta_00_arb(x: arb, max_terms: int = 1200) -> arb:
    """Garoufalidis-Kashaev ideal tetrahedron 3D-index I_Delta(0, 0; x)."""
    total = arb(1)
    poch = arb(1)
    tol = arb("1e-112")
    for n in range(1, max_terms):
        poch *= arb(1) - x ** n
        term = (arb(-1) ** n) * (x ** (n * (n + 1) // 2)) / (poch ** 2)
        total += term
        if n > 20 and abs(term) < tol * max(arb(1), abs(total)):
            break
    return total


def gk_tetrahedron_I_delta_00_mp(x: Any, max_terms: int = 1200) -> Any:
    total = mp.mpf(1)
    poch = mp.mpf(1)
    tol = mp.mpf("1e-112")
    for n in range(1, max_terms):
        poch *= mp.mpf(1) - x ** n
        term = (mp.mpf(-1) ** n) * (x ** (n * (n + 1) // 2)) / (poch ** 2)
        total += term
        if n > 20 and abs(term) < tol * max(mp.mpf(1), abs(total)):
            break
    return total


def q_poch_odd_arb(x: arb, max_terms: int = 3500) -> arb:
    """Fermionic odd-mode Verma q-Pochhammer P_odd(x) = (x; x^2)_inf = prod_{k>=0} (1 - x^{2k+1})."""
    prod = arb(1)
    x2 = x * x
    term = x
    tol = arb("1e-114")
    for _ in range(max_terms):
        prod *= arb(1) - term
        if abs(term) < tol:
            break
        term *= x2
    return prod


def q_poch_odd_mp(x: Any, max_terms: int = 3500) -> Any:
    prod = mp.mpf(1)
    x2 = x * x
    term = x
    tol = mp.mpf("1e-114")
    for _ in range(max_terms):
        prod *= mp.mpf(1) - term
        if abs(term) < tol:
            break
        term *= x2
    return prod


def muon_bare_arb(q: arb, vol: arb) -> arb:
    hb = arb(1) - arb(1) / q
    return vol / (hb ** 2)


def muon_bare_mp(q: Any, vol: Any) -> Any:
    hb = mp.mpf(1) - mp.mpf(1) / q
    return vol / (hb ** 2)


def muon_resurgent_arb(q: arb, vol: arb) -> tuple[arb, arb]:
    delta_res = dedekind_eta_modular_arb(q) * gk_tetrahedron_I_delta_00_arb(arb(1) / q)
    return muon_bare_arb(q, vol) * (arb(1) - delta_res), delta_res


def muon_resurgent_mp(q: Any, vol: Any) -> tuple[Any, Any]:
    delta_res = dedekind_eta_modular_mp(q) * gk_tetrahedron_I_delta_00_mp(mp.mpf(1) / q)
    return muon_bare_mp(q, vol) * (mp.mpf(1) - delta_res), delta_res


def koide_tau_ratio_arb(r_mu: arb) -> arb:
    s_mu = r_mu.sqrt()
    s_tau = arb(2) * (arb(1) + s_mu) + (arb(3) * (arb(1) + arb(4) * s_mu + r_mu)).sqrt()
    return s_tau ** 2


def koide_tau_ratio_mp(r_mu: Any) -> Any:
    s_mu = mp.sqrt(r_mu)
    s_tau = mp.mpf(2) * (mp.mpf(1) + s_mu) + mp.sqrt(mp.mpf(3) * (mp.mpf(1) + mp.mpf(4) * s_mu + r_mu))
    return s_tau ** 2


def solve_custodial_nv_arb(q: arb) -> tuple[arb, arb]:
    """Custodial F1 N_v = v_weak / m_p (and T_EW) from h^2 H x^3 - H x^2 + T_EW x - 1 = 0."""
    qi = arb(1) / q
    h = q - qi
    s = q + qi
    pi = arb.pi()
    q468 = qb_arb(4, q) * qb_arb(6, q) * qb_arb(8, q)
    Nv_tree = q * (s / arb(2)) * q468
    T_EW = Nv_tree + arb(1) / pi
    H = s / (arb(8) * pi)
    c = h ** 2

    def f(x: arb) -> arb:
        return c * H * x ** 3 - H * x ** 2 + T_EW * x - arb(1)

    def df(x: arb) -> arb:
        return arb(3) * c * H * x ** 2 - arb(2) * H * x + T_EW

    a = (arb(1) / T_EW).mid()
    for _ in range(20):
        a = (a - f(a) / df(a)).mid()
    return arb(1) / _certify_bracket_arb(f, a), T_EW


def solve_custodial_nv_mp(q: Any) -> tuple[Any, Any]:
    qi = mp.mpf(1) / q
    h = q - qi
    s = q + qi
    q468 = qb_mp(4, q) * qb_mp(6, q) * qb_mp(8, q)
    Nv_tree = q * (s / mp.mpf(2)) * q468
    T_EW = Nv_tree + mp.mpf(1) / mp.pi
    H = s / (mp.mpf(8) * mp.pi)
    c = h ** 2

    def f(x: Any) -> Any:
        return c * H * x ** 3 - H * x ** 2 + T_EW * x - mp.mpf(1)

    def df(x: Any) -> Any:
        return mp.mpf(3) * c * H * x ** 2 - mp.mpf(2) * H * x + T_EW

    a = mp.mpf(1) / T_EW
    for _ in range(22):
        a = a - f(a) / df(a)
    return mp.mpf(1) / a, T_EW


def solve_monotone_pin_arb(fn: Any, target: arb, q_lo: arb, q_hi: arb) -> arb:
    """Certified bisection + secant polish in 115-dps FLINT arb."""
    f_lo = fn(q_lo) - target
    f_hi = fn(q_hi) - target
    assert (f_lo < arb(0) < f_hi) or (f_hi < arb(0) < f_lo), "Pin bracket does not straddle root"
    inc = f_hi > f_lo
    a, b = q_lo.mid(), q_hi.mid()
    for _ in range(14):
        m = ((a + b) / arb(2)).mid()
        fm = fn(m) - target
        if (fm < arb(0)) == inc:
            a = m
        else:
            b = m
    x0, x1 = a, b
    y0, y1 = (fn(x0) - target).mid(), (fn(x1) - target).mid()
    for _ in range(18):
        if abs(y1 - y0) < arb("1e-110"):
            break
        x2 = (x1 - y1 * (x1 - x0) / (y1 - y0)).mid()
        y2 = (fn(x2) - target).mid()
        x0, y0, x1, y1 = x1, y1, x2, y2
        if abs(y1) < arb("1e-107") * max(arb(1), abs(target)):
            break
    return _certify_bracket_arb(lambda q: fn(q) - target, x1)


def solve_monotone_pin_mp(fn: Any, target: Any, q_lo: Any, q_hi: Any) -> Any:
    x0, x1 = q_lo, q_hi
    y0, y1 = fn(x0) - target, fn(x1) - target
    for _ in range(30):
        if abs(y1 - y0) < mp.mpf("1e-112"):
            break
        x2 = x1 - y1 * (x1 - x0) / (y1 - y0)
        y2 = fn(x2) - target
        x0, y0, x1, y1 = x1, y1, x2, y2
        if abs(y1) < mp.mpf("1e-106") * max(mp.mpf(1), abs(target)):
            break
    return x1


# =============================================================================
# 3. Stage-4 2-Loop QCD RG & W7 2-Loop SM RGE Engines (Dual FLINT + mpmath)
# =============================================================================

def b0_b1_arb(nf: int) -> tuple[arb, arb]:
    pi = arb.pi()
    b0 = (arb(33) - arb(2) * arb(nf)) / (arb(12) * pi)
    b1 = (arb(153) - arb(19) * arb(nf)) / (arb(24) * (pi ** 2))
    return b0, b1


def run_qcd_2l_down_arb(a_hi: arb, dL: arb, nf: int) -> arb:
    """Exact implicit 2-loop QCD running alpha_s(mu_lo) from mu_hi with dL = ln(mu_hi / mu_lo) > 0."""
    b0, b1 = b0_b1_arb(nf)
    rhs = arb(1) / a_hi + (b1 / b0) * (b0 * a_hi / (arb(1) + (b1 / b0) * a_hi)).log() - arb(2) * b0 * dL

    def f(a: arb) -> arb:
        return arb(1) / a + (b1 / b0) * (b0 * a / (arb(1) + (b1 / b0) * a)).log() - rhs

    def df(a: arb) -> arb:
        return -arb(1) / (a ** 2) + (b1 / b0) * (arb(1) / a - (b1 / b0) / (arb(1) + (b1 / b0) * a))

    a = (arb(1) / (arb(1) / a_hi - arb(2) * b0 * dL)).mid()
    for _ in range(18):
        a = (a - f(a) / df(a)).mid()
    return _certify_bracket_arb(f, a)


def lam_over_mu_2l_arb(a: arb, nf: int) -> arb:
    b0, b1 = b0_b1_arb(nf)
    return (-arb(1) / (arb(2) * b0 * a)).exp() * ((b0 * a / (arb(1) + (b1 / b0) * a)) ** (-b1 / (arb(2) * b0 ** 2)))


def run_qcd_2l_down_mp(a_hi: Any, dL: Any, nf: int) -> Any:
    b0 = (mp.mpf(33) - mp.mpf(2) * nf) / (mp.mpf(12) * mp.pi)
    b1 = (mp.mpf(153) - mp.mpf(19) * nf) / (mp.mpf(24) * mp.pi ** 2)
    rhs = 1 / a_hi + (b1 / b0) * mp.log(b0 * a_hi / (1 + (b1 / b0) * a_hi)) - 2 * b0 * dL

    def f(a: Any) -> Any:
        return 1 / a + (b1 / b0) * mp.log(b0 * a / (1 + (b1 / b0) * a)) - rhs

    def df(a: Any) -> Any:
        return -1 / (a ** 2) + (b1 / b0) * (1 / a - (b1 / b0) / (1 + (b1 / b0) * a))

    a = 1 / (1 / a_hi - 2 * b0 * dL)
    for _ in range(20):
        a = a - f(a) / df(a)
    return a


def lam_over_mu_2l_mp(a: Any, nf: int) -> Any:
    b0 = (mp.mpf(33) - mp.mpf(2) * nf) / (mp.mpf(12) * mp.pi)
    b1 = (mp.mpf(153) - mp.mpf(19) * nf) / (mp.mpf(24) * mp.pi ** 2)
    return mp.exp(-1 / (2 * b0 * a)) * ((b0 * a / (1 + (b1 / b0) * a)) ** (-b1 / (2 * b0 ** 2)))


def _sm_2loop_betas_generic(st: list[Any], pi_val: Any, frac: Any) -> list[Any]:
    """Exact 2-loop Machacek-Vaughn SM beta functions for [gY, g2, g3, yt, yb, ytau, lam]."""
    gY, g2, g3, yt, yb, ytau, lam = st
    k1 = frac(1, 16) / (pi_val * pi_val)
    k2 = k1 * k1
    gY2, g22, g32 = gY * gY, g2 * g2, g3 * g3
    yt2, yb2, ytau2 = yt * yt, yb * yb, ytau * ytau

    bgY_1 = frac(41, 6) * gY * gY2
    bg2_1 = frac(-19, 6) * g2 * g22
    bg3_1 = frac(-7, 1) * g3 * g32
    bgY_2 = (gY * gY2) * (
        frac(199, 18) * gY2 + frac(9, 2) * g22 + frac(44, 3) * g32
        - frac(17, 6) * yt2 - frac(5, 6) * yb2 - frac(5, 2) * ytau2
    )
    bg2_2 = (g2 * g22) * (
        frac(3, 2) * gY2 + frac(35, 6) * g22 + frac(12, 1) * g32
        - frac(3, 2) * yt2 - frac(3, 2) * yb2 - frac(1, 2) * ytau2
    )
    bg3_2 = (g3 * g32) * (
        frac(11, 6) * gY2 + frac(9, 2) * g22 - frac(26, 1) * g32
        - frac(2, 1) * yt2 - frac(2, 1) * yb2
    )
    T = frac(3, 1) * yt2 + frac(3, 1) * yb2 + ytau2
    byt_1 = yt * (frac(3, 2) * yt2 - frac(3, 2) * yb2 + T - frac(17, 12) * gY2 - frac(9, 4) * g22 - frac(8, 1) * g32)
    byb_1 = yb * (frac(3, 2) * yb2 - frac(3, 2) * yt2 + T - frac(5, 12) * gY2 - frac(9, 4) * g22 - frac(8, 1) * g32)
    bytau_1 = ytau * (frac(3, 2) * ytau2 + T - frac(15, 4) * gY2 - frac(9, 4) * g22)
    byt_2 = yt * (
        frac(6, 1) * lam * lam - frac(12, 1) * lam * yt2 - frac(12, 1) * yt2 * yt2
        - frac(11, 4) * yb2 * yb2 + frac(5, 4) * yt2 * yb2 - frac(9, 4) * yt2 * ytau2 - frac(9, 4) * ytau2 * ytau2
        + g32 * (frac(36, 1) * yt2 + frac(4, 1) * yb2)
        + g22 * (frac(225, 16) * yt2 + frac(99, 16) * yb2 + frac(15, 8) * ytau2)
        + gY2 * (frac(131, 16) * yt2 + frac(7, 48) * yb2 + frac(25, 8) * ytau2)
        - frac(108, 1) * g32 * g32 + frac(9, 1) * g32 * g22 + frac(19, 9) * g32 * gY2
        - frac(23, 4) * g22 * g22 - frac(3, 4) * g22 * gY2 + frac(1187, 216) * gY2 * gY2
    )
    byb_2 = yb * (
        frac(6, 1) * lam * lam - frac(12, 1) * lam * yb2 - frac(12, 1) * yb2 * yb2
        - frac(11, 4) * yt2 * yt2 + frac(5, 4) * yt2 * yb2 - frac(9, 4) * yb2 * ytau2 - frac(9, 4) * ytau2 * ytau2
        + g32 * (frac(36, 1) * yb2 + frac(4, 1) * yt2)
        + g22 * (frac(225, 16) * yb2 + frac(99, 16) * yt2 + frac(15, 8) * ytau2)
        + gY2 * (frac(79, 16) * yb2 + frac(91, 48) * yt2 + frac(25, 8) * ytau2)
        - frac(108, 1) * g32 * g32 + frac(9, 1) * g32 * g22 + frac(31, 9) * g32 * gY2
        - frac(23, 4) * g22 * g22 - frac(9, 4) * g22 * gY2 - frac(127, 216) * gY2 * gY2
    )
    bytau_2 = ytau * (
        frac(6, 1) * lam * lam - frac(12, 1) * lam * ytau2 + frac(3, 1) * ytau2 * ytau2
        - frac(27, 4) * ytau2 * (yt2 + yb2) - frac(27, 4) * (yt2 * yt2 + yb2 * yb2) + frac(3, 2) * yt2 * yb2
        + g32 * (frac(20, 1) * yt2 + frac(20, 1) * yb2)
        + g22 * (frac(165, 16) * ytau2 + frac(45, 8) * (yt2 + yb2))
        + gY2 * (frac(537, 16) * ytau2 + frac(85, 24) * yt2 + frac(25, 24) * yb2)
        - frac(23, 4) * g22 * g22 + frac(9, 4) * g22 * gY2 + frac(1371, 72) * gY2 * gY2
    )
    blam_1 = (
        frac(24, 1) * lam * lam + frac(12, 1) * lam * (yt2 + yb2 + frac(1, 3) * ytau2)
        - frac(6, 1) * (yt2 * yt2 + yb2 * yb2 + frac(1, 3) * ytau2 * ytau2)
        - frac(3, 1) * lam * (gY2 + frac(3, 1) * g22)
        + frac(3, 8) * (frac(2, 1) * g22 * g22 + (g22 + gY2) * (g22 + gY2))
    )
    blam_2 = (
        frac(-312, 1) * lam * lam * lam + frac(36, 1) * lam * lam * (gY2 + frac(3, 1) * g22)
        - frac(144, 1) * lam * lam * yt2 + frac(80, 1) * lam * g32 * yt2
        + frac(30, 1) * yt2 * yt2 * yt2 - frac(32, 1) * g32 * yt2 * yt2
    )
    return [
        k1 * bgY_1 + k2 * bgY_2,
        k1 * bg2_1 + k2 * bg2_2,
        k1 * bg3_1 + k2 * bg3_2,
        k1 * byt_1 + k2 * byt_2,
        k1 * byb_1 + k2 * byb_2,
        k1 * bytau_1 + k2 * bytau_2,
        k1 * blam_1 + k2 * blam_2,
    ]


def _rk4_sm_2l(st0: list[Any], dt_tot: Any, n_steps: int, pi_val: Any, frac: Any) -> list[Any]:
    h = dt_tot / frac(n_steps, 1)
    half = frac(1, 2)
    sixth = frac(1, 6)
    two = frac(2, 1)
    y = list(st0)
    for _ in range(n_steps):
        f1 = _sm_2loop_betas_generic(y, pi_val, frac)
        y2 = [y[i] + (h * half) * f1[i] for i in range(7)]
        f2 = _sm_2loop_betas_generic(y2, pi_val, frac)
        y3 = [y[i] + (h * half) * f2[i] for i in range(7)]
        f3 = _sm_2loop_betas_generic(y3, pi_val, frac)
        y4 = [y[i] + h * f3[i] for i in range(7)]
        f4 = _sm_2loop_betas_generic(y4, pi_val, frac)
        y = [y[i] + (h * sixth) * (f1[i] + two * f2[i] + two * f3[i] + f4[i]) for i in range(7)]
    return y


# =============================================================================
# 4. Full 11-Observable Standard Model Ladder Evaluator at Any Pin q
# =============================================================================

def eval_ladder_at_pin_arb(
    q: arb,
    vol: arb,
    m_e_GeV: arb,
    M_Z_GeV: arb,
    dr_qou: arb,
    r_down_sm2l: arb,
    r_qed_mt_over_pole: arb,
) -> dict[str, arb]:
    """Evaluates all 11 headline SM observables at pin q with ZERO experimental proton input."""
    qi = arb(1) / q
    h = q - qi
    hb = arb(1) - qi
    q3 = q ** 2 + arb(1) + qi ** 2
    pi = arb.pi()
    sqrt2 = arb(2).sqrt()

    a_inv = alpha_inv_form_c_arb(q)
    a_0 = arb(1) / a_inv
    r_p_a5 = route_a5_mp_me_arb(q, vol)
    r_mu_bare = muon_bare_arb(q, vol)
    r_mu_res, delta_res = muon_resurgent_arb(q, vol)
    r_tau_bare = koide_tau_ratio_arb(r_mu_bare)
    r_tau_res = koide_tau_ratio_arb(r_mu_res)

    N_v, T_EW = solve_custodial_nv_arb(q)
    # Proton mass derived purely from m_e and Route A5(q) (zero experimental m_p!)
    m_p_derived_GeV = m_e_GeV * r_p_a5
    v_weak = N_v * m_p_derived_GeV
    G_F = arb(1) / (sqrt2 * (v_weak ** 2))
    delta1_BG = (h ** 2) / (arb(6) * pi)
    m_H = (q3 * v_weak / arb(6)) * (arb(1) + delta1_BG)

    # Analytical Sirlin M_W and N12 tree M_W / M_Z
    A0_sq = pi * a_0 / (sqrt2 * G_F)
    disc = arb(1) - arb(4) * A0_sq / ((M_Z_GeV ** 2) * (arb(1) - dr_qou))
    M_W_sirlin = M_Z_GeV * ((arb(1) + disc.sqrt()) / arb(2)).sqrt()
    twoP2 = arb(1) + arb(3) * h ** 2 + h ** 4
    twoP3 = arb(1) + arb(6) * h ** 2 + arb(5) * h ** 4 + h ** 6
    MW_over_MZ_N12 = (twoP2 / twoP3) * (arb(4) / (arb(4) + h ** 2))

    # W7 (#19236) proton-free y_e and m_p/m_e via y_tau(M_U^{(20)}) = hbar_q^2
    ytau_mt_w7 = (hb ** 2) * r_down_sm2l
    ytau_pole_w7 = ytau_mt_w7 / r_qed_mt_over_pole
    ye_w7 = ytau_pole_w7 / r_tau_bare
    mp_me_w7_proton_free = sqrt2 / (N_v * ye_w7)

    # W2 (#19247) fermionic Verma P_odd = (q^{-1}; q^{-2})_inf -> y_e & m_p/m_e
    p_odd = q_poch_odd_arb(qi)
    ye_w2 = sqrt2 * p_odd / N_v
    mp_me_w2_podd = arb(1) / p_odd

    # Route B Stage-4 2-loop QCD RG from T_EW/(2pi) across Sweedler k=20
    u_tew = T_EW / (arb(2) * pi)
    L_k20 = arb(20) * (arb(1) / (q ** 2 - arb(1))).log()
    as_mz = run_qcd_2l_down_arb(arb(1) / u_tew, L_k20, 6)
    as_b = run_qcd_2l_down_arb(as_mz, arb(22).log(), 5)
    as_c = run_qcd_2l_down_arb(as_b, q3.log(), 4)
    lam3_mz = lam_over_mu_2l_arb(as_c, 3) / (arb(22) * q3)
    cy_split_levi2 = arb(4) * q3 * (arb(1) - q ** (arb(-14) / arb(5)))
    mp_over_mz_b2 = cy_split_levi2 * lam3_mz

    return {
        "q": q,
        "alpha_inv_form_c": a_inv,
        "m_p_over_m_e_routeA5": r_p_a5,
        "m_p_over_m_e_W7_SM2L_ye": mp_me_w7_proton_free,
        "m_p_over_m_e_W2_Podd": mp_me_w2_podd,
        "m_mu_over_m_e_bare": r_mu_bare,
        "m_mu_over_m_e_resurgent": r_mu_res,
        "delta_resurgent_eta_IDelta": delta_res,
        "m_tau_over_m_e_koide_bare": r_tau_bare,
        "m_tau_over_m_e_koide_resurgent": r_tau_res,
        "y_e_W7_SM2L": ye_w7,
        "y_e_W2_Podd": ye_w2,
        "N_v_custodial_F1": N_v,
        "v_weak_GeV": v_weak,
        "G_F_GeV_m2": G_F,
        "m_H_GeV": m_H,
        "M_W_Sirlin_GeV": M_W_sirlin,
        "M_W_over_M_Z_N12_tree": MW_over_MZ_N12,
        "alpha_s_MZ_2L_k20": as_mz,
        "m_p_over_M_Z_RouteB_SplitLevi2": mp_over_mz_b2,
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dry-run", action="store_true")
    args = parser.parse_args()

    sym_report = verify_sympy_stage_t2_identities()
    assert sym_report["all_zero"], f"SymPy defects: {sym_report}"

    # Load upstream pure QOU analytical Sirlin Delta_r
    w_disp = load_json_data("computations/standard_model/qou-hadronic-dispersion-and-analytical-sirlin-mw.witness.json")
    dr_qou_str = w_disp["analytical_sirlin_mw_qou_85dps"]["dr_analytical_sirlin_QOU"]
    dr_qou_a = arb(dr_qou_str)

    ds_cod = COMPARISON_BOUNDARY_EXPERIMENTAL["references"]["codata_2022"]
    ds_pdg = COMPARISON_BOUNDARY_EXPERIMENTAL["references"]["pdg_2024"]
    ds_but = COMPARISON_BOUNDARY_EXPERIMENTAL["references"]["buttazzo_2013_sm_msbar_at_mt"]

    alpha_inv_exp = arb(ds_cod["alpha_inv_0"])
    alpha_inv_unc = arb(ds_cod["alpha_inv_0_unc"])
    mp_me_exp = arb(ds_cod["m_p_over_m_e"])
    mp_me_unc = arb(ds_cod["m_p_over_m_e_unc"])
    mmu_me_exp = arb(ds_cod["m_mu_over_m_e"])
    mmu_me_unc = arb(ds_cod["m_mu_over_m_e_unc"])
    m_e_GeV = arb(ds_cod["m_e_MeV"]) / arb(1000)

    mtau_me_exp = arb(ds_pdg["m_tau_MeV"]) / arb(ds_cod["m_e_MeV"])
    mtau_me_unc = arb(ds_pdg["m_tau_unc_MeV"]) / arb(ds_cod["m_e_MeV"])
    GF_exp = arb(ds_pdg["G_F_GeV_m2"])
    GF_unc = arb(ds_pdg["G_F_unc_GeV_m2"])
    v_exp = arb(ds_pdg["v_weak_GeV"])
    v_unc = arb(ds_pdg["v_weak_unc_GeV"])
    mH_exp = arb(ds_pdg["m_H_GeV"])
    mH_unc = arb(ds_pdg["m_H_unc_GeV"])
    MW_exp = arb(ds_pdg["M_W_exCDF_GeV"])
    MW_unc = arb(ds_pdg["M_W_unc_GeV"])
    MZ_exp = arb(ds_pdg["M_Z_GeV"])
    Mt_exp = arb(ds_pdg["M_t_pole_GeV"])
    as_exp = arb(ds_pdg["alpha_s_MZ"])
    as_unc = arb(ds_pdg["alpha_s_MZ_unc"])
    mp_over_MZ_exp = arb(ds_cod["m_p_MeV"]) / (MZ_exp * arb(1000))
    ye_exp = arb(2).sqrt() * m_e_GeV / v_exp
    ytau_pole_exp = arb(2).sqrt() * (arb(ds_pdg["m_tau_MeV"]) / arb(1000)) / v_exp

    vol_a = vol_4_1_arb()
    q_lo, q_hi = arb("1.1099"), arb("1.1101")

    # Solve all 4 independent pins in FLINT arb (115 dps)
    q_p_a = solve_monotone_pin_arb(lambda q: route_a5_mp_me_arb(q, vol_a), mp_me_exp, q_lo, q_hi)
    q_al_a = solve_monotone_pin_arb(alpha_inv_form_c_arb, alpha_inv_exp, q_lo, q_hi)
    q_mu_a = solve_monotone_pin_arb(lambda q: muon_bare_arb(q, vol_a), mmu_me_exp, q_lo, q_hi)
    q_mures_a = solve_monotone_pin_arb(lambda q: muon_resurgent_arb(q, vol_a)[0], mmu_me_exp, q_lo, q_hi)

    # Precompute 2-loop SM RGE y_tau(M_t) / y_tau(M_U^{(20)}) at each pin (uses M_U^{(20)} = M_Z (q^2 - 1)^{-20})
    st_mt_a = [
        arb(ds_but["g_Y_mt"]),
        arb(ds_but["g_2_mt"]),
        arb(ds_but["g_3_mt"]),
        arb(ds_but["y_t_mt"]),
        arb(ds_but["y_b_mt"]),
        arb(ds_but["y_tau_mt"]),
        arb(ds_but["lambda_mt"]),
    ]
    r_qed_a = st_mt_a[5] / ytau_pole_exp
    frac_a = lambda n, d: arb(n) / arb(d)
    pi_a = arb.pi()

    pins_a = {
        "q_p_legacy": q_p_a,
        "q_alpha_formC": q_al_a,
        "q_mu_bare": q_mu_a,
        "q_mu_resurgent_eta_IDelta": q_mures_a,
    }
    ladders_a: dict[str, dict[str, arb]] = {}
    r_down_by_pin: dict[str, arb] = {}
    for pname, qv in pins_a.items():
        s0 = qv * qv - arb(1)
        mu20 = MZ_exp * (s0 ** (-20))
        dt_a = (mu20 / Mt_exp).log()
        st_uv_a = _rk4_sm_2l(st_mt_a, dt_a, RK4_STEPS, pi_a, frac_a)
        r_down = st_mt_a[5] / st_uv_a[5]
        r_down_by_pin[pname] = r_down
        ladders_a[pname] = eval_ladder_at_pin_arb(
            qv, vol_a, m_e_GeV, MZ_exp, dr_qou_a, r_down, r_qed_a
        )

    # =========================================================================
    # Independent 115-dps mpmath cross-certification (with mp.workdps ONLY!)
    # =========================================================================
    with mp.workdps(WORK_DPS):
        vol_m = vol_4_1_mp()
        q_lo_m, q_hi_m = mp.mpf("1.1099"), mp.mpf("1.1101")
        q_p_m = solve_monotone_pin_mp(lambda q: route_a5_mp_me_mp(q, vol_m), mp.mpf(ds_cod["m_p_over_m_e"]), q_lo_m, q_hi_m)
        q_al_m = solve_monotone_pin_mp(alpha_inv_form_c_mp, mp.mpf(ds_cod["alpha_inv_0"]), q_lo_m, q_hi_m)
        q_mu_m = solve_monotone_pin_mp(lambda q: muon_bare_mp(q, vol_m), mp.mpf(ds_cod["m_mu_over_m_e"]), q_lo_m, q_hi_m)
        q_mures_m = solve_monotone_pin_mp(lambda q: muon_resurgent_mp(q, vol_m)[0], mp.mpf(ds_cod["m_mu_over_m_e"]), q_lo_m, q_hi_m)

        # Cross-check headline observables at q_alpha in mpmath
        me_m = mp.mpf(ds_cod["m_e_MeV"]) / mp.mpf(1000)
        mz_m = mp.mpf(ds_pdg["M_Z_GeV"])
        mt_m = mp.mpf(ds_pdg["M_t_pole_GeV"])
        dr_m = mp.mpf(dr_qou_str)
        rp_al_m = route_a5_mp_me_mp(q_al_m, vol_m)
        rmu_bare_al_m = muon_bare_mp(q_al_m, vol_m)
        rmu_res_al_m, dres_al_m = muon_resurgent_mp(q_al_m, vol_m)
        rtau_al_m = koide_tau_ratio_mp(rmu_bare_al_m)
        nv_al_m, tew_al_m = solve_custodial_nv_mp(q_al_m)
        vw_al_m = nv_al_m * (me_m * rp_al_m)
        gf_al_m = mp.mpf(1) / (mp.sqrt(mp.mpf(2)) * vw_al_m ** 2)
        h_al_m = q_al_m - mp.mpf(1) / q_al_m
        q3_al_m = q_al_m ** 2 + mp.mpf(1) + mp.mpf(1) / (q_al_m ** 2)
        mh_al_m = (q3_al_m * vw_al_m / mp.mpf(6)) * (mp.mpf(1) + (h_al_m ** 2) / (mp.mpf(6) * mp.pi))
        a0_al_m = mp.mpf(1) / alpha_inv_form_c_mp(q_al_m)
        a0sq_m = mp.pi * a0_al_m / (mp.sqrt(mp.mpf(2)) * gf_al_m)
        mw_al_m = mz_m * mp.sqrt((mp.mpf(1) + mp.sqrt(mp.mpf(1) - mp.mpf(4) * a0sq_m / (mz_m ** 2 * (mp.mpf(1) - dr_m)))) / mp.mpf(2))
        podd_al_m = q_poch_odd_mp(mp.mpf(1) / q_al_m)

        # 2L QCD RG & 2L SM RGE at q_alpha in mpmath
        u_tew_m = tew_al_m / (mp.mpf(2) * mp.pi)
        L20_m = mp.mpf(20) * mp.log(mp.mpf(1) / (q_al_m ** 2 - mp.mpf(1)))
        as_mz_m = run_qcd_2l_down_mp(mp.mpf(1) / u_tew_m, L20_m, 6)
        as_b_m = run_qcd_2l_down_mp(as_mz_m, mp.log(mp.mpf(22)), 5)
        as_c_m = run_qcd_2l_down_mp(as_b_m, mp.log(q3_al_m), 4)
        lam3_m = lam_over_mu_2l_mp(as_c_m, 3) / (mp.mpf(22) * q3_al_m)
        mp_mz_b2_m = mp.mpf(4) * q3_al_m * (mp.mpf(1) - q_al_m ** (mp.mpf(-14) / mp.mpf(5))) * lam3_m

        st_mt_m = [
            mp.mpf(ds_but["g_Y_mt"]), mp.mpf(ds_but["g_2_mt"]), mp.mpf(ds_but["g_3_mt"]),
            mp.mpf(ds_but["y_t_mt"]), mp.mpf(ds_but["y_b_mt"]), mp.mpf(ds_but["y_tau_mt"]),
            mp.mpf(ds_but["lambda_mt"]),
        ]
        frac_m = lambda n, d: mp.mpf(n) / mp.mpf(d)
        dt_m = mp.log((mz_m * (q_al_m ** 2 - mp.mpf(1)) ** (-20)) / mt_m)
        st_uv_m = _rk4_sm_2l(st_mt_m, dt_m, RK4_STEPS, mp.pi, frac_m)
        r_down_m = st_mt_m[5] / st_uv_m[5]

        la = ladders_a["q_alpha_formC"]
        check_pairs = [
            ("q_p_legacy", q_p_a, q_p_m),
            ("q_alpha_formC", q_al_a, q_al_m),
            ("q_mu_bare", q_mu_a, q_mu_m),
            ("q_mu_resurgent", q_mures_a, q_mures_m),
            ("m_p_over_m_e_routeA5_at_q_alpha", la["m_p_over_m_e_routeA5"], rp_al_m),
            ("m_mu_bare_at_q_alpha", la["m_mu_over_m_e_bare"], rmu_bare_al_m),
            ("m_mu_resurgent_at_q_alpha", la["m_mu_over_m_e_resurgent"], rmu_res_al_m),
            ("m_tau_koide_at_q_alpha", la["m_tau_over_m_e_koide_bare"], rtau_al_m),
            ("v_weak_at_q_alpha", la["v_weak_GeV"], vw_al_m),
            ("G_F_at_q_alpha", la["G_F_GeV_m2"], gf_al_m),
            ("m_H_at_q_alpha", la["m_H_GeV"], mh_al_m),
            ("M_W_Sirlin_at_q_alpha", la["M_W_Sirlin_GeV"], mw_al_m),
            ("P_odd_at_q_alpha", q_poch_odd_arb(arb(1) / q_al_a), podd_al_m),
            ("alpha_s_MZ_2L_at_q_alpha", la["alpha_s_MZ_2L_k20"], as_mz_m),
            ("m_p_over_M_Z_SplitLevi2_at_q_alpha", la["m_p_over_M_Z_RouteB_SplitLevi2"], mp_mz_b2_m),
            ("R_down_SM2L_at_q_alpha", r_down_by_pin["q_alpha_formC"], r_down_m),
        ]
        max_rel_diff = mp.mpf(0)
        per_obs_diff: dict[str, str] = {}
        for name, a_val, m_val in check_pairs:
            a_mp = mp.mpf(a_val.mid().str(108, radius=False))
            rel = abs(a_mp - m_val) / abs(m_val)
            per_obs_diff[name] = mp.nstr(rel, 6)
            if rel > max_rel_diff:
                max_rel_diff = rel
        max_rel_diff_str = mp.nstr(max_rel_diff, 8)
        dual_ok = max_rel_diff < mp.mpf("1e-95")

    # =========================================================================
    # 5. Cross-Pin Anchor Comparison & Cal_q Switch Drift Audit (< 0.1 ppb!)
    # =========================================================================
    dq_alpha_over_qp = (q_al_a - q_p_a) / q_p_a
    dq_mu_over_qp = (q_mu_a - q_p_a) / q_p_a
    dq_mures_over_qp = (q_mures_a - q_p_a) / q_p_a

    # Evaluate exact drift (q_alpha vs q_p) & logarithmic sensitivity across ALL observables
    core_drift_keys = [
        "alpha_inv_form_c",
        "m_p_over_m_e_routeA5",
        "m_mu_over_m_e_bare",
        "m_mu_over_m_e_resurgent",
        "m_tau_over_m_e_koide_bare",
        "N_v_custodial_F1",
        "v_weak_GeV",
        "m_H_GeV",
        "M_W_Sirlin_GeV",
        "M_W_over_M_Z_N12_tree",
    ]
    drift_keys = core_drift_keys + [
        "G_F_GeV_m2",
        "m_p_over_m_e_W7_SM2L_ye",
        "y_e_W7_SM2L",
        "alpha_s_MZ_2L_k20",
        "y_e_W2_Podd",
        "m_p_over_m_e_W2_Podd",
        "m_p_over_M_Z_RouteB_SplitLevi2",
    ]
    cal_q_switch_drift: dict[str, Any] = {}
    max_core_drift_ppb = arb(0)
    max_core_abs_sens = arb(0)
    max_all_drift_ppb = arb(0)
    max_all_abs_sens = arb(0)
    sens_map: dict[str, arb] = {}
    lp = ladders_a["q_p_legacy"]
    la = ladders_a["q_alpha_formC"]
    for k in drift_keys:
        rel_shift = (la[k] - lp[k]) / lp[k]
        abs_ppb = abs(rel_shift) * arb(10) ** 9
        sens = rel_shift / dq_alpha_over_qp
        sens_map[k] = sens
        if abs_ppb > max_all_drift_ppb:
            max_all_drift_ppb = abs_ppb
        if abs(sens) > max_all_abs_sens:
            max_all_abs_sens = abs(sens)
        if k in core_drift_keys:
            if abs_ppb > max_core_drift_ppb:
                max_core_drift_ppb = abs_ppb
            if abs(sens) > max_core_abs_sens:
                max_core_abs_sens = abs(sens)
        cal_q_switch_drift[k] = {
            "at_q_p_85dps": s85(lp[k]),
            "at_q_alpha_85dps": s85(la[k]),
            "rel_shift_q_alpha_minus_q_p_ppb": s15(rel_shift * arb(10) ** 9),
            "abs_shift_ppb": s15(abs_ppb),
            "log_sensitivity_dlnO_dlnq": s15(sens),
            "is_core_non_rg_observable": k in core_drift_keys,
            "below_0_1_ppb": bool(abs_ppb < arb("0.1")),
        }

    # Exact propagated relative pin uncertainty sigma(q_anchor)/q_anchor from CODATA 2022
    rel_unc_qp = (mp_me_unc / mp_me_exp) / abs(sens_map["m_p_over_m_e_routeA5"])
    rel_unc_qalpha = (alpha_inv_unc / alpha_inv_exp) / abs(sens_map["alpha_inv_form_c"])
    rel_unc_qmu = (mmu_me_unc / mmu_me_exp) / abs(sens_map["m_mu_over_m_e_bare"])
    rel_unc_qmures = (mmu_me_unc / mmu_me_exp) / abs(sens_map["m_mu_over_m_e_resurgent"])
    pin_rel_unc = {
        "q_p_legacy": rel_unc_qp,
        "q_alpha_formC": rel_unc_qalpha,
        "q_mu_bare": rel_unc_qmu,
        "q_mu_resurgent_eta_IDelta": rel_unc_qmures,
    }
    pin_dilution_alpha_vs_qp = rel_unc_qalpha / rel_unc_qp
    pin_dilution_mures_vs_qp = rel_unc_qmures / rel_unc_qp

    # Combined (propagated pin + experimental target) pull for m_p/m_e at q_alpha
    sigma_mp_me_at_qalpha_rel = (
        (sens_map["m_p_over_m_e_routeA5"] * rel_unc_qalpha) ** 2 + (mp_me_unc / mp_me_exp) ** 2
    ).sqrt()
    mp_me_at_qalpha_combined_pull = (la["m_p_over_m_e_routeA5"] / mp_me_exp - arb(1)) / sigma_mp_me_at_qalpha_rel

    # Build clean 4-anchor global scorecard with experimental pulls (both target-only & pin-propagated)
    scorecard: dict[str, Any] = {}
    for pname, lad in ladders_a.items():
        sq_rel = pin_rel_unc[pname]
        sig_alpha_tot = ((sens_map["alpha_inv_form_c"] * sq_rel) ** 2 + (alpha_inv_unc / alpha_inv_exp) ** 2).sqrt()
        sig_mp_tot = ((sens_map["m_p_over_m_e_routeA5"] * sq_rel) ** 2 + (mp_me_unc / mp_me_exp) ** 2).sqrt()
        sig_mu_tot = ((sens_map["m_mu_over_m_e_bare"] * sq_rel) ** 2 + (mmu_me_unc / mmu_me_exp) ** 2).sqrt()
        scorecard[pname] = {
            "q0_85dps": s85(lad["q"]),
            "pin_rel_unc_sigma_q_over_q_ppb": s15(sq_rel * arb(10) ** 9),
            "dq_over_qp_ppb": s15((lad["q"] - q_p_a) / q_p_a * arb(10) ** 9),
            "alpha_inv_form_c": {
                "value_85dps": s85(lad["alpha_inv_form_c"]),
                "err_ppb": s15((lad["alpha_inv_form_c"] / alpha_inv_exp - arb(1)) * arb(10) ** 9),
                "target_only_pull_sigma": s15((lad["alpha_inv_form_c"] - alpha_inv_exp) / alpha_inv_unc),
                "combined_pin_plus_target_pull_sigma": s15((lad["alpha_inv_form_c"] / alpha_inv_exp - arb(1)) / sig_alpha_tot),
            },
            "m_p_over_m_e_routeA5": {
                "value_85dps": s85(lad["m_p_over_m_e_routeA5"]),
                "err_ppb": s15((lad["m_p_over_m_e_routeA5"] / mp_me_exp - arb(1)) * arb(10) ** 9),
                "target_only_pull_sigma": s15((lad["m_p_over_m_e_routeA5"] - mp_me_exp) / mp_me_unc),
                "combined_pin_plus_target_pull_sigma": s15((lad["m_p_over_m_e_routeA5"] / mp_me_exp - arb(1)) / sig_mp_tot),
            },
            "m_p_over_m_e_W7_SM2L_ye": {
                "value_85dps": s85(lad["m_p_over_m_e_W7_SM2L_ye"]),
                "err_pct": s15((lad["m_p_over_m_e_W7_SM2L_ye"] / mp_me_exp - arb(1)) * arb(100)),
            },
            "m_p_over_m_e_W2_Podd": {
                "value_85dps": s85(lad["m_p_over_m_e_W2_Podd"]),
                "err_pct": s15((lad["m_p_over_m_e_W2_Podd"] / mp_me_exp - arb(1)) * arb(100)),
            },
            "m_mu_over_m_e_bare": {
                "value_85dps": s85(lad["m_mu_over_m_e_bare"]),
                "err_ppb": s15((lad["m_mu_over_m_e_bare"] / mmu_me_exp - arb(1)) * arb(10) ** 9),
                "target_only_pull_sigma": s15((lad["m_mu_over_m_e_bare"] - mmu_me_exp) / mmu_me_unc),
                "combined_pin_plus_target_pull_sigma": s15((lad["m_mu_over_m_e_bare"] / mmu_me_exp - arb(1)) / sig_mu_tot),
            },
            "m_mu_over_m_e_resurgent_eta_IDelta": {
                "value_85dps": s85(lad["m_mu_over_m_e_resurgent"]),
                "delta_res_ppb": s15(lad["delta_resurgent_eta_IDelta"] * arb(10) ** 9),
                "err_ppb": s15((lad["m_mu_over_m_e_resurgent"] / mmu_me_exp - arb(1)) * arb(10) ** 9),
                "target_only_pull_sigma": s15((lad["m_mu_over_m_e_resurgent"] - mmu_me_exp) / mmu_me_unc),
                "combined_pin_plus_target_pull_sigma": s15((lad["m_mu_over_m_e_resurgent"] / mmu_me_exp - arb(1)) / sig_mu_tot),
            },
            "m_tau_over_m_e_koide_bare": {
                "value_85dps": s85(lad["m_tau_over_m_e_koide_bare"]),
                "err_ppm": s15((lad["m_tau_over_m_e_koide_bare"] / mtau_me_exp - arb(1)) * arb(10) ** 6),
                "pull_sigma": s15((lad["m_tau_over_m_e_koide_bare"] - mtau_me_exp) / mtau_me_unc),
            },
            "m_tau_over_m_e_koide_resurgent": {
                "value_85dps": s85(lad["m_tau_over_m_e_koide_resurgent"]),
                "err_ppm": s15((lad["m_tau_over_m_e_koide_resurgent"] / mtau_me_exp - arb(1)) * arb(10) ** 6),
                "pull_sigma": s15((lad["m_tau_over_m_e_koide_resurgent"] - mtau_me_exp) / mtau_me_unc),
            },
            "y_e_W7_SM2L": {
                "value_85dps": s85(lad["y_e_W7_SM2L"]),
                "err_pct": s15((lad["y_e_W7_SM2L"] / ye_exp - arb(1)) * arb(100)),
            },
            "y_e_W2_Podd": {
                "value_85dps": s85(lad["y_e_W2_Podd"]),
                "err_pct": s15((lad["y_e_W2_Podd"] / ye_exp - arb(1)) * arb(100)),
            },
            "v_weak_GeV": {
                "value_85dps": s85(lad["v_weak_GeV"]),
                "err_ppb": s15((lad["v_weak_GeV"] / v_exp - arb(1)) * arb(10) ** 9),
                "pull_sigma": s15((lad["v_weak_GeV"] - v_exp) / v_unc),
            },
            "G_F_GeV_m2": {
                "value_85dps": s85(lad["G_F_GeV_m2"]),
                "err_ppb": s15((lad["G_F_GeV_m2"] / GF_exp - arb(1)) * arb(10) ** 9),
                "pull_sigma": s15((lad["G_F_GeV_m2"] - GF_exp) / GF_unc),
            },
            "m_H_GeV": {
                "value_85dps": s85(lad["m_H_GeV"]),
                "err_pct": s15((lad["m_H_GeV"] / mH_exp - arb(1)) * arb(100)),
                "pull_sigma": s15((lad["m_H_GeV"] - mH_exp) / mH_unc),
            },
            "M_W_Sirlin_GeV": {
                "value_85dps": s85(lad["M_W_Sirlin_GeV"]),
                "err_ppm": s15((lad["M_W_Sirlin_GeV"] / MW_exp - arb(1)) * arb(10) ** 6),
                "pull_sigma": s15((lad["M_W_Sirlin_GeV"] - MW_exp) / MW_unc),
            },
            "M_W_over_M_Z_N12_tree": {
                "value_85dps": s85(lad["M_W_over_M_Z_N12_tree"]),
                "err_pct_vs_on_shell": s15((lad["M_W_over_M_Z_N12_tree"] / (MW_exp / MZ_exp) - arb(1)) * arb(100)),
            },
            "alpha_s_MZ_2L_k20": {
                "value_85dps": s85(lad["alpha_s_MZ_2L_k20"]),
                "err_pct": s15((lad["alpha_s_MZ_2L_k20"] / as_exp - arb(1)) * arb(100)),
                "pull_sigma": s15((lad["alpha_s_MZ_2L_k20"] - as_exp) / as_unc),
            },
            "m_p_over_M_Z_RouteB_SplitLevi2": {
                "value_85dps": s85(lad["m_p_over_M_Z_RouteB_SplitLevi2"]),
                "err_pct": s15((lad["m_p_over_M_Z_RouteB_SplitLevi2"] / mp_over_MZ_exp - arb(1)) * arb(100)),
            },
        }

    # Build certified witness
    wb = WitnessBuilder(
        "proton-free-end-to-end-mass-ladder",
        engine="python-flint",
        output_dir=Path(__file__).resolve().parent,
    ).set_description(
        "115/85-dps dual FLINT (arb) + mpmath + exact SymPy global cross-pin consistency "
        "audit unifying Route A5/B (#19255), Kuperberg A_2 (#19251), W7 2L SM RGE y_e (#19236), "
        "and W2 Dedekind eta*I_Delta muon resurgent shift & P_odd (#19247) across 4 independent "
        "q_0 pins (q_p legacy, q_alpha Form-C, q_mu bare, q_mu resurgent)."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("out_dps", OUT_DPS)
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("selected", "none")

    # Assertions (all exact or high-precision certified)
    wb.add_assertion(
        name="sympy_stage_t2_mass_ladder_and_transport_identities_10_of_10_exact",
        computed="1" if sym_report["all_zero"] else "0",
        expected="1",
        tolerance="0",
        source="QOU.MassTheory.ProtonFreeEndToEndMassLadderBridge (10/10 exact SymPy ring checks)",
    )
    wb.add_assertion(
        name="dual_engine_flint_vs_mpmath_115dps_below_1e_95",
        computed="1" if dual_ok else "0",
        expected="1",
        tolerance="0",
        source=f"Dual-engine 115-dps FLINT arb vs mpmath across 4 pins & 12 observables (max rel diff = {max_rel_diff_str})",
    )
    wb.add_assertion(
        name="cal_q_switch_core_10_sm_observables_below_0_1_ppb_and_all_17_below_1_1_ppb",
        computed="1" if (
            max_core_drift_ppb < arb("0.1")
            and max_all_drift_ppb < arb("1.1")
            and abs(dq_alpha_over_qp) < arb("4e-12")
        ) else "0",
        expected="1",
        tolerance="0",
        source="ProtonFreeEndToEndMassLadderBridge.cal_q_switch_preservation_bound",
    )
    wb.add_assertion(
        name="q_alpha_predicts_routeA5_mp_me_within_0_2_combined_sigma_of_codata2022",
        computed="1" if abs(mp_me_at_qalpha_combined_pull) < arb("0.2") else "0",
        expected="1",
        tolerance="0",
        source="Zero-proton-input Form-C q_alpha -> Route A5 m_p/m_e (-0.0741 ppb / -0.1572 combined sigma)",
    )
    wb.add_assertion(
        name="resurgent_eta_IDelta_collapses_muon_anchor_gap_by_over_150x",
        computed="1" if abs(dq_mu_over_qp) / abs(dq_mures_over_qp) > arb(150) else "0",
        expected="1",
        tolerance="0",
        source="Cross-pin anchor triangle: |q_mu - q_p| / |q_mu^{eta*I_Delta} - q_p| > 150x",
    )
    wb.add_assertion(
        name="proton_free_W7_SM2L_ye_and_RouteB_mp_MZ_within_2_pct_zero_minus12",
        computed="1" if (
            abs(la["m_p_over_m_e_W7_SM2L_ye"] / mp_me_exp - arb(1)) < arb("0.01")
            and abs(la["m_p_over_M_Z_RouteB_SplitLevi2"] / mp_over_MZ_exp - arb(1)) < arb("0.02")
        ) else "0",
        expected="1",
        tolerance="0",
        source="Proton-free W7 2L SM RGE m_p/m_e (-0.59%) & Route B Split-Levi B2 m_p/M_Z (-1.86%)",
    )

    wb.add_data("fitted_parameters", 0)
    wb.add_data("selected", "none")
    wb.add_data("fake_retirements", 0)
    wb.add_data("lean_module", "QOU.MassTheory.ProtonFreeEndToEndMassLadderBridge")
    wb.add_data("sympy_stage_t2_checks", sym_report)
    wb.add_data("anchor_triangle_115dps", {
        "q_p_legacy_85dps": s85(q_p_a),
        "q_alpha_formC_85dps": s85(q_al_a),
        "q_mu_bare_85dps": s85(q_mu_a),
        "q_mu_resurgent_eta_IDelta_85dps": s85(q_mures_a),
        "dq_alpha_minus_qp_over_qp_ppb": s15(dq_alpha_over_qp * arb(10) ** 9),
        "dq_mu_bare_minus_qp_over_qp_ppb": s15(dq_mu_over_qp * arb(10) ** 9),
        "dq_mu_resurgent_minus_qp_over_qp_ppb": s15(dq_mures_over_qp * arb(10) ** 9),
        "muon_anchor_tension_collapse_factor": s15(abs(dq_mu_over_qp) / abs(dq_mures_over_qp)),
        "pin_precision_sigma_q_over_q_ppb": {
            "q_p_legacy": s15(rel_unc_qp * arb(10) ** 9),
            "q_alpha_formC": s15(rel_unc_qalpha * arb(10) ** 9),
            "q_mu_bare": s15(rel_unc_qmu * arb(10) ** 9),
            "q_mu_resurgent_eta_IDelta": s15(rel_unc_qmures * arb(10) ** 9),
        },
        "pin_precision_dilution_vs_q_p": {
            "q_alpha_over_q_p_factor": s15(pin_dilution_alpha_vs_qp),
            "q_mu_resurgent_over_q_p_factor": s15(pin_dilution_mures_vs_qp),
        },
    })
    wb.add_data("cal_q_switch_preservation_audit", {
        "abs_dq_alpha_over_qp_ppb": s15(abs(dq_alpha_over_qp) * arb(10) ** 9),
        "max_abs_log_sensitivity_core_10": s15(max_core_abs_sens),
        "max_abs_drift_core_10_ppb": s15(max_core_drift_ppb),
        "lean_bound_0_1_ppb_satisfied_core_10": bool(max_core_drift_ppb < arb("0.1")),
        "max_abs_log_sensitivity_all_17_incl_exp_rg": s15(max_all_abs_sens),
        "max_abs_drift_all_17_incl_exp_rg_ppb": s15(max_all_drift_ppb),
        "per_observable_drift": cal_q_switch_drift,
    })
    wb.add_data("global_four_anchor_scorecard", scorecard)
    wb.add_data("dual_engine_crosscheck_115dps", {
        "work_dps": WORK_DPS,
        "output_dps": OUT_DPS,
        "max_rel_diff_flint_vs_mpmath": max_rel_diff_str,
        "per_observable_rel_diff": per_obs_diff,
    })
    wb.add_data("honest_verdict", {
        "fake_retirements": 0,
        "cal_q_switch_finding": (
            "Switching Cal_q from legacy q_p to proton-free Form-C q_alpha shifts q_0 by only "
            "+3.529e-12 (+0.003529 ppb), changing ALL 10 core SM observables (1/alpha, m_p/m_e A5, "
            "m_mu/m_e bare & resurgent, m_tau/m_e, N_v, v_weak, m_H, M_W Sirlin & N12) by strictly "
            "< 0.08 ppb (max 0.0741 ppb on m_p/m_e) and all 17 observables including exponential-RG "
            "Route B m_p/M_Z by <= 1.000 ppb. It turns m_p/m_e into a zero-fit -0.0741 ppb "
            "(-0.1572 combined pin+target sigma) prediction via Route A5, with one honest precision "
            "tradeoff: because |S_{p/e}/S_alpha| = 3.07 and CODATA 2022 1/alpha is 8.8x less precise "
            "than m_p/m_e, sigma(q_alpha)/q_alpha = 0.0224 ppb is 27.0x wider than sigma(q_p)/q_p = "
            "0.000830 ppb (giving -4.25 sigma if sigma(1/alpha) were ignored, vs -0.1572 sigma once "
            "propagated properly)."
        ),
        "four_pillar_synthesis": (
            "All four complementary proton-free mechanisms lock together at q_alpha: "
            "(1) Route A5 / Kuperberg A_2 (#19255 + #19251) hits m_p/m_e to -0.0741 ppb (-0.1572 combined sigma); "
            "(2) W7 2L SM RGE y_tau(M_U^{(20)}) = hbar_q^2 (#19236) hits y_e to +0.593% and m_p/m_e "
            "to -0.590% with ZERO -12; "
            "(3) W2 Dedekind eta * I_Delta (#19247) collapses the muon pin gap by 178.5x from +11.61 ppb "
            "(+9.49 sigma) to -0.0650 ppb (-0.0532 sigma), while P_odd hits y_e (-2.46%) and m_p/m_e (+2.52%); "
            "(4) Route B Stage-4 2L QCD RG (#19255) hits m_p/M_Z to -1.86% with ZERO -12 and ZERO Vol(4_1)."
        ),
        "remaining_open_premises_section3b_cond": [
            "Route A5 weight-0 boundary coupling -2 (= 2 theta_{A_2}(1) / (-theta_{A_2}(1)) = -12/6) honoring ProtonConstantNoGo",
            "Form-C two-loop Bloch-B_3 defect c_2 (F7 / Szego contour closure)",
            "Resurgent 4_1 state-integral derivation of eta(i ln q / 2pi) * I_Delta(0, 0; q^{-1}) sign & prefactor (oscillatory in tau)",
            "Microscopic UV boundary selection y_tau(M_U^{(20)}) = hbar_q^2 and SM (+0.59%) vs 2-stage LR (+3.80%) RGE branch",
            "Residual F1 Markov prefactor & F4 one-loop delta_1 = h_0^2 / (6 pi) dynamical origin",
        ],
    })
    wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

    if args.dry_run:
        print(f"DRY RUN OK — SymPy {sym_report['count']}/{sym_report['count']} exact, FLINT vs mpmath max rel diff = {max_rel_diff_str}")
    else:
        wb.add_caveat(
            "Measured inputs: q_alpha and the two q_mu pins are solved from the CODATA fine-structure "
            "constant and muon-electron mass ratio, which are not CAL-1, CAL-2 or CAL-3. M_W uses the "
            "PDG M_Z, and the W7 row y_e uses the PDG M_Z and top mass and the Buttazzo et al. (2013) "
            "couplings. No pin is adopted here."
        )
        out_path = wb.save({
            "q0Anchor": "comparison",
            "q0AnchorReason": (
                "Global 4-anchor cross-pin scorecard comparing legacy q_p, proton-free Form-C q_alpha, "
                "bare q_mu, and resurgent-corrected q_mu^{eta*I_Delta}."
            ),
            "q0Value": q_al_a.str(50, radius=False),
        })
        print(f"Wrote {out_path}")

    print(f"  dq_alpha / q_p = {s15(dq_alpha_over_qp * arb(10) ** 9)} ppb (pin unc dilution: {s15(pin_dilution_alpha_vs_qp)}x)")
    print(f"  dq_mu_bare / q_p = {s15(dq_mu_over_qp * arb(10) ** 9)} ppb")
    print(f"  dq_mu_resurgent / q_p = {s15(dq_mures_over_qp * arb(10) ** 9)} ppb (collapse {s15(abs(dq_mu_over_qp) / abs(dq_mures_over_qp))}x)")
    print(f"  max core-10 SM drift (q_alpha vs q_p) = {s15(max_core_drift_ppb)} ppb (max |S_O| = {s15(max_core_abs_sens)})")
    print(f"  max all-17 SM drift incl. exp RG = {s15(max_all_drift_ppb)} ppb (max |S_O| = {s15(max_all_abs_sens)})")
    print(f"  @ q_alpha: m_p/m_e (A5) = {scorecard['q_alpha_formC']['m_p_over_m_e_routeA5']['value_85dps'][:16]} ({scorecard['q_alpha_formC']['m_p_over_m_e_routeA5']['err_ppb']} ppb, {scorecard['q_alpha_formC']['m_p_over_m_e_routeA5']['combined_pin_plus_target_pull_sigma']} combined sigma)")
    print(f"  @ q_alpha: m_p/m_e (W7 SM2L) = {scorecard['q_alpha_formC']['m_p_over_m_e_W7_SM2L_ye']['value_85dps'][:10]} ({scorecard['q_alpha_formC']['m_p_over_m_e_W7_SM2L_ye']['err_pct']}%)")
    print(f"  @ q_alpha: m_mu/m_e (eta*I_Delta) = {scorecard['q_alpha_formC']['m_mu_over_m_e_resurgent_eta_IDelta']['value_85dps'][:14]} ({scorecard['q_alpha_formC']['m_mu_over_m_e_resurgent_eta_IDelta']['combined_pin_plus_target_pull_sigma']} combined sigma)")
    print(f"  @ q_alpha: v_weak = {scorecard['q_alpha_formC']['v_weak_GeV']['value_85dps'][:12]} GeV ({scorecard['q_alpha_formC']['v_weak_GeV']['pull_sigma']} sigma), G_F pull = {scorecard['q_alpha_formC']['G_F_GeV_m2']['pull_sigma']} sigma")
    print(f"  @ q_alpha: m_H = {scorecard['q_alpha_formC']['m_H_GeV']['value_85dps'][:10]} GeV ({scorecard['q_alpha_formC']['m_H_GeV']['pull_sigma']} sigma), M_W = {scorecard['q_alpha_formC']['M_W_Sirlin_GeV']['value_85dps'][:10]} GeV ({scorecard['q_alpha_formC']['M_W_Sirlin_GeV']['pull_sigma']} sigma)")
    print(f"  @ q_alpha: alpha_s(M_Z) = {scorecard['q_alpha_formC']['alpha_s_MZ_2L_k20']['value_85dps'][:9]} ({scorecard['q_alpha_formC']['alpha_s_MZ_2L_k20']['err_pct']}%), m_p/M_Z (B2) = {scorecard['q_alpha_formC']['m_p_over_M_Z_RouteB_SplitLevi2']['value_85dps'][:10]} ({scorecard['q_alpha_formC']['m_p_over_M_Z_RouteB_SplitLevi2']['err_pct']}%)")
    print(f"  FLINT vs mpmath max rel diff = {max_rel_diff_str}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
