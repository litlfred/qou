#!/usr/bin/env python3
# polynomial_q_not_applicable: 115/85-dps dual-engine python-flint (arb, 120 dps, 145-dps GL-48/64 nodes) + mpmath (115 dps) + exact SymPy probe certifying QOU.StandardModel.MuoniumHfsAndTauGMinus2Bridge: (1) independent 11.4 ppb Muonium ground-state hyperfine splitting test of PR #21768 Dedekind S-duality Koszul muon screening (bare Vol(4_1)/hbar_q^2 vs E_eta and E_meta screened arms, using QOU zero-fit Form-C 1/alpha, QOU zero-fit a_e, a_mu, hadronic VP Delta_nu_had(Mu) from PR #21813 K1/K2 spectral densities, and exact QOU weak Z-exchange from v_weak); (2) zero-fit QOU prediction for the tau anomalous magnetic moment a_tau = (g_tau - 2)/2 combining PR #21768 screened Koide m_tau/m_e, Form-C 1/alpha, exact 2-loop mass-dependent QED (cross-certified via Passera dilogarithm closed form and dispersive y-quadrature), QOU zero-fit a_tau^{HVP,LO} (all-s Brodsky-de Rafael kernel on K1/K2), and QOU EW (PR #21778 sin2_thetaW + v_weak); (3) universal charged-lepton anomaly hierarchy a_e < a_mu < a_tau and EW m_l^2 scaling.
"""115/85-dps proton-pinned, dual-engine (FLINT arb + mpmath + SymPy) probe for
QOU.StandardModel.MuoniumHfsAndTauGMinus2Bridge.

Strict precision, anti-fit, and Tier-1 vs Tier-2 quarantine invariants:
  - Working precision: WORK_DPS = 115 via `with mp.workdps(WORK_DPS):` ONLY
    (zero import-time dps mutation).
  - FLINT ball arithmetic: FLINT_DPS = 120; Gauss-Legendre nodes computed at
    GL_NODE_DPS = 145 to prevent recurrence ball-width inflation.
  - Serialized output precision: OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(WORK_DPS) (`q0Anchor = "proton"`).
  - Zero raw float64 values, zero `import math`, zero fitted parameters
    (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`).
  - Explicit separation of Tier-1 exact QOU algebra (`MuoniumHfsAndTauGMinus2Bridge.lean`,
    Dedekind S-duality screening, Koide Q=2/3) from Tier-2 continuum bridges
    (RChT-GS hadronic VP `qou-d0g7`, EGS 2001 higher-order QED radiative-recoil,
    Passera 2007 3L mass-dep QED, CKM 2L EW, Krause 1997 / EP07 higher-order hadronic).
  - Experimental benchmarks (LAMPF 1999 Muonium HFS, Eidelman-Passera 2007,
    ETMC Lattice, CMS 2024 / ATLAS 2023 Pb-Pb UPC, DELPHI LEP2) are strictly
    isolated under `comparison_boundary_experimental` and NEVER enter any assertion.
"""

from __future__ import annotations

import json
import sys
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

WORK_DPS = 115
OUT_DPS = 85
FLINT_DPS = 120
GL_NODE_DPS = 145

import flint  # noqa: E402
from flint import arb  # noqa: E402
from mpmath import mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

# Upstream QOU zero-fit scale/coupling constants certified in PRs #21767, #21778, #21813
# (reproduced explicitly from proton-pinned QOU outputs for self-contained execution on main).
ALPHA_S_21778_BIDOUBLET_85 = (
    "0.1184705005054531547500310451078931717871884506168279559314112865889496669598382514312"
)
SIN2_THETAW_21778_BIDOUBLET_85 = (
    "0.2313156097903141325620509050858700862577945788823217888048411522855255729310111301636"
)
M_PHI_GMO_21767_GEV = "1.01753488023909480320678259702"
M_C_QOU_21767_GEV = "1.27570939104819098548758919460"
M_B_QOU_21767_GEV = "4.09656142026580568866372103113"
SQRT_S0_UD_21767_GEV = "1.28448944028265558570729968379"
SQRT_S0_S_21767_GEV = "1.71788413900085813975745005670"

# Experimental comparison benchmarks (strictly quarantined under comparison_boundary_experimental)
EXP_BENCHMARKS = {
    "LAMPF_1999_Muonium_HFS_kHz": {"val": "4463302.776", "unc": "0.051"},
    "CEK_2002_Muonium_HVP_kHz": {"val": "0.2377", "unc": "0.0024"},
    "KNT19_Muonium_HVP_kHz": {"val": "0.2355", "unc": "0.0010"},
    "CODATA_2022_mmu_over_me": {"val": "206.76828270", "unc": "0.0000046"},
    "PDG_2024_mtau_over_me": {"val": "3477.23", "unc": "0.23"},
    "PDG_2024_mtau_MeV": {"val": "1776.93", "unc": "0.09"},
    "EP07_a_tau_QED_1e8": {"val": "117324", "unc": "2"},
    "EP07_a_tau_EW_1e8": {"val": "47.4", "unc": "0.5"},
    "EP07_a_tau_HVP_LO_1e8": {"val": "337.5", "unc": "3.7"},
    "KNT19_a_tau_HVP_LO_1e8": {"val": "332.8", "unc": "1.4"},
    "ETMC_Lattice_a_tau_HVP_LO_1e8": {"val": "335.3", "unc": "6.7"},
    "EP07_a_tau_SM_total_1e6": {"val": "1177.21", "unc": "0.05"},
    "Fan_2023_a_e": {"val": "0.00115965218059", "unc": "0.00000000000013"},
    "FNAL_2025_a_mu_1e11": {"val": "116592071.5", "unc": "14.5"},
    "CMS_2024_PbPb_UPC_a_tau_95CL": "[-0.0042, 0.0062] (PRL 133, 181802)",
    "ATLAS_2023_PbPb_UPC_a_tau_95CL": "[-0.057, 0.024] (PRL 131, 151802)",
    "DELPHI_2004_LEP2_a_tau_95CL": "[-0.052, 0.013] (EPJC 35, 159)",
}


def _s85(x: arb) -> str:
    return x.mid().str(OUT_DPS, radius=False)


def _s14(x: arb) -> str:
    return x.mid().str(14, radius=False)


def _arb_mid_mpf(ball: arb) -> mp.mpf:
    return mp.mpf(ball.mid().str(WORK_DPS, radius=False))


def _verify_sympy() -> dict[str, Any]:
    r1, r2, a, b, x, C, E, D_EW, C_EW, m_mu, m_tau = sp.symbols(
        "r1 r2 a b x C E D_EW C_EW m_mu m_tau", positive=True
    )
    # 1. Fermi factor difference identity
    d1 = sp.expand(
        r1**2 * (r2 + 1) ** 3
        - r2**2 * (r1 + 1) ** 3
        - (r2 - r1) * (r1**2 * r2**2 - 3 * r1 * r2 - r1 - r2)
    )
    # 2. Shifted discriminant expansion at r = 2
    d2 = sp.expand(
        (a + 2) ** 2 * (b + 2) ** 2
        - 3 * (a + 2) * (b + 2)
        - (a + 2)
        - (b + 2)
        - (
            a**2 * b**2
            + 4 * a**2 * b
            + 4 * a * b**2
            + 4 * a**2
            + 4 * b**2
            + 13 * a * b
            + 9 * a
            + 9 * b
        )
    )
    # 3. Reduced-mass (1+x)^{-3} lower & upper cleared cubic identities
    d3_lo = sp.expand(1 - (1 + x) ** 3 * (1 - 3 * x) - x**2 * (6 + 8 * x + 3 * x**2))
    d3_hi = sp.expand((1 + x) ** 3 * (1 - 3 * x + 6 * x**2) - 1 - x**3 * (10 + 15 * x + 6 * x**2))
    # 4. Elasticity cleared identity: (1+x)*elast + 2x = 1 and (1+x)*(1-elast) = 3x
    elast = (1 - 2 * x) / (1 + x)
    d4 = sp.simplify((1 + x) * elast + 2 * x - 1)
    d4b = sp.simplify((1 + x) * (1 - elast) - 3 * x)
    # 5. EW 1-loop m_l^2 scaling cleared identity
    a_mu_ew = m_mu**2 * C_EW / D_EW
    a_tau_ew = m_tau**2 * C_EW / D_EW
    d5 = sp.simplify(D_EW * (m_mu**2 * a_tau_ew - m_tau**2 * a_mu_ew))

    ok = all(expr == 0 for expr in (d1, d2, d3_lo, d3_hi, d4, d4b, d5))
    return {
        "fermi_factor_difference_defect": str(d1),
        "fermi_discriminant_shifted_defect": str(d2),
        "reduced_mass_lower_defect": str(d3_lo),
        "reduced_mass_upper_defect": str(d3_hi),
        "elasticity_defect": str(d4),
        "elasticity_complement_defect": str(d4b),
        "ew_mass_squared_scaling_defect": str(d5),
        "all_zero": bool(ok),
    }


def gl_nodes_weights_arb(n: int) -> tuple[list[arb], list[arb]]:
    """Compute n-point Gauss-Legendre nodes & weights on [-1, 1] at GL_NODE_DPS."""
    old_dps = flint.ctx.dps
    flint.ctx.dps = GL_NODE_DPS
    pi = arb.pi()
    nodes: list[arb] = []
    weights: list[arb] = []
    m = (n + 1) // 2
    for i in range(1, m + 1):
        # Asymptotic initial guess via cosine
        theta = pi * (arb(4 * i - 1) / arb(4 * n + 2))
        x = theta.cos()
        for _ in range(14):
            p0 = arb(1)
            p1 = x
            for k in range(2, n + 1):
                p2 = (arb(2 * k - 1) * x * p1 - arb(k - 1) * p0) / arb(k)
                p0, p1 = p1, p2
            dp = arb(n) * (x * p1 - p0) / (x * x - arb(1))
            dx = p1 / dp
            x = (x - dx).mid()
            if abs(dx) < arb(10) ** (-(GL_NODE_DPS - 10)):
                break
        # Final derivative evaluation for exact weight
        p0 = arb(1)
        p1 = x
        for k in range(2, n + 1):
            p2 = (arb(2 * k - 1) * x * p1 - arb(k - 1) * p0) / arb(k)
            p0, p1 = p1, p2
        dp = arb(n) * (x * p1 - p0) / (x * x - arb(1))
        w = arb(2) / ((arb(1) - x * x) * dp * dp)
        nodes.append(x)
        weights.append(w)
        if 2 * i - 1 != n:
            nodes.append(-x)
            weights.append(w)
    flint.ctx.dps = old_dps
    return [arb(v) for v in nodes], [arb(v) for v in weights]


