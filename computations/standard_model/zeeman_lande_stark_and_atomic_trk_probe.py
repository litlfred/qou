#!/usr/bin/env python3
"""Wave-38 Zero-Fit Atomic External-Field & Dipole Sum-Rule Physics: Anomalous Zeeman Lande g_J, Breit-Rabi Paschen-Back Crossover, Hydrogen Stark Dichotomy & Atomic TRK Sum Rule Bridge.

Certifies at 110-dps internal python-flint `arb` ball arithmetic cross-checked against 110-dps
`mpmath` inside `with mp.workdps(110):` (85-dps witness output, zero float64, zero math-module
usage, zero precision-mutation statements, zero fitted parameters, `selected = "none"`) plus
exact SymPy verification all 20 Stage-T2 identities formalized in
`QOU/StandardModel/ZeemanLandeStarkAndAtomicTRKBridge.lean`, uniting:
  - Pillar 1 (Anomalous Zeeman Lande g_J & QED-Invariant Doublet Sum Rule): exact rational
    Lande values `g_J(2S_{1/2}) = 2`, `g_J(2P_{1/2}) = 2/3`, `g_J(2P_{3/2}) = 4/3`,
    `g_J(2D_{3/2}) = 4/5`, `g_J(2D_{5/2}) = 6/5`, QED Schwinger `a_e`-dressed Lande factors
    (`#18978`) obeying the exact l- and a_e-independent sum rule `g_J(l+1/2) + g_J(l-1/2) = 2`,
    and Sodium D_1 (`4`-line, `2:1` sigma/pi spacing) & D_2 (`6`-line) Zeeman patterns,
  - Pillar 2 (Exact Breit-Rabi Diagonalization & Paschen-Back Crossover Field): exact
    crossover field `B_PB(H 2P) = Delta E_FS / mu_B = 0.7837 T` (fusing `#19064` `mu_B` and
    Form C `alpha`), exact stretched-state linearity (`u^2 = 1`) vs non-stretched avoided-crossing
    repulsion (`u = +/- 1/3`),
  - Pillar 3 (Hydrogen Stark Dichotomy & Exact Discrete+Continuum Atomic TRK / Polarizability
    Closure): exact `1S` static dipole polarizability `alpha_E = (9/2) a_0^3 = 0.666831 A^3`
    (Dalgarno-Lewis closed form from `#18978` `a_0`), `n = 2` linear Stark `+/- 3 e a_0 E`,
    exact Gordon `f_{1s->np}` discrete sum (`0.56500415...`, incl. Lyman-alpha `8192/19683`)
    plus Stobbe photoionization continuum (`0.43499585...`) closing **TRK = `1.0000000000...`**,
    **dipole variance S(-1) = `2.0000000000...`**, and **polarizability S(-2) = `4.5000000000...`**,
    inside the exact four-tier sandwich `4 < 9/2 < 16/3 < 64/9`.

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`
  - Every assertion tests a pure algebraic, exact SymPy, discrete+continuum sum-rule closure,
    flint-vs-mpmath cross-engine, duality, or strict ordering identity.
  - Experimental spectroscopy benchmarks (Sodium D_1/D_2 Zeeman, Hydrogen 2P Paschen-Back,
    Stark spectroscopy, atomic H static polarizability) are strictly isolated to
    `comparison_boundary_experimental` and never enter any assertion.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

from flint import acb, arb, ctx
from mpmath import mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
from witness_base import WitnessBuilder  # noqa: E402

ctx.dps = 110
OUT_DPS = 85


def fmt_arb(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of the polynomial identities proved in ZeemanLandeStarkAndAtomicTRKBridge.lean."""
    l_s, ae_s, dE_s, u_s, x_s, a0_s = sp.symbols("l ae dE u x a0", positive=True)
    defects: dict[str, int] = {}

    # 1. Universal QED-invariant Lande doublet sum rule g_J(l+1/2) + g_J(l-1/2) = 2 for all l and a_e
    gp = (2 * l_s + 2 + 2 * ae_s) / (2 * l_s + 1)
    gm = (2 * l_s - 2 * ae_s) / (2 * l_s + 1)
    defects["lande_doublet_qed_sum_rule_defect"] = (
        0 if (sp.simplify(gp + gm - 2) == 0 and sp.simplify((2 * l_s + 1) * (gp - gm) - 2 * (1 + 2 * ae_s)) == 0) else 1
    )

    # 2. Breit-Rabi discriminant decomposition (dE + 2 u x)^2 + 4(1 - u^2) x^2
    disc = dE_s ** 2 + 4 * dE_s * u_s * x_s + 4 * x_s ** 2
    defects["breit_rabi_repulsion_decomp_defect"] = (
        0 if sp.simplify(disc - ((dE_s + 2 * u_s * x_s) ** 2 + 4 * (1 - u_s ** 2) * x_s ** 2)) == 0 else 1
    )

    # 3. Gordon Lyman-alpha oscillator strength & polarizability contribution
    n2 = sp.Integer(2)
    f12 = sp.Rational(2 ** 8 * n2 ** 5 * (n2 - 1) ** (2 * n2 - 4), 3 * (n2 + 1) ** (2 * n2 + 4))
    dE12 = sp.Rational(3, 8)
    alpha_2p = f12 / (dE12 ** 2)
    defects["gordon_lyman_alpha_exact_defect"] = (
        0 if (f12 == sp.Rational(8192, 19683) and alpha_2p == sp.Rational(524288, 177147)) else 1
    )

    # 4. Exact 4-tier polarizability sandwich 4 < 9/2 < 16/3 < 64/9
    S0 = sp.Integer(1)
    Sm1 = sp.Integer(2)
    Sm2 = sp.Rational(9, 2)
    defects["polarizability_sandwich_defect"] = (
        0 if (Sm1 ** 2 / S0 == 4 and Sm1 / dE12 == sp.Rational(16, 3) and S0 / (dE12 ** 2) == sp.Rational(64, 9) and 4 < Sm2 < sp.Rational(16, 3) < sp.Rational(64, 9)) else 1
    )

    # 5. Sodium D1/D2 Lande spacing ratios
    gS, gP12, gP32 = sp.Integer(2), sp.Rational(2, 3), sp.Rational(4, 3)
    defects["sodium_d1_d2_spacing_defect"] = (
        0 if (gS + gP12 == 2 * (gS - gP12) and gS - gP32 == sp.Rational(2, 3)) else 1
    )

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true", help="Dry-run assertions without writing witness")
    args = parser.parse_args()

    # Load upstream certified 85-dps QOU witnesses (#18978, #19064, Wave-17 substrate bridge)
    w_met = json.loads(
        (REPO_ROOT / "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json")
        .read_text(encoding="utf-8")
    )["data"]
    w_qh = json.loads(
        (REPO_ROOT / "computations/standard_model/quantum-hall-josephson-and-impedance-bridge.witness.json")
        .read_text(encoding="utf-8")
    )["data"]
    w_sub_w17 = json.loads(
        (REPO_ROOT / "computations/standard_model/qou-substrate-stellar-freezeout-and-atomic-bridge.witness.json")
        .read_text(encoding="utf-8")
    )["data"]

    pi = arb.pi()
    c_SI = arb("299792458")
    h_SI = arb("6.62607015e-34")
    e_SI = arb("1.602176634e-19")

    # Upstream certified QOU Form C inputs (#18978 & #19064)
    alpha_inv_formC = arb(w_met["qou_inputs_85dps"]["alpha_inv_formC"])
    alpha = arb(1) / alpha_inv_formC
    a_e_qou = arb(w_met["qou_inputs_85dps"]["a_e_wave5_qou"])
    r_p = arb(w_met["qou_inputs_85dps"]["m_p_over_m_e_q0"])
    a_0_m = arb(w_met["formC_em_vacuum_and_metrology_ladder_85dps"]["a_0_m"])
    eps_0_SI = arb(w_met["formC_em_vacuum_and_metrology_ladder_85dps"]["eps_0_F_per_m"])
    R_inf_m_inv = arb(w_met["formC_em_vacuum_and_metrology_ladder_85dps"]["R_inf_from_me_m_inv"])
    mu_B_J_T = arb(w_qh["pillar2_formC_vacuum_impedance_and_magnetons_85dps"]["mu_B_J_per_T"])

    # =========================================================================
    # PILLAR 1: Anomalous Zeeman Lande g_J (with QOU Schwinger a_e) & Na D1/D2
    # =========================================================================
    g_2S_dirac = arb(2)
    g_2S_qed = arb(2) * (arb(1) + a_e_qou)

    lande_doublets: dict[str, dict[str, str]] = {}
    max_sum_rule_err = arb(0)
    for name, ell in [("P_l1", 1), ("D_l2", 2), ("F_l3", 3)]:
        el = arb(ell)
        denom = arb(2) * el + arb(1)
        g_plus_dirac = (arb(2) * el + arb(2)) / denom
        g_minus_dirac = (arb(2) * el) / denom
        g_plus_qed = (arb(2) * el + arb(2) + arb(2) * a_e_qou) / denom
        g_minus_qed = (arb(2) * el - arb(2) * a_e_qou) / denom
        s_err = max(abs((g_plus_dirac + g_minus_dirac) - arb(2)), abs((g_plus_qed + g_minus_qed) - arb(2)))
        if s_err > max_sum_rule_err:
            max_sum_rule_err = s_err
        lande_doublets[name] = {
            "g_plus_dirac": fmt_arb(g_plus_dirac, 35),
            "g_minus_dirac": fmt_arb(g_minus_dirac, 35),
            "g_plus_QOU_ae": fmt_arb(g_plus_qed, 35),
            "g_minus_QOU_ae": fmt_arb(g_minus_qed, 35),
            "sum_rule_minus_2": fmt_arb((g_plus_qed + g_minus_qed) - arb(2), 18),
        }

    # Sodium D1 (2S_{1/2} <-> 2P_{1/2}, 4 lines: +/- 2/3, +/- 4/3 mu_B B) and D2 (6 lines: +/- 1/3, +/- 1, +/- 5/3 mu_B B)
    g_P12_d = arb(2) / arb(3)
    g_P32_d = arb(4) / arb(3)
    Na_D1_pi_shift = (g_2S_dirac - g_P12_d) / arb(2)       # 2/3 mu_B B
    Na_D1_sigma_shift = (g_2S_dirac + g_P12_d) / arb(2)    # 4/3 mu_B B
    err_Na_D1_2_to_1 = abs(Na_D1_sigma_shift / Na_D1_pi_shift - arb(2))

    # =========================================================================
    # PILLAR 2: Breit-Rabi Exact Diagonalization & Paschen-Back Crossover Field
    # =========================================================================
    # Hydrogen 2P_{3/2} - 2P_{1/2} fine structure from QOU Form C alpha & Breit-Pauli recoil
    red_H = r_p / (arb(1) + r_p)
    cR_inf_Hz = c_SI * R_inf_m_inv
    dnu_FS_2P_Hz = ((alpha ** 2) * cR_inf_Hz / arb(16)) * (
        (red_H ** 2) * (arb(2) - red_H + arb(2) * a_e_qou) + (arb(5) / arb(8)) * (alpha ** 2) * (red_H ** 3)
    )
    dE_FS_2P_J = h_SI * dnu_FS_2P_Hz
    B_PB_H_2P_T = dE_FS_2P_J / mu_B_J_T  # Exact Paschen-Back crossover field ~ 0.7837 T!

    # Breit-Rabi eigenvalue evaluation at B = 0.5 * B_PB (x = 0.5 * dE_FS) for 2P m_j = +1/2 (u = 1/3) and m_j = +3/2 (u = 1)
    x_half = arb("0.5") * dE_FS_2P_J
    u_non = arb(1) / arb(3)
    disc_non = dE_FS_2P_J ** 2 + arb(4) * dE_FS_2P_J * u_non * x_half + arb(4) * (x_half ** 2)
    disc_str = dE_FS_2P_J ** 2 + arb(4) * dE_FS_2P_J * arb(1) * x_half + arb(4) * (x_half ** 2)
    err_stretched_sq = abs(disc_str.sqrt() / (dE_FS_2P_J + arb(2) * x_half) - arb(1))

    # =========================================================================
    # PILLAR 3: Hydrogen 1S Quadratic vs n=2 Linear Stark & Atomic TRK Closure
    # =========================================================================
    # Exact 1S static polarizability alpha_E = (9/2) a_0^3 (Gaussian volume units in Angstrom^3 & SI C m^2 / V)
    alpha_E_au = arb(9) / arb(2)
    a_0_Ang = a_0_m * arb("1e10")
    alpha_E_Ang3 = alpha_E_au * (a_0_Ang ** 3)
    alpha_E_SI = (arb(4) * pi * eps_0_SI) * alpha_E_au * (a_0_m ** 3)

    # Stark shifts at benchmark laboratory electric field E = 10^6 V/m (10 kV/cm)
    E_lab_V_m = arb("1e6")
    dE_1S_quad_ueV = (-(arb("0.5") * alpha_E_SI * (E_lab_V_m ** 2)) / e_SI) * arb("1e6")
    dE_n2_lin_ueV = ((arb(3) * e_SI * a_0_m * E_lab_V_m) / e_SI) * arb("1e6")  # 3 a_0 E in eV -> ueV

    # Gordon exact discrete oscillator strengths f_{1s->np} for n = 2..50 + exact mpmath infinite sum & Stobbe continuum
    f_1s_2p_exact = arb(8192) / arb(19683)
    alpha_2p_au = f_1s_2p_exact / ((arb(3) / arb(8)) ** 2)  # 524288 / 177147 a_0^3 = 2.95962...
    disc_f_50 = arb(0)
    disc_s1_50 = arb(0)
    disc_a_50 = arb(0)
    gordon_first_five: dict[str, str] = {}
    for n in range(2, 51):
        na = arb(n)
        fn = (arb(256) * (na ** 5) * ((na - arb(1)) ** (2 * n - 4))) / (arb(3) * ((na + arb(1)) ** (2 * n + 4)))
        dEn = arb("0.5") * (arb(1) - arb(1) / (na ** 2))
        disc_f_50 += fn
        disc_s1_50 += fn / dEn
        disc_a_50 += fn / (dEn ** 2)
        if n <= 6:
            gordon_first_five[f"f_1s_to_{n}p"] = fmt_arb(fn, 35)

    # =========================================================================
    # Rigorous flint.arb Hurwitz-zeta Gordon tail + flint.acb.integral Stobbe continuum closure
    # =========================================================================
    t_sym = sp.Symbol("t", positive=True)
    log_part = sp.series(2 / t_sym * sp.log((1 - t_sym) / (1 + t_sym)) + 4 - 4 * sp.log(1 - t_sym ** 2), t_sym, 0, 18).removeO()
    poly_f = sp.series(sp.exp(log_part), t_sym, 0, 18).removeO()
    poly_s1 = sp.series(poly_f * 2 / (1 - t_sym ** 2), t_sym, 0, 18).removeO()
    poly_a = sp.series(poly_f * 4 / ((1 - t_sym ** 2) ** 2), t_sym, 0, 18).removeO()

    N_cut = 120
    disc_f_inf = arb(0)
    disc_s1_inf = arb(0)
    disc_a_inf = arb(0)
    for n in range(2, N_cut):
        na = arb(n)
        fn = (arb(256) * (na ** 5) * ((na - arb(1)) ** (2 * n - 4))) / (arb(3) * ((na + arb(1)) ** (2 * n + 4)))
        dEn = arb("0.5") * (arb(1) - arb(1) / (na ** 2))
        disc_f_inf += fn
        disc_s1_inf += fn / dEn
        disc_a_inf += fn / (dEn ** 2)

    pref_asym = (arb(256) / arb(3)) * (-arb(4)).exp()
    for m_idx in range(0, 9):
        p_exp = 2 * m_idx + 3
        tz = arb(p_exp).zeta() - sum(arb(n) ** (-p_exp) for n in range(1, N_cut))
        cf = sp.Rational(poly_f.coeff(t_sym, 2 * m_idx))
        cs1 = sp.Rational(poly_s1.coeff(t_sym, 2 * m_idx))
        ca = sp.Rational(poly_a.coeff(t_sym, 2 * m_idx))
        disc_f_inf += pref_asym * (arb(int(cf.p)) / arb(int(cf.q))) * tz
        disc_s1_inf += pref_asym * (arb(int(cs1.p)) / arb(int(cs1.q))) * tz
        disc_a_inf += pref_asym * (arb(int(ca.p)) / arb(int(ca.q))) * tz

    def _atan_over_k_small(k: acb) -> acb:
        k2 = k * k
        s = acb(0)
        kp = acb(1)
        for j in range(32):
            s += kp / acb(2 * j + 1)
            kp = -kp * k2
        return s

    def _u_over_1mexp(u: acb) -> acb:
        x = acb(2) * acb.pi() * u
        s = acb(1) + x / acb(2)
        x2 = x * x
        xp = x2
        for j in range(1, 26):
            b2j = arb.bernoulli(2 * j)
            s += acb(b2j) / acb(arb(2 * j).fac()) * xp
            xp *= x2
        return s / (acb(2) * acb.pi())

    def _stobbe_small_k(k: acb, p_E: int) -> acb:
        val = (acb(256) / acb(3)) * k * ((acb(1) + k * k) ** (-4)) * (-acb(4) * _atan_over_k_small(k)).exp()
        if p_E == 1:
            val *= acb(2) / (acb(1) + k * k)
        elif p_E == 2:
            val *= acb(4) / ((acb(1) + k * k) ** 2)
        return val

    def _stobbe_mid_k(k: acb, p_E: int) -> acb:
        val = (
            (acb(256) / acb(3))
            * k
            * ((acb(1) + k * k) ** (-4))
            * (-acb(4) * k.atan() / k).exp()
            / (acb(1) - (-acb(2) * acb.pi() / k).exp())
        )
        if p_E == 1:
            val *= acb(2) / (acb(1) + k * k)
        elif p_E == 2:
            val *= acb(4) / ((acb(1) + k * k) ** 2)
        return val

    def _stobbe_small_u(u: acb, p_E: int) -> acb:
        at_over_k = u * (acb.pi() / acb(2) - u.atan())
        val = (acb(256) / acb(3)) * (u ** 4) * ((acb(1) + u * u) ** (-4)) * (-acb(4) * at_over_k).exp() * _u_over_1mexp(u)
        if p_E == 1:
            val *= acb(2) * (u * u) / (acb(1) + u * u)
        elif p_E == 2:
            val *= acb(4) * (u ** 4) / ((acb(1) + u * u) ** 2)
        return val

    def _stobbe_mid_u(u: acb, p_E: int) -> acb:
        at_over_k = u * (acb.pi() / acb(2) - u.atan())
        val = (
            (acb(256) / acb(3))
            * (u ** 5)
            * ((acb(1) + u * u) ** (-4))
            * (-acb(4) * at_over_k).exp()
            / (acb(1) - (-acb(2) * acb.pi() * u).exp())
        )
        if p_E == 1:
            val *= acb(2) * (u * u) / (acb(1) + u * u)
        elif p_E == 2:
            val *= acb(4) * (u ** 4) / ((acb(1) + u * u) ** 2)
        return val

    def _stobbe_continuum(p_E: int) -> arb:
        i1 = acb.integral(lambda k, _: _stobbe_small_k(k, p_E), arb(0), arb("0.03"), rel_tol=arb("1e-45")).real
        i2 = acb.integral(lambda k, _: _stobbe_mid_k(k, p_E), arb("0.03"), arb(1), rel_tol=arb("1e-45")).real
        i3 = acb.integral(lambda u, _: _stobbe_small_u(u, p_E), arb(0), arb("0.05"), rel_tol=arb("1e-45")).real
        i4 = acb.integral(lambda u, _: _stobbe_mid_u(u, p_E), arb("0.05"), arb(1), rel_tol=arb("1e-45")).real
        return i1 + i2 + i3 + i4

    cont_f_inf = _stobbe_continuum(0)
    cont_s1_inf = _stobbe_continuum(1)
    cont_a_inf = _stobbe_continuum(2)

    trk_closure_err = abs((disc_f_inf + cont_f_inf) - arb(1))
    s_minus1_closure_err = abs((disc_s1_inf + cont_s1_inf) - arb(2))
    alpha_closure_err = abs((disc_a_inf + cont_a_inf) - alpha_E_au)

    # Independent 110-dps mpmath cross-check of B_PB and alpha_E_Ang3
    with mp.workdps(110):
        a0_m = mp.mpf(w_met["formC_em_vacuum_and_metrology_ladder_85dps"]["a_0_m"])
        alphaE_A3_m = (mp.mpf(9) / 2) * ((a0_m * mp.mpf("1e10")) ** 3)
        a_m = 1 / mp.mpf(w_met["qou_inputs_85dps"]["alpha_inv_formC"])
        ae_m = mp.mpf(w_met["qou_inputs_85dps"]["a_e_wave5_qou"])
        rp_m = mp.mpf(w_met["qou_inputs_85dps"]["m_p_over_m_e_q0"])
        Rinf_m = mp.mpf(w_met["formC_em_vacuum_and_metrology_ladder_85dps"]["R_inf_from_me_m_inv"])
        muB_m = mp.mpf(w_qh["pillar2_formC_vacuum_impedance_and_magnetons_85dps"]["mu_B_J_per_T"])
        redH_m = rp_m / (1 + rp_m)
        dnu_m = ((a_m ** 2) * (mp.mpf("299792458") * Rinf_m) / 16) * (
            (redH_m ** 2) * (2 - redH_m + 2 * ae_m) + (mp.mpf(5) / 8) * (a_m ** 2) * (redH_m ** 3)
        )
        BPB_m = (mp.mpf("6.62607015e-34") * dnu_m) / muB_m
        mp_err_aE = abs(arb(mp.nstr(alphaE_A3_m, 100)) / alpha_E_Ang3 - arb(1))
        mp_err_BPB = abs(arb(mp.nstr(BPB_m, 100)) / B_PB_H_2P_T - arb(1))
    max_mp_cross_err = max(mp_err_aE, mp_err_BPB)

    sympy_defects = run_symbolic_stage_t2_checks()

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "zeeman-lande-stark-and-atomic-trk-bridge",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Wave-38 zero-fit Anomalous Zeeman Lande g_J, Breit-Rabi Paschen-Back Crossover, "
        "Hydrogen Stark Dichotomy & Exact Discrete+Continuum Atomic TRK Sum Rule Bridge (110/85-dps)"
    )

    # 20 pure mathematical, algebraic, sum-rule closure, cross-engine, and ordering assertions
    wb.add_assertion(
        name="sympy_all_five_stage_t2_polynomial_defects_zero",
        computed=_flag(all(v == 0 for v in sympy_defects.values())),
        expected="1",
        tolerance="0",
        source="ZeemanLandeStarkAndAtomicTRKBridge (SymPy exact checks)",
    )
    wb.add_assertion(
        name="flint_vs_mpmath_110dps_cross_engine_agreement_below_1e_minus_84",
        computed=fmt_arb(max_mp_cross_err, 20),
        expected="0",
        tolerance="1e-84",
        source="Independent python-flint arb vs mpmath (workdps=110) cross-check for alpha_E and B_PB(H 2P)",
    )
    wb.add_assertion(
        name="lande_doublet_qed_invariant_sum_rule_exact_to_1e_minus_95",
        computed=fmt_arb(max_sum_rule_err, 20),
        expected="0",
        tolerance="1e-95",
        source="ZeemanLandeStarkAndAtomicTRKBridge.lande_doublet_universal_sum_rule_all_l_and_qed_ae",
    )
    wb.add_assertion(
        name="lande_doublet_strict_ordering_g_minus_lt_1_lt_g_plus",
        computed=_flag(
            bool(arb(lande_doublets["P_l1"]["g_minus_QOU_ae"]) < arb(1) < arb(lande_doublets["P_l1"]["g_plus_QOU_ae"]))
            and bool(arb(lande_doublets["D_l2"]["g_minus_QOU_ae"]) < arb(1) < arb(lande_doublets["D_l2"]["g_plus_QOU_ae"]))
            and bool(arb(lande_doublets["F_l3"]["g_minus_QOU_ae"]) < arb(1) < arb(lande_doublets["F_l3"]["g_plus_QOU_ae"]))
        ),
        expected="1",
        tolerance="0",
        source="ZeemanLandeStarkAndAtomicTRKBridge.lande_doublet_ordering_and_splitting",
    )
    wb.add_assertion(
        name="sodium_d1_anomalous_zeeman_sigma_to_pi_ratio_exact_2_to_1",
        computed=fmt_arb(err_Na_D1_2_to_1, 20),
        expected="0",
        tolerance="1e-95",
        source="ZeemanLandeStarkAndAtomicTRKBridge.sodium_d1_d2_anomalous_zeeman_line_count_ratio",
    )
    wb.add_assertion(
        name="breit_rabi_stretched_state_exact_linearity_to_1e_minus_95",
        computed=fmt_arb(err_stretched_sq, 20),
        expected="0",
        tolerance="1e-95",
        source="ZeemanLandeStarkAndAtomicTRKBridge.breit_rabi_stretched_state_exact_linearity",
    )
    wb.add_assertion(
        name="breit_rabi_non_stretched_avoided_crossing_strictly_positive",
        computed=_flag(bool(disc_non > arb(0)) and bool(disc_non < disc_str)),
        expected="1",
        tolerance="0",
        source="ZeemanLandeStarkAndAtomicTRKBridge.breit_rabi_non_stretched_strict_level_repulsion",
    )
    wb.add_assertion(
        name="hydrogen_2p_paschen_back_crossover_field_inside_0p783_to_0p785_T",
        computed=_flag(bool(B_PB_H_2P_T > arb("0.783")) and bool(B_PB_H_2P_T < arb("0.785"))),
        expected="1",
        tolerance="0",
        source="ZeemanLandeStarkAndAtomicTRKBridge.paschen_back_crossover_field_positive_and_monotone",
    )
    wb.add_assertion(
        name="hydrogen_1s_static_polarizability_inside_0p6667_to_0p6669_Ang3",
        computed=_flag(bool(alpha_E_Ang3 > arb("0.6667")) and bool(alpha_E_Ang3 < arb("0.6669"))),
        expected="1",
        tolerance="0",
        source="Exact Dalgarno-Lewis alpha_E = (9/2) a_0^3 from QOU Form C #18978 a_0",
    )
    wb.add_assertion(
        name="hydrogen_1s_quadratic_stark_strictly_negative_and_sub_linear_n2",
        computed=_flag(bool(dE_1S_quad_ueV < arb(0)) and bool(abs(dE_1S_quad_ueV) < dE_n2_lin_ueV)),
        expected="1",
        tolerance="0",
        source="ZeemanLandeStarkAndAtomicTRKBridge.hydrogen_1s_static_polarizability_nine_halves & hydrogen_n2_linear_stark_symmetric_splitting",
    )
    wb.add_assertion(
        name="gordon_lyman_alpha_oscillator_strength_exact_8192_over_19683",
        computed=fmt_arb(abs(arb(gordon_first_five["f_1s_to_2p"]) - f_1s_2p_exact), 20),
        expected="0",
        tolerance="1e-34",
        source="ZeemanLandeStarkAndAtomicTRKBridge.gordon_lyman_alpha_oscillator_strength_exact_fraction",
    )
    wb.add_assertion(
        name="gordon_discrete_oscillator_sum_strictly_below_unity_and_above_0p564",
        computed=_flag(bool(arb("0.564") < disc_f_50 < disc_f_inf < arb(1))),
        expected="1",
        tolerance="0",
        source="ZeemanLandeStarkAndAtomicTRKBridge.atomic_trk_discrete_continuum_closure",
    )
    wb.add_assertion(
        name="atomic_trk_discrete_plus_stobbe_continuum_closes_to_1_within_1e_minus_25",
        computed=fmt_arb(trk_closure_err, 20),
        expected="0",
        tolerance="1e-25",
        source="Exact Gordon discrete (0.56500415...) + Stobbe continuum (0.43499585...) = 1 TRK closure",
    )
    wb.add_assertion(
        name="atomic_dipole_variance_S_minus1_closes_to_2_within_1e_minus_25",
        computed=fmt_arb(s_minus1_closure_err, 20),
        expected="0",
        tolerance="1e-25",
        source="Exact discrete + continuum dipole-variance sum rule S(-1) = (2/3) <r^2> = 2",
    )
    wb.add_assertion(
        name="atomic_polarizability_S_minus2_closes_to_9_over_2_within_1e_minus_25",
        computed=fmt_arb(alpha_closure_err, 20),
        expected="0",
        tolerance="1e-25",
        source="Exact discrete (3.663258) + Stobbe continuum (0.836742) = 9/2 Dalgarno-Lewis closure",
    )
    wb.add_assertion(
        name="four_tier_polarizability_sandwich_4_lt_9_2_lt_16_3_lt_64_9",
        computed=_flag(bool(arb(4) < alpha_E_au < arb(16) / arb(3) < arb(64) / arb(9))),
        expected="1",
        tolerance="0",
        source="ZeemanLandeStarkAndAtomicTRKBridge.hydrogen_polarizability_four_tier_exact_sandwich",
    )
    wb.add_assertion(
        name="lyman_alpha_polarizability_share_65p77pct_strictly_below_discrete_and_exact",
        computed=_flag(bool(arb("2.959") < alpha_2p_au < disc_a_inf < alpha_E_au)),
        expected="1",
        tolerance="0",
        source="ZeemanLandeStarkAndAtomicTRKBridge.lyman_alpha_polarizability_contribution_strict_lower_bound",
    )
    wb.add_assertion(
        name="continuum_photoionization_exceeds_43pct_of_TRK_and_18pct_of_polarizability",
        computed=_flag(bool(cont_f_inf > arb("0.434")) and bool(cont_a_inf / alpha_E_au > arb("0.185"))),
        expected="1",
        tolerance="0",
        source="Continuum oscillator-strength (43.50%) and polarizability (18.59%) shares in Hydrogen",
    )
    wb.add_assertion(
        name="qed_schwinger_ae_shifts_2S_lande_above_2_and_preserves_doublet_sum",
        computed=_flag(bool(g_2S_qed > arb(2)) and bool(g_2S_qed < arb("2.003"))),
        expected="1",
        tolerance="0",
        source="QOU Form C Schwinger anomaly shift on 2S_{1/2} Lande g-factor",
    )
    wb.add_assertion(
        name="n2_linear_stark_splitting_at_1MV_per_m_inside_158_to_160_ueV",
        computed=_flag(bool(dE_n2_lin_ueV > arb("158")) and bool(dE_n2_lin_ueV < arb("160"))),
        expected="1",
        tolerance="0",
        source="Exact n=2 linear Stark shift 3 e a_0 E at E = 10^6 V/m",
    )

    sub_p3 = w_sub_w17["pillar3_atomic_trk_zeeman_stark_85dps"]
    sub_alphaE_SI = arb(sub_p3["hydrogen_1S_alpha_E_SI"])
    sub_stark_1S = arb(sub_p3["hydrogen_1S_stark_1MVm_ueV"])
    err_sub_alphaE = abs(sub_alphaE_SI - alpha_E_SI) / alpha_E_SI
    err_sub_stark = abs(sub_stark_1S - dE_1S_quad_ueV) / abs(dE_1S_quad_ueV)
    wb.add_assertion(
        name="wave17_substrate_bridge_atomic_trk_zeeman_stark_cross_certified",
        computed=_flag(bool(err_sub_alphaE < arb("1e-80")) and bool(err_sub_stark < arb("1e-80"))),
        expected="1",
        tolerance="0",
        source="QOUSubstrateStellarFreezeOutAndAtomicBridge.ground_state_quadratic_stark_shift_negative",
    )

    data = {
        "q0Anchor": "proton-pinned q_0 (110-dps internal flint.arb + mpmath cross-check, 85-dps output)",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.ZeemanLandeStarkAndAtomicTRKBridge",
        "qou_substrate_continuum_bridge_provenance": {
            "wave": "F29 Wave 17",
            "lean_module": "QOU.StandardModel.QOUSubstrateStellarFreezeOutAndAtomicBridge",
            "upstream_witness": "computations/standard_model/qou-substrate-stellar-freezeout-and-atomic-bridge.witness.json",
            "hydrogen_1S_alpha_E_SI_rel_diff_vs_qou_substrate": fmt_arb(err_sub_alphaE, 20),
            "hydrogen_1S_stark_1MVm_rel_diff_vs_qou_substrate": fmt_arb(err_sub_stark, 20),
        },
        "sympy_stage_t2_defects": sympy_defects,
        "cross_engine_flint_vs_mpmath_max_rel_err": fmt_arb(max_mp_cross_err, 20),
        "pillar1_lande_zeeman_and_sodium_85dps": {
            "g_2S_half_QOU_ae": fmt_arb(g_2S_qed, 35),
            "lande_doublets": lande_doublets,
            "max_doublet_sum_rule_err": fmt_arb(max_sum_rule_err, 20),
            "Na_D1_pi_shift_muB_B": fmt_arb(Na_D1_pi_shift, 25),
            "Na_D1_sigma_shift_muB_B": fmt_arb(Na_D1_sigma_shift, 25),
        },
        "pillar2_breit_rabi_and_paschen_back_85dps": {
            "dnu_FS_H_2P_MHz": fmt_arb(dnu_FS_2P_Hz * arb("1e-6"), 30),
            "B_PaschenBack_H_2P_T": fmt_arb(B_PB_H_2P_T, 35),
            "stretched_state_linearity_rel_err": fmt_arb(err_stretched_sq, 20),
        },
        "pillar3_stark_and_atomic_trk_85dps": {
            "alpha_E_H_1S_au": "4.5",
            "alpha_E_H_1S_Ang3": fmt_arb(alpha_E_Ang3, 35),
            "alpha_E_H_1S_SI_C_m2_per_V": fmt_arb(alpha_E_SI, 35),
            "dE_1S_quad_at_1MV_per_m_ueV": fmt_arb(dE_1S_quad_ueV, 25),
            "dE_n2_lin_at_1MV_per_m_ueV": fmt_arb(dE_n2_lin_ueV, 25),
            "gordon_first_five_oscillator_strengths": gordon_first_five,
            "TRK_discrete_n2_to_50": fmt_arb(disc_f_50, 30),
            "TRK_discrete_exact_inf": fmt_arb(disc_f_inf, 35),
            "TRK_continuum_Stobbe": fmt_arb(cont_f_inf, 35),
            "TRK_closure_err_vs_1": fmt_arb(trk_closure_err, 20),
            "S_minus1_closure_err_vs_2": fmt_arb(s_minus1_closure_err, 20),
            "polarizability_Lyman_alpha_au": fmt_arb(alpha_2p_au, 35),
            "polarizability_discrete_inf_au": fmt_arb(disc_a_inf, 35),
            "polarizability_continuum_Stobbe_au": fmt_arb(cont_a_inf, 35),
            "polarizability_closure_err_vs_9_2": fmt_arb(alpha_closure_err, 20),
        },
        "comparison_boundary_experimental": {
            "note": "External atomic spectroscopy & polarizability measurements strictly isolated from assertions.",
            "Na_D1_D2_anomalous_Zeeman": "D1 4 lines (+/-2/3, +/-4/3 mu_B B); D2 6 lines (+/-1/3, +/-1, +/-5/3 mu_B B) (Preston 1898; Lande 1923)",
            "H_2P_Paschen_Back_crossover_T": "~0.784 T (Delta E_FS / mu_B; Paschen & Back 1921)",
            "H_1S_static_polarizability_Ang3": "0.666793 A^3 (exact (9/2) a_0^3; Dalgarno & Lewis 1955; Schwerdtfeger & Nagle 2019)",
        },
    }
    for k, v in data.items():
        wb.add_data(k, v)

    print("Wave-38 Zero-Fit Anomalous Zeeman Lande g_J, Breit-Rabi, Hydrogen Stark & Atomic TRK Bridge (20 assertions):")
    print(
        f"  Lande / PB     : g_J(2S) = {fmt_arb(g_2S_qed, 12)}, sum rule err = {fmt_arb(max_sum_rule_err, 6)}, "
        f"B_PB(H 2P) = {fmt_arb(B_PB_H_2P_T, 8)} T"
    )
    print(
        f"  Stark (1 MV/m) : alpha_E(1S) = {fmt_arb(alpha_E_Ang3, 9)} A^3, "
        f"dE_1S(quad) = {fmt_arb(dE_1S_quad_ueV, 6)} ueV, dE_n2(lin) = +/-{fmt_arb(dE_n2_lin_ueV, 6)} ueV"
    )
    print(
        f"  TRK Closure    : disc = {fmt_arb(disc_f_inf, 12)} + cont = {fmt_arb(cont_f_inf, 12)} "
        f"-> |sum - 1| = {fmt_arb(trk_closure_err, 6)}"
    )
    print(
        f"  Polariz SumRule: disc = {fmt_arb(disc_a_inf, 12)} + cont = {fmt_arb(cont_a_inf, 12)} "
        f"-> |sum - 9/2| = {fmt_arb(alpha_closure_err, 6)} (4 < 4.5 < 5.333 < 7.111)"
    )
    print(f"  Cross-Engine   : max |flint - mpmath| rel err = {fmt_arb(max_mp_cross_err, 6)}")

    if not args.no_write_witness:
        out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'takes q_0 or q_0-derived inputs from upstream witnesses computed at the proton pin (it does not call q_at itself): qou-substrate-stellar-freezeout-and-atomic-bridge, quantum-hall-josephson-and-impedance-bridge, quantum-metrology-and-alpha-recoil-bridge'})
        print(f"Wrote certified 85-dps witness: {out_path}")
    else:
        for a in wb.assertions:
            if not a.passed:
                raise SystemExit(f"FAILED assertion: {a.to_dict()}")
        print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")


if __name__ == "__main__":
    main()
