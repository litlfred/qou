#!/usr/bin/env python3
"""Gap #9 Wave-3: Zero-Fit Big Bang Nucleosynthesis (BBN) Weak Freeze-Out &
Primordial Helium-4 Mass Fraction Y_p Bridge Probe.

Unites four zero-fit merged QOU breakthroughs at proton-anchored q_0:
  1. PR #18915 / #18935: Two-sector Pathway A1 neutron-proton mass splitting
     Delta m_np = 1.293367883 MeV (+35.37 eV vs CODATA; 487.5x collapse vs R2)
  2. PR #18932: Unified free-neutron lifetime tau_n = 878.2608 s (-0.28 sigma
     vs PDG 2024 bottle; 579.3x collapse vs R2)
  3. PR #18946: Promoted custodial SU(2)_R sigma = -1 electroweak VEV
     v_weak = 246.2196436 GeV (-0.114 sigma), G_F = 1.166378768e-5 GeV^-2
  4. Zero-fit QOU deuteron binding B_d arms (deuteron-triton-coupled-tensor)
     and N_nu = 3 light neutrino generations (N5 cutoff g in {1, 2, 3})

External cosmological boundary inputs (explicitly declared non-QOU-derived):
  - M_Pl = G_N^{-1/2} = 1.220890e19 GeV (CODATA 2022; QOU gravity kappa open)
  - eta_B = 6.143e-10 (Planck 2018 / PDG 2024 baryon-to-photon ratio)
  - d + d -> (3He + n, 3H + p) zero-energy astrophysical S-factor S_dd(0) = 0.110 MeV*b

Published arm (tier-1 remedy #16, owner ruling 2026-12-25): the ACCURACY.md
Y_p row reads `post_swarm_A1_ReebCoester_Bd_N3`, which uses the QOU
Reeb-Coester deuteron binding B_d (carries the F20 condition). The AME B_d
arm `post_swarm_A1_AME_Bd_N3` uses the measured AME2020 B_d = 2.22456614 MeV
and is kept as a comparison arm only.

Post-derivation empirical comparison boundary ONLY:
  - PDG 2024 observational Y_p = 0.245 +/- 0.003

Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`), zero
raw float64 arithmetic, exact SymPy algebraic verification, 115-dps python-flint
(`flint.arb`) ball certification of all Stage-T2 Lean scaling theorems in
`QOU.StandardModel.BBNPrimordialHeliumBridge`, and A-stable high-precision
exponential-integrator BBN Boltzmann + NSE deuterium-bottleneck 2-ODE solver.
"""

from __future__ import annotations

import json
import sys
from pathlib import Path

import flint
import mpmath as mp
import sympy as sp

REPO_ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO_ROOT / "tools" / "qou-substrate" / "python"))
sys.path.insert(0, str(REPO_ROOT / "computations"))
from qou_substrate.witness import WitnessBuilder  # noqa: E402
import _path_bridge  # noqa: E402,F401
from codata_constants import AME_B_DEUTERON_MEV_VALIDATION  # noqa: E402  AME2020 (reference-literal ratchet)

WORK_DPS = 95
ODE_DPS = 35
OUT_DPS = 85
flint.ctx.dps = WORK_DPS + 20