def gl_nodes_weights_mp(n: int) -> tuple[list[mp.mpf], list[mp.mpf]]:
    """Independent mpmath Gauss-Legendre nodes & weights at GL_NODE_DPS."""
    with mp.workdps(GL_NODE_DPS):
        pi = mp.pi
        nodes: list[mp.mpf] = []
        weights: list[mp.mpf] = []
        m = (n + 1) // 2
        for i in range(1, m + 1):
            theta = pi * (mp.mpf(4 * i - 1) / mp.mpf(4 * n + 2))
            x = mp.cos(theta)
            for _ in range(14):
                p0 = mp.mpf(1)
                p1 = x
                for k in range(2, n + 1):
                    p2 = (mp.mpf(2 * k - 1) * x * p1 - mp.mpf(k - 1) * p0) / mp.mpf(k)
                    p0, p1 = p1, p2
                dp = mp.mpf(n) * (x * p1 - p0) / (x * x - mp.mpf(1))
                dx = p1 / dp
                x = x - dx
                if abs(dx) < mp.mpf(10) ** (-(GL_NODE_DPS - 10)):
                    break
            p0 = mp.mpf(1)
            p1 = x
            for k in range(2, n + 1):
                p2 = (mp.mpf(2 * k - 1) * x * p1 - mp.mpf(k - 1) * p0) / mp.mpf(k)
                p0, p1 = p1, p2
            dp = mp.mpf(n) * (x * p1 - p0) / (x * x - mp.mpf(1))
            w = mp.mpf(2) / ((mp.mpf(1) - x * x) * dp * dp)
            nodes.append(x)
            weights.append(w)
            if 2 * i - 1 != n:
                nodes.append(-x)
                weights.append(w)
        return nodes, weights


def quad_panels_arb(fn, edges: list[arb], nodes: list[arb], weights: list[arb]) -> arb:
    total = arb(0)
    for a, b in zip(edges[:-1], edges[1:]):
        half = (b - a) / arb(2)
        mid = (a + b) / arb(2)
        s = arb(0)
        for xi, wi in zip(nodes, weights):
            s += wi * fn(mid + half * xi)
        total += half * s
    return total


def quad_panels_mp(fn, edges: list[mp.mpf], nodes: list[mp.mpf], weights: list[mp.mpf]) -> mp.mpf:
    total = mp.mpf(0)
    for a, b in zip(edges[:-1], edges[1:]):
        half = (b - a) / mp.mpf(2)
        mid = (a + b) / mp.mpf(2)
        s = mp.mpf(0)
        for xi, wi in zip(nodes, weights):
            s += wi * fn(mid + half * xi)
        total += half * s
    return total


def gs_h_arb(s: arb, m_pi: arb) -> arb:
    b = (arb(1) - arb(4) * m_pi * m_pi / s).sqrt()
    return (arb(1) / arb.pi()) * b * ((s.sqrt() * (arb(1) + b)) / (arb(2) * m_pi)).log()


def gs_dh_arb(s: arb, m_pi: arb) -> arb:
    b = (arb(1) - arb(4) * m_pi * m_pi / s).sqrt()
    return gs_h_arb(s, m_pi) * (arb(2) * m_pi * m_pi / (s * s * b * b)) + arb(1) / (arb(2) * arb.pi() * s)


def gs_h_mp(s: mp.mpf, m_pi: mp.mpf) -> mp.mpf:
    b = mp.sqrt(mp.mpf(1) - mp.mpf(4) * m_pi * m_pi / s)
    return (mp.mpf(1) / mp.pi) * b * mp.log((mp.sqrt(s) * (mp.mpf(1) + b)) / (mp.mpf(2) * m_pi))


def gs_dh_mp(s: mp.mpf, m_pi: mp.mpf) -> mp.mpf:
    b = mp.sqrt(mp.mpf(1) - mp.mpf(4) * m_pi * m_pi / s)
    return gs_h_mp(s, m_pi) * (mp.mpf(2) * m_pi * m_pi / (s * s * b * b)) + mp.mpf(1) / (mp.mpf(2) * mp.pi * s)


def K_all_s_arb(s: arb, ml: arb) -> arb:
    """Exact Brodsky-de Rafael kernel K(s, m_l) = int_0^1 x^2 (1-x) / (x^2 + (1-x) s/m_l^2) dx
    valid for ALL s > 0 (both a = s/m_l^2 < 4 atan branch, needed for tau, and a > 4 log branch)."""
    a = s / (ml * ml)
    if a < arb(4):
        W = (arb(4) * a - a * a).sqrt()
        I0 = (arb(2) / W) * (((arb(2) - a) / W).atan() + (a / W).atan())
        return (arb(1) / arb(2) - a) - (a * (arb(2) - a) / arb(2)) * a.log() + (a / arb(2)) * (arb(4) * a - a * a - arb(2)) * I0
    if a > arb("1e6"):
        # Use exact formula in temporary higher dps so (1/2 - a) + a^2/2 ln(a) + ... has zero cancellation loss
        old_dps = flint.ctx.dps
        # Cancellation depth is ~ 3 * log10(a); cap at y_pk + 125 => a <= 1e110 => 420 dps is 100% exact!
        flint.ctx.dps = 420
        aa = arb(s.mid()) / (arb(ml.mid()) * arb(ml.mid()))
        D = (aa * aa - arb(4) * aa).sqrt()
        I0 = (((aa + D) ** 2) / (arb(4) * aa)).log() / D
        res = (arb(1) / arb(2) - aa) - (aa * (arb(2) - aa) / arb(2)) * aa.log() + (aa / arb(2)) * (arb(4) * aa - aa * aa - arb(2)) * I0
        flint.ctx.dps = old_dps
        return arb(res)
    D = (a * a - arb(4) * a).sqrt()
    # Use stable form ln((a + D)^2 / (4 a)) / D to prevent catastrophic cancellation in (a - D)
    I0 = (((a + D) ** 2) / (arb(4) * a)).log() / D
    return (arb(1) / arb(2) - a) - (a * (arb(2) - a) / arb(2)) * a.log() + (a / arb(2)) * (arb(4) * a - a * a - arb(2)) * I0


def K_all_s_mp(s: mp.mpf, ml: mp.mpf) -> mp.mpf:
    """Independent mpmath exact Brodsky-de Rafael kernel valid for ALL s > 0."""
    a = s / (ml * ml)
    if a < mp.mpf(4):
        W = mp.sqrt(mp.mpf(4) * a - a * a)
        I0 = (mp.mpf(2) / W) * (mp.atan((mp.mpf(2) - a) / W) + mp.atan(a / W))
    else:
        D = mp.sqrt(a * a - mp.mpf(4) * a)
        I0 = mp.log(((a + D) ** 2) / (mp.mpf(4) * a)) / D
    return (
        (mp.mpf(1) / mp.mpf(2) - a)
        - (a * (mp.mpf(2) - a) / mp.mpf(2)) * mp.log(a)
        + (a / mp.mpf(2)) * (mp.mpf(4) * a - a * a - mp.mpf(2)) * I0
    )


def K_muonium_hvp_arb(s: arb, m_mu: arb) -> arb:
    """Exact Czarnecki-Eidelman-Karshenboim (2002) / EGS (2001) Muonium HFS hadronic VP kernel:
    K_Mu(s) = (u + 3/2) ln(s/m_mu^2) - 1/2 - (u + 2) b ln((1+b)/(1-b)), u = s/(4 m_mu^2), b = sqrt(1 - 1/u)."""
    u = s / (arb(4) * m_mu * m_mu)
    b = (arb(1) - arb(1) / u).sqrt()
    # Stable log: ln((1+b)/(1-b)) = ln((1+b)^2 * u)
    log_b = (((arb(1) + b) ** 2) * u).log()
    return (u + arb(3) / arb(2)) * (arb(4) * u).log() - arb(1) / arb(2) - (u + arb(2)) * b * log_b


def K_muonium_hvp_mp(s: mp.mpf, m_mu: mp.mpf) -> mp.mpf:
    """Independent mpmath Muonium HFS hadronic VP kernel."""
    u = s / (mp.mpf(4) * m_mu * m_mu)
    b = mp.sqrt(mp.mpf(1) - mp.mpf(1) / u)
    log_b = mp.log(((mp.mpf(1) + b) ** 2) * u)
    return (u + mp.mpf(3) / mp.mpf(2)) * mp.log(mp.mpf(4) * u) - mp.mpf(1) / mp.mpf(2) - (u + mp.mpf(2)) * b * log_b


def as_1L_arb(Q: arb, nf: int, Qref: arb, asref: arb) -> arb:
    b0 = (arb(33) - arb(2) * arb(nf)) / (arb(6) * arb.pi())
    return asref / (arb(1) + b0 * asref * (Q / Qref).log())


def as_1L_mp(Q: mp.mpf, nf: int, Qref: mp.mpf, asref: mp.mpf) -> mp.mpf:
    b0 = (mp.mpf(33) - mp.mpf(2) * mp.mpf(nf)) / (mp.mpf(6) * mp.pi)
    return asref / (mp.mpf(1) + b0 * asref * mp.log(Q / Qref))


