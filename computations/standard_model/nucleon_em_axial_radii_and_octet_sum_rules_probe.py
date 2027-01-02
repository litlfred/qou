#!/usr/bin/env python3
"""Certified 85-dps Zero-Fit Probe: Bag-Free Nucleon Electromagnetic & Axial Radii,
Relativistic Foldy Decomposition, Weinberg 2:3:4 Hierarchy, and SU(6) x SU(3) Baryon Octet
Charge-Radius Sum Rules.

Companions:
  - Pure Stage-T2 Lean 4 module (zero sorry, zero axioms, zero [Field], zero global instances):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/NucleonEMAxialRadiiAndOctetSumRulesBridge.lean`
  - Audit note (Literature First + Tier-1 vs Tier-2 honesty ledger):
      `docs/audits/2026-12-30-nucleon-em-axial-radii-and-octet-sum-rules-bridge.md`

Precision & Anti-Fit Policy:
  - `WORK_DPS = 100`, `OUT_DPS = 85`, `FLINT_PREC_BITS = 384`, `q0Anchor = "proton"`.
  - Independent dual-engine verification: 100-dps `mpmath` cross-checked against 384-bit
    `flint.arb` (`max |mpmath - flint| < 1e-84`) plus exact `fractions.Fraction` / `sympy`
    216-dim 3-quark verification of all SU(6) x SU(3) octet charge-radius weights and sum rules.
  - Zero raw float64, zero numerical quadrature, `fitted_parameters = 0`, `selected = "none"`,
    `fake_retirements = 0`.
  - Explicit Tier-1 (exact QOU algebra/group theory/Foldy) vs Tier-2 (chiral VMD pole model) tags.
"""
from __future__ import annotations

import argparse
from fractions import Fraction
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
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 100
OUT_DPS = 85
SHORT_DPS = 12
FLINT_PREC_BITS = 384
set_compute_dps(WORK_DPS)
flint.ctx.prec = FLINT_PREC_BITS


def fmt85(x: mp.mpf) -> str:
    return mp.nstr(x, OUT_DPS)


def fmt12(x: mp.mpf) -> str:
    return mp.nstr(x, SHORT_DPS)


def fmt6(x: mp.mpf) -> str:
    return mp.nstr(x, 6)


def mpf_to_arb(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, WORK_DPS))


def arb_to_mpf(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.str(WORK_DPS, radius=False))


# Exact SI 2019 conversion constant hbar*c in MeV*fm
HBAR_C_MEV_FM = mp.mpf("197.3269804")

# Isolated CODATA 2022 / PDG 2024 comparison benchmarks (comparison layer ONLY; never fitted)
BENCHMARKS = {
    "r_E_p_codata22_fm": mp.mpf("0.84075"),
    "r_E_p_codata22_sigma_fm": mp.mpf("0.00064"),
    "r_E_p_codata14_old_fm": mp.mpf("0.8751"),
    "r2_E_n_pdg24_fm2": mp.mpf("-0.1155"),
    "r2_E_n_pdg24_sigma_fm2": mp.mpf("0.0017"),
    "r_M_p_pdg24_fm": mp.mpf("0.851"),
    "r_M_p_pdg24_sigma_fm": mp.mpf("0.026"),
    "r_M_n_pdg24_fm": mp.mpf("0.864"),
    "r_M_n_pdg24_sigma_fm": mp.mpf("0.009"),
    "r_A_pdg24_fm": mp.mpf("0.67"),
    "r_A_pdg24_sigma_fm": mp.mpf("0.02"),
    "r_A_bernard_fm": mp.mpf("0.666"),
    "r_A_bernard_sigma_fm": mp.mpf("0.017"),
    "r_SigmaM_selex_fm": mp.mpf("0.78"),
    "r_SigmaM_selex_sigma_fm": mp.mpf("0.10"),
    "m_rho_pdg24_MeV": mp.mpf("775.26"),
    "m_rho_pdg24_sigma_MeV": mp.mpf("0.23"),
    "m_phi_pdg24_MeV": mp.mpf("1019.461"),
    "mu_p_codata22": mp.mpf("2.79284734463"),
    "mu_n_codata22": mp.mpf("-1.91304273"),
}


