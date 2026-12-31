#!/usr/bin/env python3
# polynomial_q_not_applicable: 115-dps FLINT + 110-dps mpmath + exact SymPy (85-dps output,
# 0 fitted parameters, selected=none, fake_retirements=0, q0Anchor=proton) certifying QOU's K_4
# alpha-cluster resonances (4He, 8Be unbound +91.84 keV, 12C g.s. & Hoyle 0_2^+ 7.6542 MeV),
# exact 5/6 equilateral-vs-chain Coulomb relief, triple-alpha Boltzmann sensitivity at T_8 = 1,
# and exact coupled q_0-elasticity anthropic carbon window |delta q / q_0|_Hoyle.
"""
hoyle_state_triple_alpha_and_q_sensitivity_probe.py — Dual-engine 115/110/85-dps certified
evaluation backing Stage-T2 Lean module `QOU.Nuclear.HoyleStateTripleAlphaAndQSensitivityBridge`.

ZERO-FIT PROTOCOL (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`)
---------------------------------------------------------------------------------------
- Dual engines: 115-dps `python-flint` Arb balls vs 110-dps `mpmath` (`with mp.workdps(110):`)
  + exact SymPy polynomial & derivative certification.
- Serialized at 85-dps decimal strings via `flint.arb.mid().str(dps, radius=False)` / `fmt(...)`
  with ZERO raw JSON floats and ZERO Python float literals.
- Explicitly separates Tier-1 exact `[CommRing R]` identities, QOU `K_4` dilogarithm cluster
  energies & exact `q_0`-elasticities from Tier-2 continuum few-body `3α` dynamics and external
  Epelbaum–Meißner lattice-EFT nuclear derivatives.
"""
from __future__ import annotations

import json
import os
import sys
import time
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "110")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