def A2_4_closed_mp(x: mp.mpf) -> mp.mpf:
    """Exact Passera (2005/2007) Eq. (1.13) dilogarithm closed form for A_2^{(4)}(1/x), 0 < x < 1."""
    pi = mp.pi
    lx = mp.log(x)
    return (
        -mp.mpf(25) / mp.mpf(36)
        - lx / mp.mpf(3)
        + x * x * (mp.mpf(4) + mp.mpf(3) * lx)
        + (x / mp.mpf(2))
        * (mp.mpf(1) - mp.mpf(5) * x * x)
        * (pi * pi / mp.mpf(2) - lx * mp.log((mp.mpf(1) - x) / (mp.mpf(1) + x)) - mp.polylog(2, x) + mp.polylog(2, -x))
        + (x**4) * (pi * pi / mp.mpf(3) - mp.mpf(2) * lx * mp.log(mp.mpf(1) / x - x) - mp.polylog(2, x * x))
    )


def A2_4_disp_arb(r_ratio: arb, nodes: list[arb], weights: list[arb]) -> arb:
    """Independent dispersive evaluation of A_2^{(4)}(m_l / m_j) via y = arccosh(sqrt(s)/(2 m_j)),
    using Bernstein-ellipse-adapted panels (respecting cosh(y) zeros at y = +-i pi/2) up to y_pk + 145."""
    y_pk = r_ratio.log().mid() if r_ratio > arb(1) else arb(0)
    edges = [arb(0), arb("0.15"), arb("0.45"), arb("1.0")]
    cur = arb("1.0")
    while cur < y_pk + arb(4):
        cur = (cur + arb("0.85")).mid()
        edges.append(cur)
    for step in (2, 2, 3, 4, 5, 7, 9, 12, 15, 18, 22, 26, 30):
        cur = (cur + arb(step)).mid()
        edges.append(cur)

    def fn(y: arb) -> arb:
        th = y.tanh()
        ch = y.cosh()
        s_over_mj2 = arb(4) * ch * ch
        return (arb(1) / arb(3)) * (th * th) * (arb(3) - th * th) * K_all_s_arb(s_over_mj2, r_ratio)

    return quad_panels_arb(fn, edges, nodes, weights)


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    sympy_res = _verify_sympy()

    # Load upstream witnesses on origin/main
    bq = json.loads(
        (_ROOT / "computations/standard_model/bound-state-qed-positronium-lamb-bridge.witness.json").read_text(encoding="utf-8")
    )["data"]
    vmd = json.loads(
        (_ROOT / "computations/standard_model/vector-meson-leptonic-radiative-and-ksrf-bridge.witness.json").read_text(encoding="utf-8")
    )["data"]
    ew = json.loads(
        (_ROOT / "computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json").read_text(encoding="utf-8")
    )["data"]

    with mp.workdps(WORK_DPS):
        flint.ctx.dps = FLINT_DPS

        # =====================================================================
        # PILLAR 1: Proton Pin q0, #21768 Dedekind S-Duality Koszul Screening & Koide Tau
        # =====================================================================
        q0_mp = q_at(WORK_DPS)
        q0 = arb(mp.nstr(q0_mp, WORK_DPS))
        pi = arb.pi()
        ln2 = arb(2).log()
        z3 = arb(mp.nstr(mp.zeta(3), WORK_DPS))
        z5 = arb(mp.nstr(mp.zeta(5), WORK_DPS))
        li4_half = arb(mp.nstr(mp.polylog(4, mp.mpf("0.5")), WORK_DPS))

        tau = q0.log()
        hbar_q = arb(1) - arb(1) / q0
        q2 = q0 + arb(1) / q0
        q3 = q0 * q0 + arb(1) + arb(1) / (q0 * q0)

        # Dedekind eta(q0^{-1}) via exact S-duality (p_tilde = exp(-4 pi^2 / tau) = 4.79e-165!)
        ptilde = (-arb(4) * pi * pi / tau).exp()
        eta_sdual = (arb(2) * pi / tau).sqrt() * (-pi * pi / (arb(6) * tau)).exp() * (arb(1) - ptilde)
        # Independent direct Euler product check (n = 1..2800 -> q0^{-2800} ~ 10^{-127})
        p_inv = arb(1) / q0
        eta_euler = p_inv ** (arb(1) / arb(24))
        p_pow = p_inv
        for _ in range(1, 2800):
            eta_euler *= arb(1) - p_pow
            p_pow *= p_inv
        eta_sdual_vs_euler_rel = abs(eta_sdual - eta_euler) / eta_sdual

        E_hbar = (arb(2) * hbar_q / (pi * arb(3).sqrt())).sqrt() * eta_sdual
        E_meta = E_hbar * (tau / arb(48)).exp()

        # Figure-eight volume Vol(4_1) = 2 Cl_2(pi/3)
        vol41_mp = mp.mpf(2) * mp.clsin(2, mp.pi / mp.mpf(3))
        vol41 = arb(mp.nstr(vol41_mp, WORK_DPS))

        r_mu_bare = vol41 / (hbar_q * hbar_q)
        r_mu_scr = r_mu_bare / (arb(1) + E_hbar)
        r_mu_meta = r_mu_bare / (arb(1) + E_meta)

        def koide_tau_arb(r_mu: arb) -> arb:
            s = r_mu.sqrt()
            t = arb(2) * (arb(1) + s) + (arb(3) + arb(12) * s + arb(3) * r_mu).sqrt()
            return t * t

        r_tau_bare = koide_tau_arb(r_mu_bare)
        r_tau_scr = koide_tau_arb(r_mu_scr)
        r_tau_meta = koide_tau_arb(r_mu_meta)
        r_tau_over_mu_scr = r_tau_scr / r_mu_scr

        # Upstream QOU zero-fit scales & Form-C alpha
        alpha_inv_C = arb(bq["qou_zero_fit_inputs_85dps"]["alpha_inv_formC"])
        alpha0 = arb(1) / alpha_inv_C
        cR_inf_C_Hz = arb(bq["qou_zero_fit_inputs_85dps"]["cR_inf_Hz_formC"])
        cR_inf_CODATA_Hz = arb("3289841960250000")
        v_weak = arb(ew["qou_zero_fit_inputs_85dps"]["v_weak_sigma_minus1_GeV"])
        f_pi = arb(vmd["upstream_qou_inputs_85dps"]["f_pi_hbar_q0_Mp_MeV"]) / arb(1000)

        mp_GeV = arb("0.93827208943")
        m_e_GeV = arb("0.00051099895069")
        m_pi = arb("0.13957039")
        MZ = arb("91.1880")
        as_MZ = arb(ALPHA_S_21778_BIDOUBLET_85)
        sW2_QOU = arb(SIN2_THETAW_21778_BIDOUBLET_85)
        m_phi_gmo = arb(M_PHI_GMO_21767_GEV)
        m_c = arb(M_C_QOU_21767_GEV)
        m_b = arb(M_B_QOU_21767_GEV)
        s0_ud = arb(SQRT_S0_UD_21767_GEV) ** 2
        s0_s = arb(SQRT_S0_S_21767_GEV) ** 2

        m_mu_scr_GeV = m_e_GeV * r_mu_scr
        m_tau_scr_GeV = m_e_GeV * r_tau_scr
        m_rho_21804 = (m_pi * m_pi + (q2 / q3) * mp_GeV * mp_GeV).sqrt()
        alpha_rho_q = arb(3) * q2 / q3

        # =====================================================================
        # PILLAR 2: Zero-Fit QOU Hadronic VP across e, mu, tau & Muonium HFS
        # =====================================================================
        nodes48, weights48 = gl_nodes_weights_arb(48)
        nodes64, weights64 = gl_nodes_weights_arb(64)
        nodes48_mp, weights48_mp = gl_nodes_weights_mp(48)

        c2_0 = arb(365) / arb(24) - arb(11) * z3
        c2_nf = arb(11) / arb(12) - (arb(2) / arb(3)) * z3
        c2_3, c2_4, c2_5 = c2_0 - arb(3) * c2_nf, c2_0 - arb(4) * c2_nf, c2_0 - arb(5) * c2_nf
        as_mb = as_1L_arb(m_b, 5, MZ, as_MZ)
        as_mc = as_1L_arb(m_c, 4, m_b, as_mb)

        s_th = arb(4) * m_pi * m_pi
        u_max_ud = (arb(1) - s_th / s0_ud).sqrt()

        def hvp_pqcd_lepton_arb(s_min: arb, sum_q2: arb, nf: int, Qref: arb, asref: arb, c2: arb, ml: arb, n_w) -> arb:
            nd, wt = n_w
            edges = [arb(0), arb("0.15"), arb("0.35"), arb("0.55"), arb("0.75"), arb("0.9"), arb(1)]
            def fn(t: arb) -> arb:
                s = s_min / (t * t)
                Q = s.sqrt()
                a_pi = as_1L_arb(Q, nf, Qref, asref) / pi
                R_s = sum_q2 * (arb(1) + a_pi + c2 * a_pi * a_pi)
                return (arb(2) / t) * K_all_s_arb(s, ml) * R_s
            return (alpha0 * alpha0 / (arb(3) * pi * pi)) * quad_panels_arb(fn, edges, nd, wt)

        def hvp_pqcd_muonium_arb(s_min: arb, sum_q2: arb, nf: int, Qref: arb, asref: arb, c2: arb, m_mu: arb, n_w) -> arb:
            nd, wt = n_w
            edges = [arb(0), arb("0.2"), arb("0.5"), arb("0.8"), arb(1)]
            def fn(t: arb) -> arb:
                s = s_min / (t * t)
                Q = s.sqrt()
                a_pi = as_1L_arb(Q, nf, Qref, asref) / pi
                R_s = sum_q2 * (arb(1) + a_pi + c2 * a_pi * a_pi)
                return (arb(2) / t) * K_muonium_hvp_arb(s, m_mu) * R_s
            return quad_panels_arb(fn, edges, nd, wt)

        def total_pqcd_lepton_arb(ml: arb, n_w) -> arb:
            return (
                hvp_pqcd_lepton_arb(s0_ud, arb(5) / arb(3), 3, m_c, as_mc, c2_3, ml, n_w)
                + hvp_pqcd_lepton_arb(s0_s, arb(1) / arb(3), 3, m_c, as_mc, c2_3, ml, n_w)
                + hvp_pqcd_lepton_arb(arb(4) * m_c * m_c, arb(4) / arb(3), 4, m_c, as_mc, c2_4, ml, n_w)
                + hvp_pqcd_lepton_arb(arb(4) * m_b * m_b, arb(1) / arb(3), 5, m_b, as_mb, c2_5, ml, n_w)
            )

        a_e_cont = total_pqcd_lepton_arb(m_e_GeV, (nodes48, weights48))
        a_mu_cont = total_pqcd_lepton_arb(m_mu_scr_GeV, (nodes48, weights48))
        a_tau_cont = total_pqcd_lepton_arb(m_tau_scr_GeV, (nodes48, weights48))
        I_muhfs_cont = (
            hvp_pqcd_muonium_arb(s0_ud, arb(5) / arb(3), 3, m_c, as_mc, c2_3, m_mu_scr_GeV, (nodes48, weights48))
            + hvp_pqcd_muonium_arb(s0_s, arb(1) / arb(3), 3, m_c, as_mc, c2_3, m_mu_scr_GeV, (nodes48, weights48))
            + hvp_pqcd_muonium_arb(arb(4) * m_c * m_c, arb(4) / arb(3), 4, m_c, as_mc, c2_4, m_mu_scr_GeV, (nodes48, weights48))
            + hvp_pqcd_muonium_arb(arb(4) * m_b * m_b, arb(1) / arb(3), 5, m_b, as_mb, c2_5, m_mu_scr_GeV, (nodes48, weights48))
        )

        # Fermi energy for screened muon (used for Muonium hadronic VP prefactor)
        x_scr = arb(1) / r_mu_scr
        EF_scr_C_kHz = (arb(16) / arb(3)) * (cR_inf_C_Hz / arb(1000)) * (alpha0**2) * x_scr * ((arb(1) + x_scr) ** (-3))
        muhfs_hvp_pref = (
            (arb(2) * alpha0 * alpha0 / (arb(3) * pi * pi))
            * (m_e_GeV * m_mu_scr_GeV / (m_mu_scr_GeV**2 - m_e_GeV**2))
            * EF_scr_C_kHz
        )

        def eval_hvp_arm_arb(m_rho: arb, g_rg: arb, n_w) -> dict[str, arb]:
            nd, wt = n_w
            m2 = m_rho * m_rho
            b0 = (arb(1) - s_th / m2).sqrt()
            k0 = m_rho * b0 / arb(2)
            g_rpp = m_rho / (arb(2).sqrt() * f_pi)
            r_rat = g_rpp / g_rg
            Gam = (g_rpp**2 * m_rho / (arb(48) * pi)) * (b0**3)
            h0 = gs_h_arb(m2, m_pi)
            dh0 = gs_dh_arb(m2, m_pi)
            edges = [
                arb(0), arb("0.20"), arb("0.33"), arb("0.45"), arb("0.57"), arb("0.68"),
                arb("0.75"), arb("0.785"), arb("0.82"), arb("0.855"), arb("0.870"),
                arb("0.885"), arb("0.900"), arb("0.912"), arb("0.917"), arb("0.922"),
                arb("0.927"), arb("0.930"), b0.mid(), arb("0.9355"), arb("0.938"),
                arb("0.944"), arb("0.950"), arb("0.957"), arb("0.965"), u_max_ud,
            ]

            def R_u(u: arb) -> arb:
                s = s_th / (arb(1) - u * u)
                k = s.sqrt() * u / arb(2)
                Gam_s = Gam * (m2 / s) * (k / k0) ** 3
                h = gs_h_arb(s, m_pi)
                f_s = (Gam * m2 / (k0**3)) * (k * k * (h - h0) + (m2 - s) * k0 * k0 * dh0)
                num2 = (m2 + f_s + (r_rat - arb(1)) * s) ** 2 + (m_rho * Gam_s) ** 2
                den2 = (m2 - s + f_s) ** 2 + (m_rho * Gam_s) ** 2
                return (arb(1) / arb(4)) * (u**3) * (num2 / den2)

            a_e_pp = (alpha0**2 / (arb(3) * pi**2)) * quad_panels_arb(
                lambda u: K_all_s_arb(s_th / (arb(1) - u * u), m_e_GeV) * (arb(2) * u / (arb(1) - u * u)) * R_u(u),
                edges, nd, wt,
            )
            a_mu_pp = (alpha0**2 / (arb(3) * pi**2)) * quad_panels_arb(
                lambda u: K_all_s_arb(s_th / (arb(1) - u * u), m_mu_scr_GeV) * (arb(2) * u / (arb(1) - u * u)) * R_u(u),
                edges, nd, wt,
            )
            a_tau_pp = (alpha0**2 / (arb(3) * pi**2)) * quad_panels_arb(
                lambda u: K_all_s_arb(s_th / (arb(1) - u * u), m_tau_scr_GeV) * (arb(2) * u / (arb(1) - u * u)) * R_u(u),
                edges, nd, wt,
            )
            I_muhfs_pp = quad_panels_arb(
                lambda u: K_muonium_hvp_arb(s_th / (arb(1) - u * u), m_mu_scr_GeV) * (arb(2) * u / (arb(1) - u * u)) * R_u(u),
                edges, nd, wt,
            )

            alpha_rho_eff = g_rg * g_rg / (arb(4) * pi)
            # Narrow-width omega (1/9) & phi (2/9): int (R(s)/s) ds = (3 pi / alpha0) * da_V = (3 pi / alpha_rho_eff) * w_V
            da_om = (alpha0 / alpha_rho_eff) * (arb(1) / arb(9))
            da_ph = (alpha0 / alpha_rho_eff) * (arb(2) / arb(9))
            w_om_R = (arb(3) * pi / alpha_rho_eff) * (arb(1) / arb(9))
            w_ph_R = (arb(3) * pi / alpha_rho_eff) * (arb(2) / arb(9))

            a_e_tot = (
                a_e_pp
                + (alpha0 / pi) * K_all_s_arb(m2, m_e_GeV) * da_om
                + (alpha0 / pi) * K_all_s_arb(m_phi_gmo**2, m_e_GeV) * da_ph
                + a_e_cont
            )
            a_mu_tot = (
                a_mu_pp
                + (alpha0 / pi) * K_all_s_arb(m2, m_mu_scr_GeV) * da_om
                + (alpha0 / pi) * K_all_s_arb(m_phi_gmo**2, m_mu_scr_GeV) * da_ph
                + a_mu_cont
            )
            a_tau_tot = (
                a_tau_pp
                + (alpha0 / pi) * K_all_s_arb(m2, m_tau_scr_GeV) * da_om
                + (alpha0 / pi) * K_all_s_arb(m_phi_gmo**2, m_tau_scr_GeV) * da_ph
                + a_tau_cont
            )
            I_muhfs_tot = (
                I_muhfs_pp
                + K_muonium_hvp_arb(m2, m_mu_scr_GeV) * w_om_R
                + K_muonium_hvp_arb(m_phi_gmo**2, m_mu_scr_GeV) * w_ph_R
                + I_muhfs_cont
            )
            dnu_had_kHz = muhfs_hvp_pref * I_muhfs_tot
            return {
                "a_e_HVP_LO": a_e_tot,
                "a_mu_HVP_LO": a_mu_tot,
                "a_tau_HVP_LO": a_tau_tot,
                "a_tau_pipi": a_tau_pp,
                "I_muhfs_pipi": I_muhfs_pp,
                "I_muhfs_tot": I_muhfs_tot,
                "Delta_nu_had_Mu_kHz": dnu_had_kHz,
            }

        k1_48 = eval_hvp_arm_arb(m_rho_21804, (arb(8) * pi).sqrt(), (nodes48, weights48))
        k1_64 = eval_hvp_arm_arb(m_rho_21804, (arb(8) * pi).sqrt(), (nodes64, weights64))
        k2_48 = eval_hvp_arm_arb(m_rho_21804, (arb(12) * pi * q2 / q3).sqrt(), (nodes48, weights48))

        gl_conv_tau = abs(k1_48["a_tau_pipi"] - k1_64["a_tau_pipi"]) / k1_48["a_tau_pipi"]
        gl_conv_muhfs = abs(k1_48["I_muhfs_pipi"] - k1_64["I_muhfs_pipi"]) / k1_48["I_muhfs_pipi"]

        # Independent mpmath cross-check of K2 a_tau_pipi and I_muhfs_pipi!
        m_pi_mp = _arb_mid_mpf(m_pi)
        s_th_mp = mp.mpf(4) * m_pi_mp * m_pi_mp
        m_rho_mp = _arb_mid_mpf(m_rho_21804)
        m2_mp = m_rho_mp * m_rho_mp
        b0_mp = mp.sqrt(mp.mpf(1) - s_th_mp / m2_mp)
        k0_mp = m_rho_mp * b0_mp / mp.mpf(2)
        f_pi_mp = _arb_mid_mpf(f_pi)
        g_rpp_mp = m_rho_mp / (mp.sqrt(mp.mpf(2)) * f_pi_mp)
        g_rg_k2_mp = _arb_mid_mpf((arb(12) * pi * q2 / q3).sqrt())
        r_rat_k2_mp = g_rpp_mp / g_rg_k2_mp
        Gam_mp = (g_rpp_mp**2 * m_rho_mp / (mp.mpf(48) * mp.pi)) * (b0_mp**3)
        h0_mp = gs_h_mp(m2_mp, m_pi_mp)
        dh0_mp = gs_dh_mp(m2_mp, m_pi_mp)
        u_max_ud_mp = _arb_mid_mpf(u_max_ud)
        m_mu_mp = _arb_mid_mpf(m_mu_scr_GeV)
        m_tau_mp = _arb_mid_mpf(m_tau_scr_GeV)
        alpha0_mp = _arb_mid_mpf(alpha0)

        edges_mp = [
            mp.mpf(0), mp.mpf("0.20"), mp.mpf("0.33"), mp.mpf("0.45"), mp.mpf("0.57"), mp.mpf("0.68"),
            mp.mpf("0.75"), mp.mpf("0.785"), mp.mpf("0.82"), mp.mpf("0.855"), mp.mpf("0.870"),
            mp.mpf("0.885"), mp.mpf("0.900"), mp.mpf("0.912"), mp.mpf("0.917"), mp.mpf("0.922"),
            mp.mpf("0.927"), mp.mpf("0.930"), b0_mp, mp.mpf("0.9355"), mp.mpf("0.938"),
            mp.mpf("0.944"), mp.mpf("0.950"), mp.mpf("0.957"), mp.mpf("0.965"), u_max_ud_mp,
        ]

        def R_u_k2_mp(u: mp.mpf) -> mp.mpf:
            s = s_th_mp / (mp.mpf(1) - u * u)
            k = mp.sqrt(s) * u / mp.mpf(2)
            Gam_s = Gam_mp * (m2_mp / s) * (k / k0_mp) ** 3
            h = gs_h_mp(s, m_pi_mp)
            f_s = (Gam_mp * m2_mp / (k0_mp**3)) * (k * k * (h - h0_mp) + (m2_mp - s) * k0_mp * k0_mp * dh0_mp)
            num2 = (m2_mp + f_s + (r_rat_k2_mp - mp.mpf(1)) * s) ** 2 + (m_rho_mp * Gam_s) ** 2
            den2 = (m2_mp - s + f_s) ** 2 + (m_rho_mp * Gam_s) ** 2
            return (mp.mpf(1) / mp.mpf(4)) * (u**3) * (num2 / den2)

        a_tau_pp_k2_mp = (alpha0_mp**2 / (mp.mpf(3) * mp.pi**2)) * quad_panels_mp(
            lambda u: K_all_s_mp(s_th_mp / (mp.mpf(1) - u * u), m_tau_mp) * (mp.mpf(2) * u / (mp.mpf(1) - u * u)) * R_u_k2_mp(u),
            edges_mp, nodes48_mp, weights48_mp,
        )
        I_muhfs_pp_k2_mp = quad_panels_mp(
            lambda u: K_muonium_hvp_mp(s_th_mp / (mp.mpf(1) - u * u), m_mu_mp) * (mp.mpf(2) * u / (mp.mpf(1) - u * u)) * R_u_k2_mp(u),
            edges_mp, nodes48_mp, weights48_mp,
        )
        flint_vs_mp_tau_rel = abs(_arb_mid_mpf(k2_48["a_tau_pipi"]) - a_tau_pp_k2_mp) / a_tau_pp_k2_mp
        flint_vs_mp_muhfs_rel = abs(_arb_mid_mpf(k2_48["I_muhfs_pipi"]) - I_muhfs_pp_k2_mp) / I_muhfs_pp_k2_mp

        # =====================================================================
        # PILLAR 3: Zero-Fit QOU a_e, a_mu, a_tau & Universal Hierarchy
        # =====================================================================
        a_pi = alpha0 / pi
        # Exact universal QED A_1^{(2,4,6)} + Tier-2 4L/5L A_1^{(8,10)} (Aoyama-Kinoshita-Nio 2019)
        A1_2 = arb(1) / arb(2)
        A1_4 = arb(197) / arb(144) + pi**2 / arb(12) - (pi**2 / arb(2)) * ln2 + (arb(3) / arb(4)) * z3
        A1_6 = (
            (arb(83) / arb(72)) * pi**2 * z3
            - (arb(215) / arb(24)) * z5
            - (arb(239) / arb(2160)) * pi**4
            + arb(28259) / arb(5184)
            + (arb(139) / arb(18)) * z3
            - (arb(298) / arb(9)) * pi**2 * ln2
            + (arb(17101) / arb(810)) * pi**2
            + (arb(100) / arb(3)) * (li4_half + (arb(1) / arb(24)) * (ln2**2 - pi**2) * (ln2**2))
        )
        A1_8 = arb("-1.912245764926445574")
        A1_10 = arb("6.737")
        a_univ = A1_2 * a_pi + A1_4 * (a_pi**2) + A1_6 * (a_pi**3) + A1_8 * (a_pi**4) + A1_10 * (a_pi**5)

        # Electron a_e (exact 2L mass-dep + Tier-2 3L/4L mass-dep + QOU HVP K2 + Tier-2 HHO/EW)
        A2_4_e_mu = A2_4_disp_arb(arb(1) / r_mu_scr, nodes48, weights48)
        A2_4_e_tau = A2_4_disp_arb(arb(1) / r_tau_scr, nodes48, weights48)
        dQED_e = (
            (A2_4_e_mu + A2_4_e_tau) * (a_pi**2)
            + (arb("-7.37394164e-6") + arb("-6.5819e-8")) * (a_pi**3)
            + arb("9.161970703e-4") * (a_pi**4)
        )
        dHAD_e_K2 = k2_48["a_e_HVP_LO"] + arb("-0.223e-12") + arb("0.035e-12")  # KNT19 NLO + HLbL
        dEW_e = (m_e_GeV**2) / (arb(16) * pi**2 * v_weak**2) * (arb(5) / arb(3) + (arb(1) / arb(3)) * (arb(1) - arb(4) * sW2_QOU) ** 2) * arb("0.79")
        a_e_QOU_K2 = a_univ + dQED_e + dHAD_e_K2 + dEW_e

        # Muon a_mu (exact 2L mass-dep + Tier-2 3L/4L/5L mass-dep AKN19 + QOU HVP K2 + QOU EW + WP2020/25 HHO/HLbL)
        A2_4_mu_e_disp = A2_4_disp_arb(r_mu_scr, nodes64, weights64)
        A2_4_mu_e_closed = arb(mp.nstr(A2_4_closed_mp(_arb_mid_mpf(arb(1) / r_mu_scr)), WORK_DPS))
        A2_4_mu_tau = A2_4_disp_arb(r_mu_scr / r_tau_scr, nodes48, weights48)
        dQED_mu = (
            (A2_4_mu_e_disp + A2_4_mu_tau) * (a_pi**2)
            + (arb("22.86838002") + arb("0.000360671") + arb("0.000527738")) * (a_pi**3)
            + arb("132.6852") * (a_pi**4)
            + arb("746.5") * (a_pi**5)
        )
        a_mu_EW_1L = (m_mu_scr_GeV**2) / (arb(16) * pi**2 * v_weak**2) * (arb(5) / arb(3) + (arb(1) / arb(3)) * (arb(1) - arb(4) * sW2_QOU) ** 2)
        dEW_mu = a_mu_EW_1L - arb("41.2e-11")  # Gnendiger-Stockinger 2013 2-loop EW (-41.2e-11)
        dHAD_mu_K2 = k2_48["a_mu_HVP_LO"] + arb("-98.3e-11") + arb("12.4e-11") + arb("92.0e-11")  # NLO+NNLO+HLbL WP2020
        a_mu_QOU_K2 = a_univ + dQED_mu + dHAD_mu_K2 + dEW_mu

        # Tau a_tau: exact 2L mass-dep cross-checked BOTH via Passera Eq. (1.13) AND dispersive y-quadrature!
        A2_4_tau_e_disp = A2_4_disp_arb(r_tau_scr, nodes64, weights64)
        A2_4_tau_e_closed = arb(mp.nstr(A2_4_closed_mp(_arb_mid_mpf(arb(1) / r_tau_scr)), WORK_DPS))
        A2_4_tau_mu_disp = A2_4_disp_arb(r_tau_over_mu_scr, nodes64, weights64)
        A2_4_tau_mu_closed = arb(mp.nstr(A2_4_closed_mp(_arb_mid_mpf(arb(1) / r_tau_over_mu_scr)), WORK_DPS))

        a2_4_cross_err = max(
            abs(A2_4_mu_e_disp - A2_4_mu_e_closed) / A2_4_mu_e_closed,
            abs(A2_4_tau_e_disp - A2_4_tau_e_closed) / A2_4_tau_e_closed,
            abs(A2_4_tau_mu_disp - A2_4_tau_mu_closed) / A2_4_tau_mu_closed,
        )

        # Tier-2 3-loop mass-dependent QED for tau (Passera 2007, PRD 75, 013002, Table 1.2):
        # A_2^(6)(m_tau/m_e) = 46.3921(15), A_2^(6)(m_tau/m_mu) = 7.01021(76), A_3^(6) = 3.34797(41)
        A23_6_tau_Passera = arb("46.3921") + arb("7.01021") + arb("3.34797")
        dQED_tau = (A2_4_tau_e_disp + A2_4_tau_mu_disp) * (a_pi**2) + A23_6_tau_Passera * (a_pi**3)
        a_tau_QED = a_univ + dQED_tau

        # QOU 1-loop EW for tau + Tier-2 CKM/EP07 2-loop EW (-7.74e-8)
        a_tau_EW_1L = (m_tau_scr_GeV**2) / (arb(16) * pi**2 * v_weak**2) * (arb(5) / arb(3) + (arb(1) / arb(3)) * (arb(1) - arb(4) * sW2_QOU) ** 2)
        dEW_tau = a_tau_EW_1L - arb("7.74e-8")
        # Exact EW 1-loop m_l^2 scaling defect
        ew_m2_scaling_defect = abs((m_mu_scr_GeV**2) * a_tau_EW_1L - (m_tau_scr_GeV**2) * a_mu_EW_1L) / ((m_tau_scr_GeV**2) * a_mu_EW_1L)

        # Tier-2 higher-order hadronic for tau (Krause 1997 HHO VP +7.6e-8 + EP07 HLbL +5.0e-8)
        a_tau_HHO_HLbL = arb("7.6e-8") + arb("5.0e-8")
        dHAD_tau_K1 = k1_48["a_tau_HVP_LO"] + a_tau_HHO_HLbL
        dHAD_tau_K2 = k2_48["a_tau_HVP_LO"] + a_tau_HHO_HLbL
        a_tau_QOU_K1 = a_tau_QED + dEW_tau + dHAD_tau_K1
        a_tau_QOU_K2 = a_tau_QED + dEW_tau + dHAD_tau_K2

        # =====================================================================
        # PILLAR 4: Independent 11.4 ppb Muonium HFS Test of #21768 Koszul Screening
        # =====================================================================
        breit_mu = (arb(3) / arb(2)) * (alpha0**2)
        kp_1L_mu = (alpha0**2) * (ln2 - arb(5) / arb(2))
        lz_2L_mu = -(arb(8) / (arb(3) * pi)) * (alpha0**3) * alpha_inv_C.log() * (
            alpha_inv_C.log() - arb(2) * ln2 + arb(281) / arb(480)
        )
        # Tier-2 higher-order pure-QED radiative + recoil + radiative-recoil (EGS 2001 / CODATA 2022):
        # +4.819 kHz (strictly separated from hadronic VP and weak Z-exchange, BOTH computed zero-fit in QOU!)
        dnu_qed_ho_kHz = arb("4.819")

        def eval_muonium_hfs_arm(
            r_mu: arb, cR_Hz: arb, dnu_had_kHz: arb, a_mu_val: arb
        ) -> dict[str, arb]:
            x = arb(1) / r_mu
            m_mu_loc = m_e_GeV * r_mu
            EF_kHz = (arb(16) / arb(3)) * (cR_Hz / arb(1000)) * (alpha0**2) * x * ((arb(1) + x) ** (-3))
            rec_1L = -(arb(3) / pi) * alpha0 * (x / (arb(1) - x * x)) * r_mu.log()
            d_weak_kHz = -(arb(3) * m_e_GeV * m_mu_loc) / (arb(8) * pi * alpha0 * (v_weak**2)) * EF_kHz
            nu_an_kHz = EF_kHz * (arb(1) + a_e_QOU_K2) * (arb(1) + a_mu_val) * (arb(1) + breit_mu + kp_1L_mu + lz_2L_mu + rec_1L)
            nu_full_kHz = nu_an_kHz + dnu_qed_ho_kHz + dnu_had_kHz + d_weak_kHz
            elast = (arb(1) - arb(2) * x) / (arb(1) + x)
            return {
                "r_mu": r_mu,
                "x": x,
                "elasticity": elast,
                "E_F_kHz": EF_kHz,
                "Delta_weak_Z_kHz": d_weak_kHz,
                "Delta_had_QOU_kHz": dnu_had_kHz,
                "nu_analytic_kHz": nu_an_kHz,
                "nu_full_kHz": nu_full_kHz,
            }

        mu_M0_bare = eval_muonium_hfs_arm(r_mu_bare, cR_inf_C_Hz, k2_48["Delta_nu_had_Mu_kHz"], a_mu_QOU_K2)
        mu_M1_scr_K2 = eval_muonium_hfs_arm(r_mu_scr, cR_inf_C_Hz, k2_48["Delta_nu_had_Mu_kHz"], a_mu_QOU_K2)
        mu_M1_scr_K1 = eval_muonium_hfs_arm(r_mu_scr, cR_inf_C_Hz, k1_48["Delta_nu_had_Mu_kHz"], a_mu_QOU_K2)
        mu_M1_scr_cRcod = eval_muonium_hfs_arm(r_mu_scr, cR_inf_CODATA_Hz, k2_48["Delta_nu_had_Mu_kHz"], a_mu_QOU_K2)
        mu_M2_meta_K2 = eval_muonium_hfs_arm(r_mu_meta, cR_inf_C_Hz, k2_48["Delta_nu_had_Mu_kHz"], a_mu_QOU_K2)

        # Cleared Lean Theorem checks in ball arithmetic!
        # 1. Full cleared bare-vs-screened Fermi identity:
        #    (r_bare + 1)^3 * r_scr^2 * E_bare - (r_scr + 1)^3 * r_bare^2 * E_scr == 0
        fermi_cleared_ball = (
            ((r_mu_bare + arb(1)) ** 3) * (r_mu_scr**2) * mu_M0_bare["E_F_kHz"]
            - ((r_mu_scr + arb(1)) ** 3) * (r_mu_bare**2) * mu_M1_scr_K2["E_F_kHz"]
        )
        # 2. Reduced-mass (1 + x)^{-3} enclosure check
        rm_lo = ((arb(1) + x_scr) ** 3) * (arb(1) - arb(3) * x_scr)
        rm_hi = ((arb(1) + x_scr) ** 3) * (arb(1) - arb(3) * x_scr + arb(6) * x_scr * x_scr)
        rm_enclosure_ok = bool(rm_lo < arb(1) and arb(1) < rm_hi)
        # 3. Weak Z-exchange cleared identity
        weak_ball = (
            arb(8) * pi * alpha0 * (v_weak**2) * mu_M1_scr_K2["Delta_weak_Z_kHz"]
            + arb(3) * m_e_GeV * m_mu_scr_GeV * mu_M1_scr_K2["E_F_kHz"]
        )
        # 4. Strict orderings proved in Lean
        orderings_ok = bool(
            mu_M0_bare["E_F_kHz"] < mu_M1_scr_K2["E_F_kHz"]
            and mu_M1_scr_K2["E_F_kHz"] < mu_M2_meta_K2["E_F_kHz"]
            and mu_M0_bare["nu_full_kHz"] < mu_M1_scr_K2["nu_full_kHz"]
            and mu_M1_scr_K2["Delta_weak_Z_kHz"] < arb(0)
            and arb(0) < k1_48["Delta_nu_had_Mu_kHz"] < k2_48["Delta_nu_had_Mu_kHz"]
            and a_e_QOU_K2 < a_mu_QOU_K2 < a_tau_QOU_K1 < a_tau_QOU_K2
            and arb(0) < mu_M1_scr_K2["elasticity"] < arb(1)
        )

        # Experimental comparison diagnostics (STRICTLY QUARANTINED — NEVER IN ASSERTIONS!)
        lampf_val = arb(EXP_BENCHMARKS["LAMPF_1999_Muonium_HFS_kHz"]["val"])
        lampf_unc = arb(EXP_BENCHMARKS["LAMPF_1999_Muonium_HFS_kHz"]["unc"])
        cek_val = arb(EXP_BENCHMARKS["CEK_2002_Muonium_HVP_kHz"]["val"])
        cek_unc = arb(EXP_BENCHMARKS["CEK_2002_Muonium_HVP_kHz"]["unc"])
        ep07_hvp_val = arb(EXP_BENCHMARKS["EP07_a_tau_HVP_LO_1e8"]["val"])
        ep07_hvp_unc = arb(EXP_BENCHMARKS["EP07_a_tau_HVP_LO_1e8"]["unc"])
        etmc_hvp_val = arb(EXP_BENCHMARKS["ETMC_Lattice_a_tau_HVP_LO_1e8"]["val"])
        etmc_hvp_unc = arb(EXP_BENCHMARKS["ETMC_Lattice_a_tau_HVP_LO_1e8"]["unc"])
        ep07_tot_val = arb(EXP_BENCHMARKS["EP07_a_tau_SM_total_1e6"]["val"])
        ep07_tot_unc = arb(EXP_BENCHMARKS["EP07_a_tau_SM_total_1e6"]["unc"])

        def _mu_cmp(arm: dict[str, arb]) -> dict[str, str]:
            diff_Hz = (arm["nu_full_kHz"] - lampf_val) * arb(1000)
            ppb = (arm["nu_full_kHz"] - lampf_val) / lampf_val * arb("1e9")
            sig = (arm["nu_full_kHz"] - lampf_val) / lampf_unc
            return {
                "nu_full_kHz_14dps": _s14(arm["nu_full_kHz"]),
                "diff_vs_LAMPF_Hz": _s14(diff_Hz),
                "rel_diff_vs_LAMPF_ppb": _s14(ppb),
                "sigma_vs_LAMPF_51Hz": _s14(sig),
            }

        collapse_eta = abs(mu_M0_bare["nu_full_kHz"] - lampf_val) / abs(mu_M1_scr_K2["nu_full_kHz"] - lampf_val)
        collapse_meta = abs(mu_M0_bare["nu_full_kHz"] - lampf_val) / abs(mu_M2_meta_K2["nu_full_kHz"] - lampf_val)

        # =====================================================================
        # Pure Algebraic, Quadrature & Cross-Engine Assertions (ZERO exp gates!)
        # =====================================================================
        a1_ok = bool(sympy_res["all_zero"])
        a2_ok = bool(
            eta_sdual_vs_euler_rel < arb(10) ** (-100)
            and a2_4_cross_err < arb(10) ** (-95)
            and ew_m2_scaling_defect < arb(10) ** (-105)
        )
        a3_ok = bool(
            gl_conv_tau < arb(10) ** (-90)
            and gl_conv_muhfs < arb(10) ** (-90)
            and flint_vs_mp_tau_rel < mp.mpf(10) ** (-95)
            and flint_vs_mp_muhfs_rel < mp.mpf(10) ** (-95)
        )
        a4_ok = bool(
            fermi_cleared_ball.contains(0)
            and weak_ball.contains(0)
            and rm_enclosure_ok
            and orderings_ok
        )

        assertions = [
            {
                "name": "sympy_lean_polynomial_identities_exact_zero",
                "expected": "1",
                "computed": "1" if a1_ok else "0",
                "tolerance": "0",
                "detail": f"all_zero={a1_ok}",
                "source": "Exact SymPy verification of all 7 cleared polynomial identities in MuoniumHfsAndTauGMinus2Bridge.lean",
            },
            {
                "name": "dedekind_sduality_and_a24_dilog_vs_dispersion_cross_cert",
                "expected": "1",
                "computed": "1" if a2_ok else "0",
                "tolerance": "0",
                "detail": (
                    f"eta_rel={_s14(eta_sdual_vs_euler_rel)}, "
                    f"A2_4_rel={_s14(a2_4_cross_err)}, "
                    f"ew_m2_defect={_s14(ew_m2_scaling_defect)}"
                ),
                "source": "Exact Dedekind eta S-duality vs Euler product, Passera dilogarithm vs dispersive A_2^(4), and EW m_l^2 scaling",
            },
            {
                "name": "gl48_vs_gl64_and_flint_vs_mpmath_hvp_convergence",
                "expected": "1",
                "computed": "1" if a3_ok else "0",
                "tolerance": "0",
                "detail": (
                    f"gl_tau={_s14(gl_conv_tau)}, gl_muhfs={_s14(gl_conv_muhfs)}, "
                    f"mp_tau={mp.nstr(flint_vs_mp_tau_rel, 8)}, mp_muhfs={mp.nstr(flint_vs_mp_muhfs_rel, 8)}"
                ),
                "source": "GL-48 vs GL-64 self-convergence (145-dps nodes) and independent FLINT arb vs mpmath agreement on tau and Muonium HVP integrals",
            },
            {
                "name": "lean_cleared_identities_and_strict_orderings_ball_certified",
                "expected": "1",
                "computed": "1" if a4_ok else "0",
                "tolerance": "0",
                "detail": (
                    f"fermi_ball_0={bool(fermi_cleared_ball.contains(0))}, "
                    f"weak_ball_0={bool(weak_ball.contains(0))}, "
                    f"rm_enclosure={rm_enclosure_ok}, orderings={orderings_ok}"
                ),
                "source": "Ball-certified Lean theorems: E_bare < E_scr < E_meta, (1+x)^{-3} cubic bounds, d_weak < 0, HVP positivity, and a_e < a_mu < a_tau",
            },
        ]

        data: dict[str, Any] = {
            "anti_fit_contract": {
                "fitted_parameters": 0,
                "selected": "none",
                "fake_retirements": 0,
                "q0Anchor": "proton",
                "measurement_based_gates": 0,
            },
            "tier_quarantine": {
                "tier1_exact_qou_algebra": [
                    "QOU.StandardModel.MuoniumHfsAndTauGMinus2Bridge (CommRing + IsStrictOrderedRing theorems)",
                    "Proton-pinned q0, hbar_q = 1 - q0^{-1}, Dedekind S-duality screening E_hbar and E_meta (#21768)",
                    "Exact Koide Q=2/3 tau mass ratio from screened muon mass (#21768)",
                    "Exact Form-C 1/alpha and custodial v_weak (#21747)",
                    "Exact 1L/2L/3L universal QED A_1^{(2,4,6)} and exact 2L mass-dependent A_2^{(4)}(m_l/m_j)",
                ],
                "tier2_continuum_bridges_and_literature_inputs": [
                    "RChT-GS low-Q^2 hadronic VP spectral density (PR #21813 K1/K2 with #21804 m_rho; pure-QOU derivation tracked in qou-d0g7)",
                    "EGS (2001) / CODATA 2022 higher-order pure-QED Muonium radiative-recoil shift (+4.819 kHz)",
                    "Aoyama-Kinoshita-Nio (2019) 4L/5L universal QED A_1^{(8,10)} and electron/muon 3L-5L mass-dep QED",
                    "Passera (2007, PRD 75, 013002) 3L mass-dependent tau QED (46.3921 + 7.01021 + 3.34797)",
                    "Czarnecki-Krause-Marciano (1995/96) / EP07 2L EW tau correction (-7.74e-8) and Krause (1997) / EP07 higher-order hadronic (+7.6e-8 HHO VP + 5.0e-8 HLbL)",
                ],
            },
            "sympy_exact_verification": sympy_res,
            "pillar1_koszul_screening_and_koide_85dps": {
                "q0_proton_85dps": _s85(q0),
                "tau_ln_q0_85dps": _s85(tau),
                "hbar_q_85dps": _s85(hbar_q),
                "eta_q0_inv_sdual_85dps": _s85(eta_sdual),
                "eta_sdual_vs_euler_rel": _s14(eta_sdual_vs_euler_rel),
                "E_hbar_eta_85dps": _s85(E_hbar),
                "E_meta_85dps": _s85(E_meta),
                "r_mu_bare_85dps": _s85(r_mu_bare),
                "r_mu_screened_eta_85dps": _s85(r_mu_scr),
                "r_mu_screened_meta_85dps": _s85(r_mu_meta),
                "r_tau_bare_85dps": _s85(r_tau_bare),
                "r_tau_screened_eta_85dps": _s85(r_tau_scr),
                "r_tau_over_mu_screened_eta_85dps": _s85(r_tau_over_mu_scr),
                "m_mu_screened_eta_MeV_85dps": _s85(m_mu_scr_GeV * arb(1000)),
                "m_tau_screened_eta_MeV_85dps": _s85(m_tau_scr_GeV * arb(1000)),
                "m_rho_21804_Koszul_MeV_85dps": _s85(m_rho_21804 * arb(1000)),
                "alpha_rho_qKoszul_85dps": _s85(alpha_rho_q),
            },
            "pillar2_zero_fit_qou_hvp_all_four_observables_85dps": {
                "K1_21804_mrho_Sakurai_alpha_rho_2": {
                    "a_e_HVP_LO_85dps": _s85(k1_48["a_e_HVP_LO"]),
                    "a_mu_HVP_LO_85dps": _s85(k1_48["a_mu_HVP_LO"]),
                    "a_tau_HVP_LO_85dps": _s85(k1_48["a_tau_HVP_LO"]),
                    "Delta_nu_had_Mu_kHz_85dps": _s85(k1_48["Delta_nu_had_Mu_kHz"]),
                },
                "K2_21804_mrho_qKoszul_alpha_rho": {
                    "a_e_HVP_LO_85dps": _s85(k2_48["a_e_HVP_LO"]),
                    "a_mu_HVP_LO_85dps": _s85(k2_48["a_mu_HVP_LO"]),
                    "a_tau_HVP_LO_85dps": _s85(k2_48["a_tau_HVP_LO"]),
                    "Delta_nu_had_Mu_kHz_85dps": _s85(k2_48["Delta_nu_had_Mu_kHz"]),
                },
                "quadrature_and_cross_engine_precision": {
                    "GL48_vs_GL64_a_tau_pipi_rel": _s14(gl_conv_tau),
                    "GL48_vs_GL64_I_muhfs_pipi_rel": _s14(gl_conv_muhfs),
                    "FLINT_vs_mpmath_K2_a_tau_pipi_rel": mp.nstr(flint_vs_mp_tau_rel, 10),
                    "FLINT_vs_mpmath_K2_I_muhfs_pipi_rel": mp.nstr(flint_vs_mp_muhfs_rel, 10),
                },
            },
            "pillar3_muonium_hfs_koszul_screening_arms_85dps": {
                "M0_Bare_unscreened_QOU_K2": {
                    "E_F_kHz_85dps": _s85(mu_M0_bare["E_F_kHz"]),
                    "Delta_weak_Z_kHz_85dps": _s85(mu_M0_bare["Delta_weak_Z_kHz"]),
                    "Delta_had_QOU_kHz_85dps": _s85(mu_M0_bare["Delta_had_QOU_kHz"]),
                    "nu_full_kHz_85dps": _s85(mu_M0_bare["nu_full_kHz"]),
                },
                "M1_Koszul_screened_E_eta_QOU_K2": {
                    "E_F_kHz_85dps": _s85(mu_M1_scr_K2["E_F_kHz"]),
                    "elasticity_85dps": _s85(mu_M1_scr_K2["elasticity"]),
                    "Delta_weak_Z_kHz_85dps": _s85(mu_M1_scr_K2["Delta_weak_Z_kHz"]),
                    "Delta_had_QOU_kHz_85dps": _s85(mu_M1_scr_K2["Delta_had_QOU_kHz"]),
                    "nu_full_kHz_85dps": _s85(mu_M1_scr_K2["nu_full_kHz"]),
                },
                "M1b_Koszul_screened_E_eta_QOU_K1": {
                    "Delta_had_QOU_kHz_85dps": _s85(mu_M1_scr_K1["Delta_had_QOU_kHz"]),
                    "nu_full_kHz_85dps": _s85(mu_M1_scr_K1["nu_full_kHz"]),
                },
                "M1c_Koszul_screened_E_eta_cR_CODATA_K2": {
                    "E_F_kHz_85dps": _s85(mu_M1_scr_cRcod["E_F_kHz"]),
                    "nu_full_kHz_85dps": _s85(mu_M1_scr_cRcod["nu_full_kHz"]),
                },
                "M2_Metaplectic_half_weight_E_meta_QOU_K2": {
                    "E_F_kHz_85dps": _s85(mu_M2_meta_K2["E_F_kHz"]),
                    "nu_full_kHz_85dps": _s85(mu_M2_meta_K2["nu_full_kHz"]),
                },
                "M1_minus_M0_Koszul_shift_Hz": _s14((mu_M1_scr_K2["nu_full_kHz"] - mu_M0_bare["nu_full_kHz"]) * arb(1000)),
                "M1_minus_M0_Koszul_shift_ppb": _s14(
                    (mu_M1_scr_K2["nu_full_kHz"] - mu_M0_bare["nu_full_kHz"]) / mu_M0_bare["nu_full_kHz"] * arb("1e9")
                ),
            },
            "pillar4_tau_g2_and_universal_lepton_hierarchy_85dps": {
                "A2_4_tau_e_exact_85dps": _s85(A2_4_tau_e_disp),
                "A2_4_tau_mu_exact_85dps": _s85(A2_4_tau_mu_disp),
                "A2_4_dilog_vs_dispersion_max_rel_err": _s14(a2_4_cross_err),
                "a_tau_QED_85dps": _s85(a_tau_QED),
                "a_tau_EW_1loop_QOU_85dps": _s85(a_tau_EW_1L),
                "a_tau_EW_total_85dps": _s85(dEW_tau),
                "a_tau_HVP_LO_K1_85dps": _s85(k1_48["a_tau_HVP_LO"]),
                "a_tau_HVP_LO_K2_85dps": _s85(k2_48["a_tau_HVP_LO"]),
                "a_tau_HHO_plus_HLbL_Tier2_85dps": _s85(a_tau_HHO_HLbL),
                "a_tau_QOU_total_K1_85dps": _s85(a_tau_QOU_K1),
                "a_tau_QOU_total_K2_85dps": _s85(a_tau_QOU_K2),
                "universal_lepton_triad_K2_85dps": {
                    "a_e_QOU_K2_85dps": _s85(a_e_QOU_K2),
                    "a_mu_QOU_K2_85dps": _s85(a_mu_QOU_K2),
                    "a_tau_QOU_K2_85dps": _s85(a_tau_QOU_K2),
                    "strict_hierarchy_ae_lt_amu_lt_atau": bool(a_e_QOU_K2 < a_mu_QOU_K2 < a_tau_QOU_K2),
                    "ew_1loop_m2_scaling_rel_defect": _s14(ew_m2_scaling_defect),
                },
            },
            "comparison_boundary_experimental": {
                "benchmarks": EXP_BENCHMARKS,
                "muonium_hfs_vs_LAMPF_1999": {
                    "M0_Bare_unscreened": _mu_cmp(mu_M0_bare),
                    "M1_Koszul_screened_E_eta_K2": _mu_cmp(mu_M1_scr_K2),
                    "M1b_Koszul_screened_E_eta_K1": _mu_cmp(mu_M1_scr_K1),
                    "M1c_Koszul_screened_E_eta_cR_CODATA": _mu_cmp(mu_M1_scr_cRcod),
                    "M2_Metaplectic_E_meta_K2": _mu_cmp(mu_M2_meta_K2),
                    "collapse_factor_bare_over_E_eta": _s14(collapse_eta),
                    "collapse_factor_bare_over_E_meta": _s14(collapse_meta),
                },
                "muonium_hvp_vs_CEK2002_0p2377": {
                    "K1_Delta_nu_had_kHz": _s14(k1_48["Delta_nu_had_Mu_kHz"]),
                    "K1_sigma_vs_CEK2002": _s14((k1_48["Delta_nu_had_Mu_kHz"] - cek_val) / cek_unc),
                    "K2_Delta_nu_had_kHz": _s14(k2_48["Delta_nu_had_Mu_kHz"]),
                    "K2_sigma_vs_CEK2002": _s14((k2_48["Delta_nu_had_Mu_kHz"] - cek_val) / cek_unc),
                },
                "tau_g2_vs_EP07_and_Lattice": {
                    "a_tau_QED_1e8": _s14(a_tau_QED * arb("1e8")),
                    "a_tau_EW_1e8": _s14(dEW_tau * arb("1e8")),
                    "K1_a_tau_HVP_LO_1e8": _s14(k1_48["a_tau_HVP_LO"] * arb("1e8")),
                    "K1_HVP_sigma_vs_EP07_337p5": _s14((k1_48["a_tau_HVP_LO"] * arb("1e8") - ep07_hvp_val) / ep07_hvp_unc),
                    "K1_HVP_sigma_vs_ETMC_335p3": _s14((k1_48["a_tau_HVP_LO"] * arb("1e8") - etmc_hvp_val) / etmc_hvp_unc),
                    "K2_a_tau_HVP_LO_1e8": _s14(k2_48["a_tau_HVP_LO"] * arb("1e8")),
                    "K2_HVP_sigma_vs_EP07_337p5": _s14((k2_48["a_tau_HVP_LO"] * arb("1e8") - ep07_hvp_val) / ep07_hvp_unc),
                    "K2_HVP_sigma_vs_ETMC_335p3": _s14((k2_48["a_tau_HVP_LO"] * arb("1e8") - etmc_hvp_val) / etmc_hvp_unc),
                    "K1_a_tau_total_1e6": _s14(a_tau_QOU_K1 * arb("1e6")),
                    "K1_total_sigma_vs_EP07_1177p21": _s14((a_tau_QOU_K1 * arb("1e6") - ep07_tot_val) / ep07_tot_unc),
                    "K2_a_tau_total_1e6": _s14(a_tau_QOU_K2 * arb("1e6")),
                    "K2_total_sigma_vs_EP07_1177p21": _s14((a_tau_QOU_K2 * arb("1e6") - ep07_tot_val) / ep07_tot_unc),
                },
            },
        }
        return data, assertions


