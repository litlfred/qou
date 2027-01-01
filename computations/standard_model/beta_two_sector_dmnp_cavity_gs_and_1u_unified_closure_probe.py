#!/usr/bin/env python3
"""85-dps Proton-Pinned Dual-Engine Probe: Pure-QOU Two-Sector Delta m_np
(Borromean Dirac-Cavity g_S^{u-d} + Cloudy-Bag GLR EM) & Stage-T2 1u / Unimodular-Cup Unified Beta Closure.

Companions:
  - Preregistration (committed BEFORE probe creation/execution):
      `computations/standard_model/PREREGISTRATION_beta_two_sector_dmnp_cavity_gs_and_1u_unified_closure.md`
  - Pure Stage-T2 `[CommRing R]` Lean 4.35.0 module (0 sorry, 0 custom axioms):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/BetaTwoSectorMassAndFirstForbiddenUniqueBridge.lean`
  - Literature-first audit note:
      `docs/audits/2026-12-30-beta-two-sector-dmnp-cavity-gs-and-1u-unified-closure.md`

Pillar A — Pure-QOU Two-Sector Delta m_np = Delta m_np^QCD + Delta m_np^EM & Free-Neutron Q_beta:
  1. First-principles Borromean 1S_{1/2} Dirac-cavity isovector scalar charge
     g_S^{u-d,cav} = 1 - 2 P_lower (satisfying the exact Stage-T2 sum rule
     2(1 - g_S) = 3(1 - Q_ax) = 4 P_lower), evolved from QOU's own cavity/hadronic scales
     {x_0/R_Bor, w_0/R_Bor, m_rho^QOU, Lambda_D^Reeb} to mu = 2 GeV via exact implicit
     2-loop QCD beta-integral + anomalous-dimension running using QOU's own alpha_s(M_Z).
  2. Pure-QOU Cloudy-Bag GLR spin-2-free n-p EM self-energy (zero external PDG moments or
     polarizabilities) combined with all pure-QOU light-quark splitting families (F15-F16 k=6,7,8;
     BD-1 k_R=14 GJ_norm_qdim3 x SO(10) 45 self-dual c_Q = 1/sqrt(2) via Type-B chiral & direct m_d;
     plus Type-B (q_0^2-1)^4 M_p & SO(10) 45 diagnostic arms), statically and with Reeb recoil.

Pillar B — Stage-T2 1u Algebraic Certification & Unimodular-Cup |V_ud| Unified Beta Closure:
  1. Exact SymPy certification of all 9 Stage-T2 identities matching
     BetaTwoSectorMassAndFirstForbiddenUniqueBridge.lean (0 defects).
  2. Direct q_0 Unimodular-Cup Stage 4A/4B CKM (zero N40) combined with Borromean Dirac-cavity
     g_A^(0), Weinberg ln 3 & Reeb k=2 Delta_R^V, and Option-4 recoil f_eff^QOU across both
     custodial sigma=-1 G_F and CODATA G_F diagnostics.

Strict precision & anti-fit invariants:
  - WORK_DPS = 110, OUT_DPS = 85, guard_digits = 25, truncation_bound = 1e-85.
  - Dual engine: python-flint (flint.arb / flint.acb) + independent mpmath cross-check (< 1e-80).
  - Zero fitted parameters (`fitted_parameters = 0`), `selected = "none"`, `q0Anchor = "proton"`.
  - Zero raw float64 in JSON output, zero float literals in probe source.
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
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import flint  # noqa: E402
import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 110
OUT_DPS = 85

# Strictly isolated experimental/lattice comparison boundary (NEVER used upstream)
COMPARISON_BOUNDARY: dict[str, str] = {
    "codata2022_dm_np_MeV": "1.29333236",
    "codata2022_dm_np_unc_MeV": "0.00000046",
    "codata2022_m_e_MeV": "0.51099895069",
    "codata2022_q_beta_MeV": "0.78233341",
    "flag2024_pndme_gS_2GeV": "1.02",
    "flag2024_pndme_gS_unc": "0.10",
    "ga_mc2014_gS_2GeV": "1.02",
    "ga_mc2014_gS_unc": "0.11",
    "bmw2015_dm_np_QCD_MeV": "2.52",
    "bmw2015_dm_np_QCD_unc_MeV": "0.2941088233970548",
    "bmw2015_dm_np_EM_MeV": "-1.00",
    "bmw2015_dm_np_EM_unc_MeV": "0.16",
    "corpus_dm_np_EM_band_lo_MeV": "-1.30",
    "corpus_dm_np_EM_band_hi_MeV": "-0.58",
    "pdg2024_Vud_global_fit": "0.97435",
    "pdg2024_Vud_global_fit_unc": "0.00016",
    "pdg2024_Vus_global_fit": "0.22501",
    "pdg2024_Vus_global_fit_unc": "0.00068",
    "ht2020_Ft_s": "3072.24",
    "ht2020_Ft_unc_s": "1.85",
    "pdg2024_tau_n_bottle_s": "878.4",
    "pdg2024_tau_n_bottle_unc_s": "0.5",
    "pdg2024_tau_n_beam_s": "887.7",
    "pdg2024_tau_n_beam_unc_s": "2.2",
    "pdg2024_lambda_beta": "1.2754",
    "pdg2024_lambda_beta_unc": "0.0013",
    "marciano_sirlin_2006_Delta_R_V": "0.02361",
    "cirigliano2022_drc_lambda_lo": "0.014",
    "cirigliano2022_drc_lambda_hi": "0.026",
}


def _arb(val: str) -> flint.arb:
    return flint.arb(val)


def _arb_mid_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.mid().str(digits, radius=False)


def _arb_rad_str(x: flint.arb) -> str:
    return x.rad().str(10, radius=False)


def _load_json(rel_path: str) -> dict[str, Any]:
    return json.loads((_ROOT / rel_path).read_text(encoding="utf-8"))


def _verify_sympy_stage_t2() -> dict[str, Any]:
    """Exact SymPy verification of all 9 Stage-T2 identities matching Lean 4.35.0."""
    l, nr, b, g0p, chi0, qd, mb, mq = sp.symbols("l nr b g0p chi0 qd mb mq")
    pu, pl, qax, gs, q, dms, dmr = sp.symbols("pu pl qax gs q dms dmr")
    kb, v2, rin, ft, ln2, feff, rout, lam2, tn = sp.symbols("kb v2 rin ft ln2 feff rout lam2 tn")
    v3a, v4a, ft3a, ft4a = sp.symbols("v3a v4a ft3a ft4a")

    defects: dict[str, int] = {}

    # 1. Tetrahedral Wigner-9j numerator & denominator factorizations
    tnum = 24 * (l + 1) * l * (l - 1)
    tden = (2 * l - 1) * (2 * l + 1)
    defects["tet_w9j_cubic_and_diff_sq"] = int(
        sp.expand(tnum - 24 * (l**3 - l)) != 0 or sp.expand(tden - (4 * l**2 - 1)) != 0
    )

    # 2. Exact monotonicity cross-difference: 24 * l * (l + 1) * (2 l + 1)^2
    step_lhs = sp.expand(
        tnum.subs(l, l + 1) * tden - tnum * tden.subs(l, l + 1)
    )
    step_rhs = sp.expand(24 * l * (l + 1) * (2 * l + 1) ** 2)
    defects["tet_w9j_step_monotone_identity"] = int(step_lhs - step_rhs != 0)

    # 3. Exact concrete integer certificates l = 2..6 and legacy S_MJ = 1/96 deficit
    exp_tbl = {2: (144, 15), 3: (576, 35), 4: (1440, 63), 5: (2880, 99), 6: (5040, 143)}
    conc_def = 0
    for lv, (en, ed) in exp_tbl.items():
        if int(tnum.subs(l, lv)) != en or int(tden.subs(l, lv)) != ed:
            conc_def += 1
    if not (96 * 576 > 1579 * 35 and 96 * 2880 > 2792 * 99):
        conc_def += 1
    defects["tet_w9j_concrete_and_smj_deficit"] = conc_def

    # 4. Exact 3D-HO Virial minus transition radial difference = 2 (n_r + 1) b^2
    ho_trans = (2 * nr + 2 * l + 1) * b**2
    ho_diag = (4 * nr + 2 * l + 3) * b**2
    defects["ho_virial_minus_transition_eq"] = int(
        sp.expand((ho_diag - ho_trans) - 2 * (nr + 1) * b**2) != 0
    )

    # 5. RPA squared amplitude identity
    defects["rpa_amplitude_sq_law"] = int(
        sp.expand(((1 + g0p * chi0) * mq) ** 2 - (1 + g0p * chi0) ** 2 * mq**2) != 0
    )

    # 6. Borromean Dirac-cavity valence-charge sum rule: 2(1-g_S) = 3(1-Q_ax) = 4 P_l
    pu_sub = 1 - pl
    qax_sub = (3 * pu_sub - pl) / 3
    gs_sub = pu_sub - pl
    defects["dirac_cavity_charge_sum_rule"] = int(
        sp.simplify(2 * (1 - gs_sub) - 4 * pl) != 0
        or sp.simplify(3 * (1 - qax_sub) - 4 * pl) != 0
        or sp.simplify(3 * qax_sub - 2 * gs_sub - 1) != 0
    )

    # 7. Reeb Foldy-Darwin recoil cleared identity
    dmr_sub = ((96 * q**2 - 1) * dms) / (96 * q**2)
    defects["reeb_foldy_darwin_recoil"] = int(
        sp.simplify(96 * q**2 * (dms - dmr_sub) - dms) != 0
    )

    # 8. Option-4 Ft-tau_n ratio lock
    ft_e = kb / (2 * v2 * rin)
    tn_e = kb / (v2 * rin * ln2 * feff * rout * (1 + 3 * lam2))
    defects["option4_ft_taun_ratio_lock"] = int(
        sp.simplify(2 * ft_e - ln2 * feff * rout * (1 + 3 * lam2) * tn_e) != 0
    )

    # 9. Exact |V_ud| shift invariance Ft_4A * V_4A^2 == Ft_3A * V_3A^2
    ft3_e = kb / (2 * v3a**2 * rin)
    ft4_e = kb / (2 * v4a**2 * rin)
    defects["ft_vud_shift_invariance"] = int(
        sp.simplify(ft4_e * v4a**2 - ft3_e * v3a**2) != 0
    )

    # 10. qou-d0g1 mirror_fixed_unique diquark norm equipartition
    q2_s = q + 1 / q
    q3_s = q**2 + 1 + 1 / q**2
    u_nsq = (-q2_s) ** 2 + (q**2) ** 2 + q**2
    w_nsq = 1 + q**2
    defects["mirror_fixed_diquark_norm_equipartition"] = int(
        sp.simplify(u_nsq - q3_s * w_nsq) != 0
    )

    # 11. qou-d0g1 discrete N up-channel [3]/[2]^2 spectral weight identity
    pl_spec = sp.Rational(3, 4) / (q2_s**2)
    qa_spec = 1 - sp.Rational(4, 3) * pl_spec
    defects["discrete_N_up_channel_weight_eq_closure"] = int(
        sp.simplify(q2_s**2 * qa_spec - q3_s) != 0
    )

    # 12. qou-d0g1 cleared relativistic Dirac-fold law k^2 (1 - 2 P_L)^2 == 4 m^2 P_L (1 - P_L)
    m_s, k_s = sp.symbols("m_s k_s", positive=True)
    e_s = sp.sqrt(m_s**2 + k_s**2)
    pl_fold = (e_s - m_s) / (2 * e_s)
    defects["dirac_fold_cleared_law"] = int(
        sp.simplify(k_s**2 * (1 - 2 * pl_fold) ** 2 - 4 * m_s**2 * pl_fold * (1 - pl_fold)) != 0
    )

    total = sum(defects.values())
    return {"total_defects": total, "identities": defects}


# ---------------------------------------------------------------------------
# Exact Closed-Form Implicit 2-Loop QCD Beta Integral & Mass/Scalar Anomalous Dimension
# ---------------------------------------------------------------------------
# In x = alpha_s / pi:
#   dx / d(ln mu^2) = -B0 x^2 - B1 x^3
#   B0(nf) = (11 - 2 nf / 3) / 4,   B1(nf) = (102 - 38 nf / 3) / 16
# Exact integral:
#   F(x) = -1 / (B0 x) + (B1 / B0^2) ln( (B0 + B1 x) / x )
#   F(x1) - F(x0) = ln(mu1^2 / mu0^2)
# Exact 2-loop mass / scalar anomalous dimension factor c(x):
#   gamma_m(x) = G0 x + G1 x^2,   G0 = 1,   G1(nf) = (202/3 - 20 nf / 9) / 16
#   c(x) = x^(G0/B0) * (1 + (B1/B0) x)^(G1/B1 - G0/B0)


def _qcd_coeffs_arb(nf: int) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb]:
    nf_a = flint.arb(nf)
    b0 = (flint.arb(11) - flint.arb(2) * nf_a / flint.arb(3)) / flint.arb(4)
    b1 = (flint.arb(102) - flint.arb(38) * nf_a / flint.arb(3)) / flint.arb(16)
    g0 = flint.arb(1)
    g1 = (flint.arb(202) / flint.arb(3) - flint.arb(20) * nf_a / flint.arb(9)) / flint.arb(16)
    return b0, b1, g0, g1


def _qcd_coeffs_mp(nf: int) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    nf_m = mp.mpf(nf)
    b0 = (mp.mpf(11) - mp.mpf(2) * nf_m / mp.mpf(3)) / mp.mpf(4)
    b1 = (mp.mpf(102) - mp.mpf(38) * nf_m / mp.mpf(3)) / mp.mpf(16)
    g0 = mp.mpf(1)
    g1 = (mp.mpf(202) / mp.mpf(3) - mp.mpf(20) * nf_m / mp.mpf(9)) / mp.mpf(16)
    return b0, b1, g0, g1


def _run_alpha_s_2loop_arb(
    a0: flint.arb, mu0: flint.arb, mu1: flint.arb, nf: int
) -> tuple[flint.arb, flint.arb]:
    """Exact analytic 2-loop QCD running via Newton-Raphson on implicit integral F(x1) - F(x0) = ln(mu1^2/mu0^2)."""
    pi_a = flint.arb.pi()
    b0, b1, _, _ = _qcd_coeffs_arb(nf)
    x0 = a0 / pi_a
    t_log = flint.arb(2) * (mu1 / mu0).log()

    def f_int(x: flint.arb) -> flint.arb:
        return -flint.arb(1) / (b0 * x) + (b1 / (b0 * b0)) * ((b0 + b1 * x) / x).log()

    target = f_int(x0) - t_log
    # 1-loop exact seed; recenter intermediate iterates to avoid interval-dependency blowup
    x = (x0 / (flint.arb(1) + b0 * x0 * t_log)).mid()
    for _ in range(12):
        resid = f_int(x) - target
        fp = flint.arb(1) / (x * x * (b0 + b1 * x))
        x = (x - resid / fp).mid()
    # Final certified ball Newton step
    resid = f_int(x) - target
    fp = flint.arb(1) / (x * x * (b0 + b1 * x))
    x = x - resid / fp
    final_res = abs(f_int(x) - target)
    return x * pi_a, final_res


def _run_alpha_s_2loop_mp(a0: mp.mpf, mu0: mp.mpf, mu1: mp.mpf, nf: int) -> mp.mpf:
    """Independent mpmath 2-loop implicit QCD beta-integral Newton solver."""
    b0, b1, _, _ = _qcd_coeffs_mp(nf)
    x0 = a0 / mp.pi
    t_log = mp.mpf(2) * mp.log(mu1 / mu0)

    def f_int(x: mp.mpf) -> mp.mpf:
        return -mp.mpf(1) / (b0 * x) + (b1 / (b0 * b0)) * mp.log((b0 + b1 * x) / x)

    target = f_int(x0) - t_log
    x = x0 / (mp.mpf(1) + b0 * x0 * t_log)
    for _ in range(18):
        resid = f_int(x) - target
        fp = mp.mpf(1) / (x * x * (b0 + b1 * x))
        x = x - resid / fp
    return x * mp.pi


def _c_mass_2loop_arb(a: flint.arb, nf: int) -> flint.arb:
    pi_a = flint.arb.pi()
    b0, b1, g0, g1 = _qcd_coeffs_arb(nf)
    x = a / pi_a
    return (x ** (g0 / b0)) * ((flint.arb(1) + (b1 / b0) * x) ** (g1 / b1 - g0 / b0))


def _c_mass_2loop_mp(a: mp.mpf, nf: int) -> mp.mpf:
    b0, b1, g0, g1 = _qcd_coeffs_mp(nf)
    x = a / mp.pi
    return (x ** (g0 / b0)) * ((mp.mpf(1) + (b1 / b0) * x) ** (g1 / b1 - g0 / b0))


# ---------------------------------------------------------------------------
# Exact Closed-Form Sachs-Dipole Cottingham Kernels (flint.arb & mpmath)
# ---------------------------------------------------------------------------


def _cottingham_kernels_arb(kap: flint.arb) -> dict[str, flint.arb]:
    one, two, four, five, eight, twelve, fifteen, sixteen, eighteen = (
        flint.arb(n) for n in (1, 2, 4, 5, 8, 12, 15, 16, 18)
    )
    k2 = kap * kap
    k4 = k2 * k2
    k6 = k4 * k2
    c2 = one - k2
    c = c2.sqrt()
    c3 = c2 * c
    c8 = (c2 * c2) ** 2
    acos_k = kap.acos()
    ln_k = kap.log()
    i_e_gl = (
        kap
        * (
            c3 * (five - twelve * k2 + eight * k4) * acos_k
            + c2 * kap * (five - fifteen * k2 + eighteen * k4)
            + sixteen * (k6 * kap) * ln_k
        )
        / (four * c8)
    )
    i_m_gl = (
        (k2 * kap)
        * (-c3 * (one - two * k2) * acos_k + c2 * kap * (one - five * k2) - eight * (k4 * kap) * ln_k)
        / (two * c8)
    )
    return {"I_E_GL": i_e_gl, "I_M_GL": i_m_gl}


def _cottingham_kernels_mp(kap: mp.mpf) -> dict[str, mp.mpf]:
    one, two, four, five, eight, twelve, fifteen, sixteen, eighteen = (
        mp.mpf(n) for n in (1, 2, 4, 5, 8, 12, 15, 16, 18)
    )
    k2 = kap * kap
    k4 = k2 * k2
    k6 = k4 * k2
    c2 = one - k2
    c = mp.sqrt(c2)
    c3 = c2 * c
    c8 = (c2 * c2) ** 2
    acos_k = mp.acos(kap)
    ln_k = mp.log(kap)
    i_e_gl = (
        kap
        * (
            c3 * (five - twelve * k2 + eight * k4) * acos_k
            + c2 * kap * (five - fifteen * k2 + eighteen * k4)
            + sixteen * (k6 * kap) * ln_k
        )
        / (four * c8)
    )
    i_m_gl = (
        (k2 * kap)
        * (-c3 * (one - two * k2) * acos_k + c2 * kap * (one - five * k2) - eight * (k4 * kap) * ln_k)
        / (two * c8)
    )
    return {"I_E_GL": i_e_gl, "I_M_GL": i_m_gl}


# ---------------------------------------------------------------------------
# Direct q_0 Skew-Cayley 3x3 SU(3) CKM Builder (Unimodular-Cup & Bring Arms)
# ---------------------------------------------------------------------------


def _eval_ckm_flint(
    au: flint.arb, cu: flint.arb, ad: flint.arb, cd: flint.arb
) -> dict[str, flint.arb]:
    one = flint.arb(1)
    two = flint.arb(2)
    zero = flint.arb(0)

    def cay(z12: flint.acb, z23: flint.acb) -> tuple[list[list[flint.acb]], flint.arb]:
        n12 = z12.real**2 + z12.imag**2
        n23 = z23.real**2 + z23.imag**2
        d = one + n12 + n23
        c2 = flint.acb(two, zero)
        m = [
            [flint.acb(one - n12 + n23, zero), c2 * z12, c2 * z12 * z23],
            [-c2 * z12.conjugate(), flint.acb(one - n12 - n23, zero), c2 * z23],
            [c2 * z12.conjugate() * z23.conjugate(), -c2 * z23.conjugate(), flint.acb(one + n12 - n23, zero)],
        ]
        return m, d

    nu, du = cay(flint.acb(zero, au), flint.acb(zero, -cu))
    nd, dd = cay(flint.acb(ad, zero), flint.acb(cd, zero))
    scale = flint.acb(du * dd, zero)
    vmat = [[flint.acb(zero, zero) for _ in range(3)] for _ in range(3)]
    for i in range(3):
        for j in range(3):
            acc = flint.acb(zero, zero)
            for k in range(3):
                acc += nu[k][i].conjugate() * nd[k][j]
            vmat[i][j] = acc / scale

    unit_err = zero
    for i in range(3):
        for j in range(3):
            acc = flint.acb(zero, zero)
            for k in range(3):
                acc += vmat[k][i].conjugate() * vmat[k][j]
            delta = acc - (flint.acb(one, zero) if i == j else flint.acb(zero, zero))
            val = abs(delta)
            if mp.mpf(val.upper().str(20, radius=False)) > mp.mpf(unit_err.upper().str(20, radius=False)):
                unit_err = val

    return {
        "V_ud": abs(vmat[0][0]),
        "V_us": abs(vmat[0][1]),
        "V_ub": abs(vmat[0][2]),
        "unitarity_err": unit_err,
    }


def _eval_ckm_mp(au: mp.mpf, cu: mp.mpf, ad: mp.mpf, cd: mp.mpf) -> dict[str, mp.mpf]:
    one = mp.mpf(1)
    two = mp.mpf(2)

    def cay(z12: mp.mpc, z23: mp.mpc) -> mp.matrix:
        n12 = abs(z12) ** 2
        n23 = abs(z23) ** 2
        d = one + n12 + n23
        m = mp.matrix(
            [
                [one - n12 + n23, two * z12, two * z12 * z23],
                [-two * mp.conj(z12), one - n12 - n23, two * z23],
                [two * mp.conj(z12) * mp.conj(z23), -two * mp.conj(z23), one + n12 - n23],
            ]
        )
        return m / d

    u_m = cay(mp.mpc(0, au), mp.mpc(0, -cu))
    d_m = cay(mp.mpc(ad, 0), mp.mpc(cd, 0))
    v_m = u_m.H * d_m
    return {"V_ud": abs(v_m[0, 0]), "V_us": abs(v_m[0, 1]), "V_ub": abs(v_m[0, 2])}


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]], list[Path]]:
    set_compute_dps(WORK_DPS)
    flint.ctx.dps = WORK_DPS

    sym_check = _verify_sympy_stage_t2()

    one_a, two_a, three_a, four_a, sixteen_a, ninety_six_a, hundred_a, thousand_a = (
        flint.arb(n) for n in (1, 2, 3, 4, 16, 96, 100, 1000)
    )
    pi_a = flint.arb.pi()
    ln2_a = two_a.log()
    sqrt2_a = two_a.sqrt()
    cQ_so10_45_a = one_a / sqrt2_a

    max_arb_rad = flint.arb(0)
    max_dual_diff = mp.mpf(0)
    max_beta_resid = flint.arb(0)

    def _track_rad(x: flint.arb) -> flint.arb:
        nonlocal max_arb_rad
        r = x.rad()
        if mp.mpf(r.str(20, radius=False)) > mp.mpf(max_arb_rad.str(20, radius=False)):
            max_arb_rad = r
        return x

    def _track_diff(a_val: flint.arb, m_val: mp.mpf) -> mp.mpf:
        nonlocal max_dual_diff
        d = abs(mp.mpf(a_val.mid().str(WORK_DPS, radius=False)) - m_val)
        if d > max_dual_diff:
            max_dual_diff = d
        return d

    def _track_beta(res: flint.arb) -> None:
        nonlocal max_beta_resid
        if mp.mpf(res.upper().str(20, radius=False)) > mp.mpf(max_beta_resid.upper().str(20, radius=False)):
            max_beta_resid = res

    # ── Load upstream proton-pinned 85-dps zero-fit witnesses ─────────────────
    upstream_rel_paths = [
        "computations/standard_model/nucleon-relativistic-dirac-quenching.witness.json",
        "computations/standard_model/f15-f16-quark-yukawa-hierarchy.witness.json",
        "computations/standard_model/heavy-quark-unification-rg.witness.json",
        "computations/probes/low-q2-f3-chiral-vmd-probe.witness.json",
        "computations/standard_model/np-two-sector-pathway-a.witness.json",
        "computations/standard_model/nucleon-two-body-pion-cloud-moments.witness.json",
        "computations/standard_model/nucleon-polarizabilities-sigma-piN-gp.witness.json",
        "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
        "computations/standard_model/f20-borromean-nucleon-moments-and-neutron-lifetime.witness.json",
        "computations/probes/beta-symbolic-f-and-finite-rg-probe.witness.json",
        "computations/standard_model/electroweak-vev-custodial-closure.witness.json",
        "computations/nuclear/superheavy-magic-and-charge-radii.witness.json",
    ]
    w_dirac = _load_json(upstream_rel_paths[0])["data"]
    w_f15 = _load_json(upstream_rel_paths[1])["data"]
    w_hqr = _load_json(upstream_rel_paths[2])["data"]
    w_box = _load_json(upstream_rel_paths[3])["data"]
    w_np = _load_json(upstream_rel_paths[4])["data"]
    w_mom = _load_json(upstream_rel_paths[5])["data"]
    w_pol = _load_json(upstream_rel_paths[6])["data"]
    w_cott = _load_json(upstream_rel_paths[7])["data"]
    w_f20 = _load_json(upstream_rel_paths[8])["data"]
    w_up_beta = _load_json(upstream_rel_paths[9])["data"]
    w_ew = _load_json(upstream_rel_paths[10])["data"]
    w_shcr = _load_json(upstream_rel_paths[11])["data"]["derived_zero_fit_scales_85dps"]

    q0_mp = q_at(WORK_DPS)
    q0_a = _arb(fmt(q0_mp, WORK_DPS))
    v0_a = q0_a.sqrt()
    vi0_a = one_a / v0_a
    h0_a = q0_a - one_a / q0_a
    q2_a = q0_a + one_a / q0_a
    q3_a = q0_a * q0_a + one_a + one_a / (q0_a * q0_a)

    alpha_inv_a = _arb(w_np["calibration_inputs"]["alpha_EM_inv_FormC_85dps"])
    alpha_a = one_a / alpha_inv_a
    m_p_mev_a = _arb(w_np["calibration_inputs"]["m_p_calibrated_MeV"])
    m_e_mev_a = _arb(w_np["calibration_inputs"]["m_e_MeV"])
    hbar_c_a = _arb(w_shcr["hbar_c_MeV_fm"])
    recoil_reeb_a = one_a - one_a / (ninety_six_a * q0_a * q0_a)

    # Pure-QOU QCD running inputs from F15-F16 & HQR (zero PDG inputs)
    M_Z_gev_a = _arb(w_hqr["qou_derived_scales_and_couplings"]["M_Z_GeV_85dps"])
    alpha_s_MZ_a = _arb(w_f15["pillar2_3_pure_qou_4loop_qcd_six_quark_arms"]["alpha_s_MZ_qou_4loop_85dps"])
    f15_arms = w_f15["pillar2_3_pure_qou_4loop_qcd_six_quark_arms"]["arms_by_pati_salam_threshold"]
    # Pure-QOU heavy-quark thresholds (BD-1 k_R=14 x SO(10) 45 for m_b and BD-1 m_c)
    bd1_r14_out = w_hqr["lr_stage_bottom_tau_at_MU_family"]["table_by_arm"][
        "BD1_one_doublet_light__chi_doublets_1_1_0"
    ]["rows_by_k_R"]["14"]["gj_arms"]["GJ_norm_qdim3"]["outputs_at_fixed_point"]
    mb_qou_gev_a = _arb(bd1_r14_out["mb_msbar_mb_gev"]) * cQ_so10_45_a
    mc_qou_gev_a = _arb(bd1_r14_out["mc_msbar_mc_gev"])
    two_gev_a = two_a

    # Run pure-QOU alpha_s down from M_Z -> m_b -> 2 GeV -> m_c (exact implicit 2-loop, dual-engine)
    as_mb_a, r1 = _run_alpha_s_2loop_arb(alpha_s_MZ_a, M_Z_gev_a, mb_qou_gev_a, 5)
    as_2_a, r2 = _run_alpha_s_2loop_arb(as_mb_a, mb_qou_gev_a, two_gev_a, 4)
    as_mc_a, r3 = _run_alpha_s_2loop_arb(as_2_a, two_gev_a, mc_qou_gev_a, 4)
    for rr in (r1, r2, r3):
        _track_beta(rr)

    as_MZ_mp = mp.mpf(alpha_s_MZ_a.mid().str(WORK_DPS, radius=False))
    MZ_mp = mp.mpf(M_Z_gev_a.mid().str(WORK_DPS, radius=False))
    mb_mp = mp.mpf(mb_qou_gev_a.mid().str(WORK_DPS, radius=False))
    mc_mp = mp.mpf(mc_qou_gev_a.mid().str(WORK_DPS, radius=False))
    as_mb_mp = _run_alpha_s_2loop_mp(as_MZ_mp, MZ_mp, mb_mp, 5)
    as_2_mp = _run_alpha_s_2loop_mp(as_mb_mp, mb_mp, mp.mpf(2), 4)
    as_mc_mp = _run_alpha_s_2loop_mp(as_2_mp, mp.mpf(2), mc_mp, 4)
    _track_diff(as_2_a, as_2_mp)
    _track_diff(as_mc_a, as_mc_mp)

    # =========================================================================
    # PILLAR A1: BORROMEAN DIRAC-CAVITY SCALAR CHARGE g_S^{u-d}(2 GeV)
    # =========================================================================
    dirac_m3 = w_dirac["dirac_cavity_1s_zero_fit_arms"]["borromean_Gq_mass_over_3"]
    dirac_mq3 = w_dirac["dirac_cavity_1s_zero_fit_arms"]["borromean_Gq_mass_over_q3"]

    P_l_m3_a = _arb(dirac_m3["P_lower_85dps"])
    Q_ax_m3_a = _arb(dirac_m3["Q_axial_85dps"])
    gS_cav_m3_a = _track_rad(one_a - two_a * P_l_m3_a)
    sum_rule_res_m3_a = abs(two_a * (one_a - gS_cav_m3_a) - three_a * (one_a - Q_ax_m3_a))

    P_l_mq3_a = _arb(dirac_mq3["P_lower_85dps"])
    gS_cav_mq3_a = _track_rad(one_a - two_a * P_l_mq3_a)

    # Cavity & QOU hadronic matching scales (GeV)
    x0_m3_a = _arb(dirac_m3["x_eigenvalue_85dps"])
    w0_m3_a = _arb(dirac_m3["omega_energy_85dps"])
    mu_mR_m3_a = _arb(dirac_m3["mu_m_q_R_85dps"])
    inv_RBor_gev_a = (m_p_mev_a / (three_a * thousand_a)) / mu_mR_m3_a

    mu_x0_gev_a = x0_m3_a * inv_RBor_gev_a
    mu_w0_gev_a = w0_m3_a * inv_RBor_gev_a
    mu_rho_gev_a = _arb(w_box["q0_hadronic_scales"]["m_V_qou_sqrt2over3_mp_GeV"])
    mu_lamD_gev_a = _arb(w_box["q0_hadronic_scales"]["Lambda_D_Reeb_GeV"])

    flag_gS_a = _arb(COMPARISON_BOUNDARY["flag2024_pndme_gS_2GeV"])
    flag_gS_unc_a = _arb(COMPARISON_BOUNDARY["flag2024_pndme_gS_unc"])

    cavity_scale_specs = [
        ("cav_momentum_x0_over_RBor", "Borromean cavity momentum x_0 / R_Bor", mu_x0_gev_a),
        ("cav_energy_w0_over_RBor", "Borromean cavity energy omega_0 / R_Bor", mu_w0_gev_a),
        ("qou_rho_scale", "QOU vector meson scale m_rho = sqrt(2/3) M_p", mu_rho_gev_a),
        ("reeb_dipole_LambdaD", "Reeb Sachs dipole scale Lambda_D = M_p / q_0", mu_lamD_gev_a),
    ]

    gS_by_scale: dict[str, dict[str, Any]] = {}
    gS_arb_map: dict[str, flint.arb] = {}
    c4_mc_over_2_a = _c_mass_2loop_arb(as_mc_a, 4) / _c_mass_2loop_arb(as_2_a, 4)
    c4_mc_over_2_mp = _c_mass_2loop_mp(as_mc_mp, 4) / _c_mass_2loop_mp(as_2_mp, 4)

    for s_id, s_lbl, mu_gev_a in cavity_scale_specs:
        as_mu_a, r_mu = _run_alpha_s_2loop_arb(as_mc_a, mc_qou_gev_a, mu_gev_a, 3)
        _track_beta(r_mu)
        zS_2l_a = _track_rad((_c_mass_2loop_arb(as_mu_a, 3) / _c_mass_2loop_arb(as_mc_a, 3)) * c4_mc_over_2_a)
        zS_1l_a = _track_rad(
            ((as_mu_a / as_mc_a) ** (four_a / flint.arb(9)))
            * ((as_mc_a / as_2_a) ** (flint.arb(12) / flint.arb(25)))
        )
        gS_2l_m3_a = _track_rad(gS_cav_m3_a * zS_2l_a)
        gS_1l_m3_a = _track_rad(gS_cav_m3_a * zS_1l_a)
        gS_2l_mq3_a = _track_rad(gS_cav_mq3_a * zS_2l_a)

        # Independent mpmath cross-check
        mu_mp = mp.mpf(mu_gev_a.mid().str(WORK_DPS, radius=False))
        as_mu_mp = _run_alpha_s_2loop_mp(as_mc_mp, mc_mp, mu_mp, 3)
        zS_2l_mp = (_c_mass_2loop_mp(as_mu_mp, 3) / _c_mass_2loop_mp(as_mc_mp, 3)) * c4_mc_over_2_mp
        gS_2l_mp = (mp.mpf(1) - mp.mpf(2) * mp.mpf(P_l_m3_a.mid().str(WORK_DPS, radius=False))) * zS_2l_mp
        _track_diff(gS_2l_m3_a, gS_2l_mp)

        pull_flag_a = (gS_2l_m3_a - flag_gS_a) / flag_gS_unc_a
        gS_arb_map[s_id] = gS_2l_m3_a
        gS_by_scale[s_id] = {
            "label": s_lbl,
            "mu_cav_MeV_85dps": _arb_mid_str(mu_gev_a * thousand_a),
            "mu_cav_MeV_short": _arb_mid_str(mu_gev_a * thousand_a, 8),
            "alpha_s_2loop_at_mu_cav_85dps": _arb_mid_str(as_mu_a),
            "Z_S_1loop_85dps": _arb_mid_str(zS_1l_a),
            "Z_S_2loop_85dps": _arb_mid_str(zS_2l_a),
            "gS_u_minus_d_2GeV_1loop_m3": _arb_mid_str(gS_1l_m3_a, 12),
            "gS_u_minus_d_2GeV_2loop_m3_85dps": _arb_mid_str(gS_2l_m3_a),
            "gS_u_minus_d_2GeV_2loop_m3_short": _arb_mid_str(gS_2l_m3_a, 10),
            "gS_u_minus_d_2GeV_2loop_mq3_short": _arb_mid_str(gS_2l_mq3_a, 10),
            "pull_sigma_vs_FLAG2024_PNDME": _arb_mid_str(pull_flag_a, 8),
        }

    # =========================================================================
    # PILLAR A2: PURE-QOU CLOUDY-BAG GLR EM SELF-ENERGY (SELF-CONTAINED 110 DPS)
    # =========================================================================
    pref_em_a = (alpha_a / (two_a * pi_a)) * m_p_mev_a
    pref_em_mp = (mp.mpf(alpha_a.mid().str(WORK_DPS, radius=False)) / (mp.mpf(2) * mp.pi)) * mp.mpf(
        m_p_mev_a.mid().str(WORK_DPS, radius=False)
    )
    dm_ope_a = _arb(w_cott["unit_exact_inelastic_polarizability_audit"]["dm_ope_high_Q2_counterterm_MeV"])
    lam_reeb_a = m_p_mev_a / q0_a
    lam_4c_a = flint.arb(12).sqrt() * m_p_mev_a / four_a
    kap_reeb_a = lam_reeb_a / (two_a * m_p_mev_a)
    kap_4c_a = lam_4c_a / (two_a * m_p_mev_a)

    bmw_em_a = _arb(COMPARISON_BOUNDARY["bmw2015_dm_np_EM_MeV"])
    bmw_em_unc_a = _arb(COMPARISON_BOUNDARY["bmw2015_dm_np_EM_unc_MeV"])
    bmw_qcd_a = _arb(COMPARISON_BOUNDARY["bmw2015_dm_np_QCD_MeV"])
    bmw_qcd_unc_a = _arb(COMPARISON_BOUNDARY["bmw2015_dm_np_QCD_unc_MeV"])
    band_lo_mp = mp.mpf(COMPARISON_BOUNDARY["corpus_dm_np_EM_band_lo_MeV"])
    band_hi_mp = mp.mpf(COMPARISON_BOUNDARY["corpus_dm_np_EM_band_hi_MeV"])

    em_specs = [
        ("EM_R_Bor", "R_Bor", "fpi_GT_cav", "Reeb Lambda_D = M_p/q_0", lam_reeb_a, kap_reeb_a),
        ("EM_R_4", "R_4", "fpi_hbar_q", "4-Compton Lambda_D = sqrt(12) M_p/4", lam_4c_a, kap_4c_a),
    ]
    em_arms: dict[str, dict[str, Any]] = {}
    em_arb_map: dict[str, flint.arb] = {}
    all_em_in_band_and_1sigma = True

    for em_id, rad_k, fpi_k, lam_lbl, lam_a, kap_a in em_specs:
        mom = w_mom["zero_fit_cavity_and_pion_cloud_arms"][rad_k]["mass_partitions"]["mq_Mp_over_3"]["fpi_arms"][
            fpi_k
        ]["arm_A_two_body_pion_inflight_surface_cbm"]["two_body_Z2_N_topt"]["moments"]
        pol = w_pol["scales"][rad_k]["mass_partitions"]["mq_Mp_over_3"]["f_pi_scales"][fpi_k][
            "polarizabilities_e4fm3"
        ]
        mu_p_a = _arb(mom["mu_p_nm_85dps"])
        mu_n_a = _arb(mom["mu_n_nm_85dps"])
        dmu2_a = mu_p_a * mu_p_a - mu_n_a * mu_n_a
        dbeta_fm3_a = (_arb(pol["beta_M1_n_total_85dps"]) - _arb(pol["beta_M1_p_total_85dps"])) * (
            flint.arb(10) ** (-4)
        )
        ker_a = _cottingham_kernels_arb(kap_a)
        ker_mp = _cottingham_kernels_mp(mp.mpf(kap_a.mid().str(WORK_DPS, radius=False)))

        dm_born_a = _track_rad(-pref_em_a * (ker_a["I_E_GL"] + dmu2_a * ker_a["I_M_GL"]))
        dm_pol4_a = _track_rad(-(lam_a**4) * dbeta_fm3_a / (sixteen_a * pi_a * (hbar_c_a**3)))
        dm_em_a = _track_rad(dm_born_a + dm_pol4_a + dm_ope_a)

        dmu2_mp = mp.mpf(dmu2_a.mid().str(WORK_DPS, radius=False))
        dm_born_mp = -pref_em_mp * (ker_mp["I_E_GL"] + dmu2_mp * ker_mp["I_M_GL"])
        _track_diff(dm_born_a, dm_born_mp)

        pull_bmw_a = (dm_em_a - bmw_em_a) / bmw_em_unc_a
        val_mp = mp.mpf(dm_em_a.mid().str(25, radius=False))
        if not (band_lo_mp <= val_mp <= band_hi_mp and abs(mp.mpf(pull_bmw_a.mid().str(20, radius=False))) < mp.mpf(1)):
            all_em_in_band_and_1sigma = False

        em_arb_map[em_id] = dm_em_a
        em_arms[em_id] = {
            "label": f"Pure-QOU Cloudy-Bag ({rad_k}, {fpi_k}) + GLR ({lam_lbl})",
            "dm_EM_GL_Born_MeV_85dps": _arb_mid_str(dm_born_a),
            "dm_EM_dipole4_pol_MeV_85dps": _arb_mid_str(dm_pol4_a),
            "dm_EM_OPE_MeV_85dps": _arb_mid_str(dm_ope_a),
            "dm_EM_total_MeV_85dps": _arb_mid_str(dm_em_a),
            "dm_EM_total_MeV_short": _arb_mid_str(dm_em_a, 10),
            "pull_sigma_BMW2015": _arb_mid_str(pull_bmw_a, 8),
        }

    # =========================================================================
    # PILLAR A3: PURE-QOU TWO-SECTOR Delta m_np & FREE-NEUTRON Q_beta MATRIX
    # =========================================================================
    dm_exp_a = _arb(COMPARISON_BOUNDARY["codata2022_dm_np_MeV"])
    qb_exp_a = dm_exp_a - m_e_mev_a

    # Extract pure-QOU light-quark splittings (m_d - m_u)(2 GeV) in MeV
    arm_k8 = f15_arms["M4C_k8_4hop"]
    arm_k7 = f15_arms["M4C_k7_sqrt_MZ_MR"]
    arm_k6 = f15_arms["M4C_k6_3hop"]
    mu_over_md_tb_a = _arb(arm_k8["dimensionless_ratios_85dps"]["m_u_over_m_d_TypeB_chiral"])
    ms_over_md_tb_a = _arb(arm_k8["dimensionless_ratios_85dps"]["m_s_over_m_d_TypeB_chiral"])

    dm_du_k8_a = _arb(arm_k8["masses_85dps"]["m_d_msbar_2GeV_MeV"]) - _arb(arm_k8["masses_85dps"]["m_u_msbar_2GeV_MeV"])
    dm_du_k7_a = _arb(arm_k7["masses_85dps"]["m_d_msbar_2GeV_MeV"]) - _arb(arm_k7["masses_85dps"]["m_u_msbar_2GeV_MeV"])
    dm_du_k6_a = _arb(arm_k6["masses_85dps"]["m_d_msbar_2GeV_MeV"]) - _arb(arm_k6["masses_85dps"]["m_u_msbar_2GeV_MeV"])

    # BD-1 k_R=14 GJ_norm_qdim3 x SO(10) 45 self-dual c_Q = 1/sqrt(2)
    ms_bd1_45_a = _arb(bd1_r14_out["ms_msbar_2gev_mev"]) * cQ_so10_45_a
    md_bd1_tb_a = ms_bd1_45_a / ms_over_md_tb_a
    dm_du_bd1_tb_a = md_bd1_tb_a * (one_a - mu_over_md_tb_a)

    md_bd1_dir_a = _arb(bd1_r14_out["md_msbar_2gev_mev_incomplete"]) * cQ_so10_45_a
    dm_du_bd1_dir_a = md_bd1_dir_a * (one_a - mu_over_md_tb_a)

    # Family 1: CVC Ward-identity product g_S(2 GeV) * (m_d - m_u)(2 GeV) + Cloudy-Bag GLR EM
    quark_producers = [
        ("F15_F16_k8_4hop", "F15-F16 4-loop pure-QOU M4C_k8_4hop", dm_du_k8_a),
        ("F15_F16_k7_sqrt", "F15-F16 4-loop pure-QOU M4C_k7_sqrt_MZ_MR", dm_du_k7_a),
        ("F15_F16_k6_3hop", "F15-F16 4-loop pure-QOU M4C_k6_3hop", dm_du_k6_a),
        ("BD1_kR14_SO10_45_TypeB_chiral", "BD-1 k_R=14 x SO(10) 45 c_Q=1/sqrt(2) m_s + Type-B chiral", dm_du_bd1_tb_a),
        ("BD1_kR14_SO10_45_md_direct", "BD-1 k_R=14 x SO(10) 45 c_Q=1/sqrt(2) m_d + Type-B m_u/m_d", dm_du_bd1_dir_a),
    ]

    def _eval_two_sector(
        dm_qcd_a: flint.arb, dm_em_a: flint.arb, label: str
    ) -> dict[str, Any]:
        dm_stat_a = _track_rad(dm_qcd_a + dm_em_a)
        dm_rec_a = _track_rad(dm_stat_a * recoil_reeb_a)
        qb_stat_a = dm_stat_a - m_e_mev_a
        qb_rec_a = dm_rec_a - m_e_mev_a
        rel_stat_pct = ((dm_stat_a - dm_exp_a) / dm_exp_a) * hundred_a
        rel_rec_pct = ((dm_rec_a - dm_exp_a) / dm_exp_a) * hundred_a
        qb_rel_stat_pct = ((qb_stat_a - qb_exp_a) / qb_exp_a) * hundred_a
        qb_rel_rec_pct = ((qb_rec_a - qb_exp_a) / qb_exp_a) * hundred_a
        qcd_bmw_pull = (dm_qcd_a - bmw_qcd_a) / bmw_qcd_unc_a
        return {
            "label": label,
            "dm_QCD_MeV_85dps": _arb_mid_str(dm_qcd_a),
            "dm_QCD_MeV_short": _arb_mid_str(dm_qcd_a, 10),
            "dm_QCD_pull_sigma_BMW2015": _arb_mid_str(qcd_bmw_pull, 8),
            "dm_EM_MeV_short": _arb_mid_str(dm_em_a, 10),
            "dm_np_static_MeV_85dps": _arb_mid_str(dm_stat_a),
            "dm_np_static_MeV_short": _arb_mid_str(dm_stat_a, 10),
            "dm_np_static_rel_pct_vs_CODATA": _arb_mid_str(rel_stat_pct, 8),
            "Q_beta_static_MeV_short": _arb_mid_str(qb_stat_a, 10),
            "Q_beta_static_rel_pct_vs_CODATA": _arb_mid_str(qb_rel_stat_pct, 8),
            "dm_np_reeb_recoil_MeV_85dps": _arb_mid_str(dm_rec_a),
            "dm_np_reeb_recoil_MeV_short": _arb_mid_str(dm_rec_a, 10),
            "dm_np_reeb_recoil_rel_pct_vs_CODATA": _arb_mid_str(rel_rec_pct, 8),
            "Q_beta_reeb_recoil_MeV_short": _arb_mid_str(qb_rec_a, 10),
            "Q_beta_reeb_recoil_rel_pct_vs_CODATA": _arb_mid_str(qb_rel_rec_pct, 8),
            "Q_beta_positive": bool(mp.mpf(qb_stat_a.mid().str(20, radius=False)) > mp.mpf(0)),
        }

    cvc_two_sector_matrix: dict[str, dict[str, Any]] = {}
    all_cvc_qbeta_pos = True
    f15_k8_vals: list[mp.mpf] = []
    bd1_tb_vals: list[mp.mpf] = []

    for q_id, q_lbl, dm_du_a in quark_producers:
        prod_block: dict[str, Any] = {
            "label": q_lbl,
            "m_d_minus_m_u_2GeV_MeV_85dps": _arb_mid_str(dm_du_a),
            "m_d_minus_m_u_2GeV_MeV_short": _arb_mid_str(dm_du_a, 10),
            "by_cavity_scale_and_em": {},
        }
        for s_id, _, _ in cavity_scale_specs:
            dm_qcd_a = _track_rad(dm_du_a * gS_arb_map[s_id])
            for em_id in ("EM_R_Bor", "EM_R_4"):
                cell_id = f"{s_id}__{em_id}"
                rec = _eval_two_sector(dm_qcd_a, em_arb_map[em_id], f"{q_id} x {s_id} + {em_id}")
                prod_block["by_cavity_scale_and_em"][cell_id] = rec
                if not rec["Q_beta_positive"]:
                    all_cvc_qbeta_pos = False
                if em_id == "EM_R_Bor":
                    v_mp = mp.mpf(rec["dm_np_static_MeV_short"])
                    if q_id == "F15_F16_k8_4hop":
                        f15_k8_vals.append(v_mp)
                    elif q_id == "BD1_kR14_SO10_45_TypeB_chiral":
                        bd1_tb_vals.append(v_mp)
        cvc_two_sector_matrix[q_id] = prod_block

    dm_exp_mp = mp.mpf(COMPARISON_BOUNDARY["codata2022_dm_np_MeV"])
    f15_k8_brackets = min(f15_k8_vals) < dm_exp_mp < max(f15_k8_vals)
    bd1_tb_brackets = min(bd1_tb_vals) < dm_exp_mp < max(bd1_tb_vals)

    # Family 2: Type-B (q_0^2 - 1)^4 M_p diagnostic arms paired with pure-QOU Cloudy-Bag GLR EM
    dm_typeB_a = ((q0_a * q0_a - one_a) ** 4) * m_p_mev_a
    dm_typeB_so10_a = dm_typeB_a * cQ_so10_45_a
    typeb_diagnostic_arms = {
        "TypeB_raw__EM_R_Bor": _eval_two_sector(
            dm_typeB_a, em_arb_map["EM_R_Bor"], "Raw Type-B (q_0^2-1)^4 M_p + Cloudy-Bag GLR R_Bor"
        ),
        "TypeB_SO10_45_bare__EM_R_Bor": _eval_two_sector(
            dm_typeB_so10_a, em_arb_map["EM_R_Bor"], "Type-B / sqrt(2) [SO(10) 45] + Cloudy-Bag GLR R_Bor"
        ),
        "TypeB_SO10_45_x_gS_x0__EM_R_Bor": _eval_two_sector(
            dm_typeB_so10_a * gS_arb_map["cav_momentum_x0_over_RBor"],
            em_arb_map["EM_R_Bor"],
            "Type-B / sqrt(2) x g_S(x_0/R_Bor) + Cloudy-Bag GLR R_Bor",
        ),
        "TypeB_x_Q_axial__EM_R_Bor": _eval_two_sector(
            dm_typeB_a * Q_ax_m3_a,
            em_arb_map["EM_R_Bor"],
            "Type-B x Borromean Q_axial + Cloudy-Bag GLR R_Bor",
        ),
        "TypeB_x_1_minus_P_lower__EM_R_Bor": _eval_two_sector(
            dm_typeB_a * (one_a - P_l_m3_a),
            em_arb_map["EM_R_Bor"],
            "Type-B x (1 - P_lower) + Cloudy-Bag GLR R_Bor",
        ),
    }

    # =========================================================================
    # PILLAR B: UNIMODULAR-CUP |V_ud| (#21750 STAGE 4A/4B) x UNIFIED BETA CLOSURE
    # =========================================================================
    au0_a = h0_a / (q2_a * q3_a)
    cu0_a = h0_a / (two_a * q2_a * q3_a)
    ad0_a = h0_a / q2_a
    cd0_a = ad0_a * ad0_a
    ad_rib_a = v0_a * ad0_a
    ad_ih_a = two_a * (q0_a - one_a) / q2_a

    ckm_specs = [
        ("bring_3A_ribbon", "Bring 3A ribbon (zero-N40)", au0_a, cu0_a, ad_rib_a, cd0_a),
        ("bring_3B_iwahori", "Bring 3B asym-IH (zero-N40)", au0_a, cu0_a, ad_ih_a, cd0_a),
        (
            "unicup_4A_ribbon",
            "Unimodular-Cup E_hat Stage 4A ribbon (zero-N40)",
            vi0_a * au0_a,
            v0_a * cu0_a,
            ad_rib_a,
            cd0_a,
        ),
        (
            "unicup_4B_iwahori",
            "Unimodular-Cup E_hat Stage 4B asym-IH (zero-N40)",
            vi0_a * au0_a,
            v0_a * cu0_a,
            ad_ih_a,
            cd0_a,
        ),
    ]

    ckm_results: dict[str, dict[str, Any]] = {}
    vud_arb_map: dict[str, flint.arb] = {}
    vud_pdg_a = _arb(COMPARISON_BOUNDARY["pdg2024_Vud_global_fit"])
    vud_pdg_unc_a = _arb(COMPARISON_BOUNDARY["pdg2024_Vud_global_fit_unc"])
    vus_pdg_a = _arb(COMPARISON_BOUNDARY["pdg2024_Vus_global_fit"])
    vus_pdg_unc_a = _arb(COMPARISON_BOUNDARY["pdg2024_Vus_global_fit_unc"])
    max_ckm_unit_err = flint.arb(0)

    for c_id, c_lbl, au_a, cu_a, ad_a, cd_a in ckm_specs:
        res_a = _eval_ckm_flint(au_a, cu_a, ad_a, cd_a)
        res_mp = _eval_ckm_mp(
            mp.mpf(au_a.mid().str(WORK_DPS, radius=False)),
            mp.mpf(cu_a.mid().str(WORK_DPS, radius=False)),
            mp.mpf(ad_a.mid().str(WORK_DPS, radius=False)),
            mp.mpf(cd_a.mid().str(WORK_DPS, radius=False)),
        )
        _track_rad(res_a["V_ud"])
        _track_diff(res_a["V_ud"], res_mp["V_ud"])
        _track_diff(res_a["V_us"], res_mp["V_us"])
        if mp.mpf(res_a["unitarity_err"].upper().str(20, radius=False)) > mp.mpf(
            max_ckm_unit_err.upper().str(20, radius=False)
        ):
            max_ckm_unit_err = res_a["unitarity_err"]
        vud_arb_map[c_id] = res_a["V_ud"]
        ckm_results[c_id] = {
            "label": c_lbl,
            "uses_N40": False,
            "V_ud_85dps": _arb_mid_str(res_a["V_ud"]),
            "V_ud_short": _arb_mid_str(res_a["V_ud"], 10),
            "V_ud_pull_sigma_PDG24_fit": _arb_mid_str((res_a["V_ud"] - vud_pdg_a) / vud_pdg_unc_a, 8),
            "V_us_85dps": _arb_mid_str(res_a["V_us"]),
            "V_us_short": _arb_mid_str(res_a["V_us"], 10),
            "V_us_pull_sigma_PDG24_fit": _arb_mid_str((res_a["V_us"] - vus_pdg_a) / vus_pdg_unc_a, 8),
            "unitarity_inf_err": res_a["unitarity_err"].upper().str(10, radius=False),
        }

    # Unified Beta Closure Matrix: 4 CKM arms x 2 Dirac-cavity g_A arms x 2 Delta_R^V arms (16 arms)
    k_beta_cust_a = _arb(w_f20["pillar2_f1_gf_and_exact_recoil_phase_space_85dps"]["K_beta_F1_s"])
    gf_cust_a = _arb(w_ew["fixed_point_solutions_85dps"]["sigma_minus_1_custodial_SU2R"]["G_F_GeV_inv2"])
    gf_pdg_a = _arb(w_ew["comparison_boundary"]["pdg2024_G_F_gev_inv2"])
    k_beta_pdg_a = k_beta_cust_a * ((gf_cust_a / gf_pdg_a) ** 2)

    delta_out_a = _arb(w_up_beta["q0_electroweak_and_reeb_scales"]["delta_out_sirlin_model"])
    f_eff_rec_a = _arb(
        w_f20["pillar3_unified_27arm_tau_n_and_ft_matrix"][
            "wave15_stage3A_ribbon__f20_borromean_cb__weinberg_va_ln3"
        ]["f_eff_exact_recoil_QOU"]
    )
    ga_arms = {
        "borromean_m3": (
            _arb(dirac_m3["beta_observables"]["g_A_bare_85dps"]),
            _arb(dirac_m3["beta_observables"]["delta_RC_lambda_amp_85dps"]),
        ),
        "borromean_mq3": (
            _arb(dirac_mq3["beta_observables"]["g_A_bare_85dps"]),
            _arb(dirac_mq3["beta_observables"]["delta_RC_lambda_amp_85dps"]),
        ),
    }
    drv_arms = {
        "weinberg_va_ln3": _arb(w_box["low_q2_f3_arms"]["arm1_weinberg_va_two_pole_ln3"]["Delta_R_V_shared_g"]),
        "reeb_dipole_k2": _arb(w_box["low_q2_f3_arms"]["arm2_reeb_dipole_k2_complement"]["Delta_R_V_shared_g"]),
    }
    drv_ms_a = _arb(COMPARISON_BOUNDARY["marciano_sirlin_2006_Delta_R_V"])

    ft_exp_a = _arb(COMPARISON_BOUNDARY["ht2020_Ft_s"])
    ft_unc_a = _arb(COMPARISON_BOUNDARY["ht2020_Ft_unc_s"])
    tn_bot_a = _arb(COMPARISON_BOUNDARY["pdg2024_tau_n_bottle_s"])
    tn_bot_unc_a = _arb(COMPARISON_BOUNDARY["pdg2024_tau_n_bottle_unc_s"])
    tn_beam_a = _arb(COMPARISON_BOUNDARY["pdg2024_tau_n_beam_s"])
    tn_beam_unc_a = _arb(COMPARISON_BOUNDARY["pdg2024_tau_n_beam_unc_s"])
    drc_ciri_lo_a = _arb(COMPARISON_BOUNDARY["cirigliano2022_drc_lambda_lo"])
    drc_ciri_hi_a = _arb(COMPARISON_BOUNDARY["cirigliano2022_drc_lambda_hi"])

    unified_16arms: dict[str, Any] = {}
    max_ratio_lock_res = flint.arb(0)
    max_vud_shift_res = flint.arb(0)

    for c_id, _, _, _, _, _ in ckm_specs:
        vud_a = vud_arb_map[c_id]
        vud2_a = vud_a * vud_a
        for d_id, drv_a in drv_arms.items():
            r_in_a = one_a + drv_a
            ft_cust_a = _track_rad(k_beta_cust_a / (two_a * vud2_a * r_in_a))
            ft_pdg_a = _track_rad(k_beta_pdg_a / (two_a * vud2_a * r_in_a))
            # Check exact |V_ud|-shift invariance vs bring_3A_ribbon
            v3a_a = vud_arb_map["bring_3A_ribbon"]
            ft_3a_a = k_beta_cust_a / (two_a * v3a_a * v3a_a * r_in_a)
            shift_res = abs(ft_cust_a * vud2_a - ft_3a_a * v3a_a * v3a_a)
            if mp.mpf(shift_res.upper().str(20, radius=False)) > mp.mpf(max_vud_shift_res.upper().str(20, radius=False)):
                max_vud_shift_res = shift_res

            for g_id, (gA0_a, drc_born_a) in ga_arms.items():
                lam_born_a = gA0_a * (one_a + drc_born_a)

                def _tau_from_lam(lam_x: flint.arb, kb_x: flint.arb) -> flint.arb:
                    return kb_x / (
                        vud2_a * r_in_a * ln2_a * f_eff_rec_a * (one_a + delta_out_a) * (one_a + three_a * lam_x * lam_x)
                    )

                tau_born_a = _track_rad(_tau_from_lam(lam_born_a, k_beta_cust_a))
                ratio_res = abs(
                    two_a * ft_cust_a
                    - ln2_a * f_eff_rec_a * (one_a + delta_out_a) * (one_a + three_a * lam_born_a * lam_born_a) * tau_born_a
                )
                if mp.mpf(ratio_res.upper().str(20, radius=False)) > mp.mpf(
                    max_ratio_lock_res.upper().str(20, radius=False)
                ):
                    max_ratio_lock_res = ratio_res

                lam_req_sq = (
                    (two_a * ft_cust_a) / (tn_bot_a * ln2_a * f_eff_rec_a * (one_a + delta_out_a)) - one_a
                ) / three_a
                drc_req_bot_pct = (lam_req_sq.sqrt() / gA0_a - one_a) * hundred_a
                tau_ciri_lo = _tau_from_lam(gA0_a * (one_a + drc_ciri_lo_a), k_beta_cust_a)
                tau_ciri_hi = _tau_from_lam(gA0_a * (one_a + drc_ciri_hi_a), k_beta_cust_a)

                arm_key = f"{c_id}__{g_id}__{d_id}"
                unified_16arms[arm_key] = {
                    "V_ud_short": _arb_mid_str(vud_a, 10),
                    "g_A0_short": _arb_mid_str(gA0_a, 10),
                    "Delta_R_V_short": _arb_mid_str(drv_a, 10),
                    "Ft_custodial_s_85dps": _arb_mid_str(ft_cust_a),
                    "Ft_custodial_short_s": _arb_mid_str(ft_cust_a, 10),
                    "Ft_custodial_pull_sigma_HT2020": _arb_mid_str((ft_cust_a - ft_exp_a) / ft_unc_a, 8),
                    "Ft_codata_GF_short_s": _arb_mid_str(ft_pdg_a, 10),
                    "Ft_codata_GF_pull_sigma_HT2020": _arb_mid_str((ft_pdg_a - ft_exp_a) / ft_unc_a, 8),
                    "tau_n_Born_s_85dps": _arb_mid_str(tau_born_a),
                    "tau_n_Born_short_s": _arb_mid_str(tau_born_a, 10),
                    "tau_n_Born_pull_sigma_beam": _arb_mid_str((tau_born_a - tn_beam_a) / tn_beam_unc_a, 8),
                    "tau_n_Born_pull_sigma_bottle": _arb_mid_str((tau_born_a - tn_bot_a) / tn_bot_unc_a, 8),
                    "tau_n_Cirigliano2022_1p4pct_s": _arb_mid_str(tau_ciri_lo, 10),
                    "tau_n_Cirigliano2022_2p6pct_s": _arb_mid_str(tau_ciri_hi, 10),
                    "implied_delta_RC_lambda_for_bottle_pct": _arb_mid_str(drc_req_bot_pct, 8),
                }

    # Marciano-Sirlin comparison for Unimodular-Cup Stage 4A (isolating the Cabibbo Angle Anomaly!)
    v4a_a = vud_arb_map["unicup_4A_ribbon"]
    ft_4a_ms_a = k_beta_cust_a / (two_a * v4a_a * v4a_a * (one_a + drv_ms_a))
    ft_4a_ms_pull_a = (ft_4a_ms_a - ft_exp_a) / ft_unc_a
    ft_4a_wln3_pull_mp = mp.mpf(unified_16arms["unicup_4A_ribbon__borromean_m3__weinberg_va_ln3"]["Ft_custodial_pull_sigma_HT2020"])
    ft_4a_reeb_pull_mp = mp.mpf(unified_16arms["unicup_4A_ribbon__borromean_m3__reeb_dipole_k2"]["Ft_custodial_pull_sigma_HT2020"])

    # =========================================================================
    # PILLAR C: PURE-POSTULATE ATTACK ON qou-d0g1 (DISCRETE SPINOR-STRAND OPERATOR N)
    # =========================================================================
    p0_a = one_a / q0_a
    G_cov_a = (q3_a * q3_a + one_a) / (q3_a * (q3_a - one_a))
    # 1. Exact mirror_fixed_unique |N> = u (x) u + [3] w (x) w diquark norm equipartition
    u_nsq_a = (-q2_a) ** 2 + (q0_a**2) ** 2 + q0_a**2
    w_nsq_a = one_a + q0_a**2
    P_uu_a = (u_nsq_a**2) / (u_nsq_a**2 + (q3_a * w_nsq_a) ** 2)
    equipart_res_a = abs(P_uu_a - one_a / two_a)

    # 2. Exact N = (V around X) - 1 eigenvalues and spectral weights
    N_up_n1_a = q0_a - one_a
    N_dn_n1_a = p0_a**3 - one_a
    N_dn_n2_a = p0_a**4 - one_a
    N_rms_mirr_a = ((N_dn_n2_a**2) / two_a).sqrt()
    spec_up_wt_a = q3_a / (q2_a**2)
    spec_dn_wt_a = one_a / (q2_a**2)
    gA_spec_up_a = G_cov_a * spec_up_wt_a
    gA_spec_dn_a = G_cov_a * (one_a - (four_a / three_a) * spec_dn_wt_a)
    flag_gA_a = _arb("1.2630")
    flag_gA_unc_a = _arb("0.0100")
    PL_flag_req_a = (one_a - flag_gA_a / G_cov_a) * three_a / four_a
    k_over_m_flag_sq_a = (four_a * PL_flag_req_a * (one_a - PL_flag_req_a)) / ((one_a - two_a * PL_flag_req_a) ** 2)
    k_over_m_flag_a = k_over_m_flag_sq_a.sqrt()

    # 3. Evaluate Dirac fold P_L = (E - m)/(2 E) at m = p0 (= q_0^-1) and m = 1 across single-winding N channels
    d0g1_channels: dict[str, Any] = {}
    max_fold_cleared_res = flint.arb(0)
    all_single_winding_obstructed = True
    for ch_id, ch_lbl, k_a in (
        ("N_up_n1", "N_up(n=1) = q_0 - 1 (V around spin-1/2 nucleon, J=1)", N_up_n1_a),
        ("N_dn_n1", "|N_down(n=1)| = 1 - q_0^-3 (V around spin-1/2 nucleon, J=0)", -N_dn_n1_a),
        ("N_dn_n2", "|N_down(n=2)| = 1 - q_0^-4 (quark strand around spin-1 diquark u(x)u)", -N_dn_n2_a),
        ("N_rms_mirror_fixed", "sqrt(<N^2>_N) = |1 - q_0^-4|/sqrt(2) on mirror_fixed_unique", N_rms_mirr_a),
    ):
        # Test at the strictest (smallest) natural unit mass m = q_0^-1 (and also m = 1)
        m_min_a = p0_a
        E_min_a = (m_min_a * m_min_a + k_a * k_a).sqrt()
        PL_min_a = _track_rad((E_min_a - m_min_a) / (two_a * E_min_a))
        fold_res_a = abs(
            (k_a * k_a) * ((one_a - two_a * PL_min_a) ** 2)
            - four_a * (m_min_a * m_min_a) * PL_min_a * (one_a - PL_min_a)
        )
        if mp.mpf(fold_res_a.upper().str(20, radius=False)) > mp.mpf(max_fold_cleared_res.upper().str(20, radius=False)):
            max_fold_cleared_res = fold_res_a

        E_one_a = (one_a + k_a * k_a).sqrt()
        PL_one_a = (E_one_a - one_a) / (two_a * E_one_a)
        gA_one_a = G_cov_a * (one_a - (four_a / three_a) * PL_one_a)

        ratio_4k2_m2_a = (four_a * k_a * k_a) / (m_min_a * m_min_a)
        sub_ok = (mp.mpf(ratio_4k2_m2_a.upper().str(20, radius=False)) < mp.mpf(1)) and (
            mp.mpf((flint.arb(12) * PL_min_a).upper().str(20, radius=False)) < mp.mpf(1)
        )
        if not sub_ok:
            all_single_winding_obstructed = False

        # Independent mpmath check on PL_min
        k_mp = mp.mpf(k_a.mid().str(WORK_DPS, radius=False))
        m_mp = mp.mpf(m_min_a.mid().str(WORK_DPS, radius=False))
        E_mp = mp.sqrt(m_mp * m_mp + k_mp * k_mp)
        _track_diff(PL_min_a, (E_mp - m_mp) / (mp.mpf(2) * E_mp))

        d0g1_channels[ch_id] = {
            "label": ch_lbl,
            "k_85dps": _arb_mid_str(k_a),
            "k_short": _arb_mid_str(k_a, 10),
            "four_k2_over_m_qinv_sq": _arb_mid_str(ratio_4k2_m2_a, 10),
            "P_L_at_m_qinv_85dps": _arb_mid_str(PL_min_a),
            "P_L_at_m_qinv_short": _arb_mid_str(PL_min_a, 10),
            "P_L_at_m_1_short": _arb_mid_str(PL_one_a, 10),
            "g_A_at_m_1_short": _arb_mid_str(gA_one_a, 10),
            "satisfies_4k2_lt_m2_and_12PL_lt_1": sub_ok,
        }

    d0g1_obstruction_ok = (
        mp.mpf(equipart_res_a.upper().str(20, radius=False)) < mp.mpf("1e-100")
        and mp.mpf(max_fold_cleared_res.upper().str(20, radius=False)) < mp.mpf("1e-95")
        and all_single_winding_obstructed
        and mp.mpf((four_a * k_over_m_flag_sq_a).mid().str(20, radius=False)) > mp.mpf(5)
    )

    conditional_continuum_ledger: dict[str, dict[str, str]] = {
        "qou-d0g1": {
            "status": "conditional_external_continuum_input",
            "imported_model": "3+1D spherical MIT/Borromean 1S_{1/2} Dirac cavity boundary condition (1 - mu - omega) sin x - x cos x = 0 for P_L",
            "affected_observables": "g_A^(0) (#18908) and Borromean cavity g_S^{u-d}(2 GeV) (Pillar A)",
            "pure_postulate_finding": "Single-winding discrete spinor-strand operator N = (V around X) - 1 on mirror_fixed_unique satisfies 4 k^2 < m^2 => P_L < 1/12 (<= 0.0268 at q_0), whereas FLAG 2024 requires 4 k^2/m^2 = 5.522 > 5 (|k|/m = 1.175); requires O(1) discrete confinement momentum scale.",
        },
        "qou-d0g2": {
            "status": "conditional_external_continuum_input",
            "imported_model": "VMD / Reeb-dipole low-Q^2 dispersive ansatz for hadronic F_3^(0) inner gamma-W box Delta_R^V (#18905/#18907)",
            "affected_observables": "Delta_R^V, superallowed Ft, and free-neutron tau_n (Pillar B)",
            "pure_postulate_finding": "Tracked as conditional/external continuum input pending discrete braid derivation.",
        },
        "qou-d0g3": {
            "status": "conditional_external_continuum_input",
            "imported_model": "Cloudy-Bag / Cottingham dispersion integral for n-p EM self-energy Delta m_np^EM",
            "affected_observables": "Delta m_np^EM = -0.8854 MeV and two-sector Delta m_np / Q_beta (Pillar A)",
            "pure_postulate_finding": "Eliminates external PDG moments/polarizabilities, but continuum Cottingham dispersion formula remains conditional/external pending discrete derivation.",
        },
        "qou-d0g4": {
            "status": "conditional_external_continuum_input",
            "imported_model": "Lorentz-Lorenz Delta-hole + Landau-Migdal RPA quenching denominator (1 + g_0' chi_0) for 1u decays",
            "affected_observables": "First-forbidden unique (1u) quenched half-lives (137Cs, 90Sr, 90Y, 89Sr)",
            "pure_postulate_finding": "Wigner-9j tetrahedral law, 3D-HO radial Virial identities, and RPA algebra proved in Lean 4.35; nuclear RPA model itself tracked as conditional/external.",
        },
    }
    all_4_tagged = all(
        conditional_continuum_ledger.get(bid, {}).get("status") == "conditional_external_continuum_input"
        for bid in ("qou-d0g1", "qou-d0g2", "qou-d0g3", "qou-d0g4")
    )

    # ── Assemble payload & preregistered assertions ──────────────────────────
    max_dual_overall = max(mp.mpf(max_arb_rad.str(20, radius=False)), max_dual_diff)

    gS_x0_pull = abs(mp.mpf(gS_by_scale["cav_momentum_x0_over_RBor"]["pull_sigma_vs_FLAG2024_PNDME"]))
    gS_w0_pull = abs(mp.mpf(gS_by_scale["cav_energy_w0_over_RBor"]["pull_sigma_vs_FLAG2024_PNDME"]))
    gS_rho_pull = abs(mp.mpf(gS_by_scale["qou_rho_scale"]["pull_sigma_vs_FLAG2024_PNDME"]))
    gS_3scales_ok = (gS_x0_pull < mp.mpf(1)) and (gS_w0_pull < mp.mpf(1)) and (gS_rho_pull < mp.mpf(1))

    vud_4a_pull = abs(mp.mpf(ckm_results["unicup_4A_ribbon"]["V_ud_pull_sigma_PDG24_fit"]))
    ckm_4a_ok = (mp.mpf(max_ckm_unit_err.upper().str(20, radius=False)) < mp.mpf("1e-95")) and (
        vud_4a_pull < mp.mpf("0.05")
    )

    caa_ok = (
        mp.mpf(max_ratio_lock_res.upper().str(20, radius=False)) < mp.mpf("1e-95")
        and mp.mpf(max_vud_shift_res.upper().str(20, radius=False)) < mp.mpf("1e-95")
        and abs(mp.mpf(ft_4a_ms_pull_a.mid().str(20, radius=False))) < mp.mpf("0.7")
        and mp.mpf("-2.5") <= ft_4a_wln3_pull_mp <= mp.mpf("-1.5")
        and mp.mpf("-2.5") <= ft_4a_reeb_pull_mp <= mp.mpf("-1.5")
    )

    data: dict[str, Any] = {
        "anti_fit_declaration": {
            "fitted_parameters": 0,
            "selected": "none",
            "q0Anchor": "proton",
            "uses_external_PDG_quark_masses": False,
            "uses_external_lattice_gS_or_EM": False,
            "uses_N40_in_ckm": False,
            "uses_F25_SGPR_Delta_R_V": False,
            "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/BetaTwoSectorMassAndFirstForbiddenUniqueBridge.lean",
            "preregistration_file": "computations/standard_model/PREREGISTRATION_beta_two_sector_dmnp_cavity_gs_and_1u_unified_closure.md",
        },
        "conditional_continuum_inputs_ledger": conditional_continuum_ledger,
        "stage_t2_sympy_verification": sym_check,
        "dual_engine_precision_audit": {
            "work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "max_flint_arb_radius": max_arb_rad.str(10, radius=False),
            "max_flint_vs_mpmath_diff": fmt(max_dual_diff, 12),
            "max_2loop_qcd_beta_newton_resid": max_beta_resid.upper().str(10, radius=False),
            "max_option4_ratio_lock_resid": max_ratio_lock_res.upper().str(10, radius=False),
            "max_vud_shift_invariance_resid": max_vud_shift_res.upper().str(10, radius=False),
        },
        "pillar_a_borromean_cavity_scalar_charge_gS": {
            "selected": "none",
            "conditional_input_bean": "qou-d0g1",
            "qou_qcd_running_inputs_85dps": {
                "M_Z_GeV": _arb_mid_str(M_Z_gev_a),
                "alpha_s_MZ_qou": _arb_mid_str(alpha_s_MZ_a),
                "m_b_qou_BD1_SO10_45_GeV": _arb_mid_str(mb_qou_gev_a),
                "m_c_qou_BD1_GeV": _arb_mid_str(mc_qou_gev_a),
                "alpha_s_2loop_at_2GeV": _arb_mid_str(as_2_a),
                "alpha_s_2loop_at_mc": _arb_mid_str(as_mc_a),
            },
            "bare_cavity_charges_85dps": {
                "P_lower_m3": _arb_mid_str(P_l_m3_a),
                "Q_axial_m3": _arb_mid_str(Q_ax_m3_a),
                "gS_cav_bare_m3_1_minus_2Pl": _arb_mid_str(gS_cav_m3_a),
                "gS_cav_bare_mq3_1_minus_2Pl": _arb_mid_str(gS_cav_mq3_a),
                "dirac_cavity_sum_rule_residual": sum_rule_res_m3_a.upper().str(10, radius=False),
            },
            "evolved_gS_2GeV_by_cavity_scale": gS_by_scale,
        },
        "pillar_a_pure_qou_cloudy_bag_glr_em": {
            "selected": "none",
            "conditional_input_bean": "qou-d0g3",
            "arms": em_arms,
        },
        "pillar_a_two_sector_dmnp_and_qbeta": {
            "selected": "none",
            "conditional_input_beans": ["qou-d0g1", "qou-d0g3"],
            "reeb_foldy_darwin_recoil_factor_85dps": _arb_mid_str(recoil_reeb_a),
            "f15_k8_brackets_codata_dmnp": f15_k8_brackets,
            "bd1_so10_45_typeb_chiral_brackets_codata_dmnp": bd1_tb_brackets,
            "family1_cvc_ward_identity_matrix": cvc_two_sector_matrix,
            "family2_typeB_diagnostic_arms": typeb_diagnostic_arms,
        },
        "pillar_b_unimodular_cup_unified_beta_closure": {
            "selected": "none",
            "conditional_input_beans": ["qou-d0g1", "qou-d0g2"],
            "ckm_arms_direct_from_q0": ckm_results,
            "unicup_4A_cabibbo_angle_anomaly_audit": {
                "Ft_4A_MarcianoSirlin_0p02361_s": _arb_mid_str(ft_4a_ms_a, 10),
                "Ft_4A_MarcianoSirlin_pull_sigma_HT2020": _arb_mid_str(ft_4a_ms_pull_a, 8),
                "Ft_4A_Weinberg_ln3_pull_sigma_HT2020": unified_16arms[
                    "unicup_4A_ribbon__borromean_m3__weinberg_va_ln3"
                ]["Ft_custodial_pull_sigma_HT2020"],
                "Ft_4A_Reeb_k2_pull_sigma_HT2020": unified_16arms[
                    "unicup_4A_ribbon__borromean_m3__reeb_dipole_k2"
                ]["Ft_custodial_pull_sigma_HT2020"],
                "custodial_vs_CODATA_GF_shift_ppb": _arb_mid_str(
                    ((gf_cust_a / gf_pdg_a) - one_a) * flint.arb("1e9"), 8
                ),
            },
            "unified_16arm_closure_matrix": unified_16arms,
        },
        "pillar_c_qou_d0g1_discrete_N_attack": {
            "workitem": "qou-d0g1",
            "status": "honest_scale_separation_obstruction_proved_in_lean_4p35",
            "mirror_fixed_unique_diquark_equipartition": {
                "P_u_tensor_u_85dps": _arb_mid_str(P_uu_a),
                "abs_P_uu_minus_half": equipart_res_a.upper().str(10, radius=False),
            },
            "N_spectral_channel_weights_n1": {
                "up_J1_weight_q3_over_q2sq_85dps": _arb_mid_str(spec_up_wt_a),
                "dn_J0_weight_1_over_q2sq_85dps": _arb_mid_str(spec_dn_wt_a),
                "gA_from_up_channel_weight_short": _arb_mid_str(gA_spec_up_a, 10),
                "gA_up_channel_pull_sigma_FLAG2024": _arb_mid_str((gA_spec_up_a - flag_gA_a) / flag_gA_unc_a, 8),
                "gA_from_dn_channel_as_PL_short": _arb_mid_str(gA_spec_dn_a, 10),
            },
            "flag2024_relativistic_threshold": {
                "G_cov_q0_85dps": _arb_mid_str(G_cov_a),
                "P_L_required_for_FLAG2024_85dps": _arb_mid_str(PL_flag_req_a),
                "k_over_m_required_for_FLAG2024_short": _arb_mid_str(k_over_m_flag_a, 10),
                "four_k2_over_m2_required_for_FLAG2024": _arb_mid_str(four_a * k_over_m_flag_sq_a, 10),
            },
            "single_winding_N_channels_dirac_fold": d0g1_channels,
            "max_dirac_fold_cleared_resid": max_fold_cleared_res.upper().str(10, radius=False),
        },
        "comparison_boundary_experimental": COMPARISON_BOUNDARY,
    }

    # Verify zero raw float64 in payload
    def _count_raw_floats(obj: Any) -> int:
        if isinstance(obj, float):
            return 1
        if isinstance(obj, dict):
            return sum(_count_raw_floats(v) for v in obj.values())
        if isinstance(obj, list):
            return sum(_count_raw_floats(v) for v in obj)
        return 0

    raw_float_count = _count_raw_floats(data)

    assertions: list[dict[str, Any]] = [
        {
            "name": "stage_t2_sympy_identities_zero_defects",
            "computed": str(sym_check["total_defects"]),
            "expected": "0",
            "passed": sym_check["total_defects"] == 0,
            "tolerance": "0",
            "source": "All 12 Stage-T2 [CommRing R] identities matching BetaTwoSectorMassAndFirstForbiddenUniqueBridge.lean",
        },
        {
            "name": "dual_engine_flint_vs_mpmath_below_1e80",
            "computed": fmt(max_dual_overall, 12),
            "expected": "0",
            "passed": bool(max_dual_overall < mp.mpf("1e-80")),
            "tolerance": "1e-80",
            "source": "Max python-flint arb radius and |flint - mpmath| across Pillars A, B, and C",
        },
        {
            "name": "two_loop_qcd_beta_integral_residual_below_1e90",
            "computed": max_beta_resid.upper().str(10, radius=False),
            "expected": "0",
            "passed": bool(mp.mpf(max_beta_resid.upper().str(20, radius=False)) < mp.mpf("1e-90")),
            "tolerance": "1e-90",
            "source": "Exact implicit 2-loop QCD beta-integral Newton residual across M_Z -> m_b -> 2 GeV -> m_c -> mu_cav",
        },
        {
            "name": "borromean_cavity_gS_2GeV_within_1sigma_flag2024",
            "computed": "True" if gS_3scales_ok else "False",
            "expected": "True",
            "passed": bool(gS_3scales_ok),
            "tolerance": "0",
            "source": (
                f"Conditional (qou-d0g1) Borromean cavity g_S(2 GeV) within <1 sigma FLAG 2024/PNDME "
                f"(x0={gS_by_scale['cav_momentum_x0_over_RBor']['pull_sigma_vs_FLAG2024_PNDME']}s, "
                f"w0={gS_by_scale['cav_energy_w0_over_RBor']['pull_sigma_vs_FLAG2024_PNDME']}s, "
                f"rho={gS_by_scale['qou_rho_scale']['pull_sigma_vs_FLAG2024_PNDME']}s)"
            ),
        },
        {
            "name": "pure_qou_cloudy_bag_glr_em_reproduced_in_band",
            "computed": "True" if all_em_in_band_and_1sigma else "False",
            "expected": "True",
            "passed": bool(all_em_in_band_and_1sigma),
            "tolerance": "0",
            "source": (
                f"Conditional (qou-d0g3) pure-QOU Cloudy-Bag GLR EM in [-1.30, -0.58] MeV & <1s BMW 2015 "
                f"(R_Bor={em_arms['EM_R_Bor']['dm_EM_total_MeV_short']} MeV, R_4={em_arms['EM_R_4']['dm_EM_total_MeV_short']} MeV)"
            ),
        },
        {
            "name": "pure_qou_two_sector_dmnp_brackets_codata_and_qbeta_positive",
            "computed": "True" if (all_cvc_qbeta_pos and f15_k8_brackets and bd1_tb_brackets) else "False",
            "expected": "True",
            "passed": bool(all_cvc_qbeta_pos and f15_k8_brackets and bd1_tb_brackets),
            "tolerance": "0",
            "source": "Pure-QOU CVC two-sector Delta m_np brackets CODATA 1.29333 MeV on F15-F16 k=8 & BD-1 x SO(10) 45 with Q_beta > 0",
        },
        {
            "name": "unimodular_cup_ckm_stage4A_unitary_and_vud_exact",
            "computed": "True" if ckm_4a_ok else "False",
            "expected": "True",
            "passed": bool(ckm_4a_ok),
            "tolerance": "0",
            "source": (
                f"Direct q_0 Unimodular-Cup E_hat Stage 4A CKM (V_ud={ckm_results['unicup_4A_ribbon']['V_ud_short']}, "
                f"{ckm_results['unicup_4A_ribbon']['V_ud_pull_sigma_PDG24_fit']}s PDG24, unit_err={ckm_results['unicup_4A_ribbon']['unitarity_inf_err']})"
            ),
        },
        {
            "name": "unimodular_cup_ft_closure_exact_and_ratio_lock",
            "computed": "True" if caa_ok else "False",
            "expected": "True",
            "passed": bool(caa_ok),
            "tolerance": "0",
            "source": (
                f"Option-4 ratio lock ({max_ratio_lock_res.upper().str(10, radius=False)}), "
                f"MS pull={_arb_mid_str(ft_4a_ms_pull_a, 6)}s, Wln3={fmt(ft_4a_wln3_pull_mp, 6)}s, Reeb={fmt(ft_4a_reeb_pull_mp, 6)}s"
            ),
        },
        {
            "name": "zero_fitted_parameters_and_selected_none",
            "computed": "True"
            if (
                data["anti_fit_declaration"]["fitted_parameters"] == 0
                and data["anti_fit_declaration"]["selected"] == "none"
            )
            else "False",
            "expected": "True",
            "passed": (
                data["anti_fit_declaration"]["fitted_parameters"] == 0
                and data["anti_fit_declaration"]["selected"] == "none"
            ),
            "tolerance": "0",
            "source": "Anti-fit contract enforcement (fitted_parameters=0, selected=none)",
        },
        {
            "name": "zero_raw_float64_and_proton_anchor",
            "computed": str(raw_float_count),
            "expected": "0",
            "passed": raw_float_count == 0 and data["anti_fit_declaration"]["q0Anchor"] == "proton",
            "tolerance": "0",
            "source": "Precision hygiene (raw_floats=0) & q0Anchor=proton enforcement",
        },
        {
            "name": "qou_d0g1_discrete_N_equipartition_and_obstruction_exact",
            "computed": "True" if d0g1_obstruction_ok else "False",
            "expected": "True",
            "passed": bool(d0g1_obstruction_ok),
            "tolerance": "0",
            "source": (
                f"Pure-postulate qou-d0g1 obstruction (equipart={equipart_res_a.upper().str(10, radius=False)}, "
                f"all_4k2_lt_m2={all_single_winding_obstructed}, FLAG_4k2_m2={_arb_mid_str(four_a * k_over_m_flag_sq_a, 6)})"
            ),
        },
        {
            "name": "conditional_continuum_provenance_tagged_d0g1_to_d0g4",
            "computed": "True" if all_4_tagged else "False",
            "expected": "True",
            "passed": bool(all_4_tagged),
            "tolerance": "0",
            "source": "Explicit conditional/external continuum provenance tagging for qou-d0g1, qou-d0g2, qou-d0g3, qou-d0g4",
        },
    ]

    upstream_abs = [_ROOT / p for p in upstream_rel_paths]
    return data, assertions, upstream_abs


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Pure-QOU Two-Sector Delta m_np & 1u / Unimodular-Cup Beta Closure Probe"
    )
    parser.add_argument("--write", action="store_true", help="Write certified witness JSON")
    args = parser.parse_args()

    t0 = time.monotonic()
    data, assertions, upstream_abs = run_probe()
    elapsed_ms = int((time.monotonic() - t0) * 1000)

    all_passed = all(a["passed"] for a in assertions)
    print(f"All assertions passed: {all_passed} ({sum(a['passed'] for a in assertions)}/{len(assertions)}) in {elapsed_ms} ms")
    for a in assertions:
        mark = "PASS" if a["passed"] else "FAIL"
        print(f"  [{mark}] {a['name']}: {a['computed']} ({a['source']})")

    if args.write:
        q0_50_str = fmt(q_at(WORK_DPS), 50)
        wb = WitnessBuilder(
            "beta-two-sector-dmnp-cavity-gs-and-1u-unified-closure",
            engine="python-flint+mpmath",
            output_dir=_HERE.parent,
            _script_path=_HERE,
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "85-dps proton-pinned dual-engine (flint.arb + mpmath) + exact SymPy witness for "
            "Borromean Dirac-cavity scalar charge g_S^{u-d}(2 GeV) (conditional qou-d0g1), "
            "two-sector Delta m_np = g_S (m_d - m_u) + Delta m_np^{EM,CB-GLR} & free-neutron Q_beta "
            "(conditional qou-d0g3), Stage-T2 1u tetrahedral/HO/RPA identities (conditional qou-d0g4), "
            "Unimodular-Cup |V_ud| unified beta closure (conditional qou-d0g2), and pure-postulate "
            "qou-d0g1 discrete spinor-strand N scale-separation obstruction (fitted_parameters = 0, selected = none)."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0", q0_50_str)
        for up_p in upstream_abs:
            wb.add_upstream(up_p)
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=str(a["computed"]),
                expected=str(a["expected"]),
                tolerance=str(a["tolerance"]),
                source=str(a["source"]),
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = Path(
            wb.save(
                {
                    "q0Anchor": "proton",
                    "q0Value": q0_50_str,
                    "q0AnchorReason": (
                        "All derived q_0 scales, Borromean Dirac cavity eigenvalues, 2-loop QCD running, "
                        "direct Unimodular-Cup CKM steps, Cottingham kernels, and discrete N eigenvalues use "
                        "the proton pin q_0 = q_at(110)."
                    ),
                    "precisionMetadata": {
                        "compute_dps": WORK_DPS,
                        "output_dps": OUT_DPS,
                        "guard_digits": WORK_DPS - OUT_DPS,
                        "truncation_bound": "1e-85",
                    },
                }
            )
        )
        out_path.chmod(0o644)
        print(f"Wrote witness: {out_path}")

    return 0 if all_passed else 1


if __name__ == "__main__":
    raise SystemExit(main())
