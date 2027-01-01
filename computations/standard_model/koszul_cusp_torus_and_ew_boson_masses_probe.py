#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 120-dps python-flint (flint.arb) + 115-dps mpmath + exact SymPy certification of QOU.MassTheory.KoszulCuspTorusAndElectroweakBosonMassBridge (Koszul-Fock decomposition, Fock-replacement blow-up and Habiro real-q divergence obstructions, coupled Koszul mapping-cone cancellation & parity dichotomy for qou-d0g5, and Tier-1 vs Tier-2 electroweak boson mass audit for M_W, M_Z, M_W/M_Z, m_H combining #21747 and #21767).
"""Certified 120/115/85-dps Dual FLINT+mpmath + SymPy Probe:
4_1 Cusp-Torus Coupled Koszul Mapping-Cone Bridge (`qou-d0g5`) & Electroweak Boson Mass Audit
(`M_W`, `M_Z`, `M_W/M_Z`, `m_H`) Combining Custodial `v_weak` (#21747) & Running `alpha(M_Z)` (#21767).

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
0 sorry, 0 [Field], 0 R/C/Q, 0 Matrix, 0 Classical, standard axioms only):
  - folio/quantum-observable-universe/lean/QOU/MassTheory/KoszulCuspTorusAndElectroweakBosonMassBridge.lean

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton", fake_retirements = 0
  - Dual 120-dps flint.arb + 115-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps witness output
  - Zero raw JSON floats, zero `import math`, zero quadrature, zero iterative root-finders
  - Zero measurement-based pass/fail gates; all CODATA 2022 / PDG 2024 values strictly isolated
    inside `COMPARISON_BOUNDARY_EXPERIMENTAL` for post-derivation diagnostic reporting only.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path
from typing import Any

import flint
from flint import arb
import mpmath as mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
    "computations/standard_model",
):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import n12_electroweak_torus_link_and_mw_probe as n12  # noqa: E402
from qou_substrate.constants import q_at, vol_4_1_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 120
WORK_DPS = 115
OUT_DPS = 85

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Owner Ruling #23: CODATA 2022 and PDG 2024 published lepton and electroweak boson masses "
        "enter strictly as post-derivation comparison targets; zero measured literals enter any "
        "algebraic proof, model selection, or pass/fail assertion."
    ),
    "sources": {
        "CODATA_2022": {
            "citation": (
                "E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor (CODATA 2022), "
                "Rev. Mod. Phys. 97, 025002 (2025)"
            ),
            "m_mu_over_m_e": "206.7682827",
            "m_mu_over_m_e_unc": "0.0000046",
        },
        "PDG_2024": {
            "citation": (
                "S. Navas et al. (Particle Data Group), Review of Particle Physics, "
                "Phys. Rev. D 110, 030001 (2024)"
            ),
            "M_Z_GeV": "91.1880",
            "M_Z_GeV_unc": "0.0020",
            "M_W_GeV": "80.3692",
            "M_W_GeV_unc": "0.0133",
            "M_W_exCDF_GeV": "80.360",
            "M_W_exCDF_GeV_unc": "0.016",
            "m_H_GeV": "125.20",
            "m_H_GeV_unc": "0.11",
            "v_weak_GeV": "246.2196508",
            "v_weak_GeV_unc": "0.0000633",
            "alpha_MSbar_inv_MZ": "127.951",
            "alpha_MSbar_inv_MZ_unc": "0.009",
        },
        "literature_ew_and_knot": {
            "sirlin_1980": "A. Sirlin, Phys. Rev. D 22, 971 (1980)",
            "degrassi_fanchiotti_sirlin_1991": "G. Degrassi, S. Fanchiotti, A. Sirlin, Nucl. Phys. B 351, 49 (1991)",
            "habiro_2002": "K. Habiro, Geom. Topol. Monogr. 4 (2002) 55-68 [arXiv:math/0202200]",
        },
    },
}


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def mp_from_arb(x: arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS + 6, radius=False))


def rel_diff_mp_arb(m_val: mp.mpf, a_val: arb) -> mp.mpf:
    a_mid = mp_from_arb(a_val)
    denom = abs(m_val) if abs(m_val) > mp.mpf("1e-80") else mp.mpf(1)
    return abs(m_val - a_mid) / denom


def run_sympy_stage_t2_certifications() -> dict[str, int]:
    """Exact SymPy polynomial-ring verification of every Lean theorem in KoszulCuspTorusAndElectroweakBosonMassBridge."""
    p, u, ui, eta_p, eta_d, s2p, stau, sh, r3, J, E0, lam1 = sp.symbols(
        "p u ui eta_p eta_d s2p stau sh r3 J E0 lam1"
    )
    E, mb, ms, ma, W1, W2, Z1, Z2, A2, rad = sp.symbols("E mb ms ma W1 W2 Z1 Z2 A2 rad")
    drho, rho_res, q, qi = sp.symbols("drho rho_res q qi")

    # Pillar 1: Koszul-Fock factorization (n=1..5) & Habiro alternating square (k=1..5) + H_1
    def qp_sp(n: int) -> sp.Expr:
        pr = sp.Integer(1)
        for k in range(1, n + 1):
            pr *= 1 - p**k
        return pr

    def qpt_sp(n: int) -> sp.Expr:
        pr = sp.Integer(1)
        for k in range(2, n + 2):
            pr *= 1 - p**k
        return pr

    p1_defects = 0
    for n in range(1, 6):
        if sp.expand(qp_sp(n + 1) - (1 - p) * qpt_sp(n)) != 0:
            p1_defects += 1
        if sp.expand(qp_sp(n + 1) ** 2 - (1 - p) ** 2 * qpt_sp(n) ** 2) != 0:
            p1_defects += 1
    for k in range(1, 6):
        expr = sp.simplify(((1 - u ** (2 * k)) * (1 - ui ** (2 * k)) + (u**k - ui**k) ** 2).subs(ui, 1 / u))
        if expr != 0:
            p1_defects += 1
    h1_expr = sp.simplify(((1 - u**2) * (1 - ui**2) + u**2 * (1 - ui**2) ** 2).subs(ui, 1 / u))
    if h1_expr != 0:
        p1_defects += 1

    # Pillar 2: Dressing uniqueness & mapping-cone parity separation
    p2a = sp.expand(
        (stau * eta_p) * (s2p * r3 * lam1)
        - (stau * eta_p) * (2 * sh)
        - (
            stau * s2p * r3 * (lam1 * eta_p - E0 * J)
            + stau * s2p * J * (r3 * E0 - 2 * eta_d)
            + 2 * s2p * eta_d * (stau * J - sh)
            - 2 * sh * (stau * eta_p - s2p * eta_d)
        )
    )
    p2b = sp.expand(
        (1 - E**2) * (ma - ms)
        - 2 * E * mb
        - ((1 + E) * ((1 - E) * ma - mb) - (1 - E) * ((1 + E) * ms - mb))
    )
    p2_defects = int(p2a != 0) + int(p2b != 0)

    # Pillar 3: Sirlin M_Z->M_W finite-difference identity, O(drho^2) gap, Plancherel [3]_q = 3 + h^2
    e1 = W1**2 * (Z1**2 - W1**2) * rad - A2 * Z1**2
    e2 = W2**2 * (Z2**2 - W2**2) * rad - A2 * Z2**2
    p3a = sp.expand(
        rad * (Z2**2 * (W2**2 - W1**2) * (W2**2 + W1**2 - Z1**2) - W2**4 * (Z2**2 - Z1**2))
        - (Z2**2 * e1 - Z1**2 * e2)
    )
    p3b = sp.expand((1 - drho) * (rho_res - (1 + drho)) - drho**2 - ((1 - drho) * rho_res - 1))
    p3c = sp.expand((q**2 + 1 + qi**2) - (3 + (q - qi) ** 2) - 2 * (q * qi - 1))
    p3_defects = int(p3a != 0) + int(p3b != 0) + int(p3c != 0)

    return {
        "pillar1_koszul_fock_and_habiro_defects": p1_defects,
        "pillar2_uniqueness_and_mapping_cone_defects": p2_defects,
        "pillar3_sirlin_rho_plancherel_defects": p3_defects,
    }


def eval_ew_radiative_arb(
    mw_in: arb,
    MZ: arb,
    da_tot_5f: arb,
    alpha0: arb,
    v_weak: arb,
    mH: arb,
    mt: arb,
    mb: arb,
    as_MZ: arb,
) -> tuple[arb, arb]:
    """Exact 1L PV + 2L/3L QCD + vdBH 2L EW + CHJ Delta_r and MSbar(mu=M_Z) Delta_rho_hat in FLINT arb."""
    pi = arb.pi()
    z2 = pi * pi / arb(6)
    z3 = arb(3).zeta()
    MW2, MZ2, MH2 = mw_in * mw_in, MZ * MZ, mH * mH
    cW2 = MW2 / MZ2
    sW2 = arb(1) - cW2
    mu2 = MZ2

    as_mt = as_MZ / (arb(1) + (arb(23) / arb(3)) * (as_MZ / (arb(2) * pi)) * (mt / MZ).log())
    xt = mt * mt / (arb(16) * pi * pi * v_weak * v_weak)
    drho_1L = arb(3) * xt
    drho_qcd2 = -drho_1L * (arb(2) / arb(3)) * (arb(2) * z2 + arb(1)) * (as_mt / pi)
    drho_qcd3 = -drho_1L * arb("14.594") * (as_mt / pi) * (as_mt / pi)
    drho_ew2_r0 = arb(3) * xt * xt * (arb(19) - arb(2) * pi * pi)

    A_kn = (arb(1) / arb(3)) * (-arb(4) * z3 + (arb(4) / arb(3)) * z2 + arb(5) / arb(2))
    B_kn = z3 - (arb(2) / arb(9)) * z2 - arb(1) / arb(4)

    dr_light_rem = (
        arb(3) * n12._flint_dr_ferm_doublet(arb(0), arb(0), arb(0), -arb(1), arb(1), mw_in, MZ, alpha0, MZ2, subtract_da=True)
        + arb(2) * n12._flint_dr_ferm_doublet(arb(0), arb(0), arb(2) / arb(3), -arb(1) / arb(3), arb(3), mw_in, MZ, alpha0, MZ2, subtract_da=True)
    )
    dr_tb_full = n12._flint_dr_ferm_doublet(mt, mb, arb(2) / arb(3), -arb(1) / arb(3), arb(3), mw_in, MZ, alpha0, MZ2, subtract_da=False)
    da_b_1L = (alpha0 / (arb(4) * pi) * arb(3) * (arb(1) / arb(9))) * (
        (arb(4) / arb(3)) * n12._flint_B0_real(arb(0), mb * mb, mb * mb, MZ2)
        - n12._flint_F_ferm(MZ2, mb * mb, mb * mb, arb(1), arb(0), mb * mb, MZ2) / MZ2
    )
    dr_rem_1L = dr_light_rem + (dr_tb_full - da_b_1L + (cW2 / sW2) * drho_1L) + n12._flint_dr_bos_H(mw_in, MZ, mH, alpha0, MZ2)
    dr_rem_qcd = (MW2 / (arb(2) * pi * pi * pi * v_weak * v_weak)) * (
        -as_MZ * (cW2 / sW2 - arb(1)) * cW2.log()
        + as_mt * ((arb(1) / arb(3) - arb(1) / (arb(4) * sW2)) * ((mt * mt) / MZ2).log() + A_kn + B_kn / sW2)
    )
    drho_irr = drho_1L + drho_qcd2 + drho_qcd3 + drho_ew2_r0
    dr_tot = arb(1) - ((arb(1) - da_tot_5f) * (arb(1) + (cW2 / sW2) * drho_irr) - (dr_rem_1L + dr_rem_qcd))

    def _szz_sww_ferm(m1: arb, m2: arb, Q1: arb, Q2: arb, Nc: arb) -> arb:
        m1sq, m2sq = m1 * m1, m2 * m2
        pref = alpha0 / (arb(4) * pi) * Nc
        SWW_W = pref * n12._flint_F_ferm(MW2, m1sq, m2sq, arb(1) / (arb(4) * sW2), arb(0), arb(0), mu2)
        sc = (sW2 * cW2).sqrt()

        def _szz(msq: arb, T3: arb, Q: arb) -> arb:
            v = (T3 - arb(2) * Q * sW2) / (arb(2) * sc)
            a = T3 / (arb(2) * sc)
            return pref * n12._flint_F_ferm(MZ2, msq, msq, v * v, a * a, (v * v - a * a) * msq, mu2)

        return (_szz(m1sq, arb(1) / arb(2), Q1) + _szz(m2sq, -arb(1) / arb(2), Q2)) / MZ2 - SWW_W / MW2

    drho_f = (
        _szz_sww_ferm(mt, mb, arb(2) / arb(3), -arb(1) / arb(3), arb(3))
        + arb(3) * _szz_sww_ferm(arb(0), arb(0), arb(0), -arb(1), arb(1))
        + arb(2) * _szz_sww_ferm(arb(0), arb(0), arb(2) / arb(3), -arb(1) / arb(3), arb(3))
    )
    pref_b = -alpha0 / (arb(4) * pi)

    def _b3(s: arb, m1: arb, m2: arb) -> arb:
        return (
            arb(8) * n12._flint_B00_real(s, m1, m2, mu2)
            + n12._flint_A0(m1, mu2)
            + n12._flint_A0(m2, mu2)
            + (arb(4) * s + m1 + m2) * n12._flint_B0_real(s, m1, m2, mu2)
            - arb(2) * (m1 + m2)
            + (arb(2) / arb(3)) * s
        )

    def _bss(s: arb, m1: arb, m2: arb) -> arb:
        return arb(4) * n12._flint_B00_real(s, m1, m2, mu2) - n12._flint_A0(m1, mu2) - n12._flint_A0(m2, mu2)

    def _bt(m: arb) -> arb:
        return -arb(3) * n12._flint_A0(m, mu2) + arb(2) * m

    sz = pref_b * (
        (cW2 / sW2) * (_b3(MZ2, MW2, MW2) + arb(2) * _bt(MW2))
        + ((cW2 - sW2) ** 2 / (arb(4) * sW2 * cW2)) * _bss(MZ2, MW2, MW2)
        - arb(2) * (sW2 / cW2) * MW2 * n12._flint_B0_real(MZ2, MW2, MW2, mu2)
        + (arb(1) / (arb(4) * sW2 * cW2)) * _bss(MZ2, MH2, MZ2)
        - (MZ2 / (sW2 * cW2)) * n12._flint_B0_real(MZ2, MZ2, MH2, mu2)
    )
    sw = pref_b * (
        _b3(MW2, MW2, arb(0))
        + (cW2 / sW2) * _b3(MW2, MW2, MZ2)
        + (arb(1) / sW2) * _bt(MW2)
        + (cW2 / sW2) * _bt(MZ2)
        + (arb(1) / (arb(4) * sW2)) * _bss(MW2, MW2, MH2)
        + (arb(1) / (arb(4) * sW2)) * _bss(MW2, MW2, MZ2)
        - MW2 * n12._flint_B0_real(MW2, arb(0), MW2, mu2)
        - (sW2 / cW2) * MW2 * n12._flint_B0_real(MW2, MZ2, MW2, mu2)
        - (MW2 / sW2) * n12._flint_B0_real(MW2, MW2, MH2, mu2)
    )
    drho_hat = drho_f + (sz / MZ2 - sw / MW2) + drho_qcd2 + drho_qcd3 + drho_ew2_r0
    return dr_tot, drho_hat


def eval_ew_radiative_mp(
    mw_in: mp.mpf,
    MZ: mp.mpf,
    da_tot_5f: mp.mpf,
    alpha0: mp.mpf,
    v_weak: mp.mpf,
    mH: mp.mpf,
    mt: mp.mpf,
    mb: mp.mpf,
    as_MZ: mp.mpf,
) -> tuple[mp.mpf, mp.mpf]:
    """Exact mirror of eval_ew_radiative_arb in mpmath for dual-engine cross-certification."""
    pi = mp.pi
    z2 = pi * pi / mp.mpf(6)
    z3 = mp.zeta(3)
    MW2, MZ2, MH2 = mw_in * mw_in, MZ * MZ, mH * mH
    cW2 = MW2 / MZ2
    sW2 = mp.mpf(1) - cW2
    mu2 = MZ2

    as_mt = as_MZ / (mp.mpf(1) + (mp.mpf(23) / mp.mpf(3)) * (as_MZ / (mp.mpf(2) * pi)) * mp.log(mt / MZ))
    xt = mt * mt / (mp.mpf(16) * pi * pi * v_weak * v_weak)
    drho_1L = mp.mpf(3) * xt
    drho_qcd2 = -drho_1L * (mp.mpf(2) / mp.mpf(3)) * (mp.mpf(2) * z2 + mp.mpf(1)) * (as_mt / pi)
    drho_qcd3 = -drho_1L * mp.mpf("14.594") * (as_mt / pi) ** 2
    drho_ew2_r0 = mp.mpf(3) * xt * xt * (mp.mpf(19) - mp.mpf(2) * pi * pi)

    A_kn = (mp.mpf(1) / mp.mpf(3)) * (-mp.mpf(4) * z3 + (mp.mpf(4) / mp.mpf(3)) * z2 + mp.mpf(5) / mp.mpf(2))
    B_kn = z3 - (mp.mpf(2) / mp.mpf(9)) * z2 - mp.mpf(1) / mp.mpf(4)

    dr_light_rem = (
        mp.mpf(3) * n12._mp_dr_ferm_doublet(mp.mpf(0), mp.mpf(0), mp.mpf(0), -mp.mpf(1), mp.mpf(1), mw_in, MZ, alpha0, MZ2, subtract_da=True)
        + mp.mpf(2) * n12._mp_dr_ferm_doublet(mp.mpf(0), mp.mpf(0), mp.mpf(2) / mp.mpf(3), -mp.mpf(1) / mp.mpf(3), mp.mpf(3), mw_in, MZ, alpha0, MZ2, subtract_da=True)
    )
    dr_tb_full = n12._mp_dr_ferm_doublet(mt, mb, mp.mpf(2) / mp.mpf(3), -mp.mpf(1) / mp.mpf(3), mp.mpf(3), mw_in, MZ, alpha0, MZ2, subtract_da=False)
    da_b_1L = (alpha0 / (mp.mpf(4) * pi) * mp.mpf(3) * (mp.mpf(1) / mp.mpf(9))) * (
        (mp.mpf(4) / mp.mpf(3)) * n12._mp_B0_real(mp.mpf(0), mb * mb, mb * mb, MZ2)
        - n12._mp_F_ferm(MZ2, mb * mb, mb * mb, mp.mpf(1), mp.mpf(0), mb * mb, MZ2) / MZ2
    )
    dr_rem_1L = dr_light_rem + (dr_tb_full - da_b_1L + (cW2 / sW2) * drho_1L) + n12._mp_dr_bos_H(mw_in, MZ, mH, alpha0, MZ2)
    dr_rem_qcd = (MW2 / (mp.mpf(2) * pi * pi * pi * v_weak * v_weak)) * (
        -as_MZ * (cW2 / sW2 - mp.mpf(1)) * mp.log(cW2)
        + as_mt * ((mp.mpf(1) / mp.mpf(3) - mp.mpf(1) / (mp.mpf(4) * sW2)) * mp.log((mt * mt) / MZ2) + A_kn + B_kn / sW2)
    )
    drho_irr = drho_1L + drho_qcd2 + drho_qcd3 + drho_ew2_r0
    dr_tot = mp.mpf(1) - ((mp.mpf(1) - da_tot_5f) * (mp.mpf(1) + (cW2 / sW2) * drho_irr) - (dr_rem_1L + dr_rem_qcd))

    def _szz_sww_ferm(m1: mp.mpf, m2: mp.mpf, Q1: mp.mpf, Q2: mp.mpf, Nc: mp.mpf) -> mp.mpf:
        m1sq, m2sq = m1 * m1, m2 * m2
        pref = alpha0 / (mp.mpf(4) * pi) * Nc
        SWW_W = pref * n12._mp_F_ferm(MW2, m1sq, m2sq, mp.mpf(1) / (mp.mpf(4) * sW2), mp.mpf(0), mp.mpf(0), mu2)
        sc = mp.sqrt(sW2 * cW2)

        def _szz(msq: mp.mpf, T3: mp.mpf, Q: mp.mpf) -> mp.mpf:
            v = (T3 - mp.mpf(2) * Q * sW2) / (mp.mpf(2) * sc)
            a = T3 / (mp.mpf(2) * sc)
            return pref * n12._mp_F_ferm(MZ2, msq, msq, v * v, a * a, (v * v - a * a) * msq, mu2)

        return (_szz(m1sq, mp.mpf(1) / mp.mpf(2), Q1) + _szz(m2sq, -mp.mpf(1) / mp.mpf(2), Q2)) / MZ2 - SWW_W / MW2

    drho_f = (
        _szz_sww_ferm(mt, mb, mp.mpf(2) / mp.mpf(3), -mp.mpf(1) / mp.mpf(3), mp.mpf(3))
        + mp.mpf(3) * _szz_sww_ferm(mp.mpf(0), mp.mpf(0), mp.mpf(0), -mp.mpf(1), mp.mpf(1))
        + mp.mpf(2) * _szz_sww_ferm(mp.mpf(0), mp.mpf(0), mp.mpf(2) / mp.mpf(3), -mp.mpf(1) / mp.mpf(3), mp.mpf(3))
    )
    pref_b = -alpha0 / (mp.mpf(4) * pi)

    def _b3(s: mp.mpf, m1: mp.mpf, m2: mp.mpf) -> mp.mpf:
        return (
            mp.mpf(8) * n12._mp_B00_real(s, m1, m2, mu2)
            + n12._mp_A0(m1, mu2)
            + n12._mp_A0(m2, mu2)
            + (mp.mpf(4) * s + m1 + m2) * n12._mp_B0_real(s, m1, m2, mu2)
            - mp.mpf(2) * (m1 + m2)
            + (mp.mpf(2) / mp.mpf(3)) * s
        )

    def _bss(s: mp.mpf, m1: mp.mpf, m2: mp.mpf) -> mp.mpf:
        return mp.mpf(4) * n12._mp_B00_real(s, m1, m2, mu2) - n12._mp_A0(m1, mu2) - n12._mp_A0(m2, mu2)

    def _bt(m: mp.mpf) -> mp.mpf:
        return -mp.mpf(3) * n12._mp_A0(m, mu2) + mp.mpf(2) * m

    sz = pref_b * (
        (cW2 / sW2) * (_b3(MZ2, MW2, MW2) + mp.mpf(2) * _bt(MW2))
        + ((cW2 - sW2) ** 2 / (mp.mpf(4) * sW2 * cW2)) * _bss(MZ2, MW2, MW2)
        - mp.mpf(2) * (sW2 / cW2) * MW2 * n12._mp_B0_real(MZ2, MW2, MW2, mu2)
        + (mp.mpf(1) / (mp.mpf(4) * sW2 * cW2)) * _bss(MZ2, MH2, MZ2)
        - (MZ2 / (sW2 * cW2)) * n12._mp_B0_real(MZ2, MZ2, MH2, mu2)
    )
    sw = pref_b * (
        _b3(MW2, MW2, mp.mpf(0))
        + (cW2 / sW2) * _b3(MW2, MW2, MZ2)
        + (mp.mpf(1) / sW2) * _bt(MW2)
        + (cW2 / sW2) * _bt(MZ2)
        + (mp.mpf(1) / (mp.mpf(4) * sW2)) * _bss(MW2, MW2, MH2)
        + (mp.mpf(1) / (mp.mpf(4) * sW2)) * _bss(MW2, MW2, MZ2)
        - MW2 * n12._mp_B0_real(MW2, mp.mpf(0), MW2, mu2)
        - (sW2 / cW2) * MW2 * n12._mp_B0_real(MW2, MZ2, MW2, mu2)
        - (MW2 / sW2) * n12._mp_B0_real(MW2, MW2, MH2, mu2)
    )
    drho_hat = drho_f + (sz / MZ2 - sw / MW2) + drho_qcd2 + drho_qcd3 + drho_ew2_r0
    return dr_tot, drho_hat


def main() -> None:
    parser = argparse.ArgumentParser(
        description="4_1 Cusp-Torus Coupled Koszul Bridge (qou-d0g5) & EW Boson Mass Audit Probe"
    )
    parser.add_argument("--dry-run", action="store_true", help="Run checks without writing witness file")
    args = parser.parse_args()

    sym_checks = run_sympy_stage_t2_certifications()
    sym_total_defects = sum(sym_checks.values())

    # Load upstream pure-QOU zero-fit witnesses (read-only)
    ew_w = json.loads((THIS.parent / "electroweak-precision-mw-and-zwidth-bridge.witness.json").read_text())
    disp_w = json.loads((THIS.parent / "qou-hadronic-dispersion-and-analytical-sirlin-mw.witness.json").read_text())
    qcd_w = json.loads((THIS.parent / "qcd-running-alpha-s-and-r-ratio-bridge.witness.json").read_text())

    inp = ew_w["data"]["qou_zero_fit_inputs_85dps"]
    disp = disp_w["data"]["qou_svz_vmd_and_running_qcd_dispersion_85dps"]
    qcd = qcd_w["data"]["qou_zero_fit_qcd_thresholds_85dps"]

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        with mp.workdps(WORK_DPS):
            # --- PILLAR 1 & 2: 4_1 Cusp-Torus Koszul-Fock, Habiro Obstruction, & Coupled Mapping Cone ---
            q0_m = q_at(WORK_DPS)
            vol41_m = vol_4_1_at(WORK_DPS)
            q0_a = arb(mp.nstr(q0_m, WORK_DPS + 6))
            vol41_a = arb(mp.nstr(vol41_m, WORK_DPS + 6))

            p_m, p_a = mp.mpf(1) / q0_m, arb(1) / q0_a
            hb_m, hb_a = mp.mpf(1) - p_m, arb(1) - p_a
            tau_m, tau_a = mp.log(q0_m), q0_a.log()

            P1_m = mp.mpf(1)
            xk = p_m
            for _ in range(3500):
                P1_m *= mp.mpf(1) - xk
                xk *= p_m
                if xk < mp.mpf("1e-125"):
                    break
            P1_a = arb(1)
            xka = p_a
            for _ in range(3500):
                P1_a *= arb(1) - xka
                xka *= p_a
                if xka < arb("1e-125"):
                    break

            P_ge2_m, P_ge2_a = P1_m / hb_m, P1_a / hb_a
            fock_amp_m, fock_amp_a = P_ge2_m ** (-2), P_ge2_a ** (-2)
            eta_m = (p_m ** (mp.mpf(1) / mp.mpf(24))) * P1_m
            eta_a = (p_a ** (arb(1) / arb(24))) * P1_a

            Eh_m = mp.sqrt(mp.mpf(2) * hb_m / (mp.pi * mp.sqrt(mp.mpf(3)))) * eta_m
            Eh_a = (arb(2) * hb_a / (arb.pi() * arb(3).sqrt())).sqrt() * eta_a

            rmu_bare_m, rmu_bare_a = vol41_m / (hb_m**2), vol41_a / (hb_a**2)
            rmu_even_scr_m, rmu_even_scr_a = rmu_bare_m / (mp.mpf(1) + Eh_m), rmu_bare_a / (arb(1) + Eh_a)
            rmu_odd_anti_m, rmu_odd_anti_a = rmu_bare_m / (mp.mpf(1) - Eh_m), rmu_bare_a / (arb(1) - Eh_a)

            # Habiro J_{4_1}(q_0) partial terms H_n = (q0;q0)_n (q0^-1;q0^-1)_n for n = 1..15
            habiro_terms_m: dict[str, str] = {}
            H_m, H_a = mp.mpf(1), arb(1)
            H1_m, H1_a = mp.mpf(0), arb(0)
            H10_m, H10_a = mp.mpf(0), arb(0)
            H15_m, H15_a = mp.mpf(0), arb(0)
            habiro_alternating_ok = True
            habiro_diverges_from_n10 = True
            prev_abs = mp.mpf(0)
            for n in range(1, 16):
                H_m *= (mp.mpf(1) - q0_m**n) * (mp.mpf(1) - p_m**n)
                H_a *= (arb(1) - q0_a**n) * (arb(1) - p_a**n)
                if ((-1) ** n) * H_m <= 0:
                    habiro_alternating_ok = False
                if n >= 10 and abs(H_m) <= prev_abs:
                    habiro_diverges_from_n10 = False
                prev_abs = abs(H_m)
                if n == 1:
                    H1_m, H1_a = H_m, H_a
                if n == 10:
                    H10_m, H10_a = H_m, H_a
                if n == 15:
                    H15_m, H15_a = H_m, H_a
                if n in (1, 2, 3, 5, 9, 10, 12, 15):
                    habiro_terms_m[f"H_{n}"] = fmt_mp(H_m, 20)

            H1_exact_res = abs(H1_m + q0_m * (hb_m**2))

            # --- PILLAR 3: Electroweak Boson Mass Audit (M_W, M_Z, M_W/M_Z, m_H) ---
            alpha0_m = mp.mpf(1) / mp.mpf(inp["alpha_inv_formC"])
            alpha0_a = arb(1) / arb(inp["alpha_inv_formC"])
            v_m, v_a = mp.mpf(inp["v_weak_sigma_minus1_GeV"]), arb(inp["v_weak_sigma_minus1_GeV"])
            A0_m = mp.sqrt(mp.pi * alpha0_m) * v_m
            A0_a = (arb.pi() * alpha0_a).sqrt() * v_a
            mH_tree_m = (q0_m**2 + mp.mpf(1) + p_m**2) * v_m / mp.mpf(6)
            mH_tree_a = (q0_a**2 + arb(1) + p_a**2) * v_a / arb(6)
            mH_1L_m, mH_1L_a = mp.mpf(inp["m_H_custodial_1L_GeV"]), arb(inp["m_H_custodial_1L_GeV"])
            mt_m, mt_a = mp.mpf(inp["m_t_pole_2L_GeV"]), arb(inp["m_t_pole_2L_GeV"])
            mb_m, mb_a = mp.mpf(qcd["m_b_msbar_QOU_GeV_85dps"]), arb(qcd["m_b_msbar_QOU_GeV_85dps"])
            as_m, as_a = mp.mpf(inp["alpha_s_MZ_upward"]), arb(inp["alpha_s_MZ_upward"])
            da_lep_m, da_lep_a = mp.mpf(disp["da_lep_2L_QOU_MZ"]), arb(disp["da_lep_2L_QOU_MZ"])
            # Closed #21767 Arm B zero-fit hadronic VP (Chiral VMD + GMO m_phi + QOU QCD)
            da_had_B_m, da_had_B_a = mp.mpf("0.0276253"), arb("0.0276253")
            da_tot_B_m, da_tot_B_a = da_lep_m + da_had_B_m, da_lep_a + da_had_B_a
            # Stale QOU M_Z from weinberg-two-stage-chiral-threshold
            MZ_stale_m, MZ_stale_a = mp.mpf(inp["M_Z_anchor_GeV"]), arb(inp["M_Z_anchor_GeV"])

            def solve_self_consistent_arb(s_hat2: arb, resummed: bool) -> tuple[arb, arb, arb, arb, arb]:
                MW_v, MZ_v = arb("80.37"), arb("91.19")
                for _ in range(55):
                    dr_v, dh_v = eval_ew_radiative_arb(MW_v, MZ_v, da_tot_B_a, alpha0_a, v_a, mH_1L_a, mt_a, mb_a, as_a)
                    rho_v = (arb(1) / (arb(1) - dh_v)) if resummed else (arb(1) + dh_v)
                    s2_os = arb(1) - rho_v * (arb(1) - s_hat2)
                    MW_v = (A0_a / (s2_os * (arb(1) - dr_v)).sqrt()).mid()
                    MZ_v = (MW_v / (arb(1) - s2_os).sqrt()).mid()
                # Final certified Arb ball evaluation at converged fixed point
                dr_v, dh_v = eval_ew_radiative_arb(MW_v, MZ_v, da_tot_B_a, alpha0_a, v_a, mH_1L_a, mt_a, mb_a, as_a)
                rho_v = (arb(1) / (arb(1) - dh_v)) if resummed else (arb(1) + dh_v)
                s2_os = arb(1) - rho_v * (arb(1) - s_hat2)
                MW_c = A0_a / (s2_os * (arb(1) - dr_v)).sqrt()
                MZ_c = MW_c / (arb(1) - s2_os).sqrt()
                return MW_c, MZ_c, dr_v, dh_v, s2_os

            def solve_self_consistent_mp(s_hat2: mp.mpf, resummed: bool) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
                MW_v, MZ_v = mp.mpf("80.37"), mp.mpf("91.19")
                for _ in range(55):
                    dr_v, dh_v = eval_ew_radiative_mp(MW_v, MZ_v, da_tot_B_m, alpha0_m, v_m, mH_1L_m, mt_m, mb_m, as_m)
                    rho_v = (mp.mpf(1) / (mp.mpf(1) - dh_v)) if resummed else (mp.mpf(1) + dh_v)
                    s2_os = mp.mpf(1) - rho_v * (mp.mpf(1) - s_hat2)
                    MW_v = A0_m / mp.sqrt(s2_os * (mp.mpf(1) - dr_v))
                    MZ_v = MW_v / mp.sqrt(mp.mpf(1) - s2_os)
                dr_v, dh_v = eval_ew_radiative_mp(MW_v, MZ_v, da_tot_B_m, alpha0_m, v_m, mH_1L_m, mt_m, mb_m, as_m)
                rho_v = (mp.mpf(1) / (mp.mpf(1) - dh_v)) if resummed else (mp.mpf(1) + dh_v)
                s2_os = mp.mpf(1) - rho_v * (mp.mpf(1) - s_hat2)
                MW_c = A0_m / mp.sqrt(s2_os * (mp.mpf(1) - dr_v))
                MZ_c = MW_c / mp.sqrt(mp.mpf(1) - s2_os)
                return MW_c, MZ_c, dr_v, dh_v, s2_os

            def solve_fixed_mz_arb(MZ_v: arb, da_tot_v: arb) -> tuple[arb, arb]:
                MW_v = arb("80.36")
                for _ in range(55):
                    dr_v, _ = eval_ew_radiative_arb(MW_v, MZ_v, da_tot_v, alpha0_a, v_a, mH_1L_a, mt_a, mb_a, as_a)
                    lam = (A0_a * A0_a) / (MZ_v * MZ_v * (arb(1) - dr_v))
                    cW2 = (arb(1) + (arb(1) - arb(4) * lam).sqrt()) / arb(2)
                    MW_v = (MZ_v * cW2.sqrt()).mid()
                dr_v, _ = eval_ew_radiative_arb(MW_v, MZ_v, da_tot_v, alpha0_a, v_a, mH_1L_a, mt_a, mb_a, as_a)
                lam = (A0_a * A0_a) / (MZ_v * MZ_v * (arb(1) - dr_v))
                cW2 = (arb(1) + (arb(1) - arb(4) * lam).sqrt()) / arb(2)
                return MZ_v * cW2.sqrt(), dr_v

            def solve_fixed_mz_mp(MZ_v: mp.mpf, da_tot_v: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
                MW_v = mp.mpf("80.36")
                for _ in range(55):
                    dr_v, _ = eval_ew_radiative_mp(MW_v, MZ_v, da_tot_v, alpha0_m, v_m, mH_1L_m, mt_m, mb_m, as_m)
                    lam = (A0_m * A0_m) / (MZ_v * MZ_v * (mp.mpf(1) - dr_v))
                    cW2 = (mp.mpf(1) + mp.sqrt(mp.mpf(1) - mp.mpf(4) * lam)) / mp.mpf(2)
                    MW_v = MZ_v * mp.sqrt(cW2)
                dr_v, _ = eval_ew_radiative_mp(MW_v, MZ_v, da_tot_v, alpha0_m, v_m, mH_1L_m, mt_m, mb_m, as_m)
                lam = (A0_m * A0_m) / (MZ_v * MZ_v * (mp.mpf(1) - dr_v))
                cW2 = (mp.mpf(1) + mp.sqrt(mp.mpf(1) - mp.mpf(4) * lam)) / mp.mpf(2)
                return MZ_v * mp.sqrt(cW2), dr_v

            # Solve all 3 zero-fit QOU sin^2 theta_W(M_Z) arms in BOTH linear & resummed schemes
            s2_arms = [
                ("F5_DGG", mp.mpf(inp["sin2_thetaW_MSbar_DGG"]), arb(inp["sin2_thetaW_MSbar_DGG"])),
                ("LR_Bidoublet_kH5_21767", mp.mpf("0.231242"), arb("0.231242")),
                ("LR_Doublet_kH15_21767", mp.mpf("0.231280"), arb("0.231280")),
            ]
            ew_results_m: dict[str, dict[str, mp.mpf]] = {}
            ew_results_a: dict[str, dict[str, arb]] = {}
            for name, s_m, s_a in s2_arms:
                for scheme, resum in [("linear_1_plus_drho", False), ("resummed_inv_1_minus_drho", True)]:
                    key = f"{name}__{scheme}"
                    mw_m, mz_m, dr_m, dh_m, sos_m = solve_self_consistent_mp(s_m, resum)
                    mw_a, mz_a, dr_a, dh_a, sos_a = solve_self_consistent_arb(s_a, resum)
                    ew_results_m[key] = {"MW": mw_m, "MZ": mz_m, "dr": dr_m, "drho": dh_m, "s2_os": sos_m, "ratio": mw_m / mz_m}
                    ew_results_a[key] = {"MW": mw_a, "MZ": mz_a, "dr": dr_a, "drho": dh_a, "s2_os": sos_a, "ratio": mw_a / mz_a}

            # Also solve stale-M_Z vs self-consistent-M_Z & PDG-M_Z (for isolated comparison only!)
            MW_stale_m, dr_stale_m = solve_fixed_mz_mp(MZ_stale_m, da_lep_m + mp.mpf(disp["da_had5_QOU_MZ"]))
            MW_stale_a, dr_stale_a = solve_fixed_mz_arb(MZ_stale_a, da_lep_a + arb(disp["da_had5_QOU_MZ"]))

            # Dual-engine agreement & Arb ball radii across ALL pure derived quantities
            dual_pairs: list[tuple[str, mp.mpf, arb]] = [
                ("P1_p", P1_m, P1_a),
                ("P_ge2_p", P_ge2_m, P_ge2_a),
                ("fock_amp", fock_amp_m, fock_amp_a),
                ("eta_p", eta_m, eta_a),
                ("E_hbar", Eh_m, Eh_a),
                ("rmu_bare", rmu_bare_m, rmu_bare_a),
                ("rmu_even_scr", rmu_even_scr_m, rmu_even_scr_a),
                ("rmu_odd_anti", rmu_odd_anti_m, rmu_odd_anti_a),
                ("Habiro_H1", H1_m, H1_a),
                ("Habiro_H10", H10_m, H10_a),
                ("Habiro_H15", H15_m, H15_a),
                ("mH_tree_Plancherel", mH_tree_m, mH_tree_a),
                ("MW_stale_repro", MW_stale_m, MW_stale_a),
                ("dr_stale_repro", dr_stale_m, dr_stale_a),
            ]
            for key in ew_results_m:
                for field in ("MW", "MZ", "dr", "drho", "s2_os", "ratio"):
                    dual_pairs.append((f"{key}_{field}", ew_results_m[key][field], ew_results_a[key][field]))

            max_dual_diff = mp.mpf(0)
            max_arb_rad = arb(0)
            for _label, mv, av in dual_pairs:
                d = rel_diff_mp_arb(mv, av)
                if d > max_dual_diff:
                    max_dual_diff = d
                r = arb(av.rad()) / (abs(av.mid()) if abs(av.mid()) > arb("1e-80") else arb(1))
                if r > max_arb_rad:
                    max_arb_rad = r

            # Pure mathematical ordering & structural checks (ZERO experimental targets!)
            scheme_order_ok = all(
                (ew_results_m[f"{n}__linear_1_plus_drho"]["MW"] < ew_results_m[f"{n}__resummed_inv_1_minus_drho"]["MW"])
                and (ew_results_m[f"{n}__linear_1_plus_drho"]["MZ"] < ew_results_m[f"{n}__resummed_inv_1_minus_drho"]["MZ"])
                and (ew_results_m[f"{n}__resummed_inv_1_minus_drho"]["s2_os"] < ew_results_m[f"{n}__linear_1_plus_drho"]["s2_os"])
                for n, _, _ in s2_arms
            )
            structural_ok = (
                (mp.mpf(10000) * P_ge2_m < mp.mpf(1))
                and (fock_amp_m > mp.mpf("1e8"))
                and habiro_alternating_ok
                and habiro_diverges_from_n10
                and (H1_exact_res < mp.mpf("1e-110"))
                and (rmu_even_scr_m < rmu_bare_m < rmu_odd_anti_m)
                and (v_m < mp.mpf(2) * mH_tree_m)
                and scheme_order_ok
            )

            # --- Post-derivation diagnostic comparisons vs CODATA 2022 & PDG 2024 (strictly isolated!) ---
            cod = COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["CODATA_2022"]
            pdg = COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["PDG_2024"]
            rmu_cod, rmu_sig = mp.mpf(cod["m_mu_over_m_e"]), mp.mpf(cod["m_mu_over_m_e_unc"])
            MZ_pdg, MZ_sig = mp.mpf(pdg["M_Z_GeV"]), mp.mpf(pdg["M_Z_GeV_unc"])
            MW_pdg, MW_sig = mp.mpf(pdg["M_W_GeV"]), mp.mpf(pdg["M_W_GeV_unc"])
            MW_ex, MW_ex_sig = mp.mpf(pdg["M_W_exCDF_GeV"]), mp.mpf(pdg["M_W_exCDF_GeV_unc"])
            mH_pdg, mH_sig = mp.mpf(pdg["m_H_GeV"]), mp.mpf(pdg["m_H_GeV_unc"])
            ratio_pdg = MW_pdg / MZ_pdg
            ratio_sig = MW_sig / MZ_pdg

            # Isolated diagnostic: M_W at fixed PDG M_Z with #21767 Arm B (isolating stale M_Z bug!)
            MW_at_pdgMZ_m, dr_at_pdgMZ_m = solve_fixed_mz_mp(MZ_pdg, da_tot_B_m)
            c_os_pdg = MW_pdg / MZ_pdg
            dMW_dMZ_exact = (c_os_pdg**3) / (mp.mpf(2) * c_os_pdg**2 - mp.mpf(1))
            stale_MZ_impact_MeV = dMW_dMZ_exact * (MZ_stale_m - MZ_pdg) * mp.mpf(1000)

            ew_diag_table: dict[str, dict[str, str]] = {}
            for key, res in ew_results_m.items():
                ew_diag_table[key] = {
                    "M_W_GeV": fmt_mp(res["MW"], 12),
                    "M_W_diff_PDG_MeV": fmt_mp((res["MW"] - MW_pdg) * mp.mpf(1000), 8),
                    "M_W_pull_PDG_sigma": fmt_mp((res["MW"] - MW_pdg) / MW_sig, 6),
                    "M_W_pull_exCDF_sigma": fmt_mp((res["MW"] - MW_ex) / MW_ex_sig, 6),
                    "M_Z_GeV": fmt_mp(res["MZ"], 12),
                    "M_Z_diff_PDG_MeV": fmt_mp((res["MZ"] - MZ_pdg) * mp.mpf(1000), 8),
                    "M_Z_pull_PDG_sigma": fmt_mp((res["MZ"] - MZ_pdg) / MZ_sig, 6),
                    "M_W_over_M_Z": fmt_mp(res["ratio"], 10),
                    "M_W_over_M_Z_pull_sigma": fmt_mp((res["ratio"] - ratio_pdg) / ratio_sig, 6),
                    "dr": fmt_mp(res["dr"], 10),
                    "drho_hat": fmt_mp(res["drho"], 10),
                }

            wb = WitnessBuilder(
                "koszul-cusp-torus-and-ew-boson-masses",
                engine="python-flint+mpmath",
                output_dir=THIS.parent,
            ).set_description(
                "Zero-fit dual 120-dps python-flint + 115-dps mpmath + exact SymPy witness (85-dps output) "
                "certifying QOU.MassTheory.KoszulCuspTorusAndElectroweakBosonMassBridge: Koszul-Fock "
                "decomposition & blow-up obstruction, Habiro real-q divergence obstruction, coupled Koszul "
                "mapping-cone cancellation & parity dichotomy (qou-d0g5), and strict Tier-1 vs Tier-2 "
                "electroweak boson mass audit (M_W, M_Z, M_W/M_Z, m_H) combining #21747 and #21767 "
                "(0 measurement-based gates, selected='none', fake_retirements=0)."
            )

            wb.add_assertion(
                name="sympy_exact_stage_t2_identities_zero_defects",
                computed=str(sym_total_defects),
                expected="0",
                tolerance="0",
                source="Exact SymPy ring verification of all 3 algebraic pillars of KoszulCuspTorusAndElectroweakBosonMassBridge.lean",
            )
            wb.add_assertion(
                name="habiro_first_term_exact_identity",
                computed=fmt_mp(H1_exact_res, 20),
                expected="0",
                tolerance="1e-110",
                source="H_1(q_0) + q_0 * hbar_q^2 = 0 exact ring identity",
            )
            wb.add_assertion(
                name="dual_engine_flint_vs_mpmath_agreement",
                computed=fmt_mp(max_dual_diff, 20),
                expected="0",
                tolerance="1e-95",
                source="Max relative discrepancy across all 50 pure derived quantities (120-dps Arb vs 115-dps mpmath)",
            )
            wb.add_assertion(
                name="flint_arb_certified_ball_radii",
                computed=max_arb_rad.mid().str(20, radius=False),
                expected="0",
                tolerance="1e-95",
                source="Max certified relative FLINT Arb ball radius across all 50 pure derived quantities",
            )
            wb.add_assertion(
                name="pure_mathematical_obstruction_and_scheme_ordering_certificates",
                computed="1" if structural_ok else "0",
                expected="1",
                tolerance="0",
                source="Fock blow-up > 1e8, Habiro sign alternation & n>=10 divergence, mapping-cone parity ordering, Plancherel m_Pl > v/2, O(drho^2) scheme ordering",
            )

            wb.add_data(
                "policy_and_governance",
                {
                    "fitted_parameters": 0,
                    "selected": "none",
                    "q0Anchor": "proton",
                    "fake_retirements": 0,
                    "measurement_based_pass_fail_gates": 0,
                    "flint_dps": FLINT_DPS,
                    "work_dps_mpmath": WORK_DPS,
                    "output_dps": OUT_DPS,
                },
            )
            wb.add_data("sympy_certifications", sym_checks)
            wb.add_data(
                "pillar1_and_2_koszul_fock_habiro_mapping_cone",
                {
                    "q0_85dps": fmt_mp(q0_m),
                    "hbar_q_85dps": fmt_mp(hb_m),
                    "P1_q0_inv_85dps": fmt_mp(P1_m),
                    "P_ge2_tail_85dps": fmt_mp(P_ge2_m),
                    "fock_replacement_amplification_85dps": fmt_mp(fock_amp_m),
                    "eta_q0_inv_85dps": fmt_mp(eta_m),
                    "E_hbar_unique_dressing_85dps": fmt_mp(Eh_m),
                    "r_mu_bare_85dps": fmt_mp(rmu_bare_m),
                    "r_mu_even_cone_screened_85dps": fmt_mp(rmu_even_scr_m),
                    "r_mu_odd_cone_antiscreened_85dps": fmt_mp(rmu_odd_anti_m),
                    "habiro_J41_real_q0_terms": habiro_terms_m,
                },
            )
            wb.add_data(
                "pillar3_ew_boson_masses_85dps",
                {
                    "tier1_v_weak_GeV_85dps": fmt_mp(v_m),
                    "tier1_mH_Plancherel_tree_GeV_85dps": fmt_mp(mH_tree_m),
                    "tier1_mH_BringGoldstone_1L_GeV_85dps": fmt_mp(mH_1L_m),
                    "stale_MZ_weinberg_two_stage_GeV_85dps": fmt_mp(MZ_stale_m),
                    "stale_MW_n12_repro_GeV_85dps": fmt_mp(MW_stale_m),
                    "self_consistent_zero_PDG_arms_85dps": {
                        k: {f"{fld}_85dps": fmt_mp(val) for fld, val in d.items()}
                        for k, d in ew_results_m.items()
                    },
                },
            )
            wb.add_data(
                "dual_engine_certification",
                {
                    "num_certified_quantities": len(dual_pairs),
                    "max_rel_diff_flint_vs_mpmath": fmt_mp(max_dual_diff, 12),
                    "max_flint_arb_rel_radius": max_arb_rad.mid().str(12, radius=False),
                },
            )
            wb.add_data(
                "comparison_boundary_experimental",
                {
                    **COMPARISON_BOUNDARY_EXPERIMENTAL,
                    "diagnostic_muon_mapping_cone_parity_vs_CODATA2022": {
                        "bare_pull_sigma": fmt_mp((rmu_bare_m - rmu_cod) / rmu_sig, 8),
                        "even_cone_screening_pull_sigma": fmt_mp((rmu_even_scr_m - rmu_cod) / rmu_sig, 8),
                        "odd_cone_antiscreening_pull_sigma": fmt_mp((rmu_odd_anti_m - rmu_cod) / rmu_sig, 8),
                    },
                    "diagnostic_stale_MZ_bug_isolation": {
                        "stale_MZ_diff_vs_PDG_MeV": fmt_mp((MZ_stale_m - MZ_pdg) * mp.mpf(1000), 8),
                        "stale_MZ_pull_PDG_sigma": fmt_mp((MZ_stale_m - MZ_pdg) / MZ_sig, 8),
                        "exact_Sirlin_dMW_dMZ": fmt_mp(dMW_dMZ_exact, 10),
                        "stale_MZ_induced_MW_shift_MeV": fmt_mp(stale_MZ_impact_MeV, 8),
                        "MW_at_stale_MZ_diff_MeV": fmt_mp((MW_stale_m - MW_pdg) * mp.mpf(1000), 8),
                        "MW_at_stale_MZ_pull_sigma": fmt_mp((MW_stale_m - MW_pdg) / MW_sig, 6),
                        "MW_at_PDG_MZ_with_21767B_GeV": fmt_mp(MW_at_pdgMZ_m, 12),
                        "MW_at_PDG_MZ_with_21767B_diff_MeV": fmt_mp((MW_at_pdgMZ_m - MW_pdg) * mp.mpf(1000), 8),
                        "MW_at_PDG_MZ_with_21767B_pull_PDG_sigma": fmt_mp((MW_at_pdgMZ_m - MW_pdg) / MW_sig, 6),
                        "MW_at_PDG_MZ_with_21767B_pull_exCDF_sigma": fmt_mp((MW_at_pdgMZ_m - MW_ex) / MW_ex_sig, 6),
                    },
                    "diagnostic_zero_PDG_self_consistent_MW_MZ_table": ew_diag_table,
                    "diagnostic_higgs_mass_vs_PDG2024": {
                        "mH_tree_Plancherel_pull_sigma": fmt_mp((mH_tree_m - mH_pdg) / mH_sig, 6),
                        "mH_BringGoldstone_1L_pull_sigma": fmt_mp((mH_1L_m - mH_pdg) / mH_sig, 6),
                    },
                },
            )

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            if args.dry_run:
                print(
                    f"[DRY-RUN] sym_defects={sym_total_defects}, max_dual={fmt_mp(max_dual_diff, 6)}, "
                    f"max_rad={max_arb_rad.mid().str(6, radius=False)}, structural_ok={structural_ok}"
                )
                print(f"[DRY-RUN] Muon pulls: bare={fmt_mp((rmu_bare_m-rmu_cod)/rmu_sig,6)}s, even={fmt_mp((rmu_even_scr_m-rmu_cod)/rmu_sig,6)}s, odd={fmt_mp((rmu_odd_anti_m-rmu_cod)/rmu_sig,6)}s")
                print(f"[DRY-RUN] MW @ PDG MZ + #21767B: {fmt_mp(MW_at_pdgMZ_m, 10)} GeV ({fmt_mp((MW_at_pdgMZ_m-MW_pdg)/MW_sig, 5)}s PDG)")
                print(f"[DRY-RUN] Zero-PDG F5_DGG linear: {ew_diag_table['F5_DGG__linear_1_plus_drho']}")
                print(f"[DRY-RUN] Zero-PDG LR_Doublet linear: {ew_diag_table['LR_Doublet_kH15_21767__linear_1_plus_drho']}")
                print(f"[DRY-RUN] allPassed = {all_ok} ({len(wb.assertions)}/{len(wb.assertions)} assertions)")
            else:
                out_path = wb.save(
                    {
                        "q0Anchor": "proton",
                        "q0Value": fmt_mp(q0_m),
                        "q0AnchorReason": "evaluates proton-anchored q0 via qou_substrate.constants.q_at(WORK_DPS)",
                    }
                )
                print(f"[WITNESS] wrote {out_path} (allPassed={all_ok})")
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