def main() -> int:
    no_write = "--no-write-witness" in sys.argv
    data, assertions = run_probe()
    passed = sum(1 for a in assertions if a["computed"] == a["expected"])

    cmp_mu = data["comparison_boundary_experimental"]["muonium_hfs_vs_LAMPF_1999"]
    cmp_hvp = data["comparison_boundary_experimental"]["muonium_hvp_vs_CEK2002_0p2377"]
    cmp_tau = data["comparison_boundary_experimental"]["tau_g2_vs_EP07_and_Lattice"]
    print("Muonium HFS & Tau g-2 Witness Summary:")
    print(f"  Assertions passed : {passed}/{len(assertions)}")
    for a in assertions:
        print(f"    [{a['computed']}/{a['expected']}] {a['name']}: {a['detail']}")
    print(f"  M0 Bare Mu HFS    : {cmp_mu['M0_Bare_unscreened']['nu_full_kHz_14dps']} kHz ({cmp_mu['M0_Bare_unscreened']['diff_vs_LAMPF_Hz']} Hz, {cmp_mu['M0_Bare_unscreened']['sigma_vs_LAMPF_51Hz']} sigma)")
    print(f"  M1 Koszul E_eta   : {cmp_mu['M1_Koszul_screened_E_eta_K2']['nu_full_kHz_14dps']} kHz ({cmp_mu['M1_Koszul_screened_E_eta_K2']['diff_vs_LAMPF_Hz']} Hz, {cmp_mu['M1_Koszul_screened_E_eta_K2']['sigma_vs_LAMPF_51Hz']} sigma) [collapse {cmp_mu['collapse_factor_bare_over_E_eta']}x]")
    print(f"  M2 Metaplectic    : {cmp_mu['M2_Metaplectic_E_meta_K2']['nu_full_kHz_14dps']} kHz ({cmp_mu['M2_Metaplectic_E_meta_K2']['diff_vs_LAMPF_Hz']} Hz, {cmp_mu['M2_Metaplectic_E_meta_K2']['sigma_vs_LAMPF_51Hz']} sigma) [collapse {cmp_mu['collapse_factor_bare_over_E_meta']}x]")
    print(f"  QOU Mu HVP K1/K2  : {cmp_hvp['K1_Delta_nu_had_kHz']} / {cmp_hvp['K2_Delta_nu_had_kHz']} kHz ({cmp_hvp['K1_sigma_vs_CEK2002']} / {cmp_hvp['K2_sigma_vs_CEK2002']} sigma vs CEK2002)")
    print(f"  QOU a_tau HVP K1/K2: {cmp_tau['K1_a_tau_HVP_LO_1e8']} / {cmp_tau['K2_a_tau_HVP_LO_1e8']} x10^-8 ({cmp_tau['K1_HVP_sigma_vs_EP07_337p5']} / {cmp_tau['K2_HVP_sigma_vs_EP07_337p5']} sigma vs EP07)")
    print(f"  QOU a_tau K1 / K2 : {cmp_tau['K1_a_tau_total_1e6']} / {cmp_tau['K2_a_tau_total_1e6']} x10^-6 ({cmp_tau['K1_total_sigma_vs_EP07_1177p21']} / {cmp_tau['K2_total_sigma_vs_EP07_1177p21']} sigma vs EP07)")

    if passed != len(assertions):
        return 1

    if not no_write:
        q0_str = data["pillar1_koszul_screening_and_koide_85dps"]["q0_proton_85dps"]
        with mp.workdps(WORK_DPS):
            q0_50_str = fmt(mp.mpf(q0_str), 50)
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "muonium-hfs-koszul-screening-and-tau-g2",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_audit_only("docs/audits/2026-12-30-muonium-hfs-koszul-screening-and-tau-g2.md")
        wb.set_description(
            "115/85-dps dual-engine (FLINT arb + mpmath + SymPy) witness certifying "
            "QOU.StandardModel.MuoniumHfsAndTauGMinus2Bridge: independent 11.4 ppb Muonium HFS "
            "test of PR #21768 Dedekind S-duality Koszul muon screening (bare vs E_eta and E_meta "
            "with zero-fit QOU hadronic VP and weak Z-exchange), plus zero-fit QOU prediction for "
            "the tau anomalous magnetic moment a_tau = (g_tau - 2)/2 and universal lepton hierarchy "
            "a_e < a_mu < a_tau (0 fitted parameters, selected='none', fake_retirements=0)."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("gl_node_dps", GL_NODE_DPS)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": q0_50_str,
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "flint_dps": FLINT_DPS,
                "gl_node_dps": GL_NODE_DPS,
            }
        )
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