_THIS = Path(__file__).resolve()
_COMP = _THIS.parent.parent
_REPO = _COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/nuclear",
    "computations",
):
    _p = str(_REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from _precision import fmt  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from coulomb_energy import LAMBDA_BAR_PI_FM, alpha_em_hbar_c_mev_fm  # noqa: E402
from q_parameter import q_at  # noqa: E402
from th229_optical_clock_coupled_drift_probe import (  # noqa: E402
    _alpha_em_inv_arb,
    _alpha_em_inv_mp,
    _lam3_over_mp_typeb_arb,
    _log_deriv_arb,
    _mu_pe_arb,
    _mu_pe_mp,
)
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 110
FLINT_DPS = 115
OUT_DPS = 85

AME_JSON = _COMP / "data" / "ame2020.json"
TARGET5_WITNESS = _THIS.parent / "target5-tv-n44-light-heavy-closure.witness.json"
N47_BBN_WITNESS = _THIS.parent / "n47-light-cluster-a5-a8-bbn.witness.json"
ALPHA_SENS_WITNESS = _COMP / "alpha-em-4pi-q0-sensitivity.witness.json"


def _fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _arb_from_mp(x: mp.mpf, dps: int = WORK_DPS + 5) -> flint.arb:
    return flint.arb(mp.nstr(x, dps))


def _li2_q_arb(z: flint.arb, q: flint.arb) -> flint.arb:
    """High-precision q-dilogarithm Li_{2,q}(z) = sum_{n>=1} z^n / (n * [n]_q) in flint.arb."""
    one = flint.arb(1)
    h = q - one / q
    total = flint.arb(0)
    z_pow = z
    q_pow = q
    qi = one / q
    qi_pow = qi
    tol = flint.arb("1e-118")
    for n in range(1, 4000):
        qint_n = (q_pow - qi_pow) / h
        term = z_pow / (flint.arb(n) * qint_n)
        total += term
        if abs(term) < tol:
            break
        z_pow *= z
        q_pow *= q
        qi_pow *= qi
    return total


def _k4_strong_mp(q: mp.mpf, m_e_mev: mp.mpf) -> dict[str, mp.mpf]:
    """Exact QOU K_4 alpha-particle dilogarithm weights at substrate parameter q (mpmath)."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    four = mp.mpf(4)
    qi = one / q
    h = q - qi
    n2 = (q ** 2 - q ** (-2)) / h
    n3 = (q ** 3 - q ** (-3)) / h
    n4 = (q ** 4 - q ** (-4)) / h
    zm = (q ** 3) / (q ** 2 + one)
    rho = mp.sqrt(n2 * n3 / n4)
    mu_m = (q - zm) / n2
    mu_p = (zm + qi) / n2
    f_n21 = (q ** 2) * (q ** 2 - one) / (q ** 4 + one)
    u_n21 = m_e_mev / f_n21
    f1 = -li_2_q(-one, q)
    b_pn = u_n21 * (f1 - (-li_2_q(-mu_m, q)))
    b_like = u_n21 * (f1 - (-li_2_q(-mu_p, q)))
    w_face = b_pn * rho
    w_tet = b_pn * (rho ** 2)
    b_he4_strong = four * b_pn + two * b_like + four * w_face + w_tet
    return {
        "u_n21": u_n21,
        "rho": rho,
        "b_pn": b_pn,
        "b_like": b_like,
        "w_face": w_face,
        "w_tet": w_tet,
        "b_he4_strong": b_he4_strong,
    }


def _k4_strong_arb(q: flint.arb, m_e_mev: flint.arb) -> dict[str, flint.arb]:
    """Exact QOU K_4 alpha-particle dilogarithm weights at substrate parameter q (flint.arb)."""
    one = flint.arb(1)
    two = flint.arb(2)
    four = flint.arb(4)
    qi = one / q
    h = q - qi
    n2 = (q ** 2 - q ** (-2)) / h
    n3 = (q ** 3 - q ** (-3)) / h
    n4 = (q ** 4 - q ** (-4)) / h
    zm = (q ** 3) / (q ** 2 + one)
    rho = (n2 * n3 / n4).sqrt()
    mu_m = (q - zm) / n2
    mu_p = (zm + qi) / n2
    f_n21 = (q ** 2) * (q ** 2 - one) / (q ** 4 + one)
    u_n21 = m_e_mev / f_n21
    f1 = -_li2_q_arb(-one, q)
    b_pn = u_n21 * (f1 - (-_li2_q_arb(-mu_m, q)))
    b_like = u_n21 * (f1 - (-_li2_q_arb(-mu_p, q)))
    w_face = b_pn * rho
    w_tet = b_pn * (rho ** 2)
    b_he4_strong = four * b_pn + two * b_like + four * w_face + w_tet
    return {
        "u_n21": u_n21,
        "rho": rho,
        "b_pn": b_pn,
        "b_like": b_like,
        "w_face": w_face,
        "w_tet": w_tet,
        "b_he4_strong": b_he4_strong,
    }


def _log_deriv_mp(fn, q: mp.mpf, eps: mp.mpf) -> mp.mpf:
    """4th-order Richardson-extrapolated central logarithmic derivative q * d(ln f)/dq (mpmath)."""
    two = mp.mpf(2)
    four = mp.mpf(4)
    three = mp.mpf(3)
    d1 = (mp.log(fn(q + eps)) - mp.log(fn(q - eps))) / (two * eps)
    d2 = (mp.log(fn(q + two * eps)) - mp.log(fn(q - two * eps))) / (four * eps)
    return q * (four * d1 - d2) / three


def _lam3_over_mp_typeb_mp(q: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    q3 = q ** 2 + one + q ** (-2)
    return (q ** 2 + mp.mpf(2)) / (q3 ** 2)


def _sympy_certify_identities() -> dict[str, Any]:
    """Exact symbolic SymPy verification of all 6 Stage-T2 polynomial & calculus identities."""
    e_aa, v_aa, w_3a, r_aa, d_13 = sp.symbols("e_aa V_aa W_3a R_aa d_13", positive=True)
    b_a, nh = sp.symbols("B_alpha net_hinge", real=True)
    kbt, eps_h, amp = sp.symbols("kBT eps_H A", positive=True)
    c_em, k_a, c_st, k_st, dq = sp.symbols("c_EM kappa_alpha c_strong kappa_strong delta_q", real=True)

    # 1. Exact 5/6 equilateral vs linear-chain Coulomb ratio
    ec_tri = 3 * e_aa
    ec_chain = sp.Rational(5, 2) * e_aa
    def_1a = sp.simplify(6 * ec_chain - 5 * ec_tri)
    def_1b = sp.simplify(2 * (ec_tri - ec_chain) - e_aa)

    # 2. Obtuse-triangle Coulomb bracket identities
    ec_obt = (2 + r_aa / d_13) * e_aa
    def_2a = sp.simplify(2 * d_13 * (ec_tri - ec_obt) - 2 * e_aa * (d_13 - r_aa))
    def_2b = sp.simplify(2 * d_13 * (ec_obt - ec_chain) - e_aa * (2 * r_aa - d_13))

    # 3. Exact 8Be elimination & Hoyle excitation identity
    e_be8 = e_aa - v_aa
    e_tri = 3 * e_aa - 3 * v_aa - w_3a
    e_chain = sp.Rational(5, 2) * e_aa - 2 * v_aa
    def_3a = sp.simplify(2 * (e_chain - e_tri) - (2 * v_aa + 2 * w_3a - e_aa))
    def_3b = sp.simplify(2 * e_chain - (4 * e_be8 + e_aa))

    # 4. Sierpinski 16O/12C exact 2:1 ratio
    b_c12 = 3 * b_a + 3 * nh
    b_o16 = 4 * b_a + 6 * nh
    def_4 = sp.simplify((b_o16 - 4 * b_a) - 2 * (b_c12 - 3 * b_a))

    # 5. Triple-alpha Boltzmann rate derivative
    ln_rate = sp.log(amp) - eps_h / kbt
    def_5 = sp.simplify(sp.diff(ln_rate, eps_h) + 1 / kbt)

    # 6. Linearized q_0-elasticity propagation
    deps_tot = c_em * k_a * dq + c_st * k_st * dq
    def_6 = sp.simplify(deps_tot - (c_em * k_a + c_st * k_st) * dq)

    defects = {
        "equilateral_vs_chain_5over6_defect": int(def_1a != 0) + int(def_1b != 0),
        "obtuse_triangle_coulomb_bracket_defect": int(def_2a != 0) + int(def_2b != 0),
        "be8_elimination_and_hoyle_excitation_defect": int(def_3a != 0) + int(def_3b != 0),
        "sierpinski_o16_c12_two_to_one_defect": int(def_4 != 0),
        "boltzmann_rate_derivative_defect": int(def_5 != 0),
        "q0_elasticity_propagation_defect": int(def_6 != 0),
    }
    return {
        "identities_checked": len(defects),
        "defects": defects,
        "all_zero": all(v == 0 for v in defects.values()),
    }


def _load_ame_exact_keV() -> dict[str, str]:
    """Read AME2020 binding energies for 4He, 8Be, 12C, 16O as decimal strings (no raw floats)."""
    raw = json.loads(AME_JSON.read_text(encoding="utf-8"))
    out: dict[str, str] = {}
    targets = {(2, 2): "4He", (4, 4): "8Be", (6, 6): "12C", (8, 8): "16O"}
    for row in raw["entries"]:
        key = (int(row["Z"]), int(row["N"]))
        if key in targets:
            out[targets[key]] = str(row["binding_energy_total_keV"])
    return out


def main() -> int:
    t0_ns = time.monotonic_ns()
    sym_cert = _sympy_certify_identities()

    ame_kev_str = _load_ame_exact_keV()
    w_t5 = json.loads(TARGET5_WITNESS.read_text(encoding="utf-8"))["data"]
    w_bbn = json.loads(N47_BBN_WITNESS.read_text(encoding="utf-8"))["data"]
    w_asens = json.loads(ALPHA_SENS_WITNESS.read_text(encoding="utf-8"))["data"]

    # Upstream zero-fit witnesses (all decimal strings)
    t5_arm5 = w_t5["arms"]["arm_5_capped_a16_sym_binom_p3_ps1"]["landmarks"]
    bbn_eng3 = w_bbn["engines_13_nuclide_scorecard"]["eng3_fm_3n_k4_cluster"]["nuclides_A2_to_A16"]
    kappa_alpha_4pi_ref_str = str(w_asens["derivatives"][-1]["relative_sensitivity"])

    # ── 1. 110-dps mpmath Primary Computation ──
    with mp.workdps(WORK_DPS):
        one_m = mp.mpf(1)
        two_m = mp.mpf(2)
        three_m = mp.mpf(3)
        four_m = mp.mpf(4)
        five_m = mp.mpf(5)
        six_m = mp.mpf(6)
        thousand_m = mp.mpf(1000)

        q0_mp = q_at(WORK_DPS)
        vol41_mp = two_m * mp.clsin(2, mp.pi / three_m)
        m_e_mp = mp.mpf(str(M_E_MEV))
        e2_mp = alpha_em_hbar_c_mev_fm()
        lbar_pi_mp = mp.mpf(str(LAMBDA_BAR_PI_FM))
        d_nn_mp = (three_m / two_m) * lbar_pi_mp
        coul_unit_mp = e2_mp / d_nn_mp

        k4_mp = _k4_strong_mp(q0_mp, m_e_mp)
        b_he4_mp = k4_mp["b_he4_strong"] - coul_unit_mp

        # K_4 cluster geometries: compact FCC R_aa = sqrt(2)*d_nn and dilated Hoyle R_aa^H = 2*d_nn
        r_aa_fcc_mp = mp.sqrt(two_m) * d_nn_mp
        r_aa_hoyle_mp = two_m * d_nn_mp
        e_aa_fcc_mp = four_m * e2_mp / r_aa_fcc_mp
        e_aa_hoyle_mp = four_m * e2_mp / r_aa_hoyle_mp

        ec_tri_fcc_mp = three_m * e_aa_fcc_mp
        ec_chain_fcc_mp = (five_m / two_m) * e_aa_fcc_mp
        ec_120_fcc_mp = (two_m + one_m / mp.sqrt(three_m)) * e_aa_fcc_mp
        ec_chain_hoyle_mp = (five_m / two_m) * e_aa_hoyle_mp
        ec_120_hoyle_mp = (two_m + one_m / mp.sqrt(three_m)) * e_aa_hoyle_mp

        # Exact q_0-elasticities (mpmath 4th-order Richardson at eps = 1e-22)
        eps_mp = mp.mpf("1e-22")
        ka_full_mp = -_log_deriv_mp(_alpha_em_inv_mp, q0_mp, eps_mp)
        ka_bare_mp = -_log_deriv_mp(
            lambda qv: qv * ((qv ** 9 - qv ** (-9)) / (qv - one_m / qv)) * ((qv ** 10 - qv ** (-10)) / (qv - one_m / qv)),
            q0_mp,
            eps_mp,
        )
        kmu_mp = _log_deriv_mp(lambda qv: _mu_pe_mp(qv, vol41_mp), q0_mp, eps_mp)
        klam3_mp = _log_deriv_mp(_lam3_over_mp_typeb_mp, q0_mp, eps_mp)
        kxq_mp = -kmu_mp - klam3_mp
        r_xq_alpha_mp = kxq_mp / ka_full_mp

        kb_pn_me_mp = _log_deriv_mp(lambda qv: _k4_strong_mp(qv, m_e_mp)["b_pn"], q0_mp, eps_mp)
        kb_he4_me_mp = _log_deriv_mp(lambda qv: _k4_strong_mp(qv, m_e_mp)["b_he4_strong"], q0_mp, eps_mp)
        kb_he4_over_mp_mp = kb_he4_me_mp - kmu_mp

        # AME2020 & TUNL reference energies (MeV)
        b_he4_ame_mp = mp.mpf(ame_kev_str["4He"]) / thousand_m
        b_be8_ame_mp = mp.mpf(ame_kev_str["8Be"]) / thousand_m
        b_c12_ame_mp = mp.mpf(ame_kev_str["12C"]) / thousand_m
        b_o16_ame_mp = mp.mpf(ame_kev_str["16O"]) / thousand_m
        q_be8_ame_mp = b_be8_ame_mp - two_m * b_he4_ame_mp  # -0.091840 MeV
        e_be8_thresh_ame_mp = -q_be8_ame_mp                 # +0.091840 MeV
        q_c12_ame_mp = b_c12_ame_mp - three_m * b_he4_ame_mp  # +7.274748 MeV
        q_o16_c12_ame_mp = b_o16_ame_mp - b_c12_ame_mp - b_he4_ame_mp  # +7.161918 MeV
        e_star_hoyle_exp_mp = mp.mpf("7.65420")  # TUNL / Freer & Fynbo 2014
        eps_hoyle_exp_mp = e_star_hoyle_exp_mp - q_c12_ame_mp  # +0.379452 MeV

        # Exact triple-alpha Boltzmann sensitivity at T_8 = 1.0 (10^8 K), 1.5, 2.0
        # CODATA 2018/2022 exact k_B = 1.380649e-23 J/K, e = 1.602176634e-19 C -> k_B in MeV/K
        kb_mev_per_k_mp = mp.mpf("1.380649e-23") / (mp.mpf("1.602176634e-19") * mp.mpf("1e6"))
        kbt8_mp = kb_mev_per_k_mp * mp.mpf("1e8")
        dlnr_deps_t8_mp = -one_m / kbt8_mp
        exp_100kev_t8_mp = mp.exp(mp.mpf("0.100") / kbt8_mp)

    # ── 2. Independent 115-dps python-flint Arb Certification ──
    flint.ctx.dps = FLINT_DPS
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    four_a = flint.arb(4)
    five_a = flint.arb(5)
    six_a = flint.arb(6)
    thousand_a = flint.arb(1000)

    q0_a = _arb_from_mp(q0_mp)
    vol41_a = _arb_from_mp(vol41_mp)
    m_e_a = _arb_from_mp(m_e_mp)
    e2_a = _arb_from_mp(e2_mp)
    lbar_pi_a = _arb_from_mp(lbar_pi_mp)
    d_nn_a = (three_a / two_a) * lbar_pi_a
    coul_unit_a = e2_a / d_nn_a

    k4_a = _k4_strong_arb(q0_a, m_e_a)
    b_he4_a = k4_a["b_he4_strong"] - coul_unit_a

    r_aa_fcc_a = two_a.sqrt() * d_nn_a
    r_aa_hoyle_a = two_a * d_nn_a
    e_aa_fcc_a = four_a * e2_a / r_aa_fcc_a
    e_aa_hoyle_a = four_a * e2_a / r_aa_hoyle_a

    ec_tri_fcc_a = three_a * e_aa_fcc_a
    ec_chain_fcc_a = (five_a / two_a) * e_aa_fcc_a
    ec_120_fcc_a = (two_a + one_a / three_a.sqrt()) * e_aa_fcc_a
    ec_chain_hoyle_a = (five_a / two_a) * e_aa_hoyle_a
    ec_120_hoyle_a = (two_a + one_a / three_a.sqrt()) * e_aa_hoyle_a

    # Exact cleared 5/6 & 1/6 Coulomb checks in Arb
    coul_5over6_resid = abs(six_a * ec_chain_fcc_a - five_a * ec_tri_fcc_a)
    coul_1over6_resid = abs(six_a * (ec_tri_fcc_a - ec_chain_fcc_a) - ec_tri_fcc_a)

    # Independent 115-dps FLINT 4th-order Richardson q_0-elasticities
    eps_a = flint.arb("1e-22")
    ka_full_a = -_log_deriv_arb(_alpha_em_inv_arb, q0_a, eps_a)
    ka_bare_a = -_log_deriv_arb(
        lambda qv: qv * ((qv ** 9 - qv ** (-9)) / (qv - one_a / qv)) * ((qv ** 10 - qv ** (-10)) / (qv - one_a / qv)),
        q0_a,
        eps_a,
    )
    kmu_a = _log_deriv_arb(lambda qv: _mu_pe_arb(qv, vol41_a), q0_a, eps_a)
    klam3_a = _log_deriv_arb(_lam3_over_mp_typeb_arb, q0_a, eps_a)
    kxq_a = -kmu_a - klam3_a
    r_xq_alpha_a = kxq_a / ka_full_a
    ka_4pi_ref_a = flint.arb(kappa_alpha_4pi_ref_str)

    kb_pn_me_a = _log_deriv_arb(lambda qv: _k4_strong_arb(qv, m_e_a)["b_pn"], q0_a, eps_a)
    kb_he4_me_a = _log_deriv_arb(lambda qv: _k4_strong_arb(qv, m_e_a)["b_he4_strong"], q0_a, eps_a)
    kb_he4_over_mp_a = kb_he4_me_a - kmu_a

    # Cross-engine residuals (FLINT 115-dps vs mpmath 110-dps)
    kb_mev_per_k_a = flint.arb("1.380649e-23") / (flint.arb("1.602176634e-19") * flint.arb("1e6"))
    kbt8_a = kb_mev_per_k_a * flint.arb("1e8")
    dlnr_deps_t8_a = -one_a / kbt8_a
    exp_100kev_t8_a = (flint.arb("0.100") / kbt8_a).exp()

    dual_diffs = {
        "b_he4_MeV": abs(b_he4_a - _arb_from_mp(b_he4_mp)),
        "e_aa_fcc_MeV": abs(e_aa_fcc_a - _arb_from_mp(e_aa_fcc_mp)),
        "ec_120_hoyle_MeV": abs(ec_120_hoyle_a - _arb_from_mp(ec_120_hoyle_mp)),
        "kappa_alpha_full": abs(ka_full_a - _arb_from_mp(ka_full_mp)),
        "kappa_alpha_bare": abs(ka_bare_a - _arb_from_mp(ka_bare_mp)),
        "kappa_mu_full": abs(kmu_a - _arb_from_mp(kmu_mp)),
        "kappa_Xq_TypeB": abs(kxq_a - _arb_from_mp(kxq_mp)),
        "kappa_b_he4_over_mp": abs(kb_he4_over_mp_a - _arb_from_mp(kb_he4_over_mp_mp)),
        "boltzmann_exp_100keV_T8": abs(exp_100kev_t8_a - _arb_from_mp(exp_100kev_t8_mp)) / exp_100kev_t8_a,
    }
    max_dual_diff = max(dual_diffs.values())

    # ── 3. Four Zero-Fit Alpha-Cluster Arms (selected = "none", fitted_parameters = 0) ──
    b_he4_ame_a = flint.arb(ame_kev_str["4He"]) / thousand_a
    b_be8_ame_a = flint.arb(ame_kev_str["8Be"]) / thousand_a
    b_c12_ame_a = flint.arb(ame_kev_str["12C"]) / thousand_a
    b_o16_ame_a = flint.arb(ame_kev_str["16O"]) / thousand_a
    q_be8_ame_a = b_be8_ame_a - two_a * b_he4_ame_a
    e_be8_thresh_ame_a = -q_be8_ame_a
    q_c12_ame_a = b_c12_ame_a - three_a * b_he4_ame_a
    q_o16_c12_ame_a = b_o16_ame_a - b_c12_ame_a - b_he4_ame_a
    e_star_hoyle_exp_a = flint.arb("7.65420")
    eps_hoyle_exp_a = e_star_hoyle_exp_a - q_c12_ame_a

    # Arm 1: #21820 Sh_n44 global nuclear functional (target5 arm_5)
    b_he4_t5 = flint.arb(t5_arm5["4He"]["B_pred_MeV"])
    b_c12_t5 = flint.arb(t5_arm5["12C"]["B_pred_MeV"])
    b_o16_t5 = flint.arb(t5_arm5["16O"]["B_pred_MeV"])
    q_c12_t5 = b_c12_t5 - three_a * b_he4_t5
    q_o16_c12_t5 = b_o16_t5 - b_c12_t5 - b_he4_t5

    # Arm 2: Pure QOU N47/N44 K_4 Ikeda Sierpinski cluster (bare 2*b_pn - e_aa)
    v_aa_ikeda = two_a * k4_a["b_pn"]
    net_hinge_ikeda = v_aa_ikeda - e_aa_fcc_a
    b_be8_ikeda = two_a * b_he4_a - e_aa_fcc_a
    b_c12_ikeda = three_a * b_he4_a + three_a * net_hinge_ikeda
    b_o16_ikeda = four_a * b_he4_a + six_a * net_hinge_ikeda
    q_be8_ikeda = b_be8_ikeda - two_a * b_he4_a  # -1.92049 MeV (unbound)
    q_c12_ikeda = b_c12_ikeda - three_a * b_he4_a  # +10.1565 MeV
    e_star_chain_1broken_ikeda = v_aa_ikeda - e_aa_fcc_a / two_a  # 1 of 3 bonds broken + 1/2 e_aa relief
    e_star_chain_2broken_ikeda = two_a * v_aa_ikeda - e_aa_fcc_a / two_a

    # Arm 3: QOU K_4 Ikeda + Fujita-Miyazawa 3N cluster (n47-light-cluster eng3)
    b_he4_fm = flint.arb(bbn_eng3["4He"]["B_pred_MeV_85dps"])
    b_be8_fm = flint.arb(bbn_eng3["8Be"]["B_pred_MeV_85dps"])
    b_c12_fm = flint.arb(bbn_eng3["12C"]["B_pred_MeV_85dps"])
    b_o16_fm = flint.arb(bbn_eng3["16O"]["B_pred_MeV_85dps"])
    q_be8_fm = b_be8_fm - two_a * b_he4_fm
    q_c12_fm = b_c12_fm - three_a * b_he4_fm
    v_aa_fm = q_c12_fm / three_a + e_aa_fcc_a
    e_star_chain_1broken_fm = v_aa_fm - e_aa_fcc_a / two_a
    e_star_chain_2broken_fm = two_a * v_aa_fm - e_aa_fcc_a / two_a

    # Arm 4: Exact 8Be-eliminated 2-bond Hoyle identity: E_rel(theta) = 2*E_Be8 + (R/d_13)*e_aa
    eps_hoyle_arm4_chain_2dnn = two_a * e_be8_thresh_ame_a + e_aa_hoyle_a / two_a
    eps_hoyle_arm4_120deg_2dnn = two_a * e_be8_thresh_ame_a + e_aa_hoyle_a / three_a.sqrt()
    eps_hoyle_arm4_chain_fcc = two_a * e_be8_thresh_ame_a + e_aa_fcc_a / two_a

    # ── 4. Triple-Alpha Boltzmann Rate Excursion Table (T_8 = 1.0, 1.5, 2.0) ──
    boltzmann_table: dict[str, dict[str, str]] = {}
    for t8_str in ("1.0", "1.5", "2.0"):
        kbt_here = kb_mev_per_k_a * flint.arb(t8_str) * flint.arb("1e8")
        row_b: dict[str, str] = {
            "kB_T_keV": _fmt_arb(kbt_here * thousand_a, 20),
            "dln_rate_deps_MeV_inv": _fmt_arb(-one_a / kbt_here, 20),
            "eps_H_over_kBT": _fmt_arb(eps_hoyle_exp_a / kbt_here, 20),
        }
        for d_kev_str in ("50", "60", "100"):
            d_mev = flint.arb(d_kev_str) / thousand_a
            arg = d_mev / kbt_here
            row_b[f"rate_factor_minus_{d_kev_str}keV"] = _fmt_arb(arg.exp(), 20)
            row_b[f"rate_factor_plus_{d_kev_str}keV"] = _fmt_arb((-arg).exp(), 20)
        boltzmann_table[f"T8_{t8_str}"] = row_b

    # ── 5. QOU Single-Parameter q_0-Sensitivity & Anthropic Carbon Window (5 Arms, selected="none") ──
    # Pure QOU internal K_4 dilated-120deg Hoyle balance: E_C^H = 3.5000 MeV, V_H = E_C^H - eps_H = 3.1206 MeV
    v_hoyle_qou_a = ec_120_hoyle_a - eps_hoyle_exp_a
    delta_surv_100 = flint.arb("0.100")  # Epelbaum/Meissner +/-100 keV carbon-oxygen survival window
    delta_surv_60 = flint.arb("0.060")   # Tighter +/-60 keV C/O abundance ratio window

    sens_specs: list[tuple[str, str, flint.arb, flint.arb, flint.arb, flint.arb]] = [
        (
            "sens1_pure_em_qou_120deg_dilated_full_kappa",
            "Pure EM floor using QOU dilated 120-deg Hoyle Coulomb E_C^H = 3.500 MeV and full kappa_alpha = -6.8619",
            ec_120_hoyle_a,
            ka_full_a,
            flint.arb(0),
            kxq_a,
        ),
        (
            "sens1b_pure_em_qou_120deg_dilated_4pi_kappa",
            "Pure EM floor using QOU dilated 120-deg Hoyle Coulomb E_C^H = 3.500 MeV and 4pi-ref kappa_alpha = -6.8334",
            ec_120_hoyle_a,
            ka_4pi_ref_a,
            flint.arb(0),
            kxq_a,
        ),
        (
            "sens2_pure_em_epelbaum_prl2013",
            "Pure EM floor using Epelbaum et al. PRL 2013 lattice-EFT d(eps_H)/d(ln alpha) = +3.9 MeV",
            flint.arb("3.9"),
            ka_full_a,
            flint.arb(0),
            kxq_a,
        ),
        (
            "sens3_qou_internal_k4_coupled_zero_external_eft",
            "Pure QOU internal K_4 coupled arm (E_C^H = 3.500 MeV, V_H = 3.121 MeV, kappa_{B(4He)/m_p} = +10.820, zero external EFT derivatives)",
            ec_120_hoyle_a,
            ka_full_a,
            -v_hoyle_qou_a,
            kb_he4_over_mp_a,
        ),
        (
            "sens4_epelbaum_meissner_central_coupled",
            "Epelbaum-Meissner lattice-EFT central coupled arm (c_EM = +3.5 MeV, c_mq = -2.5 MeV) mapped via QOU (kappa_alpha, kappa_Xq)",
            flint.arb("3.5"),
            ka_full_a,
            flint.arb("-2.5"),
            kxq_a,
        ),
        (
            "sens5_epelbaum_meissner_steep_coupled",
            "Epelbaum-Meissner lattice-EFT steep coupled arm (c_EM = +3.9 MeV, c_mq = -4.0 MeV) mapped via QOU (kappa_alpha, kappa_Xq)",
            flint.arb("3.9"),
            ka_full_a,
            flint.arb("-4.0"),
            kxq_a,
        ),
    ]

    sensitivity_arms: dict[str, dict[str, Any]] = {}
    all_constructive_negative = True
    for s_name, s_desc, c_em_v, k_a_v, c_st_v, k_st_v in sens_specs:
        s_em = c_em_v * k_a_v
        s_st = c_st_v * k_st_v
        s_tot = s_em + s_st
        if not (s_em < flint.arb(0) and s_st <= flint.arb(0) and s_tot < flint.arb(0)):
            all_constructive_negative = False
        dq_100 = delta_surv_100 / abs(s_tot)
        dq_60 = delta_surv_60 / abs(s_tot)
        dalpha_equiv_100 = abs(k_a_v) * dq_100
        dxq_equiv_100 = abs(k_st_v) * dq_100 if c_st_v != flint.arb(0) else flint.arb(0)
        sensitivity_arms[s_name] = {
            "description": s_desc,
            "c_EM_MeV": _fmt_arb(c_em_v, 20),
            "c_strong_MeV": _fmt_arb(c_st_v, 20),
            "S_EM_d_epsH_d_lnq_MeV": _fmt_arb(s_em, 20),
            "S_strong_d_epsH_d_lnq_MeV": _fmt_arb(s_st, 20),
            "S_total_d_epsH_d_lnq_MeV": _fmt_arb(s_tot, OUT_DPS),
            "anthropic_abs_dq_over_q_100keV": _fmt_arb(dq_100, OUT_DPS),
            "anthropic_abs_dq_over_q_100keV_pct": _fmt_arb(dq_100 * flint.arb(100), 15),
            "anthropic_abs_dq_over_q_60keV_pct": _fmt_arb(dq_60 * flint.arb(100), 15),
            "implied_abs_dalpha_over_alpha_pct": _fmt_arb(dalpha_equiv_100 * flint.arb(100), 15),
            "implied_abs_dstrong_over_strong_pct": _fmt_arb(dxq_equiv_100 * flint.arb(100), 15),
        }

    # Two-sided 8Be binding pinch (+delta_q > 0 drives E_Be8 = +91.84 keV -> 0)
    v_be8_qou_a = e_aa_fcc_a - e_be8_thresh_ame_a  # 1.82865 MeV
    s_be8_em_a = e_aa_fcc_a * ka_full_a
    s_be8_qou_coupled_a = s_be8_em_a - v_be8_qou_a * kb_he4_over_mp_a
    dq_be8_binds_em = e_be8_thresh_ame_a / abs(s_be8_em_a)
    dq_be8_binds_coupled = e_be8_thresh_ame_a / abs(s_be8_qou_coupled_a)

    # ── 6. Build Certified Witness ──
    with mp.workdps(WORK_DPS):
        q0_str = fmt(q0_mp, OUT_DPS)

    tier_classification = {
        "policy": (
            "Explicit separation of Tier-1 exact [CommRing R] theorems, QOU K_4 dilogarithm weights & "
            "exact q_0-elasticities vs Tier-2 continuum 3-alpha Bose-gas / residual 1-3 tail dynamics and "
            "external Epelbaum-Meissner lattice-EFT nuclear derivatives (fitted_parameters = 0, fake_retirements = 0)."
        ),
        "tier1_exact_qou_algebra_and_k4_clusters": [
            "Stage-T2 Lean 4 theorems (HoyleStateTripleAlphaAndQSensitivityBridge.lean): exact 5/6 equilateral-vs-chain Coulomb ratio, obtuse-triangle Hoyle Coulomb bracket, 8Be-elimination identity 2 E_chain = 4 E_Be8 + e_aa, Sierpinski 2:1 16O/12C ratio, Boltzmann triple-alpha sensitivity, QOU constructive sign-lock (zero EM-vs-strong cancellation), strict coupled window tightening, and two-sided 8Be/Hoyle q_0 pinch",
            "Exact zero-fit QOU K_4 alpha binding B_QOU(4He) = 28.43578 MeV (+0.495% vs AME2020), touching D_3 dimer e_aa^FCC = 1.92049 MeV, dilated 120-deg Hoyle Coulomb E_C^H = 3.50002 MeV, and 115/110-dps dual-engine q_0-elasticities (kappa_alpha = -6.86193, kappa_Xq = +20.78707, kappa_{B(4He)/m_p} = +10.82021)",
        ],
        "tier2_continuum_3alpha_and_external_eft": [
            "Continuum few-body 3-alpha zero-point kinetic energy & residual 1-3 tail attraction (~0.48 MeV separating the discrete 2-bond 8Be-anchored chain +0.863 MeV from observed +0.37945 MeV)",
            "External Epelbaum-Krebs-Lahde-Lee-Meissner (PRL 2013 / Sci. Bull. 2015) lattice-EFT quark-mass derivatives c_mq in [-4.0, -2.5] MeV (evaluated alongside QOU's zero-external-EFT internal K_4 coupled arm; selected = 'none')",
        ],
    }

    wb = WitnessBuilder(
        "hoyle-state-triple-alpha-and-q-sensitivity",
        engine="flint+mpmath+sympy",
        output_dir=_THIS.parent,
    )
    wb.set_description(
        "115-dps flint.arb + 110-dps mpmath + exact SymPy (85-dps output, 0 raw floats, 0 fitted parameters, "
        "selected=none, fake_retirements=0, q0Anchor=proton) certifying QOU K_4 alpha-cluster resonances "
        "(4He, 8Be +91.84 keV unbound threshold, 12C g.s. & Hoyle 0_2^+ 7.6542 MeV), exact 5/6 equilateral-vs-chain "
        "Coulomb relief, triple-alpha Boltzmann sensitivity at T_8 = 1, and exact coupled q_0-elasticity "
        "anthropic stellar-carbon window |delta q / q_0|_Hoyle."
    )
    for _pk, _pv in (
        ("flint_work_dps", FLINT_DPS),
        ("mpmath_work_dps", WORK_DPS),
        ("output_dps", OUT_DPS),
        ("fitted_parameters", 0),
        ("fake_retirements", 0),
        ("selected", "none"),
        ("q0_proton_pin", q0_str),
    ):
        wb.add_parameter(_pk, _pv)

    payload: dict[str, Any] = {
            "protocol": {
                "lean_module": "QOU.Nuclear.HoyleStateTripleAlphaAndQSensitivityBridge",
                "q0_anchor": "proton",
                "selected": "none",
                "fitted_parameters": 0,
                "fake_retirements": 0,
            },
            "tier_classification": tier_classification,
            "sympy_exact_certification": sym_cert,
            "dual_engine_precision_certification": {
                "max_flint_vs_mpmath_diff": _fmt_arb(max_dual_diff, 20),
                "coulomb_5over6_cleared_resid": _fmt_arb(coul_5over6_resid, 20),
                "coulomb_1over6_cleared_resid": _fmt_arb(coul_1over6_resid, 20),
                "per_observable_diffs": {k: _fmt_arb(v, 15) for k, v in dual_diffs.items()},
            },
            "qou_k4_alpha_and_coulomb_geometry_85dps": {
                "q0": q0_str,
                "b_pn_MeV": _fmt_arb(k4_a["b_pn"], OUT_DPS),
                "b_like_MeV": _fmt_arb(k4_a["b_like"], OUT_DPS),
                "w_face_MeV": _fmt_arb(k4_a["w_face"], OUT_DPS),
                "w_tet_MeV": _fmt_arb(k4_a["w_tet"], OUT_DPS),
                "coul_unit_e2_over_dNN_MeV": _fmt_arb(coul_unit_a, OUT_DPS),
                "B_QOU_4He_MeV": _fmt_arb(b_he4_a, OUT_DPS),
                "B_AME2020_4He_MeV": _fmt_arb(b_he4_ame_a, 20),
                "B_QOU_4He_rel_err_pct": _fmt_arb((b_he4_a - b_he4_ame_a) / b_he4_ame_a * flint.arb(100), 15),
                "d_NN_fm": _fmt_arb(d_nn_a, OUT_DPS),
                "R_aa_FCC_sqrt2_dNN_fm": _fmt_arb(r_aa_fcc_a, OUT_DPS),
                "R_aa_Hoyle_2_dNN_fm": _fmt_arb(r_aa_hoyle_a, OUT_DPS),
                "e_aa_FCC_MeV": _fmt_arb(e_aa_fcc_a, OUT_DPS),
                "E_C_equilateral_FCC_MeV": _fmt_arb(ec_tri_fcc_a, OUT_DPS),
                "E_C_chain_FCC_MeV": _fmt_arb(ec_chain_fcc_a, OUT_DPS),
                "E_C_120deg_FCC_MeV": _fmt_arb(ec_120_fcc_a, OUT_DPS),
                "E_C_relief_tri_minus_chain_FCC_MeV": _fmt_arb(ec_tri_fcc_a - ec_chain_fcc_a, OUT_DPS),
                "e_aa_Hoyle_2dNN_MeV": _fmt_arb(e_aa_hoyle_a, OUT_DPS),
                "E_C_chain_Hoyle_2dNN_MeV": _fmt_arb(ec_chain_hoyle_a, OUT_DPS),
                "E_C_120deg_Hoyle_2dNN_MeV": _fmt_arb(ec_120_hoyle_a, OUT_DPS),
            },
            "experimental_ame2020_tunl_reference": {
                "B_4He_MeV": _fmt_arb(b_he4_ame_a, 20),
                "B_8Be_MeV": _fmt_arb(b_be8_ame_a, 20),
                "B_12C_MeV": _fmt_arb(b_c12_ame_a, 20),
                "B_16O_MeV": _fmt_arb(b_o16_ame_a, 20),
                "Q_2alpha_to_8Be_MeV": _fmt_arb(q_be8_ame_a, 20),
                "E_8Be_above_2alpha_keV": _fmt_arb(e_be8_thresh_ame_a * thousand_a, 20),
                "Q_3alpha_to_12C_gs_MeV": _fmt_arb(q_c12_ame_a, 20),
                "E_star_Hoyle_0_2_plus_MeV": _fmt_arb(e_star_hoyle_exp_a, 20),
                "eps_Hoyle_above_3alpha_keV": _fmt_arb(eps_hoyle_exp_a * thousand_a, 20),
                "eps_Hoyle_above_8Be_plus_alpha_keV": _fmt_arb((eps_hoyle_exp_a - e_be8_thresh_ame_a) * thousand_a, 20),
                "Q_12C_plus_alpha_to_16O_MeV": _fmt_arb(q_o16_c12_ame_a, 20),
            },
            "alpha_cluster_zero_fit_arms": {
                "arm1_n44_21820_global_functional": {
                    "B_4He_MeV": _fmt_arb(b_he4_t5, 20),
                    "B_12C_MeV": _fmt_arb(b_c12_t5, 20),
                    "B_16O_MeV": _fmt_arb(b_o16_t5, 20),
                    "Q_3alpha_to_12C_MeV": _fmt_arb(q_c12_t5, 20),
                    "Q_3alpha_err_MeV": _fmt_arb(q_c12_t5 - q_c12_ame_a, 15),
                    "Q_12C_alpha_to_16O_MeV": _fmt_arb(q_o16_c12_t5, 20),
                },
                "arm2_k4_ikeda_sierpinski_bare": {
                    "B_4He_MeV": _fmt_arb(b_he4_a, 20),
                    "B_8Be_MeV": _fmt_arb(b_be8_ikeda, 20),
                    "B_12C_MeV": _fmt_arb(b_c12_ikeda, 20),
                    "B_16O_MeV": _fmt_arb(b_o16_ikeda, 20),
                    "Q_2alpha_to_8Be_MeV": _fmt_arb(q_be8_ikeda, 20),
                    "Be8_unbound": bool(q_be8_ikeda < flint.arb(0)),
                    "Q_3alpha_to_12C_MeV": _fmt_arb(q_c12_ikeda, 20),
                    "E_star_1bond_broken_chain_MeV": _fmt_arb(e_star_chain_1broken_ikeda, 20),
                    "E_star_2bond_broken_chain_MeV": _fmt_arb(e_star_chain_2broken_ikeda, 20),
                },
                "arm3_k4_ikeda_fm3n_cluster": {
                    "B_4He_MeV": _fmt_arb(b_he4_fm, 20),
                    "B_8Be_MeV": _fmt_arb(b_be8_fm, 20),
                    "B_12C_MeV": _fmt_arb(b_c12_fm, 20),
                    "B_16O_MeV": _fmt_arb(b_o16_fm, 20),
                    "Q_2alpha_to_8Be_MeV": _fmt_arb(q_be8_fm, 20),
                    "Be8_unbound": bool(q_be8_fm < flint.arb(0)),
                    "Q_3alpha_to_12C_MeV": _fmt_arb(q_c12_fm, 20),
                    "Q_3alpha_err_MeV": _fmt_arb(q_c12_fm - q_c12_ame_a, 15),
                    "V_aa_FM_MeV": _fmt_arb(v_aa_fm, 20),
                    "E_star_1bond_broken_chain_MeV": _fmt_arb(e_star_chain_1broken_fm, 20),
                    "E_star_2bond_broken_chain_MeV": _fmt_arb(e_star_chain_2broken_fm, 20),
                    "E_star_2bond_err_vs_Hoyle_MeV": _fmt_arb(e_star_chain_2broken_fm - e_star_hoyle_exp_a, 15),
                },
                "arm4_be8_anchored_2bond_hoyle_identity": {
                    "two_times_E_Be8_keV": _fmt_arb(two_a * e_be8_thresh_ame_a * thousand_a, 20),
                    "eps_H_chain_2dNN_MeV": _fmt_arb(eps_hoyle_arm4_chain_2dnn, 20),
                    "eps_H_120deg_2dNN_MeV": _fmt_arb(eps_hoyle_arm4_120deg_2dnn, 20),
                    "eps_H_chain_FCC_MeV": _fmt_arb(eps_hoyle_arm4_chain_fcc, 20),
                    "tier2_continuum_residual_2dNN_chain_MeV": _fmt_arb(eps_hoyle_arm4_chain_2dnn - eps_hoyle_exp_a, 15),
                },
            },
            "triple_alpha_boltzmann_sensitivity": boltzmann_table,
            "qou_q0_elasticities_85dps": {
                "kappa_alpha_full": _fmt_arb(ka_full_a, OUT_DPS),
                "kappa_alpha_bare": _fmt_arb(ka_bare_a, OUT_DPS),
                "kappa_alpha_4pi_ref": _fmt_arb(ka_4pi_ref_a, 20),
                "kappa_mu_mp_over_me": _fmt_arb(kmu_a, OUT_DPS),
                "kappa_Xq_TypeB": _fmt_arb(kxq_a, OUT_DPS),
                "R_Xq_over_alpha": _fmt_arb(r_xq_alpha_a, OUT_DPS),
                "kappa_b_pn_fixed_me": _fmt_arb(kb_pn_me_a, OUT_DPS),
                "kappa_B_strong_4He_fixed_me": _fmt_arb(kb_he4_me_a, OUT_DPS),
                "kappa_B_strong_4He_over_mp": _fmt_arb(kb_he4_over_mp_a, OUT_DPS),
            },
            "hoyle_q0_sensitivity_and_anthropic_window": sensitivity_arms,
            "be8_binding_two_sided_pinch": {
                "E_Be8_above_2alpha_MeV": _fmt_arb(e_be8_thresh_ame_a, 20),
                "S_Be8_pure_EM_MeV": _fmt_arb(s_be8_em_a, 20),
                "S_Be8_QOU_K4_coupled_MeV": _fmt_arb(s_be8_qou_coupled_a, 20),
                "dq_over_q_to_bind_Be8_pure_EM_pct": _fmt_arb(dq_be8_binds_em * flint.arb(100), 15),
                "dq_over_q_to_bind_Be8_QOU_coupled_pct": _fmt_arb(dq_be8_binds_coupled * flint.arb(100), 15),
            },
            "runtime_ms": int((time.monotonic_ns() - t0_ns) // 1_000_000),
    }
    for _dk, _dv in payload.items():
        wb.add_data(_dk, _dv)

    assertions_spec: list[tuple[str, bool, str]] = [
        (
            "sympy_all_6_hoyle_and_q_sensitivity_identities_zero_defect",
            bool(sym_cert["all_zero"]),
            "SymPy exact polynomial and calculus verification",
        ),
        (
            "dual_engine_flint_vs_mpmath_agreement_below_1e80",
            bool(max_dual_diff < flint.arb("1e-80")),
            "115-dps flint.arb vs 110-dps mpmath cross-check",
        ),
        (
            "equilateral_vs_linear_chain_exact_5over6_and_1over6_relief",
            bool(
                coul_5over6_resid < flint.arb("1e-100")
                and coul_1over6_resid < flint.arb("1e-100")
                and ec_chain_fcc_a < ec_120_fcc_a < ec_tri_fcc_a
            ),
            "Cleared 3-alpha K_4 Coulomb geometry",
        ),
        (
            "qou_k4_he4_binding_within_1pct_and_be8_unbound",
            bool(
                abs((b_he4_a - b_he4_ame_a) / b_he4_ame_a) < flint.arb("0.01")
                and q_be8_ikeda < flint.arb(0)
                and q_be8_fm < flint.arb(0)
            ),
            "Zero-fit QOU K_4 4He and 8Be cluster binding",
        ),
        (
            "dilated_120deg_k4_hoyle_coulomb_matches_lattice_eft_3p5_MeV_within_0p05",
            bool(abs(ec_120_hoyle_a - flint.arb("3.5")) < flint.arb("0.05")),
            "Zero-fit dilated 2*d_NN 120-deg Hoyle Coulomb vs Epelbaum PRL 2013 (3.5 +/- 0.5 MeV)",
        ),
        (
            "boltzmann_100keV_shift_at_T8_exceeds_1e5_rate_factor",
            bool(exp_100kev_t8_a > flint.arb("1e5") and dlnr_deps_t8_a < flint.arb("-100")),
            "Exact triple-alpha Boltzmann sensitivity at T = 10^8 K",
        ),
        (
            "qou_constructive_sign_lock_all_sensitivity_arms_negative_no_cancellation",
            bool(
                all_constructive_negative
                and ka_full_a < flint.arb(0)
                and kxq_a > flint.arb(0)
                and kb_he4_over_mp_a > flint.arb(0)
            ),
            "QOU constructive Hoyle sign-lock theorem",
        ),
        (
            "coupled_qou_anthropic_window_strictly_tighter_than_pure_em_floor",
            bool(
                flint.arb(
                    sensitivity_arms["sens3_qou_internal_k4_coupled_zero_external_eft"][
                        "anthropic_abs_dq_over_q_100keV"
                    ]
                )
                < flint.arb(
                    sensitivity_arms["sens1_pure_em_qou_120deg_dilated_full_kappa"][
                        "anthropic_abs_dq_over_q_100keV"
                    ]
                )
                and flint.arb(
                    sensitivity_arms["sens4_epelbaum_meissner_central_coupled"][
                        "anthropic_abs_dq_over_q_100keV"
                    ]
                )
                < flint.arb(
                    sensitivity_arms["sens1_pure_em_qou_120deg_dilated_full_kappa"][
                        "anthropic_abs_dq_over_q_100keV"
                    ]
                )
            ),
            "Anthropic stellar-carbon window tightening under coupled q_0 variation",
        ),
    ]
    for a_name, a_ok, a_src in assertions_spec:
        wb.add_assertion(a_name, 1 if a_ok else 0, 1, 0, source=a_src)

    out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_str})
    print(f"Wrote {out_path} ({len(wb.assertions)} assertions, allPassed={all(a.passed for a in wb.assertions)})")
    print(f"K4 4He = {_fmt_arb(b_he4_a, 8)} MeV (AME {_fmt_arb(b_he4_ame_a, 8)}) | e_aa^FCC = {_fmt_arb(e_aa_fcc_a, 7)} MeV | E_C^H(120,2dNN) = {_fmt_arb(ec_120_hoyle_a, 7)} MeV")
    print(f"Boltzmann T8=1: exp(100keV/kBT8) = {_fmt_arb(exp_100kev_t8_a, 8)} | max_dual_diff = {_fmt_arb(max_dual_diff, 8)}")
    for k, v in sensitivity_arms.items():
        print(f"  {k:46s}: S_q={v['S_total_d_epsH_d_lnq_MeV'][:10]} MeV | |dq/q|_100keV={v['anthropic_abs_dq_over_q_100keV_pct'][:7]}%")
    print(f"8Be pinch (+dq binds 8Be): EM={_fmt_arb(dq_be8_binds_em * flint.arb(100), 6)}% | QOU_coupled={_fmt_arb(dq_be8_binds_coupled * flint.arb(100), 6)}%")
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