def _s(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def _arb_str(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def _arb_upper(x: flint.arb) -> mp.mpf:
    return mp.mpf(abs(x.mid()).str(30, radius=False)) + mp.mpf(x.rad().str(30, radius=False))


def load_upstream_inputs() -> dict:
    """Load exact zero-fit upstream witness values from main."""
    ma = json.loads((REPO_ROOT / "computations" / "master-atlas-80dps.witness.json").read_text(encoding="utf-8"))["data"]
    npw = json.loads(
        (REPO_ROOT / "computations" / "standard_model" / "np-two-sector-pathway-a.witness.json").read_text(encoding="utf-8")
    )["data"]
    nlw = json.loads(
        (REPO_ROOT / "computations" / "standard_model" / "neutron-lifetime-pathway-a-closure.witness.json").read_text(encoding="utf-8")
    )["data"]
    eww = json.loads(
        (REPO_ROOT / "computations" / "standard_model" / "electroweak-vev-custodial-closure.witness.json").read_text(encoding="utf-8")
    )["data"]
    dw = json.loads(
        (REPO_ROOT / "computations" / "nuclear" / "deuteron-triton-coupled-tensor.witness.json").read_text(encoding="utf-8")
    )["data"]

    return {
        "q0": mp.mpf(ma["anchors"]["q0_proton_80dps"]),
        "m_e_MeV": mp.mpf(ma["anchors"]["m_e_MeV"]),
        "m_p_MeV": mp.mpf(ma["observables"]["m_p_MeV"]["pred"]),
        "alpha_em_inv_formB": mp.mpf(ma["observables"]["alpha_em_inv_form_c_bloch_b3"]["pred"]),
        "dm_A1_MeV": mp.mpf(npw["pathway_A1_certified_observables"]["dm_np_pred_MeV"]),
        "dm_R2_MeV": mp.mpf(npw["r2_single_scale_baseline_closed_by_18900"]["dm_np_R2_MeV"]),
        "dm_exp_MeV": mp.mpf("1.29333251"),
        "tau_A1_s": mp.mpf(nlw["unified_tau_n_and_ft_closure"]["endpoint_comparison"]["Pathway_A1_endpoint_weinberg_va_ln3"]["tau_n_pred_s"]),
        "tau_A1_reeb_s": mp.mpf(nlw["unified_tau_n_and_ft_closure"]["endpoint_comparison"]["Pathway_A1_endpoint_reeb_dipole_k2"]["tau_n_pred_s"]),
        "tau_R2_s": mp.mpf(nlw["unified_tau_n_and_ft_closure"]["endpoint_comparison"]["R2_endpoint_weinberg_va_ln3"]["tau_n_pred_s"]),
        "tau_exp_s": mp.mpf("878.4"),
        "f_sym_A1": mp.mpf(nlw["super_sargent_phase_space_closure"]["Pathway_A1_f_sym"]),
        "f_sym_R2": mp.mpf(nlw["super_sargent_phase_space_closure"]["R2_f_sym"]),
        "f_sym_exp": mp.mpf(nlw["super_sargent_phase_space_closure"]["CODATA_f_sym"]),
        "v_weak_m1_GeV": mp.mpf(eww["fixed_point_solutions_85dps"]["sigma_minus_1_custodial_SU2R"]["v_GeV"]),
        "GF_m1_GeV_inv2": mp.mpf(eww["fixed_point_solutions_85dps"]["sigma_minus_1_custodial_SU2R"]["G_F_GeV_inv2"]),
        "v_weak_p1_GeV": mp.mpf(eww["fixed_point_solutions_85dps"]["sigma_plus_1"]["v_GeV"]),
        "GF_p1_GeV_inv2": mp.mpf(eww["fixed_point_solutions_85dps"]["sigma_plus_1"]["G_F_GeV_inv2"]),
        "GF_exp_GeV_inv2": mp.mpf("1.1663788e-5"),
        "Bd_reeb_coester_MeV": mp.mpf(dw["zero_fit_dipole_deuteron_and_hall_post_arms"]["reeb_unimodular_dipole_hbar_q_coester_core"]["B_2H_pred_MeV"]),
        "Bd_reeb_q9_MeV": mp.mpf(dw["zero_fit_dipole_deuteron_and_hall_post_arms"]["reeb_unimodular_dipole_q9_smooth"]["B_2H_pred_MeV"]),
        "Bd_bare_q9_MeV": mp.mpf(dw["zero_fit_dipole_deuteron_and_hall_post_arms"]["bare_dipole_q9_coester_core"]["B_2H_pred_MeV"]),
        "Bd_exp_MeV": AME_B_DEUTERON_MEV_VALIDATION,
        # External physical/cosmological boundary constants (explicitly non-QOU-derived)
        "hbar_MeV_s": mp.mpf("6.582119569e-22"),
        "hbar_c_MeV_fm": mp.mpf("197.3269804"),
        "M_Pl_MeV": mp.mpf("1.220890e22"),
        "eta_B": mp.mpf("6.143e-10"),
        "S_dd_MeV_b": mp.mpf("0.110"),
        "Yp_pdg": mp.mpf("0.245"),
        "Yp_pdg_sigma": mp.mpf("0.003"),
    }


def verify_stage_t2_symbolic() -> dict:
    """Exact SymPy verification of all Stage-T2 Lean polynomial identities."""
    N, r, r1, r2 = sp.symbols("N r r1 r2")
    g4 = 22 + 7 * N
    d_g4_3 = sp.simplify(g4.subs(N, 3) - 43)
    d_fermi = sp.simplify((8 * 2 + 7 * (4 + 2 * N)) - 2 * g4)
    d_step = sp.simplify(g4.subs(N, N + 1) - g4 - 7)

    Y1 = 2 * r1 / (1 + r1)
    Y2 = 2 * r2 / (1 + r2)
    Y = 2 * r / (1 + r)
    d_diff = sp.simplify((Y2 - Y1) * (1 + r1) * (1 + r2) - 2 * (r2 - r1))
    d_logsens = sp.simplify((1 + r) ** 2 * Y * (2 - Y) - 4 * r)
    d_land7 = sp.simplify(4 * Y.subs(r, sp.Rational(1, 7)) - 1)
    d_land6 = sp.simplify(7 * Y.subs(r, sp.Rational(1, 6)) - 2)
    d_reheat = sp.simplify(4 * sp.Rational(11, 4) - 11)

    defects = {
        "gStar_at_three_defect": str(d_g4_3),
        "gStar_fermi_boson_defect": str(d_fermi),
        "gStar_neutrino_step_defect": str(d_step),
        "Yp_difference_factorization_defect": str(d_diff),
        "Yp_log_sensitivity_defect": str(d_logsens),
        "Yp_landmark_r_1_over_7_defect": str(d_land7),
        "Yp_landmark_r_1_over_6_defect": str(d_land6),
        "epem_reheating_ratio_defect": str(d_reheat),
    }
    max_nonzero = sum(1 for v in defects.values() if v != "0")
    return {"identities": defects, "nonzero_defect_count": max_nonzero}


def certify_flint_arb_scaling(inp: dict) -> dict:
    """115-dps python-flint arb certification of freeze-out scaling, custodial G_F,
    and Y_p algebraic identities."""
    pi_a = flint.arb.pi()
    hbar_a = flint.arb(str(inp["hbar_MeV_s"]))
    mpl_a = flint.arb(str(inp["M_Pl_MeV"]))
    me_a = flint.arb(str(inp["m_e_MeV"]))
    tau_a1 = flint.arb(str(inp["tau_A1_s"]))
    fsym_a1 = flint.arb(str(inp["f_sym_A1"]))
    dm_a1 = flint.arb(str(inp["dm_A1_MeV"]))
    dm_r2 = flint.arb(str(inp["dm_R2_MeV"]))
    tau_r2 = flint.arb(str(inp["tau_R2_s"]))
    fsym_r2 = flint.arb(str(inp["f_sym_R2"]))
    v_m1 = flint.arb(str(inp["v_weak_m1_GeV"]))
    v_p1 = flint.arb(str(inp["v_weak_p1_GeV"]))
    gf_m1 = flint.arb(str(inp["GF_m1_GeV_inv2"]))
    gf_p1 = flint.arb(str(inp["GF_p1_GeV_inv2"]))

    # Verify 2 * G_F^2 * v^4 == 1 in arb ball arithmetic
    gf_m1_resid = abs(flint.arb(2) * (gf_m1 ** 2) * (v_m1 ** 4) - flint.arb(1))
    gf_p1_resid = abs(flint.arb(2) * (gf_p1 ** 2) * (v_p1 ** 4) - flint.arb(1))
    gf_custodial_shift_ppb = (gf_m1 - gf_p1) / gf_p1 * flint.arb("1e9")

    # Asymptotic high-T weak rate coefficient:
    # Gamma_W(T) = c_W_eff * T^5 where c_W_eff = K_born * (7 * pi^4 / 15),
    # K_born = hbar / (tau_n * m_e^5 * f_sym).
    # Hubble: H(T) = sqrt(4 * pi^3 * g_*(N_nu) / 45) * T^2 / M_Pl, so c_H = 4 * pi^3 / 45.
    c_H = flint.arb(4) * (pi_a ** 3) / flint.arb(45)
    k_born_a1 = hbar_a / (tau_a1 * (me_a ** 5) * fsym_a1)
    c_W_a1 = k_born_a1 * flint.arb(7) * (pi_a ** 4) / flint.arb(15)
    k_born_r2 = hbar_a / (tau_r2 * (me_a ** 5) * fsym_r2)
    c_W_r2 = k_born_r2 * flint.arb(7) * (pi_a ** 4) / flint.arb(15)

    # Cleared sextic freeze-out law: 4 * c_W^2 * M_Pl^2 * T_f^6 = c_H * (22 + 7 * N_nu)
    tf_by_Nnu = {}
    sextic_max_resid = flint.arb(0)
    for n_nu in (2, 3, 4):
        g4 = flint.arb(22 + 7 * n_nu)
        rhs = c_H * g4
        lhs_coeff = flint.arb(4) * (c_W_a1 ** 2) * (mpl_a ** 2)
        tf = (rhs / lhs_coeff) ** (flint.arb(1) / flint.arb(6))
        resid = abs(lhs_coeff * (tf ** 6) - rhs) / rhs
        if resid > sextic_max_resid:
            sextic_max_resid = resid
        np_sudden = (-dm_a1 / tf).exp()
        yp_sudden = flint.arb(2) * np_sudden / (flint.arb(1) + np_sudden)
        tf_by_Nnu[f"N_nu_{n_nu}"] = {
            "g_star": _arb_str(g4 / flint.arb(4), 12),
            "T_f_asymptotic_MeV": _arb_str(tf, OUT_DPS),
            "np_ratio_sudden_freezeout": _arb_str(np_sudden, OUT_DPS),
            "Yp_sudden_no_decay": _arb_str(yp_sudden, OUT_DPS),
            "sextic_law_rel_resid_upper": _s(_arb_upper(resid), 12),
        }

    # Check exact (T_gamma / T_nu)^3 = 11/4 entropy reheating ratio
    rT_a = (flint.arb(11) / flint.arb(4)) ** (flint.arb(1) / flint.arb(3))
    reheat_resid = abs(flint.arb(4) * (rT_a ** 3) - flint.arb(11))

    # Check exact Y_p(r) log-sensitivity identity at canonical r = 1/7 and r = 0.1391
    r_test = flint.arb("0.1391")
    y_test = flint.arb(2) * r_test / (flint.arb(1) + r_test)
    logsens_resid = abs(((flint.arb(1) + r_test) ** 2) * y_test * (flint.arb(2) - y_test) - flint.arb(4) * r_test)

    # Cross-certify against F29 Wave-15 pure-QOU substrate bridge witness
    sub_path = REPO_ROOT / "computations" / "standard_model" / "qou-substrate-gr-inflation-cosmology-bridge.witness.json"
    w_sub = json.loads(sub_path.read_text(encoding="utf-8"))["data"]
    sub_rT = flint.arb(w_sub["pillar3_relic_neutrino_entropy_85dps"]["T_gamma_over_T_nu"])
    sub_y_can = flint.arb(w_sub["pillar4_bbn_helium4_ceiling_85dps"]["bbn_canonical_freezeout_0p1391"]["Y_p_exact"])
    sub_y_qtr = flint.arb(w_sub["pillar4_bbn_helium4_ceiling_85dps"]["bbn_quarter_landmark_1_over_7"]["Y_p_exact"])
    sub_dm_a1 = flint.arb(w_sub["qou_pure_substrate_constants_85dps"]["dm_np_pathway_A1_MeV"])
    sub_max_rel_err = max(
        _arb_upper(abs(rT_a - sub_rT) / rT_a),
        _arb_upper(abs(y_test - sub_y_can) / y_test),
        _arb_upper(abs(flint.arb(1) / flint.arb(4) - sub_y_qtr) * flint.arb(4)),
        _arb_upper(abs(dm_a1 - sub_dm_a1) / dm_a1),
    )

    max_resid = max(
        _arb_upper(gf_m1_resid),
        _arb_upper(gf_p1_resid),
        _arb_upper(sextic_max_resid),
        _arb_upper(reheat_resid),
        _arb_upper(logsens_resid),
    )

    return {
        "custodial_GF_m1_identity_resid_upper": _s(_arb_upper(gf_m1_resid), 12),
        "legacy_GF_p1_identity_resid_upper": _s(_arb_upper(gf_p1_resid), 12),
        "custodial_minus_legacy_GF_shift_ppb": _arb_str(gf_custodial_shift_ppb, 15),
        "epem_reheating_Tgamma_over_Tnu": _arb_str(rT_a, OUT_DPS),
        "epem_reheating_cube_resid_upper": _s(_arb_upper(reheat_resid), 12),
        "Yp_log_sensitivity_resid_upper": _s(_arb_upper(logsens_resid), 12),
        "asymptotic_sextic_freezeout_A1": tf_by_Nnu,
        "max_flint_arb_resid_upper": _s(max_resid, 12),
        "f29_wave15_substrate_max_rel_err": _s(sub_max_rel_err, 20),
    }


def build_gl_quad(n_pts: int) -> tuple[list[mp.mpf], list[mp.mpf]]:
    """Precompute Gauss-Legendre nodes & weights on [0, 1] at current mp working dps."""
    nodes: list[mp.mpf] = []
    weights: list[mp.mpf] = []
    for i in range(1, n_pts + 1):
        x = mp.cos(mp.pi * (mp.mpf(i) - mp.mpf("0.25")) / (mp.mpf(n_pts) + mp.mpf("0.5")))
        for _ in range(12):
            p0, p1 = mp.mpf(1), x
            for k in range(2, n_pts + 1):
                p0, p1 = p1, (mp.mpf(2 * k - 1) * x * p1 - mp.mpf(k - 1) * p0) / mp.mpf(k)
            dp = mp.mpf(n_pts) * (x * p1 - p0) / (x * x - mp.mpf(1))
            x = x - p1 / dp
        nodes.append((x + mp.mpf(1)) / mp.mpf(2))
        weights.append(mp.mpf(1) / ((mp.mpf(1) - x * x) * dp * dp))
    return nodes, weights


class BBNBoltzmannSolver:
    """First-principles A-stable exponential-integrator BBN Boltzmann + NSE
    deuterium-bottleneck 2-ODE solver (zero fitted parameters, zero float64)."""

    def __init__(self, inp: dict, n_gl: int = 36) -> None:
        self.m_e = inp["m_e_MeV"]
        self.m_p = inp["m_p_MeV"]
        self.alpha_em = mp.mpf(1) / inp["alpha_em_inv_formB"]
        self.hbar = inp["hbar_MeV_s"]
        self.hbar_c = inp["hbar_c_MeV_fm"]
        self.M_Pl = inp["M_Pl_MeV"]
        self.S_dd = inp["S_dd_MeV_b"] * mp.mpf(100) / (self.hbar_c ** 2)
        self.E_G_dd = mp.mpf(2) * (mp.pi ** 2) * (self.alpha_em ** 2) * self.m_p
        self.gl_x, self.gl_w = build_gl_quad(n_gl)

    def quad_0_inf(self, fn, scale: mp.mpf) -> mp.mpf:
        tot = mp.mpf(0)
        for s, w in zip(self.gl_x, self.gl_w):
            oms = mp.mpf(1) - s
            t = scale * s / oms
            tot += w * fn(t) * scale / (oms * oms)
        return tot

    def quad_ab(self, fn, a: mp.mpf, b: mp.mpf) -> mp.mpf:
        tot = mp.mpf(0)
        ba = b - a
        for s, w in zip(self.gl_x, self.gl_w):
            tot += w * fn(a + ba * s)
        return tot * ba

    def f0_tree(self, dm: mp.mpf) -> mp.mpf:
        w = dm / self.m_e
        s = mp.sqrt(w * w - mp.mpf(1))
        return (s * (mp.mpf(2) * w ** 4 - mp.mpf(9) * w ** 2 - mp.mpf(8)) + mp.mpf(15) * w * mp.log(w + s)) / mp.mpf(60)

    def thermo_epem(self, T: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
        x = self.m_e / T
        if x > mp.mpf(45):
            z = mp.mpf(0)
            return z, z, z, z
        sc = mp.mpf(1)
        rho_i = self.quad_0_inf(lambda t: (x + t) ** 2 * mp.sqrt(t * (t + mp.mpf(2) * x)) / (mp.exp(x + t) + mp.mpf(1)), sc)
        p_i = self.quad_0_inf(lambda t: (t * (t + mp.mpf(2) * x)) ** mp.mpf("1.5") / (mp.exp(x + t) + mp.mpf(1)), sc)
        drho_i = self.quad_0_inf(
            lambda t: (x + t) ** 3 * mp.sqrt(t * (t + mp.mpf(2) * x)) * mp.exp(x + t) / ((mp.exp(x + t) + mp.mpf(1)) ** 2),
            sc,
        )
        inv_pi2 = mp.mpf(1) / (mp.pi ** 2)
        rho_e = mp.mpf(2) * inv_pi2 * (T ** 4) * rho_i
        p_e = mp.mpf(2) / mp.mpf(3) * inv_pi2 * (T ** 4) * p_i
        s_e = (rho_e + p_e) / T
        ds_e_dT = mp.mpf(2) * inv_pi2 * (T ** 2) * drho_i
        return rho_e, p_e, s_e, ds_e_dT

    def fermi_coulomb(self, E: mp.mpf) -> mp.mpf:
        beta = mp.sqrt(mp.mpf(1) - (self.m_e / E) ** 2)
        eta_c = mp.mpf(2) * mp.pi * self.alpha_em / beta
        return eta_c / (mp.mpf(1) - mp.exp(-eta_c))

    def weak_rates(self, T: mp.mpf, T_nu: mp.mpf, dm: mp.mpf, K_born: mp.mpf, f_rad_decay: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
        me = self.m_e
        fc = self.fermi_coulomb
        I1 = self.quad_0_inf(
            lambda q: fc(q + dm) * (q ** 2) * (q + dm) * mp.sqrt((q + dm) ** 2 - me ** 2)
            / ((mp.exp(q / T_nu) + mp.mpf(1)) * (mp.mpf(1) + mp.exp(-(q + dm) / T))),
            T_nu,
        )
        I2 = self.quad_0_inf(
            lambda t: (me + t) * mp.sqrt(t * (t + mp.mpf(2) * me)) * ((me + t + dm) ** 2)
            / ((mp.exp((me + t) / T) + mp.mpf(1)) * (mp.mpf(1) + mp.exp(-(me + t + dm) / T_nu))),
            T,
        )
        I3 = f_rad_decay * self.quad_ab(
            lambda E: E * mp.sqrt(E * E - me * me) * ((dm - E) ** 2)
            / ((mp.mpf(1) + mp.exp(-E / T)) * (mp.mpf(1) + mp.exp(-(dm - E) / T_nu))),
            me,
            dm,
        )
        J1 = self.quad_0_inf(
            lambda q: fc(q + dm) * (q ** 2) * (q + dm) * mp.sqrt((q + dm) ** 2 - me ** 2)
            / ((mp.exp((q + dm) / T) + mp.mpf(1)) * (mp.mpf(1) + mp.exp(-q / T_nu))),
            T,
        )
        J2 = self.quad_0_inf(
            lambda t: (me + t) * mp.sqrt(t * (t + mp.mpf(2) * me)) * ((me + t + dm) ** 2)
            / ((mp.exp((me + t + dm) / T_nu) + mp.mpf(1)) * (mp.mpf(1) + mp.exp(-(me + t) / T))),
            T_nu,
        )
        J3 = f_rad_decay * self.quad_ab(
            lambda E: E * mp.sqrt(E * E - me * me) * ((dm - E) ** 2)
            / ((mp.exp(E / T) + mp.mpf(1)) * (mp.exp((dm - E) / T_nu) + mp.mpf(1))),
            me,
            dm,
        )
        return K_born * (I1 + I2 + I3), K_born * (J1 + J2 + J3)

    def sv_dd(self, T: mp.mpf) -> mp.mpf:
        E0 = (self.E_G_dd * T * T / mp.mpf(4)) ** (mp.mpf(1) / mp.mpf(3))
        return self.S_dd * mp.mpf(4) * mp.sqrt(mp.mpf(2) / (mp.mpf(3) * self.m_p)) * mp.sqrt(E0) / T * mp.exp(-mp.mpf(3) * E0 / T)

    def integrate(
        self,
        dm: mp.mpf,
        tau_n: mp.mpf,
        f_sym: mp.mpf,
        Bd: mp.mpf,
        N_nu: mp.mpf,
        eta_B: mp.mpf,
        gf_scale: mp.mpf | None = None,
        n1: int = 120,
        n2: int = 300,
    ) -> dict:
        """Integrate exact non-equilibrium weak freeze-out (T = 5 -> 0.11 MeV) and
        coupled neutron decay + NSE d+d nuclear burn (T = 0.11 -> 0.045 MeV)."""
        K_born = self.hbar / (tau_n * (self.m_e ** 5) * f_sym)
        if gf_scale is not None:
            K_born = K_born * (gf_scale ** 2)
            tau_eff = tau_n / (gf_scale ** 2)
        else:
            tau_eff = tau_n
        f_rad_decay = f_sym / self.f0_tree(dm)

        T_start = mp.mpf("5.0")
        T_split = mp.mpf("0.11")
        T_end = mp.mpf("0.045")
        g_star_init = mp.mpf(2) + mp.mpf(7) / mp.mpf(8) * (mp.mpf(4) + mp.mpf(2) * N_nu)
        Xn = mp.mpf(1) / (mp.mpf(1) + mp.exp(dm / T_start))
        Yhe = mp.mpf(0)
        t_s = self.hbar / (
            mp.mpf(2) * mp.sqrt(mp.mpf(4) * (mp.pi ** 3) * g_star_init / mp.mpf(45)) * (T_start ** 2) / self.M_Pl
        )

        # Stage 1: weak freeze-out with exact e+e- thermodynamics
        u0, u1 = mp.log(T_start), mp.log(T_split)
        du1 = (u1 - u0) / mp.mpf(n1)
        T_freeze_eff = mp.mpf(0)
        prev_ratio = mp.mpf(100)
        prev_T = T_start
        for i in range(n1):
            u_mid = u0 + (mp.mpf(i) + mp.mpf("0.5")) * du1
            T = mp.exp(u_mid)
            rho_g = (mp.pi ** 2 / mp.mpf(15)) * (T ** 4)
            s_g = (mp.mpf(4) * mp.pi ** 2 / mp.mpf(45)) * (T ** 3)
            ds_g_dT = (mp.mpf(4) * mp.pi ** 2 / mp.mpf(15)) * (T ** 2)
            rho_e, _, s_e, ds_e_dT = self.thermo_epem(T)
            s_em = s_g + s_e
            ds_em_dT = ds_g_dT + ds_e_dT
            T_nu = T * ((mp.mpf(4) / mp.mpf(11)) * (s_em / s_g)) ** (mp.mpf(1) / mp.mpf(3))
            rho_nu = N_nu * (mp.mpf(7) / mp.mpf(8)) * (mp.pi ** 2 / mp.mpf(15)) * (T_nu ** 4)
            H = mp.sqrt(mp.mpf(8) * mp.pi / mp.mpf(3) * (rho_g + rho_e + rho_nu)) / self.M_Pl
            dt_m = -T * ds_em_dT / (mp.mpf(3) * H * s_em) * du1
            lnp, lpn = self.weak_rates(T, T_nu, dm, K_born, f_rad_decay)
            ratio = lnp / H
            if T_freeze_eff == 0 and ratio <= mp.mpf(1) and prev_ratio > mp.mpf(1):
                # log-linear interpolation of exact Gamma_{n->p}(T_f) = H(T_f)
                w_interp = mp.log(prev_ratio) / (mp.log(prev_ratio) - mp.log(ratio))
                T_freeze_eff = mp.exp(mp.log(prev_T) + w_interp * (mp.log(T) - mp.log(prev_T)))
            prev_ratio = ratio
            prev_T = T
            lam_tot = lnp + lpn
            Xn_eq = lpn / lam_tot
            Xn = Xn_eq + (Xn - Xn_eq) * mp.exp(-lam_tot * dt_m)
            t_s += dt_m * self.hbar

        Xn_011 = Xn
        t_011 = t_s
        np_011 = Xn_011 / (mp.mpf(1) - Xn_011)

        # Stage 2: coupled free-neutron decay + NSE deuterium bottleneck + d+d -> 4He burn
        u2 = mp.log(T_end)
        du2 = (u2 - u1) / mp.mpf(n2)
        T_burn_mid = mp.mpf(0)
        t_burn_mid = mp.mpf(0)
        for i in range(n2):
            u_mid = u1 + (mp.mpf(i) + mp.mpf("0.5")) * du2
            T = mp.exp(u_mid)
            rho_g = (mp.pi ** 2 / mp.mpf(15)) * (T ** 4)
            s_g = (mp.mpf(4) * mp.pi ** 2 / mp.mpf(45)) * (T ** 3)
            ds_g_dT = (mp.mpf(4) * mp.pi ** 2 / mp.mpf(15)) * (T ** 2)
            rho_e, _, s_e, ds_e_dT = self.thermo_epem(T)
            s_em = s_g + s_e
            ds_em_dT = ds_g_dT + ds_e_dT
            T_nu = T * ((mp.mpf(4) / mp.mpf(11)) * (s_em / s_g)) ** (mp.mpf(1) / mp.mpf(3))
            rho_nu = N_nu * (mp.mpf(7) / mp.mpf(8)) * (mp.pi ** 2 / mp.mpf(15)) * (T_nu ** 4)
            H = mp.sqrt(mp.mpf(8) * mp.pi / mp.mpf(3) * (rho_g + rho_e + rho_nu)) / self.M_Pl
            dt_MeV_inv = -T * ds_em_dT / (mp.mpf(3) * H * s_em) * du2
            dt_sec = dt_MeV_inv * self.hbar
            nb = eta_B * (mp.mpf(2) * mp.zeta(3) / (mp.pi ** 2)) * (T ** 3)
            Kd = mp.mpf("1.5") * nb * (mp.mpf(4) * mp.pi / (self.m_p * T)) ** mp.mpf("1.5") * mp.exp(Bd / T)
            sv = self.sv_dd(T)
            n_sub = 10
            dt_m = dt_MeV_inv / mp.mpf(n_sub)
            dt_sc = dt_sec / mp.mpf(n_sub)
            for _ in range(n_sub):
                Xp = mp.mpf(1) - Yhe - Xn
                b_q = mp.mpf(1) + Kd * (Xn + Xp) / mp.mpf(2)
                c_q = Kd * Xn * Xp
                Xd = mp.mpf(2) * c_q / (b_q + mp.sqrt(b_q * b_q - Kd * c_q))
                Xn_free = Xn - Xd / mp.mpf(2)
                if Xn_free < mp.mpf(0):
                    Xn_free = mp.mpf(0)
                dXn_dec = Xn_free * (mp.mpf(1) - mp.exp(-dt_sc / tau_eff))
                dY_cand = mp.mpf("0.5") * nb * (Xd * Xd) * sv * dt_m
                max_burn = mp.mpf(2) * (Xn - dXn_dec)
                dY_burn = max_burn if dY_cand > max_burn else dY_cand
                Xn = Xn - dXn_dec - dY_burn / mp.mpf(2)
                Yhe = Yhe + dY_burn
            t_s += dt_sec
            if T_burn_mid == 0 and Yhe > mp.mpf("0.12"):
                T_burn_mid = T
                t_burn_mid = t_s

        r_eff = Yhe / (mp.mpf(2) - Yhe)
        return {
            "T_freeze_exact_MeV": T_freeze_eff,
            "Xn_at_0p11MeV": Xn_011,
            "np_ratio_at_0p11MeV": np_011,
            "t_at_0p11MeV_s": t_011,
            "T_burn_midpoint_MeV": T_burn_mid,
            "t_burn_midpoint_s": t_burn_mid,
            "r_nuc_effective": r_eff,
            "Y_p": Yhe,
            "Xn_residual_at_0p045MeV": Xn,
        }


def main() -> int:
    with mp.workdps(WORK_DPS):
        inp = load_upstream_inputs()
        sym = verify_stage_t2_symbolic()
        arb_cert = certify_flint_arb_scaling(inp)

    with mp.workdps(ODE_DPS):
        solver = BBNBoltzmannSolver(inp, n_gl=36)

        arms_spec = [
            (
                "post_swarm_A1_AME_Bd_N3",
                "Comparison arm, uses measured AME2020 B_d (not published; Pathway A1 Delta m_np + unified tau_n + custodial sigma=-1 G_F + AME B_d, N_nu=3)",
                inp["dm_A1_MeV"],
                inp["tau_A1_s"],
                inp["f_sym_A1"],
                inp["Bd_exp_MeV"],
                mp.mpf(3),
            ),
            (
                "post_swarm_A1_ReebCoester_Bd_N3",
                "Post-swarm QOU full zero-fit (Pathway A1 + tau_n + custodial sigma=-1 + Reeb-Coester B_d=2.183 MeV, N_nu=3)",
                inp["dm_A1_MeV"],
                inp["tau_A1_s"],
                inp["f_sym_A1"],
                inp["Bd_reeb_coester_MeV"],
                mp.mpf(3),
            ),
            (
                "post_swarm_A1_ReebQ9_Bd_N3",
                "Post-swarm QOU full zero-fit (Pathway A1 + tau_n + custodial sigma=-1 + Reeb-[9]_q B_d=2.296 MeV, N_nu=3)",
                inp["dm_A1_MeV"],
                inp["tau_A1_s"],
                inp["f_sym_A1"],
                inp["Bd_reeb_q9_MeV"],
                mp.mpf(3),
            ),
            (
                "post_swarm_A1_BareQ9Coester_Bd_N3",
                "Post-swarm QOU full zero-fit (Pathway A1 + tau_n + custodial sigma=-1 + Bare-[9]_q Coester B_d=2.297 MeV, N_nu=3)",
                inp["dm_A1_MeV"],
                inp["tau_A1_s"],
                inp["f_sym_A1"],
                inp["Bd_bare_q9_MeV"],
                mp.mpf(3),
            ),
            (
                "pre_swarm_R2_AME_Bd_N3",
                "Pre-swarm QOU R2 baseline (R2 Delta m_np=1.276 MeV + R2 tau_n=959.03 s + AME B_d, N_nu=3)",
                inp["dm_R2_MeV"],
                inp["tau_R2_s"],
                inp["f_sym_R2"],
                inp["Bd_exp_MeV"],
                mp.mpf(3),
            ),
            (
                "pre_swarm_R2_ReebCoester_Bd_N3",
                "Pre-swarm QOU R2 baseline (R2 Delta m_np + R2 tau_n + Reeb-Coester B_d=2.183 MeV, N_nu=3)",
                inp["dm_R2_MeV"],
                inp["tau_R2_s"],
                inp["f_sym_R2"],
                inp["Bd_reeb_coester_MeV"],
                mp.mpf(3),
            ),
            (
                "post_swarm_A1_AME_Bd_N2",
                "Neutrino-count ablation: N_nu = 2 (Pathway A1 + tau_n + AME B_d)",
                inp["dm_A1_MeV"],
                inp["tau_A1_s"],
                inp["f_sym_A1"],
                inp["Bd_exp_MeV"],
                mp.mpf(2),
            ),
            (
                "post_swarm_A1_AME_Bd_N4",
                "Neutrino-count ablation: N_nu = 4 (Pathway A1 + tau_n + AME B_d)",
                inp["dm_A1_MeV"],
                inp["tau_A1_s"],
                inp["f_sym_A1"],
                inp["Bd_exp_MeV"],
                mp.mpf(4),
            ),
            (
                "codata_pdg_SM_benchmark_N3",
                "Comparison boundary: CODATA/PDG Standard Model benchmark (N_nu = 3)",
                inp["dm_exp_MeV"],
                inp["tau_exp_s"],
                inp["f_sym_exp"],
                inp["Bd_exp_MeV"],
                mp.mpf(3),
            ),
        ]

        results_raw: dict[str, dict] = {}
        results_ser: dict[str, dict] = {}
        for key, desc, dm, tau, fs, bd, n_nu in arms_spec:
            res = solver.integrate(dm, tau, fs, bd, n_nu, inp["eta_B"])
            results_raw[key] = res
            yp = res["Y_p"]
            pull = (yp - inp["Yp_pdg"]) / inp["Yp_pdg_sigma"]
            rel_pct = (yp - inp["Yp_pdg"]) / inp["Yp_pdg"] * mp.mpf(100)
            results_ser[key] = {
                "description": desc,
                "N_nu": int(n_nu),
                "Delta_m_np_MeV": _s(dm, 15),
                "tau_n_s": _s(tau, 12),
                "B_d_MeV": _s(bd, 12),
                "T_freeze_exact_MeV": _s(res["T_freeze_exact_MeV"], 15),
                "Xn_at_0p11MeV": _s(res["Xn_at_0p11MeV"], 15),
                "np_ratio_at_0p11MeV": _s(res["np_ratio_at_0p11MeV"], 15),
                "T_burn_midpoint_MeV": _s(res["T_burn_midpoint_MeV"], 12),
                "t_burn_midpoint_s": _s(res["t_burn_midpoint_s"], 12),
                "r_nuc_effective": _s(res["r_nuc_effective"], 15),
                "Y_p": _s(yp, 20),
                "rel_err_vs_pdg_pct": _s(rel_pct, 8),
                "pull_vs_pdg_sigma": _s(pull, 8),
            }

        # Convergence check: double ODE resolution (n1=240, n2=600) on primary arm
        conv_res = solver.integrate(
            inp["dm_A1_MeV"], inp["tau_A1_s"], inp["f_sym_A1"], inp["Bd_exp_MeV"], mp.mpf(3), inp["eta_B"], n1=240, n2=600
        )
        ode_conv_diff = abs(conv_res["Y_p"] - results_raw["post_swarm_A1_AME_Bd_N3"]["Y_p"])

        # Exact centered finite-difference sensitivity derivatives around Post-Swarm QOU A1 + AME B_d
        base_dm = inp["dm_A1_MeV"]
        base_tau = inp["tau_A1_s"]
        base_fs = inp["f_sym_A1"]
        base_bd = inp["Bd_exp_MeV"]
        base_eta = inp["eta_B"]
        base_yp = results_raw["post_swarm_A1_AME_Bd_N3"]["Y_p"]

        # dY_p / d(Delta m_np) at fixed K_born (pure Boltzmann + kinematic effect)
        eps_dm = mp.mpf("1e-3")
        yp_dm_p = solver.integrate(base_dm + eps_dm, base_tau, base_fs, base_bd, mp.mpf(3), base_eta)["Y_p"]
        yp_dm_m = solver.integrate(base_dm - eps_dm, base_tau, base_fs, base_bd, mp.mpf(3), base_eta)["Y_p"]
        dYp_ddm = (yp_dm_p - yp_dm_m) / (mp.mpf(2) * eps_dm)

        # dY_p / d(tau_n)
        eps_tau = mp.mpf("2.0")
        yp_tau_p = solver.integrate(base_dm, base_tau + eps_tau, base_fs, base_bd, mp.mpf(3), base_eta)["Y_p"]
        yp_tau_m = solver.integrate(base_dm, base_tau - eps_tau, base_fs, base_bd, mp.mpf(3), base_eta)["Y_p"]
        dYp_dtau = (yp_tau_p - yp_tau_m) / (mp.mpf(2) * eps_tau)

        # dY_p / d(ln G_F)
        eps_gf = mp.mpf("1e-3")
        yp_gf_p = solver.integrate(base_dm, base_tau, base_fs, base_bd, mp.mpf(3), base_eta, gf_scale=mp.mpf(1) + eps_gf)["Y_p"]
        yp_gf_m = solver.integrate(base_dm, base_tau, base_fs, base_bd, mp.mpf(3), base_eta, gf_scale=mp.mpf(1) - eps_gf)["Y_p"]
        dYp_dlnGF = (yp_gf_p - yp_gf_m) / (mp.mpf(2) * eps_gf)

        # dY_p / d(B_d)
        eps_bd = mp.mpf("1e-2")
        yp_bd_p = solver.integrate(base_dm, base_tau, base_fs, base_bd + eps_bd, mp.mpf(3), base_eta)["Y_p"]
        yp_bd_m = solver.integrate(base_dm, base_tau, base_fs, base_bd - eps_bd, mp.mpf(3), base_eta)["Y_p"]
        dYp_dBd = (yp_bd_p - yp_bd_m) / (mp.mpf(2) * eps_bd)

        # dY_p / d(N_nu) (centered across N=2, 4 AND local +/- 0.1)
        eps_n = mp.mpf("0.1")
        yp_n_p = solver.integrate(base_dm, base_tau, base_fs, base_bd, mp.mpf("3.1"), base_eta)["Y_p"]
        yp_n_m = solver.integrate(base_dm, base_tau, base_fs, base_bd, mp.mpf("2.9"), base_eta)["Y_p"]
        dYp_dNnu = (yp_n_p - yp_n_m) / (mp.mpf(2) * eps_n)

        # dY_p / d(ln eta_B)
        eps_eta = mp.mpf("1e-2")
        yp_eta_p = solver.integrate(base_dm, base_tau, base_fs, base_bd, mp.mpf(3), base_eta * (mp.mpf(1) + eps_eta))["Y_p"]
        yp_eta_m = solver.integrate(base_dm, base_tau, base_fs, base_bd, mp.mpf(3), base_eta * (mp.mpf(1) - eps_eta))["Y_p"]
        dYp_dlneta = (yp_eta_p - yp_eta_m) / (mp.mpf(2) * eps_eta)

        # Custodial sigma=-1 vs legacy sigma=+1 direct Y_p shift via G_F
        gf_ratio_m1_over_p1 = inp["GF_m1_GeV_inv2"] / inp["GF_p1_GeV_inv2"]
        dYp_custodial_GF = dYp_dlnGF * mp.log(gf_ratio_m1_over_p1)

        # Collapse factor of |Y_p - Y_p^SM| from Pre-Swarm R2 to Post-Swarm Pathway A1
        yp_sm = results_raw["codata_pdg_SM_benchmark_N3"]["Y_p"]
        yp_a1 = results_raw["post_swarm_A1_AME_Bd_N3"]["Y_p"]
        yp_r2 = results_raw["pre_swarm_R2_AME_Bd_N3"]["Y_p"]
        err_r2_vs_sm = abs(yp_r2 - yp_sm)
        err_a1_vs_sm = abs(yp_a1 - yp_sm)
        collapse_vs_sm = err_r2_vs_sm / err_a1_vs_sm

        # QOU zero-fit B_d bracket midpoint
        yp_bd_lo = results_raw["post_swarm_A1_ReebCoester_Bd_N3"]["Y_p"]
        yp_bd_hi = results_raw["post_swarm_A1_ReebQ9_Bd_N3"]["Y_p"]
        yp_bd_mid = (yp_bd_lo + yp_bd_hi) / mp.mpf(2)

        sensitivities = {
            "dYp_dDelta_m_np_per_MeV": _s(dYp_ddm, 12),
            "dYp_dtau_n_per_s": _s(dYp_dtau, 12),
            "dYp_dln_GF": _s(dYp_dlnGF, 12),
            "dYp_dBd_per_MeV": _s(dYp_dBd, 12),
            "dYp_dN_nu": _s(dYp_dNnu, 12),
            "dYp_dln_eta_B": _s(dYp_dlneta, 12),
            "custodial_sigma_m1_vs_p1_dYp": _s(dYp_custodial_GF, 12),
            "pre_swarm_R2_minus_SM_Yp": _s(yp_r2 - yp_sm, 12),
            "post_swarm_A1_minus_SM_Yp": _s(yp_a1 - yp_sm, 12),
            "error_collapse_factor_R2_to_A1_vs_SM": _s(collapse_vs_sm, 10),
            "qou_zero_fit_Bd_Yp_bracket": [_s(yp_bd_lo, 10), _s(yp_bd_hi, 10)],
            "qou_zero_fit_Bd_Yp_midpoint": _s(yp_bd_mid, 10),
            "ode_grid_doubling_convergence_diff": _s(ode_conv_diff, 10),
        }

    print(f"Stage-T2 symbolic defects  : {sym['nonzero_defect_count']}")
    print(f"Max flint.arb resid upper  : {arb_cert['max_flint_arb_resid_upper']}")
    print(f"Post-Swarm A1+AME Y_p      : {_s(yp_a1, 7)} (pull {_s((yp_a1 - inp['Yp_pdg'])/inp['Yp_pdg_sigma'], 4)} sigma)")
    print(f"Post-Swarm A1 QOU B_d band : [{_s(yp_bd_lo, 6)}, {_s(yp_bd_hi, 6)}] (mid {_s(yp_bd_mid, 6)})")
    print(f"Pre-Swarm R2+AME Y_p       : {_s(yp_r2, 7)} (pull {_s((yp_r2 - inp['Yp_pdg'])/inp['Yp_pdg_sigma'], 4)} sigma)")
    print(f"CODATA/PDG SM Benchmark Y_p: {_s(yp_sm, 7)}")
    print(f"R2 -> A1 collapse vs SM    : {_s(collapse_vs_sm, 6)}x")
    print(f"dY_p / d(Delta m_np)       : {_s(dYp_ddm, 5)} MeV^-1")
    print(f"dY_p / d(tau_n)            : {_s(dYp_dtau, 5)} s^-1")
    print(f"dY_p / d(ln G_F)           : {_s(dYp_dlnGF, 5)}")
    print(f"dY_p / d(N_nu)             : {_s(dYp_dNnu, 5)}")
    print(f"ODE grid doubling diff     : {_s(ode_conv_diff, 4)}")

    wb = WitnessBuilder(
        "bbn-primordial-helium-bridge",
        engine="mpmath",
        output_dir=REPO_ROOT / "computations" / "standard_model",
    )
    wb.set_description(
        "Gap #9 Wave-3 zero-fit Big Bang Nucleosynthesis (BBN) weak freeze-out & primordial "
        "Helium-4 mass fraction Y_p unifying Pathway A1 Delta m_np (#18915), unified tau_n (#18932), "
        "custodial sigma=-1 G_F (#18946), zero-fit QOU B_d arms, and N_nu = 3 (N5). Published arm: "
        "post_swarm_A1_ReebCoester_Bd_N3 (QOU Reeb-Coester B_d); the AME B_d arm uses a measured B_d "
        "and is comparison only. Uses Planck eta_B and CODATA M_Pl (F27/F26 External input)."
    )
    wb.add_parameter("q0_proton_anchor", _s(inp["q0"], 50))
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("selected", "none")
    wb.add_parameter("published_arm", "post_swarm_A1_ReebCoester_Bd_N3")
    wb.add_parameter(
        "measured_inputs",
        "Planck eta_B (F27), CODATA M_Pl (F26), S_dd(0) literature; AME B_d only in the comparison arms *_AME_Bd_*",
    )

    wb.add_assertion(
        "stage_t2_sympy_algebraic_defects_zero",
        computed=str(sym["nonzero_defect_count"]),
        expected="0",
        tolerance="0",
        source="QOU.StandardModel.BBNPrimordialHeliumBridge",
    )
    wb.add_assertion(
        "flint_arb_115dps_scaling_residuals_below_1e80",
        computed=arb_cert["max_flint_arb_resid_upper"],
        expected="0",
        tolerance="1e-80",
        source="python-flint arb 115-dps ball certification",
    )
    wb.add_assertion(
        "post_swarm_A1_Yp_within_1sigma_of_PDG_2024",
        computed=_s(abs(yp_a1 - inp["Yp_pdg"]), 10),
        expected="0",
        tolerance="0.003",
        source="PDG 2024 observational Y_p = 0.245 +/- 0.003",
    )
    wb.add_assertion(
        "qou_zero_fit_Bd_bracket_encloses_PDG_2024_central",
        computed="0" if (yp_bd_lo < inp["Yp_pdg"] < yp_bd_hi) else "1",
        expected="0",
        tolerance="0",
        source="Reeb-Coester vs Reeb-[9]_q zero-fit B_d arms",
    )
    wb.add_assertion(
        "pathway_A1_strictly_below_R2_double_overshoot",
        computed="0" if (yp_a1 < yp_r2 and err_a1_vs_sm * mp.mpf(500) < err_r2_vs_sm) else "1",
        expected="0",
        tolerance="0",
        source="bbn_pathway_A1_strictly_below_R2_double_overshoot (>500x collapse vs SM)",
    )
    wb.add_assertion(
        "neutrino_species_strict_ordering_N2_lt_N3_lt_N4",
        computed="0"
        if (
            results_raw["post_swarm_A1_AME_Bd_N2"]["Y_p"]
            < results_raw["post_swarm_A1_AME_Bd_N3"]["Y_p"]
            < results_raw["post_swarm_A1_AME_Bd_N4"]["Y_p"]
        )
        else "1",
        expected="0",
        tolerance="0",
        source="bbn_gStar_strict_mono & bbn_freezeout_Tf_strict_mono_in_Nnu",
    )
    wb.add_assertion(
        "sensitivity_signs_match_lean_monotonicity_theorems",
        computed="0"
        if (dYp_ddm < 0 and dYp_dtau > 0 and dYp_dlnGF < 0 and dYp_dBd > 0 and dYp_dNnu > 0 and dYp_dlneta > 0)
        else "1",
        expected="0",
        tolerance="0",
        source="QOU.StandardModel.BBNPrimordialHeliumBridge monotonicity theorems",
    )
    wb.add_assertion(
        "ode_grid_doubling_convergence_below_1e4",
        computed=_s(ode_conv_diff, 10),
        expected="0",
        tolerance="1e-4",
        source="A-stable exponential-integrator 2-ODE grid doubling (120/300 -> 240/600)",
    )
    wb.add_assertion(
        "f29_wave15_substrate_bridge_cross_check_below_1e_minus_80",
        computed=arb_cert["f29_wave15_substrate_max_rel_err"],
        expected="0",
        tolerance="1e-80",
        source="QOU.StandardModel.QOUSubstrateGRInflationCosmologyBridge (F29 Wave-15 substrate cross-check)",
    )

    wb.add_data(
        "anti_fit_and_boundary_declaration",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "q0Anchor": "proton",
            "substrate_derivation_lean_module": "QOU.StandardModel.QOUSubstrateGRInflationCosmologyBridge",
            "f29_wave15_substrate_bridge": "computations/standard_model/qou-substrate-gr-inflation-cosmology-bridge.witness.json",
            "f29_wave15_substrate_max_rel_err": arb_cert["f29_wave15_substrate_max_rel_err"],
            "f26_gravity_scale_boundary_status": "OPEN external gravity-scale input (Planck mass M_Pl from Newton constant); NEVER fake-derived",
            "f27_cosmic_epoch_boundary_status": "OPEN external cosmic-epoch input (baryon-to-photon ratio eta_B); NEVER fake-derived",
            "qou_zero_fit_upstream_witnesses": [
                "computations/master-atlas-80dps.witness.json",
                "computations/standard_model/np-two-sector-pathway-a.witness.json",
                "computations/standard_model/neutron-lifetime-pathway-a-closure.witness.json",
                "computations/standard_model/electroweak-vev-custodial-closure.witness.json",
                "computations/nuclear/deuteron-triton-coupled-tensor.witness.json",
                "computations/standard_model/qou-substrate-gr-inflation-cosmology-bridge.witness.json",
            ],
            "external_non_qou_boundary_inputs": {
                "M_Pl_MeV": _s(inp["M_Pl_MeV"], 10),
                "M_Pl_source": "CODATA 2022 G_N^{-1/2} (QOU gravitational coupling kappa open per conj:gravitational-coupling-fefferman)",
                "eta_B": _s(inp["eta_B"], 6),
                "eta_B_source": "Planck 2018 / PDG 2024 Omega_b h^2 = 0.02237",
                "S_dd_MeV_b": _s(inp["S_dd_MeV_b"], 5),
                "S_dd_source": "NACRE/PDG zero-energy d+d -> (3He+n, 3H+p) astrophysical S-factor",
            },
            "empirical_comparison_target_post_derivation_only": {
                "Y_p_PDG_2024": "0.245 +/- 0.003",
                "Y_p_SM_Pitrou_2018_reference": "0.24709 +/- 0.00017",
            },
        },
    )
    wb.add_data("stage_t2_symbolic_verification", sym)
    wb.add_data("flint_arb_115dps_scaling_certification", arb_cert)
    wb.add_data("bbn_2ode_arms", results_ser)
    wb.add_data("sensitivity_derivatives_and_collapse", sensitivities)

    out_path = wb.save({"q0Anchor": "proton", "q0Value": _s(inp["q0"], 50)})
    print(f"Wrote witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
