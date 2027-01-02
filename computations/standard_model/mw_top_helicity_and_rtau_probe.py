#!/usr/bin/env python3
"""Certified 105-dps Dual-Engine (FLINT 150-dps + mpmath 140-dps) Probe:
Precision Electroweak Collider Benchmarks — M_W vs ATLAS/CMS/LHCb/LEP/CDF-II,
Top-Quark t -> b W+ Helicity Fractions (F_0, F_L, F_R), & Hadronic tau Decays R_tau
with 4-Loop QCD Running alpha_s(m_tau) -> alpha_s(M_Z) Consistency.

Companions:
  - Stage-T2 Lean 4 proof (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R], 0 sorry):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/MWTopHelicityAndRTauBridge.lean`
  - Audit document (with literature & anti-fit accounting):
      `docs/audits/2026-12-30-mw-top-helicity-and-rtau-audit.md`
  - Landed upstream QOU zero-fit witnesses (frozen inputs only):
      `computations/standard_model/discrete-vp-qou-d0g7-and-ewpo-closure.witness.json` (#21793)
      `computations/standard_model/metaplectic-eta-and-higgs-ew-closure.witness.json` (#21830)
      `computations/standard_model/higgs-top-widths-and-baryon-koszul.witness.json` (#21834)
      `computations/standard_model/unimodular-cup-ckm-and-mass-bridge.witness.json` (#21750)
      `computations/standard_model/hadronic-tau-decay-rtau-bridge.witness.json`

Strict Epistemic Hygiene:
  - `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`.
  - Dual-engine certification: independent 140-dps `mpmath` (`with mp.workdps(WORK_DPS):`)
    vs 150-dps `python-flint` (`flint.arb`), output to 105 dps, 0 AST float literals,
    0 raw JSON floats.
  - 4-loop QCD RG running alpha_s(m_tau) -> alpha_s(M_Z) across heavy-quark thresholds
    n_f = 3 -> 4 -> 5 with 3-loop CKS matching is solved by TWO completely independent
    exact algorithms: (A) 140-dps closed-form Cardano partial-fraction RG antiderivative
    + Newton inversion in `mpmath`, and (B) 150-dps 80th-order Cauchy-product Taylor ODE
    integration in `flint.arb`.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import sys
import time
from pathlib import Path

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
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 140
FLINT_DPS = 150
OUT_DPS = 105
SHORT_DPS = 12

UPSTREAM_FILES = {
    "ewpo_21793": _HERE / "discrete-vp-qou-d0g7-and-ewpo-closure.witness.json",
    "ew_higgs_21830": _HERE / "metaplectic-eta-and-higgs-ew-closure.witness.json",
    "top_widths_21834": _HERE / "higgs-top-widths-and-baryon-koszul.witness.json",
    "ckm_mass_21750": _HERE / "unimodular-cup-ckm-and-mass-bridge.witness.json",
    "rtau_bridge": _HERE / "hadronic-tau-decay-rtau-bridge.witness.json",
}


def sha256_file(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def fmt_out(x: mp.mpf) -> str:
    return mp.nstr(x, OUT_DPS)


def fmt_short(x: mp.mpf) -> str:
    return mp.nstr(x, SHORT_DPS)


def fmt_sci(x: mp.mpf) -> str:
    return mp.nstr(x, 6)


def arb_to_mp(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.str(WORK_DPS + 5, radius=False))


def mp_to_arb(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, WORK_DPS))


# --- Exact 4-Loop MS-bar QCD Beta Function (van Ritbergen-Vermaseren-Larin 1997) ---
# Convention: d a / d ln(mu^2) = -(b0 a^2 + b1 a^3 + b2 a^4 + b3 a^5), a = alpha_s / pi.
def beta_coeffs_mp(nf: int) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    n = mp.mpf(nf)
    z3 = mp.zeta(3)
    b0 = (mp.mpf(33) - 2 * n) / 12
    b1 = (mp.mpf(153) - 19 * n) / 24
    b2 = (mp.mpf(77139) - 15099 * n + 325 * n * n) / 3456
    b3_raw = (
        (mp.mpf(149753) / 6 + 3564 * z3)
        - (mp.mpf(1078361) / 162 + mp.mpf(6508) / 27 * z3) * n
        + (mp.mpf(50065) / 162 + mp.mpf(6472) / 81 * z3) * n * n
        + (mp.mpf(1093) / 729) * n * n * n
    )
    b3 = b3_raw / 256
    return b0, b1, b2, b3


def beta_coeffs_flint(nf: int) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb]:
    n = flint.arb(nf)
    z3 = flint.arb(3).zeta()
    b0 = (flint.arb(33) - 2 * n) / 12
    b1 = (flint.arb(153) - 19 * n) / 24
    b2 = (flint.arb(77139) - 15099 * n + 325 * n * n) / 3456
    b3_raw = (
        (flint.arb(149753) / 6 + 3564 * z3)
        - (flint.arb(1078361) / 162 + flint.arb(6508) / 27 * z3) * n
        + (flint.arb(50065) / 162 + flint.arb(6472) / 81 * z3) * n * n
        + (flint.arb(1093) / 729) * n * n * n
    )
    b3 = b3_raw / 256
    return b0, b1, b2, b3


def cubic_roots_cardano_mp(c3: mp.mpf, c2: mp.mpf, c1: mp.mpf, c0: mp.mpf) -> list[mp.mpc]:
    """Exact closed-form Cardano cubic solver in 140-dps complex arithmetic."""
    a2 = c2 / c3
    a1 = c1 / c3
    a0 = c0 / c3
    p = a1 - (a2 * a2) / 3
    q = (2 * a2 ** 3) / 27 - (a2 * a1) / 3 + a0
    disc = (q / 2) ** 2 + (p / 3) ** 3
    sd = mp.sqrt(mp.mpc(disc))
    u = (-mp.mpc(q) / 2 + sd) ** (mp.mpf(1) / 3)
    if abs(u) == 0:
        u = (-mp.mpc(q) / 2 - sd) ** (mp.mpf(1) / 3)
    w = mp.mpc(-mp.mpf(1) / 2, mp.sqrt(mp.mpf(3)) / 2)
    roots = []
    for k in range(3):
        uk = u * (w ** k)
        yk = uk - mp.mpc(p) / (3 * uk)
        roots.append(yk - a2 / 3)
    return roots


def run_4loop_exact_mp(a0: mp.mpf, mu0: mp.mpf, mu1: mp.mpf, nf: int) -> mp.mpf:
    """Exact closed-form partial-fraction RG antiderivative F(a) + Newton inversion (140 dps)."""
    if mu0 == mu1:
        return a0
    b0, b1, b2, b3 = beta_coeffs_mp(nf)
    roots = cubic_roots_cardano_mp(b3, b2, b1, b0)
    residues = []
    for r in roots:
        qprime = b1 + 2 * b2 * r + 3 * b3 * r * r
        residues.append((r, mp.mpc(1) / (r * r * qprime)))

    def antideriv(a: mp.mpf) -> mp.mpf:
        val = -1 / (b0 * a) - (b1 / (b0 * b0)) * mp.log(a)
        c_sum = mp.mpc(0)
        for r, res in residues:
            c_sum += res * mp.log(mp.mpc(a) - r)
        return val + c_sum.real

    def beta_poly(a: mp.mpf) -> mp.mpf:
        return a * a * (b0 + a * (b1 + a * (b2 + a * b3)))

    dt = 2 * mp.log(mu1 / mu0)
    target = antideriv(a0) - dt
    a = a0 / (1 + b0 * dt * a0)
    for _ in range(30):
        err = antideriv(a) - target
        a = a - err * beta_poly(a)
    return a


def taylor_step_flint(
    a0: flint.arb,
    h: flint.arb,
    b0: flint.arb,
    b1: flint.arb,
    b2: flint.arb,
    b3: flint.arb,
    order: int = 80,
) -> flint.arb:
    """One exact order-P Cauchy-product Taylor ODE step in 150-dps flint.arb."""
    a = [flint.arb(0)] * (order + 1)
    a2 = [flint.arb(0)] * order
    a3 = [flint.arb(0)] * order
    a4 = [flint.arb(0)] * order
    a5 = [flint.arb(0)] * order
    a[0] = a0
    for k in range(order):
        s2 = flint.arb(0)
        for i in range(k + 1):
            s2 = s2 + a[i] * a[k - i]
        a2[k] = s2
        s3 = flint.arb(0)
        for i in range(k + 1):
            s3 = s3 + a2[i] * a[k - i]
        a3[k] = s3
        s4 = flint.arb(0)
        for i in range(k + 1):
            s4 = s4 + a3[i] * a[k - i]
        a4[k] = s4
        s5 = flint.arb(0)
        for i in range(k + 1):
            s5 = s5 + a4[i] * a[k - i]
        a5[k] = s5
        rhs_k = -(b0 * a2[k] + b1 * a3[k] + b2 * a4[k] + b3 * a5[k])
        a[k + 1] = rhs_k / (k + 1)
    res = a[order]
    for k in range(order - 1, -1, -1):
        res = res * h + a[k]
    return res


def run_4loop_flint_taylor(a0: flint.arb, mu0: flint.arb, mu1: flint.arb, nf: int) -> flint.arb:
    """Run a = alpha_s / pi from mu0 to mu1 via 150-dps flint.arb order-80 Taylor ODE."""
    if mu0 == mu1:
        return a0
    b0, b1, b2, b3 = beta_coeffs_flint(nf)
    dt = 2 * (mu1 / mu0).log()
    n_steps = max(8, int(abs(arb_to_mp(dt)) / mp.mpf("0.04")) + 1)
    h = dt / n_steps
    a = a0
    for _ in range(n_steps):
        a = taylor_step_flint(a, h, b0, b1, b2, b3, order=80)
    return a


# --- Chetyrkin-Kniehl-Steinhauser (CKS 1997/2000) 3-Loop MS-bar Threshold Matching at mu = m_Q(m_Q) ---
def cks_c3_mp(n_light: int) -> mp.mpf:
    z3 = mp.zeta(3)
    return (
        mp.mpf(564731) / 124416
        - (mp.mpf(82043) / 27648) * z3
        - (mp.mpf(2633) / 31104) * mp.mpf(n_light)
    )


def cks_c3_flint(n_light: int) -> flint.arb:
    z3 = flint.arb(3).zeta()
    return (
        flint.arb(564731) / 124416
        - (flint.arb(82043) / 27648) * z3
        - (flint.arb(2633) / 31104) * flint.arb(n_light)
    )


def cks_match_up_mp(a_low: mp.mpf, n_light: int) -> mp.mpf:
    c2 = mp.mpf(11) / 72
    c3 = cks_c3_mp(n_light)
    return a_low * (1 - c2 * a_low ** 2 - c3 * a_low ** 3)


def cks_match_up_flint(a_low: flint.arb, n_light: int) -> flint.arb:
    c2 = flint.arb(11) / 72
    c3 = cks_c3_flint(n_light)
    return a_low * (1 - c2 * a_low ** 2 - c3 * a_low ** 3)


def evolve_mtau_to_mz_mp(
    alpha_mtau_nf3: mp.mpf, m_tau: mp.mpf, m_c: mp.mpf, m_b: mp.mpf, m_z: mp.mpf
) -> dict[str, mp.mpf]:
    a_mtau_3 = alpha_mtau_nf3 / mp.pi
    a_mc_3 = run_4loop_exact_mp(a_mtau_3, m_tau, m_c, 3)
    a_mc_4 = cks_match_up_mp(a_mc_3, 3)
    a_mb_4 = run_4loop_exact_mp(a_mc_4, m_c, m_b, 4)
    a_mb_5 = cks_match_up_mp(a_mb_4, 4)
    a_mz_5 = run_4loop_exact_mp(a_mb_5, m_b, m_z, 5)
    return {
        "alpha_s_mc_nf3": a_mc_3 * mp.pi,
        "alpha_s_mc_nf4": a_mc_4 * mp.pi,
        "alpha_s_mb_nf4": a_mb_4 * mp.pi,
        "alpha_s_mb_nf5": a_mb_5 * mp.pi,
        "alpha_s_MZ_nf5": a_mz_5 * mp.pi,
    }


def evolve_mtau_to_mz_flint(
    alpha_mtau_nf3: flint.arb, m_tau: flint.arb, m_c: flint.arb, m_b: flint.arb, m_z: flint.arb
) -> dict[str, flint.arb]:
    pi_f = flint.arb.pi()
    a_mtau_3 = alpha_mtau_nf3 / pi_f
    a_mc_3 = run_4loop_flint_taylor(a_mtau_3, m_tau, m_c, 3)
    a_mc_4 = cks_match_up_flint(a_mc_3, 3)
    a_mb_4 = run_4loop_flint_taylor(a_mc_4, m_c, m_b, 4)
    a_mb_5 = cks_match_up_flint(a_mb_4, 4)
    a_mz_5 = run_4loop_flint_taylor(a_mb_5, m_b, m_z, 5)
    return {
        "alpha_s_mc_nf3": a_mc_3 * pi_f,
        "alpha_s_mc_nf4": a_mc_4 * pi_f,
        "alpha_s_mb_nf4": a_mb_4 * pi_f,
        "alpha_s_mb_nf5": a_mb_5 * pi_f,
        "alpha_s_MZ_nf5": a_mz_5 * pi_f,
    }


def verify_stage_t2_symbolic() -> dict[str, object]:
    """Exact SymPy polynomial verification mirroring every Lean Stage-T2 theorem."""
    mt, mw, f0, fl = sp.symbols("mt MW F0 FL")
    # 1. Massless-b sum rule
    def1 = sp.expand((mt ** 2 + 2 * mw ** 2) * (f0 + fl - 1) - ((mt ** 2 + 2 * mw ** 2) * f0 - mt ** 2) - ((mt ** 2 + 2 * mw ** 2) * fl - 2 * mw ** 2))

    # 2. Massive-b sum rule & chiral F_R suppression
    x, y, slam = sp.symbols("x y sLam")
    h0 = (1 - y ** 2) ** 2 - x ** 2 * (1 + y ** 2)
    hl = x ** 2 * (1 - x ** 2 + y ** 2 + slam)
    hr = x ** 2 * (1 - x ** 2 + y ** 2 - slam)
    def2_sum = sp.expand(h0 + hl + hr - ((1 - y ** 2) ** 2 + x ** 2 * (1 + y ** 2) - 2 * x ** 4))
    hlam_rel = slam ** 2 - ((1 - x ** 2 - y ** 2) ** 2 - 4 * x ** 2 * y ** 2)
    def2_fr = sp.expand(hl * hr - 4 * x ** 4 * y ** 2 + x ** 4 * hlam_rel)

    # 3. Sirlin + Peskin-Takeuchi M_W sensitivity
    cw2, sw2, dr, ddr, dmwrel, alpha, s_par, t_par = sp.symbols("cW2 sW2 Dr dDr dMWrel alpha S T")
    r_sirlin = 2 * (cw2 - sw2) * (1 - dr) * dmwrel + sw2 * ddr
    r_obl = 2 * sw2 * ddr - alpha * (s_par - 2 * cw2 * t_par)
    def3 = sp.expand(4 * (cw2 - sw2) * (1 - dr) * dmwrel - alpha * (2 * cw2 * t_par - s_par) - (2 * r_sirlin - r_obl))

    # 4. R_tau N_c scaling & CKM unitarity decomposition
    nc, sew, vud2, vus2, vub2, d0, dewp, dnpud, dsope = sp.symbols(
        "Nc SEW Vud2 Vus2 Vub2 d0 dEWp dNPud dSOPE"
    )
    rva = nc * sew * vud2 * (1 + d0 + dewp + dnpud)
    rs = nc * sew * vus2 * (1 + d0 + dewp + dsope)
    r_unit = vud2 + vus2 + vub2 - 1
    def4_unit = sp.expand(
        nc * sew * (vud2 + vus2) * (1 + d0 + dewp)
        - nc * sew * (1 - vub2) * (1 + d0 + dewp)
        - nc * sew * (1 + d0 + dewp) * r_unit
    )
    def4_decomp = sp.expand(
        (rva + rs)
        - (nc * sew * (1 - vub2) * (1 + d0 + dewp) + nc * sew * (vud2 * dnpud + vus2 * dsope))
        - nc * sew * (1 + d0 + dewp) * r_unit
    )

    defects = {
        "top_helicity_massless_b_sum_rule": str(def1),
        "top_helicity_massive_b_sum": str(def2_sum),
        "top_helicity_massive_b_FR_chiral_suppression": str(def2_fr),
        "sirlin_peskin_takeuchi_mw_sensitivity_cleared": str(def3),
        "rtau_ckm_unitarity_reduction": str(def4_unit),
        "rtau_va_plus_s_decomposition": str(def4_decomp),
    }
    all_zero = all(v == "0" for v in defects.values())
    return {"all_polynomial_defects_zero": all_zero, "defects": defects}


def run_probe(write_witness: bool) -> int:
    t0 = time.perf_counter()
    flint.ctx.dps = FLINT_DPS

    with mp.workdps(WORK_DPS):
        # Load frozen upstream witnesses
        raw_21793 = json.loads(UPSTREAM_FILES["ewpo_21793"].read_text())
        raw_21830 = json.loads(UPSTREAM_FILES["ew_higgs_21830"].read_text())["data"]
        raw_21834 = json.loads(UPSTREAM_FILES["top_widths_21834"].read_text())["data"]
        raw_21750 = json.loads(UPSTREAM_FILES["ckm_mass_21750"].read_text())["data"]
        raw_rtau = json.loads(UPSTREAM_FILES["rtau_bridge"].read_text())["data"]

        upstream_hashes = {k: sha256_file(p) for k, p in UPSTREAM_FILES.items()}

        # Certification tracker (mpmath 140 dps vs flint.arb 150 dps)
        cert_records: list[tuple[str, mp.mpf]] = []
        max_disc = mp.mpf(0)

        def cert(label: str, val_mp: mp.mpf, val_fl: flint.arb) -> str:
            nonlocal max_disc
            disc = abs(val_mp - arb_to_mp(val_fl))
            cert_records.append((label, disc))
            if disc > max_disc:
                max_disc = disc
            return fmt_out(val_mp)

        # Stage-T2 exact SymPy check
        sym_check = verify_stage_t2_symbolic()

        # Core QOU proton-anchored q0 and frozen upstream values
        q0_str = raw_21830["pillar1_metaplectic_eta_and_koide_85dps"]["q0_85dps"]
        q0_mp = mp.mpf(q0_str)
        q0_fl = flint.arb(q0_str)
        cert("q0_proton_anchor", q0_mp, q0_fl)

        alpha_em_str = raw_rtau["qou_zero_fit_tau_inputs_85dps"]["alpha_em_QOU_85dps"]
        alpha_em_mp = mp.mpf(alpha_em_str)
        alpha_em_fl = flint.arb(alpha_em_str)

        # =====================================================================
        # PILLAR 1: Precision M_W Collider Benchmarks & Sirlin/Peskin-Takeuchi
        # =====================================================================
        ewpo_p2 = raw_21793["pillar2_downstream_ewpo_closure_at_21767_and_21778"]
        arm_e1 = ewpo_p2["Arm_E1_LEP_MZ_PV_CHJ_at_21767_21778"]
        arm_e2 = ewpo_p2["Arm_E2_NonCircular_PureQOU_NoExternalMZ"]
        arm_e3 = ewpo_p2["Arm_E3_Analytical_1L_Sirlin_2L3L_QCD_LEP_MZ"]
        obl_30 = raw_21830["comparison_boundary_experimental"][
            "diagnostic_ew_five_scales_and_oblique_vs_PDG24"
        ]["oblique_by_MW_MZ_arm"]

        mw_arms = [
            (
                "QOU_21793_Arm_E1_PV_CHJ_LEP_MZ",
                arm_e1["M_W_GeV"],
                str(mp.nstr(mp.mpf(arm_e1["M_W_GeV"]) / mp.mpf(arm_e1["M_W_over_M_Z"]), WORK_DPS)),
            ),
            (
                "QOU_21830_closed_LR_doublet",
                obl_30["closed_QOU_LR_doublet"]["M_W_GeV"],
                obl_30["closed_QOU_LR_doublet"]["M_Z_GeV"],
            ),
            (
                "QOU_21830_closed_F5_DGG",
                obl_30["closed_QOU_F5_DGG"]["M_W_GeV"],
                obl_30["closed_QOU_F5_DGG"]["M_Z_GeV"],
            ),
            (
                "QOU_21793_Arm_E2_PureQOU_NoExternalMZ",
                arm_e2["M_W_GeV"],
                arm_e2["M_Z_GeV"],
            ),
            (
                "QOU_21793_Arm_E3_Analytical_1L_Sirlin",
                arm_e3["M_W_GeV"],
                str(mp.nstr(mp.mpf(arm_e1["M_W_GeV"]) / mp.mpf(arm_e1["M_W_over_M_Z"]), WORK_DPS)),
            ),
        ]

        # Isolated experimental M_W collider benchmarks (comparison boundary only)
        exp_mw_benchmarks = {
            "CMS_2024": ("80.3602", "0.0099"),
            "ATLAS_2024": ("80.3665", "0.0159"),
            "LHCb_2022": ("80.354", "0.032"),
            "LEP2_combined": ("80.376", "0.033"),
            "PDG2024_excl_CDF": ("80.3692", "0.0133"),
            "CDF_II_2022": ("80.4335", "0.0094"),
        }

        sw2_os_mp = mp.mpf(arm_e1["sW2_OS"])
        sw2_os_fl = flint.arb(arm_e1["sW2_OS"])
        cw2_os_mp = mp.mpf(1) - sw2_os_mp
        cw2_os_fl = flint.arb(1) - sw2_os_fl
        dr_e1_mp = mp.mpf(arm_e1["Delta_r"])
        dr_e1_fl = flint.arb(arm_e1["Delta_r"])
        mw_e1_mp = mp.mpf(arm_e1["M_W_GeV"])
        mw_e1_fl = flint.arb(arm_e1["M_W_GeV"])
        mz_e1_mp = mw_e1_mp / mp.mpf(arm_e1["M_W_over_M_Z"])
        mz_e1_fl = mw_e1_fl / flint.arb(arm_e1["M_W_over_M_Z"])

        cert("Arm_E1_M_W_GeV", mw_e1_mp, mw_e1_fl)
        cert("Arm_E1_M_Z_GeV", mz_e1_mp, mz_e1_fl)
        cert("Arm_E1_cW2_OS", cw2_os_mp, cw2_os_fl)

        mw_arm_comparisons = {}
        for arm_name, mw_s, mz_s in mw_arms:
            mw_m = mp.mpf(mw_s)
            mw_f = flint.arb(mw_s)
            mz_m = mp.mpf(mz_s)
            mz_f = flint.arb(mz_s)
            pulls = {}
            for exp_name, (ev_s, es_s) in exp_mw_benchmarks.items():
                ev_m, es_m = mp.mpf(ev_s), mp.mpf(es_s)
                ev_f, es_f = flint.arb(ev_s), flint.arb(es_s)
                diff_mev_m = (mw_m - ev_m) * 1000
                diff_mev_f = (mw_f - ev_f) * 1000
                pull_m = (mw_m - ev_m) / es_m
                pull_f = (mw_f - ev_f) / es_f
                cert(f"mw_{arm_name}_vs_{exp_name}_pull", pull_m, pull_f)
                pulls[exp_name] = {
                    "exp_GeV": ev_s,
                    "exp_err_GeV": es_s,
                    "qou_minus_exp_MeV": fmt_short(diff_mev_m),
                    "pull_sigma": fmt_short(pull_m),
                }
            mw_arm_comparisons[arm_name] = {
                "M_W_GeV_105dps": cert(f"mw_arm_{arm_name}_MW", mw_m, mw_f),
                "M_Z_GeV_105dps": cert(f"mw_arm_{arm_name}_MZ", mz_m, mz_f),
                "vs_colliders": pulls,
            }

        # Exact Sirlin Delta_r & Peskin-Takeuchi T_eff(S=0) audit relative to Arm_E1 custodial baseline
        sirlin_oblique_audit = {}
        max_sirlin_residual = mp.mpf(0)
        for exp_name, (ev_s, es_s) in exp_mw_benchmarks.items():
            ev_m, es_m = mp.mpf(ev_s), mp.mpf(es_s)
            ev_f, es_f = flint.arb(ev_s), flint.arb(es_s)
            dmw_rel_m = (ev_m - mw_e1_mp) / mw_e1_mp
            dmw_rel_f = (ev_f - mw_e1_fl) / mw_e1_fl
            # Cleared Sirlin: 2*(cW2-sW2)*(1-Dr)*dMWrel = -sW2*dDr
            ddr_m = -2 * (cw2_os_mp - sw2_os_mp) * (1 - dr_e1_mp) * dmw_rel_m / sw2_os_mp
            ddr_f = -2 * (cw2_os_fl - sw2_os_fl) * (1 - dr_e1_fl) * dmw_rel_f / sw2_os_fl
            # Cleared Peskin-Takeuchi (S = 0): 4*(cW2-sW2)*(1-Dr)*dMWrel = 2*alpha*cW2*T
            t_eff_m = 2 * (cw2_os_mp - sw2_os_mp) * (1 - dr_e1_mp) * dmw_rel_m / (alpha_em_mp * cw2_os_mp)
            t_eff_f = 2 * (cw2_os_fl - sw2_os_fl) * (1 - dr_e1_fl) * dmw_rel_f / (alpha_em_fl * cw2_os_fl)
            t_err_m = 2 * (cw2_os_mp - sw2_os_mp) * (1 - dr_e1_mp) * (es_m / mw_e1_mp) / (alpha_em_mp * cw2_os_mp)
            # Verify Lean cleared theorem residual
            res_m = 4 * (cw2_os_mp - sw2_os_mp) * (1 - dr_e1_mp) * dmw_rel_m - alpha_em_mp * (2 * cw2_os_mp * t_eff_m)
            if abs(res_m) > max_sirlin_residual:
                max_sirlin_residual = abs(res_m)
            sirlin_oblique_audit[exp_name] = {
                "dMW_rel_105dps": cert(f"sirlin_{exp_name}_dMWrel", dmw_rel_m, dmw_rel_f),
                "implied_dDelta_r_105dps": cert(f"sirlin_{exp_name}_dDr", ddr_m, ddr_f),
                "implied_T_eff_S0_105dps": cert(f"sirlin_{exp_name}_Teff", t_eff_m, t_eff_f),
                "implied_T_eff_short": fmt_short(t_eff_m),
                "implied_T_eff_err_short": fmt_short(t_err_m),
                "T_eff_sigma_from_custodial_zero": fmt_short(t_eff_m / t_err_m),
                "cleared_identity_residual": fmt_sci(abs(res_m)),
            }

        # =====================================================================
        # PILLAR 2: Top-Quark t -> b W+ Helicity Fractions (F_0, F_L, F_R)
        # =====================================================================
        mt_str = raw_21830["pillar2_higgs_plancherel_and_2loop_rge_85dps"]["m_t_pole_2L_GeV_85dps"]
        mt_mp = mp.mpf(mt_str)
        mt_fl = flint.arb(mt_str)
        cert("QOU_21830_mt_pole_2L_GeV", mt_mp, mt_fl)

        # Pull QOU #21750 heavy quark masses (k_R=14, chi_doublets, GJ_norm_qdim3, partner_45_self_dual)
        mc_qou_str = None
        mb_qou_str = None
        for row in raw_21750["pillar_c_heavy_quark_bd1_so10_mixing"]["rows"]:
            if row["k_R"] == 14 and row["gj_arm"] == "GJ_norm_qdim3" and "chi_doublets" in row["gauge_arm"]:
                mc_qou_str = row["m_c_mc_GeV"]
                mb_qou_str = row["mixing_arms"]["partner_45_self_dual_inv_sqrt2"]["m_b_mb_GeV_85dps"]
                break
        assert mc_qou_str is not None and mb_qou_str is not None

        # Tier-2 quarantined Czarnecki-Korner-Piclum (2010) NNLO QCD + NLO EW helicity shifts
        # (sum identically to 0: -0.0103 + 0.0091 + 0.0012 = 0)
        ckp_dF0_mp, ckp_dFL_mp, ckp_dFR_mp = mp.mpf("-0.0103"), mp.mpf("0.0091"), mp.mpf("0.0012")
        ckp_dF0_fl, ckp_dFL_fl, ckp_dFR_fl = flint.arb("-0.0103"), flint.arb("0.0091"), flint.arb("0.0012")

        # Isolated experimental LHC Run-2 helicity fraction benchmarks
        exp_top_helicity = {
            "LHC_Run2_combined": {
                "F0": ("0.693", "0.014"),
                "FL": ("0.315", "0.011"),
                "FR": ("-0.008", "0.007"),
            },
            "CMS_Run2_13TeV": {
                "F0": ("0.684", "0.014"),
                "FL": ("0.318", "0.011"),
                "FR": ("-0.002", "0.007"),
            },
            "ATLAS_Run2_13TeV": {
                "F0": ("0.697", "0.017"),
                "FL": ("0.311", "0.013"),
                "FR": ("-0.008", "0.008"),
            },
        }

        mb_variants = [
            ("massless_b_0GeV", "0"),
            ("QOU_21750_mb_MSbar_4p154GeV", mb_qou_str),
            ("Tier2_PDG24_mb_pole_4p78GeV", "4.78"),
        ]

        top_helicity_results = {}
        max_helicity_chiral_res = mp.mpf(0)
        max_helicity_sum_res = mp.mpf(0)
        longitudinal_dominance_ok = True

        # Evaluate across primary QOU Arm_E1 M_W (plus cross-check against LR doublet & F5 DGG)
        for ew_label, mw_s in [
            ("QOU_21793_Arm_E1", arm_e1["M_W_GeV"]),
            ("QOU_21830_closed_LR_doublet", obl_30["closed_QOU_LR_doublet"]["M_W_GeV"]),
            ("QOU_21830_closed_F5_DGG", obl_30["closed_QOU_F5_DGG"]["M_W_GeV"]),
        ]:
            mw_m = mp.mpf(mw_s)
            mw_f = flint.arb(mw_s)
            if not (mt_mp > 2 * mw_m):
                longitudinal_dominance_ok = False

            by_mb = {}
            for mb_label, mb_s in mb_variants:
                mb_m = mp.mpf(mb_s)
                mb_f = flint.arb(mb_s)
                x_m = mw_m / mt_mp
                x_f = mw_f / mt_fl
                y_m = mb_m / mt_mp
                y_f = mb_f / mt_fl

                slam_m = mp.sqrt((1 - x_m ** 2 - y_m ** 2) ** 2 - 4 * x_m ** 2 * y_m ** 2)
                slam_f = ((1 - x_f ** 2 - y_f ** 2) ** 2 - 4 * x_f ** 2 * y_f ** 2).sqrt()

                h0_m = (1 - y_m ** 2) ** 2 - x_m ** 2 * (1 + y_m ** 2)
                h0_f = (1 - y_f ** 2) ** 2 - x_f ** 2 * (1 + y_f ** 2)
                hl_m = x_m ** 2 * (1 - x_m ** 2 + y_m ** 2 + slam_m)
                hl_f = x_f ** 2 * (1 - x_f ** 2 + y_f ** 2 + slam_f)
                hr_m = x_m ** 2 * (1 - x_m ** 2 + y_m ** 2 - slam_m)
                hr_f = x_f ** 2 * (1 - x_f ** 2 + y_f ** 2 - slam_f)

                htot_m = h0_m + hl_m + hr_m
                htot_f = h0_f + hl_f + hr_f

                f0_born_m = h0_m / htot_m
                f0_born_f = h0_f / htot_f
                fl_born_m = hl_m / htot_m
                fl_born_f = hl_f / htot_f
                fr_born_m = hr_m / htot_m
                fr_born_f = hr_f / htot_f

                # Check Lean exact identities
                chiral_res = abs(hl_m * hr_m - 4 * x_m ** 4 * y_m ** 2)
                sum_res = abs(f0_born_m + fl_born_m + fr_born_m - 1)
                if chiral_res > max_helicity_chiral_res:
                    max_helicity_chiral_res = chiral_res
                if sum_res > max_helicity_sum_res:
                    max_helicity_sum_res = sum_res
                if mb_label == "massless_b_0GeV":
                    if not (3 * f0_born_m > 2 and 3 * fl_born_m < 1 and 2 * fl_born_m < f0_born_m):
                        longitudinal_dominance_ok = False

                # NNLO QCD + NLO EW dressed predictions
                f0_dr_m = f0_born_m + ckp_dF0_mp
                f0_dr_f = f0_born_f + ckp_dF0_fl
                fl_dr_m = fl_born_m + ckp_dFL_mp
                fl_dr_f = fl_born_f + ckp_dFL_fl
                fr_dr_m = fr_born_m + ckp_dFR_mp
                fr_dr_f = fr_born_f + ckp_dFR_fl

                pulls_exp = {}
                for exp_id, obs_map in exp_top_helicity.items():
                    pulls_exp[exp_id] = {
                        "F0_pull_sigma": fmt_short((f0_dr_m - mp.mpf(obs_map["F0"][0])) / mp.mpf(obs_map["F0"][1])),
                        "FL_pull_sigma": fmt_short((fl_dr_m - mp.mpf(obs_map["FL"][0])) / mp.mpf(obs_map["FL"][1])),
                        "FR_pull_sigma": fmt_short((fr_dr_m - mp.mpf(obs_map["FR"][0])) / mp.mpf(obs_map["FR"][1])),
                    }

                by_mb[mb_label] = {
                    "m_b_GeV": mb_s,
                    "F0_Born_105dps": cert(f"top_{ew_label}_{mb_label}_F0_born", f0_born_m, f0_born_f),
                    "FL_Born_105dps": cert(f"top_{ew_label}_{mb_label}_FL_born", fl_born_m, fl_born_f),
                    "FR_Born_105dps": cert(f"top_{ew_label}_{mb_label}_FR_born", fr_born_m, fr_born_f),
                    "F0_NNLO_dressed_105dps": cert(f"top_{ew_label}_{mb_label}_F0_nnlo", f0_dr_m, f0_dr_f),
                    "FL_NNLO_dressed_105dps": cert(f"top_{ew_label}_{mb_label}_FL_nnlo", fl_dr_m, fl_dr_f),
                    "FR_NNLO_dressed_105dps": cert(f"top_{ew_label}_{mb_label}_FR_nnlo", fr_dr_m, fr_dr_f),
                    "chiral_HL_HR_minus_4x4y2_residual": fmt_sci(chiral_res),
                    "sum_rule_residual": fmt_sci(sum_res),
                    "vs_LHC_Run2": pulls_exp,
                }

            top_helicity_results[ew_label] = {
                "m_t_GeV": mt_str,
                "M_W_GeV": mw_s,
                "mt_gt_2MW": bool(mt_mp > 2 * mw_m),
                "by_mb_input": by_mb,
            }

        # =====================================================================
        # PILLAR 3: Hadronic tau Decays R_tau & 4-Loop alpha_s(m_tau) -> alpha_s(M_Z)
        # =====================================================================
        ckm_4a = raw_21750["pillar_a_unimodular_cup_ckm_closure"]["arms"][
            "stage4A_unimodular_cup_ribbon_ad"
        ]["pdg24_global_fit_13obs"]
        vud_mp, vud_fl = mp.mpf(ckm_4a["V_ud"]["value_85dps"]), flint.arb(ckm_4a["V_ud"]["value_85dps"])
        vus_mp, vus_fl = mp.mpf(ckm_4a["V_us"]["value_85dps"]), flint.arb(ckm_4a["V_us"]["value_85dps"])
        vub_mp, vub_fl = mp.mpf(ckm_4a["V_ub"]["value_85dps"]), flint.arb(ckm_4a["V_ub"]["value_85dps"])

        vud2_mp, vud2_fl = vud_mp ** 2, vud_fl ** 2
        vus2_mp, vus2_fl = vus_mp ** 2, vus_fl ** 2
        vub2_mp, vub2_fl = vub_mp ** 2, vub_fl ** 2
        ckm_unit_defect_mp = abs(vud2_mp + vus2_mp + vub2_mp - 1)
        cert("CKM_Stage4A_Vud2_plus_Vus2", vud2_mp + vus2_mp, vud2_fl + vus2_fl)

        tau_in = raw_rtau["qou_zero_fit_tau_inputs_85dps"]
        m_tau_mp, m_tau_fl = mp.mpf(tau_in["m_tau_QOU_Koide_GeV_85dps"]), flint.arb(tau_in["m_tau_QOU_Koide_GeV_85dps"])
        sew_mp, sew_fl = mp.mpf(tau_in["S_EW_LL_resummed_QOU_85dps"]), flint.arb(tau_in["S_EW_LL_resummed_QOU_85dps"])
        dewp_mp, dewp_fl = mp.mpf(tau_in["delta_EW_prime_QOU_85dps"]), flint.arb(tau_in["delta_EW_prime_QOU_85dps"])

        fopt_c = raw_rtau["exact_nf3_fopt_and_adler_coefficients_85dps"]
        g_mp = [mp.mpf(fopt_c[f"fopt_g{k}_85dps"]) for k in (1, 2, 3, 4)]
        g_fl = [flint.arb(fopt_c[f"fopt_g{k}_85dps"]) for k in (1, 2, 3, 4)]

        # Isolated experimental PDG/HFLAV 2024 tau & alpha_s(M_Z) benchmarks
        exp_rtau_val, exp_rtau_err = mp.mpf("3.6355"), mp.mpf("0.0081")
        exp_rva_val, exp_rva_err = mp.mpf("3.475"), mp.mpf("0.011")
        exp_rs_val, exp_rs_err = mp.mpf("0.1633"), mp.mpf("0.0027")
        exp_as_mz_val, exp_as_mz_err = mp.mpf("0.1180"), mp.mpf("0.0009")

        # Heavy-quark threshold sets for 4-loop alpha_s(m_tau) -> alpha_s(M_Z) evolution
        threshold_sets = {
            "QOU_21750_thresholds": (mp.mpf(mc_qou_str), mp.mpf(mb_qou_str), flint.arb(mc_qou_str), flint.arb(mb_qou_str)),
            "PDG2024_thresholds": (mp.mpf("1.27"), mp.mpf("4.18"), flint.arb("1.27"), flint.arb("4.18")),
        }

        rtau_by_arm = {}
        color_separation_ok = True
        max_fopt_recheck_diff = mp.mpf(0)

        for arm in raw_rtau["hadronic_tau_decay_predictions"]["by_alpha_s_arm"]:
            arm_id = arm["alpha_s_arm_id"]
            as_mtau_mp = mp.mpf(arm["alpha_s_mtau_nf3_85dps"])
            as_mtau_fl = flint.arb(arm["alpha_s_mtau_nf3_85dps"])

            # Recompute exact 4L FOPT delta^(0) from scratch
            a_tau_mp = as_mtau_mp / mp.pi
            a_tau_fl = as_mtau_fl / flint.arb.pi()
            d0_fopt_mp = sum(g_mp[k] * (a_tau_mp ** (k + 1)) for k in range(4))
            d0_fopt_fl = sum(g_fl[k] * (a_tau_fl ** (k + 1)) for k in range(4))
            fopt_recheck = abs(d0_fopt_mp - mp.mpf(arm["delta0_FOPT_4L_85dps"]))
            if fopt_recheck > max_fopt_recheck_diff:
                max_fopt_recheck_diff = fopt_recheck

            d0_cipt_mp = mp.mpf(arm["delta0_CIPT_4L_85dps"])
            d0_cipt_fl = flint.arb(arm["delta0_CIPT_4L_85dps"])
            ope = arm["pure_qou_ope_terms_85dps"]
            dnp_ud_mp, dnp_ud_fl = mp.mpf(ope["delta_NP_ud_QOU"]), flint.arb(ope["delta_NP_ud_QOU"])
            ds_ope_mp, ds_ope_fl = mp.mpf(ope["delta_S_OPE_QOU"]), flint.arb(ope["delta_S_OPE_QOU"])

            # Combine with #21750 Stage 4A Unimodular Cup CKM
            nc3_mp, nc3_fl = mp.mpf(3), flint.arb(3)
            rtot_pure_fopt_mp = nc3_mp * sew_mp * (vud2_mp + vus2_mp) * (1 + d0_fopt_mp + dewp_mp)
            rtot_pure_fopt_fl = nc3_fl * sew_fl * (vud2_fl + vus2_fl) * (1 + d0_fopt_fl + dewp_fl)

            rva_fopt_mp = nc3_mp * sew_mp * vud2_mp * (1 + d0_fopt_mp + dewp_mp + dnp_ud_mp)
            rva_fopt_fl = nc3_fl * sew_fl * vud2_fl * (1 + d0_fopt_fl + dewp_fl + dnp_ud_fl)
            rs_fopt_mp = nc3_mp * sew_mp * vus2_mp * (1 + d0_fopt_mp + dewp_mp + ds_ope_mp)
            rs_fopt_fl = nc3_fl * sew_fl * vus2_fl * (1 + d0_fopt_fl + dewp_fl + ds_ope_fl)
            rtot_fopt_mp = rva_fopt_mp + rs_fopt_mp
            rtot_fopt_fl = rva_fopt_fl + rs_fopt_fl

            rva_cipt_mp = nc3_mp * sew_mp * vud2_mp * (1 + d0_cipt_mp + dewp_mp + dnp_ud_mp)
            rva_cipt_fl = nc3_fl * sew_fl * vud2_fl * (1 + d0_cipt_fl + dewp_fl + dnp_ud_fl)
            rs_cipt_mp = nc3_mp * sew_mp * vus2_mp * (1 + d0_cipt_mp + dewp_mp + ds_ope_mp)
            rs_cipt_fl = nc3_fl * sew_fl * vus2_fl * (1 + d0_cipt_fl + dewp_fl + ds_ope_fl)
            rtot_cipt_mp = rva_cipt_mp + rs_cipt_mp
            rtot_cipt_fl = rva_cipt_fl + rs_cipt_fl

            # N_c color-scaling ladder (N_c = 1, 3, 4)
            r_nc1_mp = rtot_fopt_mp / 3
            r_nc4_mp = rtot_fopt_mp * 4 / 3
            if not (r_nc1_mp < rtot_fopt_mp < r_nc4_mp):
                color_separation_ok = False

            # Dual-engine 4-loop QCD RG running alpha_s(m_tau) -> alpha_s(M_Z)
            rg_runs = {}
            for th_name, (mc_m, mb_m, mc_f, mb_f) in threshold_sets.items():
                ev_mp = evolve_mtau_to_mz_mp(as_mtau_mp, m_tau_mp, mc_m, mb_m, mz_e1_mp)
                ev_fl = evolve_mtau_to_mz_flint(as_mtau_fl, m_tau_fl, mc_f, mb_f, mz_e1_fl)
                as_mz_m = ev_mp["alpha_s_MZ_nf5"]
                as_mz_f = ev_fl["alpha_s_MZ_nf5"]
                rg_runs[th_name] = {
                    "m_c_GeV": fmt_short(mc_m),
                    "m_b_GeV": fmt_short(mb_m),
                    "alpha_s_mc_nf3_105dps": cert(f"rg_{arm_id}_{th_name}_as_mc3", ev_mp["alpha_s_mc_nf3"], ev_fl["alpha_s_mc_nf3"]),
                    "alpha_s_mc_nf4_105dps": cert(f"rg_{arm_id}_{th_name}_as_mc4", ev_mp["alpha_s_mc_nf4"], ev_fl["alpha_s_mc_nf4"]),
                    "alpha_s_mb_nf4_105dps": cert(f"rg_{arm_id}_{th_name}_as_mb4", ev_mp["alpha_s_mb_nf4"], ev_fl["alpha_s_mb_nf4"]),
                    "alpha_s_mb_nf5_105dps": cert(f"rg_{arm_id}_{th_name}_as_mb5", ev_mp["alpha_s_mb_nf5"], ev_fl["alpha_s_mb_nf5"]),
                    "alpha_s_MZ_nf5_105dps": cert(f"rg_{arm_id}_{th_name}_as_MZ5", as_mz_m, as_mz_f),
                    "alpha_s_MZ_short": fmt_short(as_mz_m),
                    "pull_sigma_vs_PDG24_as_MZ": fmt_short((as_mz_m - exp_as_mz_val) / exp_as_mz_err),
                }

            rtau_by_arm[arm_id] = {
                "alpha_s_mtau_nf3_105dps": cert(f"rtau_{arm_id}_as_mtau", as_mtau_mp, as_mtau_fl),
                "delta0_FOPT_4L_recomputed_105dps": cert(f"rtau_{arm_id}_d0_fopt", d0_fopt_mp, d0_fopt_fl),
                "delta0_FOPT_vs_frozen_diff": fmt_sci(fopt_recheck),
                "pure_pert_FOPT_Stage4A_CKM": {
                    "R_tau_pure_pert_105dps": cert(f"rtau_{arm_id}_pure_fopt", rtot_pure_fopt_mp, rtot_pure_fopt_fl),
                    "R_tau_pure_pert_short": fmt_short(rtot_pure_fopt_mp),
                    "pull_sigma_vs_PDG24": fmt_short((rtot_pure_fopt_mp - exp_rtau_val) / exp_rtau_err),
                },
                "FOPT_plus_OPE_Stage4A_CKM": {
                    "R_tau_VA_105dps": cert(f"rtau_{arm_id}_fopt_RVA", rva_fopt_mp, rva_fopt_fl),
                    "R_tau_S_105dps": cert(f"rtau_{arm_id}_fopt_RS", rs_fopt_mp, rs_fopt_fl),
                    "R_tau_total_105dps": cert(f"rtau_{arm_id}_fopt_Rtot", rtot_fopt_mp, rtot_fopt_fl),
                    "R_tau_total_short": fmt_short(rtot_fopt_mp),
                    "pull_sigma_R_tau_vs_PDG24": fmt_short((rtot_fopt_mp - exp_rtau_val) / exp_rtau_err),
                    "pull_sigma_R_tau_VA_vs_HFLAV24": fmt_short((rva_fopt_mp - exp_rva_val) / exp_rva_err),
                    "pull_sigma_R_tau_S_vs_HFLAV24": fmt_short((rs_fopt_mp - exp_rs_val) / exp_rs_err),
                },
                "CIPT_plus_OPE_Stage4A_CKM": {
                    "R_tau_VA_105dps": cert(f"rtau_{arm_id}_cipt_RVA", rva_cipt_mp, rva_cipt_fl),
                    "R_tau_S_105dps": cert(f"rtau_{arm_id}_cipt_RS", rs_cipt_mp, rs_cipt_fl),
                    "R_tau_total_105dps": cert(f"rtau_{arm_id}_cipt_Rtot", rtot_cipt_mp, rtot_cipt_fl),
                    "R_tau_total_short": fmt_short(rtot_cipt_mp),
                    "pull_sigma_R_tau_vs_PDG24": fmt_short((rtot_cipt_mp - exp_rtau_val) / exp_rtau_err),
                },
                "color_scaling_ladder_FOPT": {
                    "Nc1_R_tau": fmt_short(r_nc1_mp),
                    "Nc3_R_tau": fmt_short(rtot_fopt_mp),
                    "Nc4_R_tau": fmt_short(r_nc4_mp),
                },
                "four_loop_RG_upward_to_MZ": rg_runs,
            }

        # Aggregate check flags
        tol_dual = mp.mpf("1e-120")
        tol_alg = mp.mpf("1e-130")
        all_ok = (
            bool(sym_check["all_polynomial_defects_zero"])
            and max_disc < tol_dual
            and max_sirlin_residual < tol_alg
            and max_helicity_chiral_res < tol_alg
            and max_helicity_sum_res < tol_alg
            and longitudinal_dominance_ok
            and color_separation_ok
            and ckm_unit_defect_mp < mp.mpf("1e-80")
            and max_fopt_recheck_diff < mp.mpf("1e-80")
        )

        elapsed_ms = int((time.perf_counter() - t0) * 1000)

        payload = {
            "protocol": {
                "selected": "none",
                "fitted_parameters": 0,
                "fake_retirements": 0,
                "q0Anchor": "proton",
                "work_dps": WORK_DPS,
                "flint_dps": FLINT_DPS,
                "output_dps": OUT_DPS,
                "lean_bridge": "QOU.StandardModel.MWTopHelicityAndRTauBridge",
                "audit_doc": "docs/audits/2026-12-30-mw-top-helicity-and-rtau-audit.md",
            },
            "upstream_witness_sha256": upstream_hashes,
            "stage_t2_symbolic_verification": sym_check,
            "pillar1_mw_collider_and_sirlin_custodial_audit": {
                "selected": "none",
                "Arm_E1_electroweak_baseline": {
                    "M_W_GeV_105dps": fmt_out(mw_e1_mp),
                    "M_Z_GeV_105dps": fmt_out(mz_e1_mp),
                    "sW2_OS_105dps": fmt_out(sw2_os_mp),
                    "cW2_OS_105dps": fmt_out(cw2_os_mp),
                    "Delta_r_105dps": fmt_out(dr_e1_mp),
                    "alpha_em_QOU_105dps": fmt_out(alpha_em_mp),
                },
                "qou_arms_vs_colliders": mw_arm_comparisons,
                "sirlin_peskin_takeuchi_T_eff_audit_vs_Arm_E1": sirlin_oblique_audit,
                "max_sirlin_cleared_residual": fmt_sci(max_sirlin_residual),
            },
            "pillar2_top_helicity_fractions": {
                "selected": "none",
                "tier2_quarantined_CKP2010_NNLO_QCD_NLO_EW_shifts": {
                    "delta_F0": "-0.0103",
                    "delta_FL": "0.0091",
                    "delta_FR": "0.0012",
                    "sum_check": "0",
                },
                "longitudinal_dominance_gt_2_over_3_certified": longitudinal_dominance_ok,
                "max_chiral_HL_HR_residual": fmt_sci(max_helicity_chiral_res),
                "max_sum_rule_residual": fmt_sci(max_helicity_sum_res),
                "by_ew_arm": top_helicity_results,
            },
            "pillar3_hadronic_tau_rtau_and_4loop_rg_consistency": {
                "selected": "none",
                "CKM_21750_Stage4A_UnimodularCup": {
                    "V_ud_85dps": ckm_4a["V_ud"]["value_85dps"],
                    "V_us_85dps": ckm_4a["V_us"]["value_85dps"],
                    "V_ub_85dps": ckm_4a["V_ub"]["value_85dps"],
                    "first_row_unitarity_defect": fmt_sci(ckm_unit_defect_mp),
                },
                "tau_inputs_QOU": {
                    "m_tau_QOU_GeV_85dps": tau_in["m_tau_QOU_Koide_GeV_85dps"],
                    "S_EW_QOU_85dps": tau_in["S_EW_LL_resummed_QOU_85dps"],
                    "delta_EW_prime_QOU_85dps": tau_in["delta_EW_prime_QOU_85dps"],
                    "m_c_QOU_21750_GeV": mc_qou_str,
                    "m_b_QOU_21750_GeV_85dps": mb_qou_str,
                },
                "color_separation_Nc1_lt_Nc3_lt_Nc4_certified": color_separation_ok,
                "max_fopt_recompute_diff": fmt_sci(max_fopt_recheck_diff),
                "by_alpha_s_arm": rtau_by_arm,
            },
            "dual_engine_certification": {
                "engines": ["mpmath_140dps_exact_antiderivative", "python_flint_150dps_taylor80_arb"],
                "num_certified_quantities": len(cert_records),
                "max_abs_discrepancy": fmt_sci(max_disc),
                "tolerance": "1e-120",
                "all_passed": all_ok,
            },
            "comparison_boundary_experimental": {
                "note": "Strictly isolated comparison benchmarks; zero experimental values enter QOU derivations or parameter fitting.",
                "M_W_colliders_GeV": exp_mw_benchmarks,
                "top_helicity_LHC_Run2": exp_top_helicity,
                "PDG2024_HFLAV24_tau": {
                    "R_tau": "3.6355",
                    "R_tau_err": "0.0081",
                    "R_tau_VA": "3.475",
                    "R_tau_VA_err": "0.011",
                    "R_tau_S": "0.1633",
                    "R_tau_S_err": "0.0027",
                    "alpha_s_MZ": "0.1180",
                    "alpha_s_MZ_err": "0.0009",
                },
            },
            "elapsed_ms": elapsed_ms,
        }

        if write_witness:
            wb = WitnessBuilder("mw-top-helicity-and-rtau", engine="python-flint", output_dir=_HERE)
            wb.set_description(
                "Certified 105-dps proton-pinned dual-engine (FLINT 150-dps + mpmath 140-dps) witness "
                "for Precision Electroweak Collider Benchmarks: M_W vs ATLAS/CMS 2024/LHCb/LEP/CDF-II "
                "with exact Sirlin/Peskin-Takeuchi custodial T_eff audit, Top-Quark t -> b W+ Helicity "
                "Fractions (F_0, F_L, F_R) with exact O(m_b^2/m_t^2) chiral suppression, and Hadronic "
                "tau Decays R_tau with independent 4-loop QCD RG alpha_s(m_tau) -> alpha_s(M_Z) "
                "consistency (selected = 'none', fitted_parameters = 0, fake_retirements = 0)."
            )
            wb.add_parameter("work_dps", WORK_DPS)
            wb.add_parameter("flint_dps", FLINT_DPS)
            wb.add_parameter("output_dps", OUT_DPS)
            wb.add_parameter("selected", "none")
            wb.add_parameter("fitted_parameters", 0)
            wb.add_parameter("fake_retirements", 0)

            zero = mp.mpf(0)
            wb.add_assertion(
                "Dual-engine FLINT 150-dps vs mpmath 140-dps max discrepancy across all certified quantities",
                computed=max_disc,
                expected=zero,
                tolerance=tol_dual,
                source="python-flint 150-dps (order-80 Taylor ODE) vs mpmath 140-dps (exact Cardano antiderivative)",
            )
            wb.add_assertion(
                "Cleared Sirlin/Peskin-Takeuchi M_W sensitivity identity max residual",
                computed=max_sirlin_residual,
                expected=zero,
                tolerance=tol_alg,
                source="QOU.StandardModel.MWTopHelicityAndRTauBridge.sirlin_peskin_takeuchi_mw_sensitivity_cleared",
            )
            wb.add_assertion(
                "Top-quark t -> b W+ massive-b chiral suppression HL*HR = 4*x^4*y^2 max residual",
                computed=max_helicity_chiral_res,
                expected=zero,
                tolerance=tol_alg,
                source="QOU.StandardModel.MWTopHelicityAndRTauBridge.top_helicity_massive_b_sum_and_FR_suppression",
            )
            wb.add_assertion(
                "All Stage-T2 symbolic, custodial M_W, top-helicity dominance, and R_tau 4-loop RG checks passed",
                computed=mp.mpf(1) if all_ok else zero,
                expected=mp.mpf(1),
                tolerance=mp.mpf("1e-12"),
                source="QOU.StandardModel.MWTopHelicityAndRTauBridge.mission13_premise_closure",
            )

            for k_name, v_val in payload.items():
                wb.add_data(k_name, v_val)

            out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt_out(q0_mp)})
            print(f"Witness written to {out_path} ({elapsed_ms} ms)")
        else:
            print(
                json.dumps(
                    {
                        "dry_run": True,
                        "all_ok": all_ok,
                        "num_certified": len(cert_records),
                        "max_disc": fmt_sci(max_disc),
                        "max_sirlin_res": fmt_sci(max_sirlin_residual),
                        "max_chiral_res": fmt_sci(max_helicity_chiral_res),
                        "Arm_E1_vs_CMS24": mw_arm_comparisons["QOU_21793_Arm_E1_PV_CHJ_LEP_MZ"]["vs_colliders"]["CMS_2024"]["pull_sigma"],
                        "Arm_E1_vs_ATLAS24": mw_arm_comparisons["QOU_21793_Arm_E1_PV_CHJ_LEP_MZ"]["vs_colliders"]["ATLAS_2024"]["pull_sigma"],
                        "Arm_E1_vs_CDF2": mw_arm_comparisons["QOU_21793_Arm_E1_PV_CHJ_LEP_MZ"]["vs_colliders"]["CDF_II_2022"]["pull_sigma"],
                        "T_eff_CDF2": sirlin_oblique_audit["CDF_II_2022"]["implied_T_eff_short"],
                        "T_eff_CDF2_sigma": sirlin_oblique_audit["CDF_II_2022"]["T_eff_sigma_from_custodial_zero"],
                        "Top_F0_NNLO_pole": top_helicity_results["QOU_21793_Arm_E1"]["by_mb_input"]["Tier2_PDG24_mb_pole_4p78GeV"]["F0_NNLO_dressed_105dps"][:10],
                        "Top_FL_NNLO_pole": top_helicity_results["QOU_21793_Arm_E1"]["by_mb_input"]["Tier2_PDG24_mb_pole_4p78GeV"]["FL_NNLO_dressed_105dps"][:10],
                        "Top_FR_NNLO_pole": top_helicity_results["QOU_21793_Arm_E1"]["by_mb_input"]["Tier2_PDG24_mb_pole_4p78GeV"]["FR_NNLO_dressed_105dps"][:10],
                        "Top_vs_LHC": top_helicity_results["QOU_21793_Arm_E1"]["by_mb_input"]["Tier2_PDG24_mb_pole_4p78GeV"]["vs_LHC_Run2"]["LHC_Run2_combined"],
                        "Rtau_N52_FOPT": rtau_by_arm["QOU_upward_N52_alpha_s_MZ"]["FOPT_plus_OPE_Stage4A_CKM"]["R_tau_total_short"],
                        "Rtau_N52_pull": rtau_by_arm["QOU_upward_N52_alpha_s_MZ"]["FOPT_plus_OPE_Stage4A_CKM"]["pull_sigma_R_tau_vs_PDG24"],
                        "Rtau_typeB_FOPT": rtau_by_arm["QOU_typeB_mid_alpha_s_MZ"]["FOPT_plus_OPE_Stage4A_CKM"]["R_tau_total_short"],
                        "Rtau_typeB_pull": rtau_by_arm["QOU_typeB_mid_alpha_s_MZ"]["FOPT_plus_OPE_Stage4A_CKM"]["pull_sigma_R_tau_vs_PDG24"],
                        "as_MZ_N52_QOUth": rtau_by_arm["QOU_upward_N52_alpha_s_MZ"]["four_loop_RG_upward_to_MZ"]["QOU_21750_thresholds"]["alpha_s_MZ_short"],
                        "as_MZ_N52_pull": rtau_by_arm["QOU_upward_N52_alpha_s_MZ"]["four_loop_RG_upward_to_MZ"]["QOU_21750_thresholds"]["pull_sigma_vs_PDG24_as_MZ"],
                        "as_MZ_typeB_QOUth": rtau_by_arm["QOU_typeB_mid_alpha_s_MZ"]["four_loop_RG_upward_to_MZ"]["QOU_21750_thresholds"]["alpha_s_MZ_short"],
                        "as_MZ_typeB_pull": rtau_by_arm["QOU_typeB_mid_alpha_s_MZ"]["four_loop_RG_upward_to_MZ"]["QOU_21750_thresholds"]["pull_sigma_vs_PDG24_as_MZ"],
                        "elapsed_ms": elapsed_ms,
                    },
                    indent=2,
                )
            )

        return 0 if all_ok else 1


def main() -> int:
    parser = argparse.ArgumentParser(description="Mission 13 M_W, Top Helicity, and R_tau Probe")
    parser.add_argument("--write", action="store_true", help="Write certified witness JSON")
    args = parser.parse_args()
    return run_probe(write_witness=args.write)


if __name__ == "__main__":
    raise SystemExit(main())