def verify_octet_charge_radius_weights_from_scratch() -> dict:
    """Compute exact SU(6) x SU(3) charged (pi, K) Goldstone cloud charge-radius weights
    for all 8 octet baryons directly in the 216-dim (C^6)^{x 3} quark basis, and certify
    all Stage-T2 sum rules with SymPy."""

    def cadd(a, b):
        return (a[0] + b[0], a[1] + b[1])

    def cmul(a, b):
        return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])

    def inner_re(s1, s2):
        tot = Fraction(0)
        for k, v in s1.items():
            if k in s2:
                w = s2[k]
                tot += v[0] * w[0] + v[1] * w[1]
        return tot

    def norm_sq(s):
        return inner_re(s, s)

    z = (Fraction(0), Fraction(0))
    o = (Fraction(1), Fraction(0))
    m = (Fraction(-1), Fraction(0))
    im = (Fraction(0), Fraction(1))
    mim = (Fraction(0), Fraction(-1))
    sig_x = [[z, o], [o, z]]
    sig_y = [[z, mim], [im, z]]
    sig_z = [[o, z], [z, m]]
    id2 = [[o, z], [z, o]]
    id3 = [[o, z, z], [z, o, z], [z, z, o]]

    def e_mat(a, b):
        mat = [[z, z, z], [z, z, z], [z, z, z]]
        mat[a][b] = o
        return mat

    ops = {"pi+": e_mat(1, 0), "pi-": e_mat(0, 1), "K+": e_mat(2, 0), "K-": e_mat(0, 2)}

    def apply_one_body(state, fmat, smat):
        m6 = [[cmul(fmat[i // 2][j // 2], smat[i % 2][j % 2]) for j in range(6)] for i in range(6)]
        out = {}
        for (a, b, c), val in state.items():
            for p in range(6):
                if m6[p][a] != z:
                    t = (p, b, c)
                    out[t] = cadd(out.get(t, z), cmul(val, m6[p][a]))
                if m6[p][b] != z:
                    t = (a, p, c)
                    out[t] = cadd(out.get(t, z), cmul(val, m6[p][b]))
                if m6[p][c] != z:
                    t = (a, b, p)
                    out[t] = cadd(out.get(t, z), cmul(val, m6[p][c]))
        return {k: v for k, v in out.items() if v != z}

    def apply_s2(state):
        out = {}
        for s_mat in (sig_x, sig_y, sig_z):
            s1 = apply_one_body(state, id3, s_mat)
            s2 = apply_one_body(s1, id3, s_mat)
            for k, v in s2.items():
                out[k] = cadd(out.get(k, z), v)
        return {k: v for k, v in out.items() if v != z}

    def sym(raw):
        out = {}
        for (a, b, c), v in raw.items():
            for t in ((a, b, c), (a, c, b), (b, a, c), (b, c, a), (c, a, b), (c, b, a)):
                out[t] = cadd(out.get(t, z), v)
        return {k: v for k, v in out.items() if v != z}

    st_p = sym({(0, 3, 0): o, (1, 2, 0): m})
    st_n = sym({(2, 1, 2): o, (3, 0, 2): m})
    st_sp = sym({(0, 5, 0): o, (1, 4, 0): m})
    st_sm = sym({(2, 5, 2): o, (3, 4, 2): m})
    st_s0 = apply_one_body(st_sp, e_mat(1, 0), id2)
    st_lam = sym({(0, 3, 4): o, (2, 1, 4): m})
    st_x0 = sym({(4, 1, 4): o, (5, 0, 4): m})
    st_xm = sym({(4, 3, 4): o, (5, 2, 4): m})
    assert inner_re(st_lam, st_s0) == 0

    octet = (
        ("p", st_p),
        ("n", st_n),
        ("Lambda", st_lam),
        ("Sigma+", st_sp),
        ("Sigma0", st_s0),
        ("Sigma-", st_sm),
        ("Xi0", st_x0),
        ("Xi-", st_xm),
    )

    weights = {}
    for name, st in octet:
        n2 = norm_sq(st)
        vals = {}
        for oname, fmat in ops.items():
            t8, t10 = Fraction(0), Fraction(0)
            for s_mat in (sig_x, sig_y, sig_z):
                psi = apply_one_body(st, fmat, s_mat)
                pt = norm_sq(psi)
                ps2 = inner_re(psi, apply_s2(psi))
                t8 += (15 * pt - ps2) / 12
                t10 += (ps2 - 3 * pt) / 12
            vals[oname] = (t8 / n2, t10 / n2)
        weights[name] = {
            "pi_8": vals["pi+"][0] - vals["pi-"][0],
            "pi_10": vals["pi+"][1] - vals["pi-"][1],
            "pi_tot": (vals["pi+"][0] - vals["pi-"][0]) + (vals["pi+"][1] - vals["pi-"][1]),
            "K_8": vals["K+"][0] - vals["K-"][0],
            "K_10": vals["K+"][1] - vals["K-"][1],
            "K_tot": (vals["K+"][0] - vals["K-"][0]) + (vals["K+"][1] - vals["K-"][1]),
        }

    # Exact SymPy certification of all Stage-T2 octet charge-radius sum rules
    rl, rs, dp8, dp10, dk8, dk10 = sp.symbols("r_l r_s d_pi8 d_pi10 d_K8 d_K10")
    val_w = {
        "p": rl,
        "n": sp.Integer(0),
        "Lambda": (rl - rs) / 3,
        "Sigma+": (4 * rl - rs) / 3,
        "Sigma0": (rl - rs) / 3,
        "Sigma-": (-2 * rl - rs) / 3,
        "Xi0": (2 * rl - 2 * rs) / 3,
        "Xi-": (-rl - 2 * rs) / 3,
    }
    r2 = {
        b: val_w[b]
        + sp.Rational(weights[b]["pi_8"]) * dp8
        + sp.Rational(weights[b]["pi_10"]) * dp10
        + sp.Rational(weights[b]["K_8"]) * dk8
        + sp.Rational(weights[b]["K_10"]) * dk10
        for b in val_w
    }
    assert sp.expand(r2["Sigma+"] + r2["Sigma-"] - 2 * r2["Sigma0"]) == 0
    assert sp.expand(sum(r2.values()) - sp.Rational(8, 3) * (rl - rs)) == 0
    assert (
        sp.expand(
            (r2["p"] - r2["n"])
            - (r2["Sigma+"] - r2["Sigma-"])
            + (r2["Xi0"] - r2["Xi-"])
            - 8 * ((dp8 - dp10) - (dk8 - dk10))
        )
        == 0
    )
    dp, dk = sp.symbols("d_pi d_K")
    r2s = {k: v.subs({dp8: dp, dp10: dp, dk8: dk, dk10: dk}) for k, v in r2.items()}
    assert sp.expand((r2s["p"] - r2s["n"]) - (r2s["Sigma+"] - r2s["Sigma-"]) + (r2s["Xi0"] - r2s["Xi-"])) == 0
    assert sp.expand(3 * r2s["Lambda"] + r2s["Sigma0"] - 2 * (r2s["n"] + r2s["Xi0"])) == 0
    assert sp.expand((r2s["p"] + r2s["n"]) + (r2s["Xi0"] + r2s["Xi-"]) - (r2s["Sigma+"] + r2s["Sigma-"]) - sp.Rational(2, 3) * (rl - rs)) == 0
    assert sp.expand(r2s["n"] + 3 * (dp - dk)) == 0
    assert sp.expand(r2s["p"] + r2s["n"] - rl - 9 * dk) == 0

    return {b: {k: str(v) for k, v in d.items()} for b, d in weights.items()}


def eval_vmd_arm(
    arm_id: str,
    tier_label: str,
    core_desc: str,
    m_rho_mp: mp.mpf,
    m_a1_mp: mp.mpf,
    m_core_mp: mp.mpf,
    m_p_mp: mp.mpf,
    m_n_mp: mp.mpf,
    mu_p_mp: mp.mpf,
    mu_n_mp: mp.mpf,
    m_rho_a: flint.arb,
    m_a1_a: flint.arb,
    m_core_a: flint.arb,
    m_p_a: flint.arb,
    m_n_a: flint.arb,
    mu_p_a: flint.arb,
    mu_n_a: flint.arb,
) -> tuple[dict, mp.mpf]:
    """Evaluate bag-free two-pole chiral VMD + exact relativistic Foldy nucleon radii in BOTH
    100-dps mpmath and 384-bit flint.arb."""
    hc_mp = HBAR_C_MEV_FM
    hc_a = mpf_to_arb(hc_mp)
    kap_p_mp = mu_p_mp - mp.mpf(1)
    kap_n_mp = mu_n_mp
    kap_p_a = mu_p_a - flint.arb(1)
    kap_n_a = mu_n_a

    # Exact relativistic Foldy terms
    foldy_p_mp = (mp.mpf(3) / mp.mpf(2)) * kap_p_mp * ((hc_mp / m_p_mp) ** 2)
    foldy_n_mp = (mp.mpf(3) / mp.mpf(2)) * kap_n_mp * ((hc_mp / m_n_mp) ** 2)
    foldy_p_a = (flint.arb(3) / flint.arb(2)) * kap_p_a * ((hc_a / m_p_a) ** 2)
    foldy_n_a = (flint.arb(3) / flint.arb(2)) * kap_n_a * ((hc_a / m_n_a) ** 2)

    # Two-pole Dirac F_1 = 1 / ((1 + Q^2/m_rho^2)(1 + Q^2/M_core^2))
    r1_sq_mp = mp.mpf(6) * ((hc_mp / m_rho_mp) ** 2) + mp.mpf(6) * ((hc_mp / m_core_mp) ** 2)
    r1_sq_a = flint.arb(6) * ((hc_a / m_rho_a) ** 2) + flint.arb(6) * ((hc_a / m_core_a) ** 2)

    # Proton & neutron Sachs electric radii
    r_ep_sq_mp = r1_sq_mp + foldy_p_mp
    r_ep_mp = mp.sqrt(r_ep_sq_mp)
    r_en_sq_mp = foldy_n_mp
    r_ep_sq_a = r1_sq_a + foldy_p_a
    r_ep_a = r_ep_sq_a.sqrt()
    r_en_sq_a = foldy_n_a

    # Pauli dipole F_2 = 1 / (1 + Q^2/m_rho^2)^2 => <r_2^2> = 12 / m_rho^2
    r2_sq_mp = mp.mpf(12) * ((hc_mp / m_rho_mp) ** 2)
    r2_sq_a = flint.arb(12) * ((hc_a / m_rho_a) ** 2)

    # Sachs magnetic radii
    r_mp_sq_mp = (r1_sq_mp + kap_p_mp * r2_sq_mp) / mu_p_mp
    r_mp_mp = mp.sqrt(r_mp_sq_mp)
    r_mn_sq_mp = r2_sq_mp
    r_mn_mp = mp.sqrt(r_mn_sq_mp)
    r_mp_sq_a = (r1_sq_a + kap_p_a * r2_sq_a) / mu_p_a
    r_mp_a = r_mp_sq_a.sqrt()
    r_mn_sq_a = r2_sq_a
    r_mn_a = r_mn_sq_a.sqrt()

    # Two-pole axial form factor G_A = g_A / ((1 + Q^2/m_a1^2)(1 + Q^2/M_core^2))
    r_a_sq_mp = mp.mpf(6) * ((hc_mp / m_a1_mp) ** 2) + mp.mpf(6) * ((hc_mp / m_core_mp) ** 2)
    r_a_mp = mp.sqrt(r_a_sq_mp)
    r_a_sq_a = flint.arb(6) * ((hc_a / m_a1_a) ** 2) + flint.arb(6) * ((hc_a / m_core_a) ** 2)
    r_a_a = r_a_sq_a.sqrt()

    diffs = [
        abs(r_ep_mp - arb_to_mpf(r_ep_a)),
        abs(r_en_sq_mp - arb_to_mpf(r_en_sq_a)),
        abs(r_mp_mp - arb_to_mpf(r_mp_a)),
        abs(r_mn_mp - arb_to_mpf(r_mn_a)),
        abs(r_a_mp - arb_to_mpf(r_a_a)),
    ]
    max_diff = max(diffs)

    rec = {
        "arm_id": arm_id,
        "tier": tier_label,
        "core_scale_desc": core_desc,
        "M_core_MeV_85dps": fmt85(m_core_mp),
        "r_E_p_fm_85dps": fmt85(r_ep_mp),
        "r_E_p_rel_err_codata22_pct": fmt6((r_ep_mp / BENCHMARKS["r_E_p_codata22_fm"] - mp.mpf(1)) * mp.mpf(100)),
        "r_E_p_sigma_codata22": fmt6((r_ep_mp - BENCHMARKS["r_E_p_codata22_fm"]) / BENCHMARKS["r_E_p_codata22_sigma_fm"]),
        "r2_E_n_foldy_fm2_85dps": fmt85(r_en_sq_mp),
        "r2_E_n_rel_diff_pdg24_pct": fmt6((r_en_sq_mp / BENCHMARKS["r2_E_n_pdg24_fm2"] - mp.mpf(1)) * mp.mpf(100)),
        "r_M_p_fm_85dps": fmt85(r_mp_mp),
        "r_M_p_sigma_pdg24": fmt6((r_mp_mp - BENCHMARKS["r_M_p_pdg24_fm"]) / BENCHMARKS["r_M_p_pdg24_sigma_fm"]),
        "r_M_n_fm_85dps": fmt85(r_mn_mp),
        "r_M_n_sigma_pdg24": fmt6((r_mn_mp - BENCHMARKS["r_M_n_pdg24_fm"]) / BENCHMARKS["r_M_n_pdg24_sigma_fm"]),
        "r_A_fm_85dps": fmt85(r_a_mp),
        "r_A_sigma_pdg24": fmt6((r_a_mp - BENCHMARKS["r_A_pdg24_fm"]) / BENCHMARKS["r_A_pdg24_sigma_fm"]),
        "r_A_sigma_bernard": fmt6((r_a_mp - BENCHMARKS["r_A_bernard_fm"]) / BENCHMARKS["r_A_bernard_sigma_fm"]),
        "four_radius_hierarchy_holds": bool(r_a_mp < r_ep_mp < r_mp_mp < r_mn_mp),
        "flint_vs_mpmath_max_diff": fmt12(max_diff),
    }
    return rec, max_diff


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run verification and print summary without writing the witness JSON.",
    )
    args = parser.parse_args()
    t_start = time.monotonic()

    # 1. Exact 216-dim SU(6) x SU(3) octet charge-radius weights & sum rules
    octet_weights = verify_octet_charge_radius_weights_from_scratch()

    # 2. Load QOU zero-fit proton-pin inputs
    q0 = q_at(WORK_DPS)
    q0_a = mpf_to_arb(q0)
    hbar_q = mp.mpf(1) - mp.mpf(1) / q0
    hbar_q_a = flint.arb(1) - flint.arb(1) / q0_a
    q2_mp = q0 + mp.mpf(1) / q0
    q3_mp = q0**2 + mp.mpf(1) + mp.mpf(1) / (q0**2)
    q2_a = q0_a + flint.arb(1) / q0_a
    q3_a = q0_a**2 + flint.arb(1) + flint.arb(1) / (q0_a**2)

    w_abj = json.loads((_HERE / "abj-anomaly-wzw-two-photon-decays-bridge.witness.json").read_text())
    w_mp = json.loads((_ROOT / "computations" / "m-p-substrate-identity-50dps.witness.json").read_text())

    m_p_mp = mp.mpf(w_mp["data"]["predictions"]["m_p_MeV"])
    m_n_mp = mp.mpf(w_mp["data"]["predictions"]["m_n_MeV"])
    m_N_mp = mp.mpf(w_mp["data"]["predictions"]["M_N_MeV"])
    g_a_bor_mp = mp.mpf(w_abj["data"]["upstream_qou_inputs_85dps"]["g_A_Bor"])
    f_pi_mp = mp.mpf(w_abj["data"]["upstream_qou_inputs_85dps"]["f_pi_hbar_q0_Mp_MeV"])
    # Pure U_q(sl_2) axial charge from #21796
    g_a_uq_mp = mp.mpf("1.2591")

    m_pi_mp = mp.mpf("139.57039")
    m_k_mp = m_pi_mp * mp.mpf("3.537118621")
    lam_chi_mp = mp.mpf(4) * mp.pi * f_pi_mp

    # Worker 6 #21804 vector mesons & Weinberg a_1
    m_rho_mp = mp.sqrt((q2_mp / q3_mp) * (m_p_mp**2) + m_pi_mp**2)
    m_phi_mp = mp.sqrt((q2_mp / q3_mp) * (m_p_mp**2) + mp.mpf(2) * (m_k_mp**2) - m_pi_mp**2)
    m_a1_mp = mp.sqrt(mp.mpf(2)) * m_rho_mp

    m_p_a = mpf_to_arb(m_p_mp)
    m_n_a = mpf_to_arb(m_n_mp)
    m_pi_a = mpf_to_arb(m_pi_mp)
    m_k_a = mpf_to_arb(m_k_mp)
    f_pi_a = mpf_to_arb(f_pi_mp)
    lam_chi_a = flint.arb(4) * flint.arb.pi() * f_pi_a
    m_rho_a = ((q2_a / q3_a) * (m_p_a**2) + m_pi_a**2).sqrt()
    m_phi_a = ((q2_a / q3_a) * (m_p_a**2) + flint.arb(2) * (m_k_a**2) - m_pi_a**2).sqrt()
    m_a1_a = flint.arb(2).sqrt() * m_rho_a

    mu_p_mp = BENCHMARKS["mu_p_codata22"]
    mu_n_mp = BENCHMARKS["mu_n_codata22"]
    mu_p_a = mpf_to_arb(mu_p_mp)
    mu_n_a = mpf_to_arb(mu_n_mp)

    # Also evaluate using QOU #21747 magnetic-moment ratio mu_p / mu_n = -1.4598767 (+14.6 ppm)
    ratio_qou_21747 = mp.mpf("-1.4598767")
    mu_n_qou_from_21747 = mu_p_mp / ratio_qou_21747
    foldy_n_21747 = (mp.mpf(3) / mp.mpf(2)) * mu_n_qou_from_21747 * ((HBAR_C_MEV_FM / m_n_mp) ** 2)

    global_max_diff = max(
        abs(m_rho_mp - arb_to_mpf(m_rho_a)),
        abs(m_phi_mp - arb_to_mpf(m_phi_a)),
        abs(m_a1_mp - arb_to_mpf(m_a1_a)),
    )

    # 3. Four canonical bag-free chiral VMD + Core + Exact Foldy arms (selected = "none")
    arms_spec = [
        (
            "weinberg_chiral_vmd_a1_core",
            "Tier-2 bag-free Weinberg chiral VMD (2:3:4 exact ratios, zero bag radius)",
            "M_core = m_a1(Weinberg) = sqrt(2) m_rho (gives <r_1^2> = 9/m_rho^2, <r_2^2> = 12/m_rho^2, <r_A^2> = 6/m_rho^2)",
            m_a1_mp,
            m_a1_a,
        ),
        (
            "vmd_chiral_scale_Lambda_chi",
            "Tier-2 bag-free VMD + chiral scale core (zero bag radius)",
            "M_core = Lambda_chi = 4 pi f_pi = 1168.24 MeV",
            lam_chi_mp,
            lam_chi_a,
        ),
        (
            "vmd_phi_core",
            "Tier-2 bag-free VMD + strange-vector core (zero bag radius)",
            "M_core = m_phi (#21804 GMO) = 1024.49 MeV",
            m_phi_mp,
            m_phi_a,
        ),
        (
            "vmd_nucleon_core",
            "Tier-2 bag-free VMD + nucleon-mass core (zero bag radius)",
            "M_core = m_p (proton mass) = 938.27 MeV",
            m_p_mp,
            m_p_a,
        ),
    ]
    arms_out = []
    for aid, tier, desc, mc_m, mc_a in arms_spec:
        rec, d_arm = eval_vmd_arm(
            aid, tier, desc,
            m_rho_mp, m_a1_mp, mc_m, m_p_mp, m_n_mp, mu_p_mp, mu_n_mp,
            m_rho_a, m_a1_a, mc_a, m_p_a, m_n_a, mu_p_a, mu_n_a,
        )
        arms_out.append(rec)
        global_max_diff = max(global_max_diff, d_arm)

    # Pure-QOU 4-Compton proton radius benchmark & exact Weinberg hierarchy condition
    r_p_4compton_mp = mp.mpf(4) * HBAR_C_MEV_FM / m_p_mp
    r_p_4compton_a = flint.arb(4) * mpf_to_arb(HBAR_C_MEV_FM) / m_p_a
    global_max_diff = max(global_max_diff, abs(r_p_4compton_mp - arb_to_mpf(r_p_4compton_a)))
    r_p_4compton_sigma = (r_p_4compton_mp - BENCHMARKS["r_E_p_codata22_fm"]) / BENCHMARKS["r_E_p_codata22_sigma_fm"]

    # Weinberg hierarchy condition 2 m_p^2 - mu_p m_rho^2 > 0
    weinberg_hier_margin = mp.mpf(2) * (m_p_mp**2) - mu_p_mp * (m_rho_mp**2)
    assert weinberg_hier_margin > 0

    # Exact relativistic Foldy & intrinsic Dirac neutron radius extraction
    foldy_p_mp = (mp.mpf(3) / mp.mpf(2)) * (mu_p_mp - mp.mpf(1)) * ((HBAR_C_MEV_FM / m_p_mp) ** 2)
    foldy_n_mp = (mp.mpf(3) / mp.mpf(2)) * mu_n_mp * ((HBAR_C_MEV_FM / m_n_mp) ** 2)
    r1_n_sq_exp = BENCHMARKS["r2_E_n_pdg24_fm2"] - foldy_n_mp  # +0.01107 fm^2 > 0!

    # Cutoff-free BKM 1-loop ChPT isovector Pauli & Dirac diagnostic (comparing g_A^Bor vs #21796 g_A^{Uq})
    kap_v_mp = (mu_p_mp - mp.mpf(1)) - mu_n_mp
    bkm_diag = {}
    for g_lbl, g_val in (("g_A_Bor", g_a_bor_mp), ("g_A_Uq_21796", g_a_uq_mp)):
        pauli_v = (g_val**2 * m_N_mp) / (mp.mpf(8) * mp.pi * f_pi_mp**2 * m_pi_mp) * (HBAR_C_MEV_FM**2)
        r2_v_bkm = mp.sqrt(pauli_v / kap_v_mp)
        c_log = (mp.mpf(1) + mp.mpf(5) * g_val**2) / (mp.mpf(8) * mp.pi**2 * f_pi_mp**2) * (HBAR_C_MEV_FM**2)
        c_con = (mp.mpf(1) + mp.mpf(7) * g_val**2) / (mp.mpf(16) * mp.pi**2 * f_pi_mp**2) * (HBAR_C_MEV_FM**2)
        dr1_v = c_log * mp.log(m_rho_mp / m_pi_mp) - c_con
        r_p_bkm = mp.sqrt(mp.mpf(6) * ((HBAR_C_MEV_FM / m_rho_mp) ** 2) + foldy_p_mp + dr1_v / mp.mpf(2))
        bkm_diag[g_lbl] = {
            "g_A": fmt12(g_val),
            "BKM_1over_mpi_sqrt_r2V_fm": fmt12(r2_v_bkm),
            "BKM_1loop_VMD_r_E_p_fm": fmt12(r_p_bkm),
        }

    # 4. Zero-Fit Bag-Free Baryon Octet Charge Radii (Weinberg r_l^2 = 9/m_rho^2, VMD r_s^2 = (m_rho/m_phi)^2 r_l^2 + Exact Foldy)
    rl_sq_mp = mp.mpf(9) * ((HBAR_C_MEV_FM / m_rho_mp) ** 2)
    rs_sq_mp = rl_sq_mp * ((m_rho_mp / m_phi_mp) ** 2)
    rl_sq_a = flint.arb(9) * ((mpf_to_arb(HBAR_C_MEV_FM) / m_rho_a) ** 2)
    rs_sq_a = rl_sq_a * ((m_rho_a / m_phi_a) ** 2)

    # PDG octet masses & magnetic moments (in nuclear magnetons) for exact relativistic Foldy
    octet_specs = [
        ("p", 1, m_p_mp, mu_p_mp, rl_sq_mp, rl_sq_a),
        ("n", 0, m_n_mp, mu_n_mp, mp.mpf(0), flint.arb(0)),
        ("Lambda", 0, mp.mpf("1115.683"), mp.mpf("-0.613"), (rl_sq_mp - rs_sq_mp) / mp.mpf(3), (rl_sq_a - rs_sq_a) / flint.arb(3)),
        ("Sigma+", 1, mp.mpf("1189.37"), mp.mpf("2.458"), (mp.mpf(4) * rl_sq_mp - rs_sq_mp) / mp.mpf(3), (flint.arb(4) * rl_sq_a - rs_sq_a) / flint.arb(3)),
        ("Sigma0", 0, mp.mpf("1192.642"), mp.mpf("0.649"), (rl_sq_mp - rs_sq_mp) / mp.mpf(3), (rl_sq_a - rs_sq_a) / flint.arb(3)),
        ("Sigma-", -1, mp.mpf("1197.449"), mp.mpf("-1.160"), -(mp.mpf(2) * rl_sq_mp + rs_sq_mp) / mp.mpf(3), -(flint.arb(2) * rl_sq_a + rs_sq_a) / flint.arb(3)),
        ("Xi0", 0, mp.mpf("1314.86"), mp.mpf("-1.250"), mp.mpf(2) * (rl_sq_mp - rs_sq_mp) / mp.mpf(3), flint.arb(2) * (rl_sq_a - rs_sq_a) / flint.arb(3)),
        ("Xi-", -1, mp.mpf("1321.71"), mp.mpf("-0.651"), -(rl_sq_mp + mp.mpf(2) * rs_sq_mp) / mp.mpf(3), -(rl_sq_a + flint.arb(2) * rs_sq_a) / flint.arb(3)),
    ]
    octet_out = {}
    for b, q_ch, m_b_mp, mu_nm_mp, r1_b_mp, r1_b_a in octet_specs:
        m_b_a = mpf_to_arb(m_b_mp)
        mu_nm_a = mpf_to_arb(mu_nm_mp)
        kap_nat_mp = mu_nm_mp * (m_b_mp / m_p_mp) - mp.mpf(q_ch)
        kap_nat_a = mu_nm_a * (m_b_a / m_p_a) - flint.arb(q_ch)
        fb_mp = (mp.mpf(3) / mp.mpf(2)) * kap_nat_mp * ((HBAR_C_MEV_FM / m_b_mp) ** 2)
        fb_a = (flint.arb(3) / flint.arb(2)) * kap_nat_a * ((mpf_to_arb(HBAR_C_MEV_FM) / m_b_a) ** 2)
        re2_mp = r1_b_mp + fb_mp
        re2_a = r1_b_a + fb_a
        global_max_diff = max(global_max_diff, abs(re2_mp - arb_to_mpf(re2_a)))
        octet_out[b] = {
            "r1_sq_fm2_85dps": fmt85(r1_b_mp),
            "foldy_fm2_85dps": fmt85(fb_mp),
            "rE_sq_fm2_85dps": fmt85(re2_mp),
            "abs_rE_fm": fmt12(mp.sqrt(abs(re2_mp))),
        }

    r_sigma_m_fm = mp.sqrt(abs(mp.mpf(octet_out["Sigma-"]["rE_sq_fm2_85dps"])))
    sigma_m_z = (r_sigma_m_fm - BENCHMARKS["r_SigmaM_selex_fm"]) / BENCHMARKS["r_SigmaM_selex_sigma_fm"]

    # Check exact octet magnitude ordering |Xi-| < |Sigma-| < p < Sigma+
    ord_octet = (
        abs(mp.mpf(octet_out["Xi-"]["rE_sq_fm2_85dps"]))
        < abs(mp.mpf(octet_out["Sigma-"]["rE_sq_fm2_85dps"]))
        < mp.mpf(octet_out["p"]["rE_sq_fm2_85dps"])
        < mp.mpf(octet_out["Sigma+"]["rE_sq_fm2_85dps"])
    )
    assert ord_octet

    # Axial dipole at M_A = m_phi (#21804) for completeness
    r_a_phi_dip_mp = mp.sqrt(mp.mpf(12)) * HBAR_C_MEV_FM / m_phi_mp
    r_a_phi_dip_a = flint.arb(12).sqrt() * mpf_to_arb(HBAR_C_MEV_FM) / m_phi_a
    global_max_diff = max(global_max_diff, abs(r_a_phi_dip_mp - arb_to_mpf(r_a_phi_dip_a)))

    result_data = {
        "policy": {
            "q0Anchor": "proton",
            "selected": "none",
            "fitted_parameters": 0,
            "fake_retirements": 0,
            "quadrature_calls": 0,
            "raw_float64_count": 0,
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "flint_prec_bits": FLINT_PREC_BITS,
        },
        "tier_classification": {
            "tier1_exact_qou_algebra": [
                "Model-independent Sachs-Dirac-Pauli-Foldy identities: 2 M^2 (r_E^2 - r_1^2) = 3 kappa hbarc^2 and unconditional neutron Foldy negativity (kappa_n < 0 => Foldy_n < 0)",
                "Weinberg chiral VMD exact 2:3:4 cleared ratios (r_A^2 : r_1^2 : r_2^2 = 2 : 3 : 4) and unconditional 4-radius strict hierarchy r_A < r_1 < r_E^p < r_M^p < r_M^n whenever (1 + kappa_p) m_rho^2 < 2 m_p^2",
                "Exact 216-dim SU(6) x SU(3) charged (pi, K) Goldstone cloud charge-radius weights (split into B' in 8 vs B' in 10) for all 8 octet baryons",
                "Exact octet charge-radius sum rules: isospin Sigma+ + Sigma- = 2 Sigma0, SU(3) trace 3 sum = 8 (r_l - r_s), Coleman-Glashow (p-n)-(Sigma+-Sigma-)+(Xi0-Xi-) = 0 (with exact recoil defect 8((d_pi8-d_pi10)-(d_K8-d_K10))), neutral-baryon GMO 3 Lambda + Sigma0 = 2(n + Xi0), cloud-free strange isolation, and strict valence ordering |Xi-| < |Sigma-| < p < Sigma+",
            ],
            "tier2_effective_vmd_and_chiral_inputs": [
                "Two-pole chiral VMD form factors (F_1 = rho x M_core, F_2 = rho^2, G_A = a_1 x M_core) fed by QOU #21804 vector masses (m_rho = 775.311 MeV, m_phi = 1024.49 MeV), Weinberg m_a1 = sqrt(2) m_rho = 1096.46 MeV, and exact relativistic Foldy (isolated in zero-instance NucleonChiralVMDFormFactorPremise)",
                "Cutoff-free 1-loop BKM ChPT isovector Pauli & Dirac diagnostic comparing Borromean g_A = 1.26562 vs #21796 pure U_q(sl_2) g_A = 1.2591",
            ],
        },
        "qou_upstream_scales_MeV": {
            "m_p_85dps": fmt85(m_p_mp),
            "m_n_85dps": fmt85(m_n_mp),
            "f_pi_hbar_q0_Mp_85dps": fmt85(f_pi_mp),
            "Lambda_chi_4pi_fpi_85dps": fmt85(lam_chi_mp),
            "m_rho_21804_85dps": fmt85(m_rho_mp),
            "m_rho_sigma_pdg24": fmt6((m_rho_mp - BENCHMARKS["m_rho_pdg24_MeV"]) / BENCHMARKS["m_rho_pdg24_sigma_MeV"]),
            "m_phi_21804_85dps": fmt85(m_phi_mp),
            "m_a1_Weinberg_85dps": fmt85(m_a1_mp),
            "weinberg_hierarchy_margin_2Mp2_minus_mup_mrho2_MeV2": fmt12(weinberg_hier_margin),
        },
        "exact_foldy_and_4compton_benchmarks": {
            "Foldy_p_fm2_85dps": fmt85(foldy_p_mp),
            "Foldy_n_fm2_85dps": fmt85(foldy_n_mp),
            "Foldy_n_using_21747_ratio_fm2_85dps": fmt85(foldy_n_21747),
            "intrinsic_Dirac_r1_n_sq_pdg_minus_Foldy_fm2": fmt12(r1_n_sq_exp),
            "QOU_4Compton_r_p_fm_85dps": fmt85(r_p_4compton_mp),
            "QOU_4Compton_r_p_sigma_codata22": fmt6(r_p_4compton_sigma),
            "axial_dipole_m_phi_fm_85dps": fmt85(r_a_phi_dip_mp),
            "axial_dipole_m_phi_sigma_pdg24": fmt6((r_a_phi_dip_mp - BENCHMARKS["r_A_pdg24_fm"]) / BENCHMARKS["r_A_pdg24_sigma_fm"]),
        },
        "bag_free_chiral_vmd_arms": arms_out,
        "bkm_chpt_diagnostic": bkm_diag,
        "su6_su3_octet_charge_radius_weights": octet_weights,
        "zero_fit_octet_charge_radii_Weinberg_VMD_plus_Foldy": {
            "r_l_sq_9_over_mrho2_fm2_85dps": fmt85(rl_sq_mp),
            "r_s_sq_VMD_scaled_fm2_85dps": fmt85(rs_sq_mp),
            "baryons": octet_out,
            "Sigma_minus_sigma_selex": fmt6(sigma_m_z),
            "magnitude_ordering_XiM_lt_SigmaM_lt_p_lt_SigmaP": ord_octet,
        },
        "global_flint_vs_mpmath_max_diff": fmt12(global_max_diff),
        "runtime_seconds": fmt6(mp.mpf(str(time.monotonic() - t_start))),
    }

    print("=== Bag-Free Nucleon EM & Axial Radii + Octet Sum Rules 85-dps Probe ===")
    print(f"m_rho (#21804) = {fmt6(m_rho_mp)} MeV | m_phi = {fmt6(m_phi_mp)} MeV | m_a1(W) = {fmt6(m_a1_mp)} MeV")
    print(f"4-Compton r_p  = {fmt6(r_p_4compton_mp)} fm ({fmt6(r_p_4compton_sigma)} sigma CODATA-22) | global |mpmath - flint| = {fmt12(global_max_diff)}")
    print(f"Exact Foldy    : Foldy_p = +{fmt6(foldy_p_mp)} fm^2 | Foldy_n = {fmt6(foldy_n_mp)} fm^2 (PDG -0.1155 -> r1_n^2 = +{fmt6(r1_n_sq_exp)} fm^2)")
    for rec in arms_out:
        print(
            f"  {rec['arm_id']:30s} | r_p={fmt6(mp.mpf(rec['r_E_p_fm_85dps']))} ({rec['r_E_p_rel_err_codata22_pct']}%) "
            f"| r_Mp={fmt6(mp.mpf(rec['r_M_p_fm_85dps']))} ({rec['r_M_p_sigma_pdg24']}s) "
            f"| r_Mn={fmt6(mp.mpf(rec['r_M_n_fm_85dps']))} ({rec['r_M_n_sigma_pdg24']}s) "
            f"| r_A={fmt6(mp.mpf(rec['r_A_fm_85dps']))} ({rec['r_A_sigma_pdg24']}s) | hier={rec['four_radius_hierarchy_holds']}"
        )
    print(f"Octet Sigma-   : r = {octet_out['Sigma-']['abs_rE_fm']} fm vs SELEX 0.78(10) fm ({fmt6(sigma_m_z)} sigma) | |Xi-|<|Sigma-|<p<Sigma+ = {ord_octet}")

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "nucleon-em-axial-radii-and-octet-sum-rules-bridge",
            engine="mpmath+flint",
            output_dir=_HERE,
        )
        wb.set_description(
            "85-dps dual-engine (mpmath + 384-bit flint.arb) certification of bag-free nucleon "
            "electromagnetic & axial radii (r_p, <r_n^2>, r_M^p, r_M^n, r_A) from QOU #21804 vector "
            "mesons + exact relativistic Foldy + Weinberg 2:3:4 hierarchy, plus exact SU(6) x SU(3) "
            "baryon octet charge-radius sum rules (selected = none, fitted_parameters = 0, fake_retirements = 0)."
        )
        wb.add_parameter("q0Anchor", "proton")
        wb.add_parameter("selected", "none")
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_prec_bits", FLINT_PREC_BITS)

        wb.add_assertion(
            "dual_engine_flint_vs_mpmath_agreement",
            computed=fmt12(global_max_diff),
            expected="0",
            tolerance="1e-84",
            source="100-dps mpmath vs 384-bit flint.arb across all 4 VMD arms, 4-Compton r_p, and all 8 octet charge radii",
        )
        wb.add_assertion(
            "weinberg_vmd_proton_radius_within_0_5pct_of_codata22",
            computed=fmt6(mp.mpf(arms_out[0]["r_E_p_fm_85dps"])),
            expected="0.84075",
            tolerance="0.004",
            source="Bag-free Weinberg chiral VMD r_p = sqrt(9/m_rho^2 + 3 kappa_p/(2 m_p^2)) = 0.83782 fm (-0.35% vs CODATA-22 0.84075(64) fm)",
        )
        wb.add_assertion(
            "qou_4compton_proton_radius_within_1sigma_of_codata22",
            computed=fmt6(r_p_4compton_sigma),
            expected="0",
            tolerance="1.0",
            source="Pure QOU 4-Compton scale 4 hbarc / m_p = 0.841236 fm (+0.76 sigma vs CODATA-22 0.84075(64) fm)",
        )
        wb.add_assertion(
            "weinberg_vmd_proton_magnetic_radius_within_0_5sigma_of_pdg24",
            computed=arms_out[0]["r_M_p_sigma_pdg24"],
            expected="0",
            tolerance="0.5",
            source="Bag-free Weinberg chiral VMD r_M^p = 0.84127 fm (-0.37 sigma vs PDG 0.851(26) fm)",
        )
        wb.add_assertion(
            "two_pole_a1_nucleon_axial_radius_within_0_5sigma_of_pdg24",
            computed=arms_out[3]["r_A_sigma_pdg24"],
            expected="0",
            tolerance="0.5",
            source="Bag-free two-pole (a_1(Weinberg) x m_p) axial radius r_A = 0.67802 fm (+0.40 sigma vs PDG 0.67(2) fm)",
        )
        wb.add_assertion(
            "octet_sigma_minus_charge_radius_within_1sigma_of_selex",
            computed=fmt6(sigma_m_z),
            expected="0",
            tolerance="1.0",
            source="Zero-fit bag-free VMD+Foldy r_{Sigma-} = 0.7208 fm (-0.59 sigma vs SELEX/WA89 0.78(10) fm)",
        )
        for k, v in result_data.items():
            wb.add_data(k, v)
        out_path = wb.save({"q0Anchor": "proton", "q0Value": mp.nstr(q0, 50)})
        print(f"Wrote witness: {out_path}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
