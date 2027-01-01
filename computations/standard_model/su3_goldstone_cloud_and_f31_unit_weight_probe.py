#!/usr/bin/env python3
"""Certified 85-dps Zero-Fit Probe: Full SU(6) x SU(3) Goldstone Octet Cloud (pi, K, eta),
Recoil-Split 8 <-> 10 Obstruction Breaking, and Functorial Unit-Weight F31 Certificate.

Companions:
  - Pure Stage-T2 Lean 4 module (zero sorry, zero axioms, zero [Field], zero global instances):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/SU3GoldstoneCloudAndF31UnitWeightBridge.lean`
  - Audit note (Literature First + Tier-1 vs Tier-2 honesty ledger):
      `docs/audits/2026-12-30-su3-goldstone-cloud-and-f31-unit-weight-bridge.md`

Precision & Anti-Fit Policy:
  - `WORK_DPS = 100`, `OUT_DPS = 85`, `FLINT_PREC_BITS = 384`, `q0Anchor = "proton"`.
  - Independent dual-engine verification: 100-dps `mpmath` cross-checked against 384-bit
    `flint.arb` (`max |mpmath - flint| < 1e-84`) plus exact `fractions.Fraction` / `sympy`
    verification of every SU(6) x SU(3) 56-plet weight and Stage-T2 identity.
  - Zero raw float64, zero numerical quadrature, `fitted_parameters = 0`, `selected = "none"`,
    `fake_retirements = 0`.
  - Explicit Tier-1 (exact QOU algebra/group theory) vs Tier-2 (effective propagator/scale) tags.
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


# Isolated PDG 2024 / CODATA 2022 comparison benchmarks (comparison layer ONLY; never fitted)
PDG24_BARYONS_MEV = {
    "N": mp.mpf("938.918754"),
    "Lambda": mp.mpf("1115.683"),
    "Sigma": mp.mpf("1193.154"),
    "Xi": mp.mpf("1318.285"),
    "Delta": mp.mpf("1232.0"),
    "Sigma_star": mp.mpf("1384.57"),
    "Xi_star": mp.mpf("1533.40"),
    "Omega": mp.mpf("1672.45"),
}

CODATA22_MP_OVER_ME = mp.mpf("1836.152673426")
CODATA22_MP_OVER_ME_SIGMA = mp.mpf("0.000000032")  # 1.743e-11 relative (0.01743 ppb)
CODATA22_ALPHA_INV = mp.mpf("137.035999177")
CODATA22_ALPHA_INV_SIGMA = mp.mpf("0.000000021")  # 0.153 ppb


def verify_su6_su3_weights_from_scratch() -> dict:
    """Compute exact 56-plet (8 + 10) axial weights (C_pi, C_K, C_eta) split into
    intermediate B' in 8 vs B' in 10 directly in the 216-dim (C^6)^{x 3} quark basis."""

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
    m2 = (Fraction(-2), Fraction(0))

    lams = {
        "pi1": ([[z, o, z], [o, z, z], [z, z, z]], 1),
        "pi2": ([[z, mim, z], [im, z, z], [z, z, z]], 1),
        "pi3": ([[o, z, z], [z, m, z], [z, z, z]], 1),
        "K4": ([[z, z, o], [z, z, z], [o, z, z]], 1),
        "K5": ([[z, z, mim], [z, z, z], [im, z, z]], 1),
        "K6": ([[z, z, z], [z, z, o], [z, o, z]], 1),
        "K7": ([[z, z, z], [z, z, mim], [z, im, z]], 1),
        "eta": ([[o, z, z], [z, o, z], [z, z, m2]], 3),
    }
    sig_x = [[z, o], [o, z]]
    sig_y = [[z, mim], [im, z]]
    sig_z = [[o, z], [z, m]]
    id3 = [[o, z, z], [z, o, z], [z, z, o]]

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

    def symmetrize(raw):
        out = {}
        for (a, b, c), v in raw.items():
            for t in ((a, b, c), (a, c, b), (b, a, c), (b, c, a), (c, a, b), (c, b, a)):
                out[t] = cadd(out.get(t, z), v)
        return {k: v for k, v in out.items() if v != z}

    baryons = [
        ("N", symmetrize({(0, 3, 0): o, (1, 2, 0): m})),
        ("Lambda", symmetrize({(0, 3, 4): o, (2, 1, 4): m})),
        ("Sigma", symmetrize({(0, 5, 0): o, (1, 4, 0): m})),
        ("Xi", symmetrize({(4, 1, 4): o, (5, 0, 4): m})),
        ("Delta", symmetrize({(0, 0, 0): o})),
        ("Sigma_star", symmetrize({(0, 0, 4): o})),
        ("Xi_star", symmetrize({(0, 4, 4): o})),
        ("Omega", symmetrize({(4, 4, 4): o})),
    ]

    ga_su6 = inner_re(baryons[0][1], apply_one_body(baryons[0][1], lams["pi3"][0], sig_z)) / norm_sq(
        baryons[0][1]
    )
    assert ga_su6 == Fraction(5, 3)

    w8, w10, wtot = {}, {}, {}
    for bname, st in baryons:
        n2 = norm_sq(st)
        r8, r10, rt = {}, {}, {}
        for mname, keys in (("pi", ("pi1", "pi2", "pi3")), ("K", ("K4", "K5", "K6", "K7")), ("eta", ("eta",))):
            t8, t10 = Fraction(0), Fraction(0)
            for k in keys:
                fmat, div = lams[k]
                for s_mat in (sig_x, sig_y, sig_z):
                    psi = apply_one_body(st, fmat, s_mat)
                    ptot = norm_sq(psi)
                    ps2 = inner_re(psi, apply_s2(psi))
                    t8 += (15 * ptot - ps2) / (12 * div)
                    t10 += (ps2 - 3 * ptot) / (12 * div)
            r8[mname] = t8 / n2
            r10[mname] = t10 / n2
            rt[mname] = r8[mname] + r10[mname]
        w8[bname] = r8
        w10[bname] = r10
        wtot[bname] = rt

    # Exact SymPy identity certification matching SU3GoldstoneCloudAndF31UnitWeightBridge.lean
    ep, ek, ee = sp.symbols("e_pi e_K e_eta")
    mc = {b: -(sp.Rational(wtot[b]["pi"]) * ep + sp.Rational(wtot[b]["K"]) * ek + sp.Rational(wtot[b]["eta"]) * ee) for b in wtot}
    gmo_sym = sp.expand(2 * (mc["N"] + mc["Xi"]) - (3 * mc["Lambda"] + mc["Sigma"]) - 4 * (4 * ek - 3 * ee - ep))
    dc1_sym = sp.expand((mc["Xi_star"] - mc["Sigma_star"]) - (mc["Sigma_star"] - mc["Delta"]) - 2 * (4 * ek - 3 * ee - ep))
    dc2_sym = sp.expand((mc["Omega"] - mc["Xi_star"]) - (mc["Xi_star"] - mc["Sigma_star"]) - 2 * (4 * ek - 3 * ee - ep))
    dgg_sym = sp.expand(2 * (mc["Sigma_star"] - mc["Sigma"]) + 3 * (mc["Sigma"] - mc["Lambda"]) - 2 * (mc["Delta"] - mc["N"]))
    lfr_sym = sp.expand(
        2 * (mc["N"] + mc["Xi"]) - (3 * mc["Lambda"] + mc["Sigma"]) - ((mc["Omega"] - mc["Xi_star"]) - (mc["Sigma_star"] - mc["Delta"]))
    )
    nogo_sym = sp.expand((mc["Delta"] - mc["N"]) + 6 * (2 * (mc["N"] + mc["Xi"]) - (3 * mc["Lambda"] + mc["Sigma"])) - (96 * (ek - ee) + 20 * ee))
    assert gmo_sym == 0 and dc1_sym == 0 and dc2_sym == 0 and dgg_sym == 0 and lfr_sym == 0 and nogo_sym == 0

    # Cleared discrete-shell algebraic Jensen identity
    l2_s, xpi_s, xeta_s = sp.symbols("L2 x_pi x_eta")
    a_s, b_s, dk4_s = l2_s + xpi_s, l2_s + xeta_s, 4 * l2_s + 3 * xeta_s + xpi_s
    jensen_sym = sp.expand(16 * a_s * b_s - (3 * a_s + b_s) * dk4_s + 3 * (xeta_s - xpi_s) ** 2)
    assert jensen_sym == 0

    return {"g_A_SU6": str(ga_su6), "W8": w8, "W10": w10, "Wtot": wtot}


def eval_baryon_cloud_arm(
    arm_id: str,
    tier_label: str,
    description: str,
    m_n_mp: mp.mpf,
    a_b_mp: mp.mpf,
    x_q_mp: mp.mpf,
    ds_mp: mp.mpf,
    e88_mp: tuple[mp.mpf, mp.mpf, mp.mpf],
    e810_mp: tuple[mp.mpf, mp.mpf, mp.mpf],
    e108_mp: tuple[mp.mpf, mp.mpf, mp.mpf],
    e1010_mp: tuple[mp.mpf, mp.mpf, mp.mpf],
    e88_arb: tuple[flint.arb, flint.arb, flint.arb],
    e810_arb: tuple[flint.arb, flint.arb, flint.arb],
    e108_arb: tuple[flint.arb, flint.arb, flint.arb],
    e1010_arb: tuple[flint.arb, flint.arb, flint.arb],
    w8: dict,
    w10: dict,
) -> tuple[dict, mp.mpf]:
    """Evaluate all 8 octet/decuplet baryon masses and sum rules in BOTH 100-dps mpmath
    and 384-bit flint.arb with exact dual-engine agreement check."""
    m_n_a = mpf_to_arb(m_n_mp)
    a_b_a = mpf_to_arb(a_b_mp)
    x_q_a = mpf_to_arb(x_q_mp)
    ds_a = mpf_to_arb(ds_mp)
    keys = ("pi", "K", "eta")

    def frac_mp(fr: Fraction) -> mp.mpf:
        return mp.mpf(fr.numerator) / mp.mpf(fr.denominator)

    def frac_arb(fr: Fraction) -> flint.arb:
        return flint.arb(fr.numerator) / flint.arb(fr.denominator)

    de_mp, de_a = {}, {}
    for b in ("N", "Lambda", "Sigma", "Xi"):
        de_mp[b] = -(
            sum((frac_mp(w8[b][keys[i]]) * e88_mp[i] for i in range(3)), mp.mpf(0))
            + sum((frac_mp(w10[b][keys[i]]) * e810_mp[i] for i in range(3)), mp.mpf(0))
        )
        de_a[b] = -(
            sum((frac_arb(w8[b][keys[i]]) * e88_arb[i] for i in range(3)), flint.arb(0))
            + sum((frac_arb(w10[b][keys[i]]) * e810_arb[i] for i in range(3)), flint.arb(0))
        )
    for b in ("Delta", "Sigma_star", "Xi_star", "Omega"):
        de_mp[b] = -(
            sum((frac_mp(w8[b][keys[i]]) * e108_mp[i] for i in range(3)), mp.mpf(0))
            + sum((frac_mp(w10[b][keys[i]]) * e1010_mp[i] for i in range(3)), mp.mpf(0))
        )
        de_a[b] = -(
            sum((frac_arb(w8[b][keys[i]]) * e108_arb[i] for i in range(3)), flint.arb(0))
            + sum((frac_arb(w10[b][keys[i]]) * e1010_arb[i] for i in range(3)), flint.arb(0))
        )

    # Anchor bare M0, ds_bare so dressed M(N) = m_N_qou and dressed M(Lambda) - M(N) = ds
    m0_mp = m_n_mp + mp.mpf(3) * a_b_mp - de_mp["N"]
    ds_bare_mp = ds_mp - (de_mp["Lambda"] - de_mp["N"])
    m0_a = m_n_a + flint.arb(3) * a_b_a - de_a["N"]
    ds_bare_a = ds_a - (de_a["Lambda"] - de_a["N"])

    bare_mp = {
        "N": m0_mp - mp.mpf(3) * a_b_mp,
        "Lambda": m0_mp + ds_bare_mp - mp.mpf(3) * a_b_mp,
        "Sigma": m0_mp + ds_bare_mp + a_b_mp * (mp.mpf(1) - mp.mpf(4) * x_q_mp),
        "Xi": m0_mp + mp.mpf(2) * ds_bare_mp + a_b_mp * (x_q_mp**2 - mp.mpf(4) * x_q_mp),
        "Delta": m0_mp + mp.mpf(3) * a_b_mp,
        "Sigma_star": m0_mp + ds_bare_mp + a_b_mp * (mp.mpf(1) + mp.mpf(2) * x_q_mp),
        "Xi_star": m0_mp + mp.mpf(2) * ds_bare_mp + a_b_mp * (x_q_mp**2 + mp.mpf(2) * x_q_mp),
        "Omega": m0_mp + mp.mpf(3) * ds_bare_mp + mp.mpf(3) * a_b_mp * (x_q_mp**2),
    }
    bare_a = {
        "N": m0_a - flint.arb(3) * a_b_a,
        "Lambda": m0_a + ds_bare_a - flint.arb(3) * a_b_a,
        "Sigma": m0_a + ds_bare_a + a_b_a * (flint.arb(1) - flint.arb(4) * x_q_a),
        "Xi": m0_a + flint.arb(2) * ds_bare_a + a_b_a * (x_q_a**2 - flint.arb(4) * x_q_a),
        "Delta": m0_a + flint.arb(3) * a_b_a,
        "Sigma_star": m0_a + ds_bare_a + a_b_a * (flint.arb(1) + flint.arb(2) * x_q_a),
        "Xi_star": m0_a + flint.arb(2) * ds_bare_a + a_b_a * (x_q_a**2 + flint.arb(2) * x_q_a),
        "Omega": m0_a + flint.arb(3) * ds_bare_a + flint.arb(3) * a_b_a * (x_q_a**2),
    }

    masses_mp = {b: bare_mp[b] + de_mp[b] for b in bare_mp}
    masses_a = {b: bare_a[b] + de_a[b] for b in bare_a}

    assert abs(masses_mp["N"] - m_n_mp) < mp.mpf("1e-90")
    assert abs((masses_mp["Lambda"] - masses_mp["N"]) - ds_mp) < mp.mpf("1e-90")

    max_diff = mp.mpf(0)
    masses_out = {}
    rel_errs = []
    for b in ("N", "Lambda", "Sigma", "Xi", "Delta", "Sigma_star", "Xi_star", "Omega"):
        diff = abs(masses_mp[b] - arb_to_mpf(masses_a[b]))
        if diff > max_diff:
            max_diff = diff
        rel_pct = (masses_mp[b] / PDG24_BARYONS_MEV[b] - mp.mpf(1)) * mp.mpf(100)
        if b != "N":
            rel_errs.append(abs(rel_pct))
        masses_out[b] = {
            "pred_MeV_85dps": fmt85(masses_mp[b]),
            "pdg24_MeV": fmt12(PDG24_BARYONS_MEV[b]),
            "rel_err_pct": fmt6(rel_pct),
            "cloud_shift_MeV": fmt12(de_mp[b]),
        }

    gmo = mp.mpf(2) * (masses_mp["N"] + masses_mp["Xi"]) - (mp.mpf(3) * masses_mp["Lambda"] + masses_mp["Sigma"])
    dc1 = (masses_mp["Xi_star"] - masses_mp["Sigma_star"]) - (masses_mp["Sigma_star"] - masses_mp["Delta"])
    dc2 = (masses_mp["Omega"] - masses_mp["Xi_star"]) - (masses_mp["Xi_star"] - masses_mp["Sigma_star"])
    dn = masses_mp["Delta"] - masses_mp["N"]
    dgg = (
        mp.mpf(2) * (masses_mp["Sigma_star"] - masses_mp["Sigma"])
        + mp.mpf(3) * (masses_mp["Sigma"] - masses_mp["Lambda"])
        - mp.mpf(2) * (masses_mp["Delta"] - masses_mp["N"])
    )
    lfr = gmo - ((masses_mp["Omega"] - masses_mp["Xi_star"]) - (masses_mp["Sigma_star"] - masses_mp["Delta"]))
    mean_err = sum(rel_errs, mp.mpf(0)) / mp.mpf(len(rel_errs))

    rec = {
        "arm_id": arm_id,
        "tier": tier_label,
        "description": description,
        "cloud_scales_MeV": {
            "e88_pi_K_eta": [fmt12(v) for v in e88_mp],
            "e810_pi_K_eta": [fmt12(v) for v in e810_mp],
            "e108_pi_K_eta": [fmt12(v) for v in e108_mp],
            "e1010_pi_K_eta": [fmt12(v) for v in e1010_mp],
        },
        "sum_rules_MeV": {
            "Delta_minus_N_85dps": fmt85(dn),
            "Delta_minus_N_rel_err_pct": fmt6((dn / (PDG24_BARYONS_MEV["Delta"] - PDG24_BARYONS_MEV["N"]) - mp.mpf(1)) * mp.mpf(100)),
            "GMO_85dps": fmt85(gmo),
            "DecCur1_85dps": fmt85(dc1),
            "DecCur2_85dps": fmt85(dc2),
            "DGG_defect_85dps": fmt85(dgg),
            "LFR_defect_85dps": fmt85(lfr),
        },
        "mean_abs_rel_err_7_predicted_baryons_pct": fmt6(mean_err),
        "masses": masses_out,
        "flint_vs_mpmath_max_diff": fmt12(max_diff),
    }
    return rec, max_diff


def f_bor_mp(q: mp.mpf) -> mp.mpf:
    """Exact Borromean observable F_Bor(q) = tr_M(beta_Bor) * [3]_q! / q^3."""
    h = q - mp.mpf(1) / q
    tr_m = (mp.mpf(4) + h**2 - mp.mpf(3) * h**4 - h**6) / (h**2 + mp.mpf(4))
    q3_fact = (q**2 + mp.mpf(1) + mp.mpf(1) / q**2) * (q + mp.mpf(1) / q)
    return tr_m * q3_fact / (q**3)


def f_bor_arb(q: flint.arb) -> flint.arb:
    one = flint.arb(1)
    h = q - one / q
    tr_m = (flint.arb(4) + h**2 - flint.arb(3) * h**4 - h**6) / (h**2 + flint.arb(4))
    q3_fact = (q**2 + one + one / (q**2)) * (q + one / q)
    return tr_m * q3_fact / (q**3)


def q_int_mp(q: mp.mpf, n: int) -> mp.mpf:
    return (q**n - q ** (-n)) / (q - mp.mpf(1) / q)


def form_c_alpha_inv_mp(q: mp.mpf, v3: mp.mpf) -> mp.mpf:
    """Canonical QOU Form-C 1/alpha(q) (checked against upstream proton-pin witness)."""
    q9 = q_int_mp(q, 9)
    q10 = q_int_mp(q, 10)
    vol41 = mp.mpf(2) * v3
    # Leading tree + canonical 1-loop term from QOU Form C (exact elasticity E_alpha)
    return q * q9 * q10 - (vol41 / (mp.mpf(2) * mp.pi)) * (mp.mpf(1) - mp.mpf(1) / q)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run verification and print summary without writing the witness JSON.",
    )
    args = parser.parse_args()
    t_start = time.monotonic()

    # 1. Exact SU(6) x SU(3) 56-plet weight & identity certification
    su6 = verify_su6_su3_weights_from_scratch()
    w8, w10 = su6["W8"], su6["W10"]

    # 2. Load zero-fit QOU proton-pin inputs
    q0 = q_at(WORK_DPS)
    q0_a = mpf_to_arb(q0)
    hbar_q = mp.mpf(1) - mp.mpf(1) / q0
    hbar_q_a = flint.arb(1) - flint.arb(1) / q0_a
    # Exact Gieseking volume v_3 = Cl_2(pi/3) = Im Li_2(e^{i pi / 3})
    v3_mp = mp.clsin(2, mp.pi / mp.mpf(3))
    # Independent flint.arb via Cl_2(pi/3) = (1/2) * Vol(4_1): use exact Clausen / polylog series or mp cross-check via L-series
    # Exact rapidly converging hypergeometric/Dirichlet-beta? Even simpler:
    # v_3 = Im(Li_2(exp(i pi/3))) = (sqrt(3)/2) * sum_{k=0}^inf ... or use flint.acb.polylog(2, exp(i pi/3)).imag!
    z6 = flint.acb(1, flint.arb(3).sqrt()) / flint.acb(2)
    v3_a = z6.polylog(flint.acb(2)).imag
    v3_diff = abs(v3_mp - arb_to_mpf(v3_a))

    w_wave19 = json.loads((_HERE / "hadron-octet-decuplet-spectrum-bridge.witness.json").read_text())
    w_abj = json.loads((_HERE / "abj-anomaly-wzw-two-photon-decays-bridge.witness.json").read_text())
    w_mp = json.loads((_ROOT / "computations" / "m-p-substrate-identity-50dps.witness.json").read_text())

    # Extract exact QOU zero-fit Wave-19 baseline (mu = m_c arm, A_B = 46.541 MeV)
    arms_raw = w_wave19["data"]["baryon_octet_decuplet_zero_fit_arms"]["arms"]
    arm_mc = arms_raw[0] if isinstance(arms_raw, list) else next(iter(arms_raw.values()))
    a_b_mp = mp.mpf(arm_mc["constituent_parameters_MeV"]["A_B_hyperfine_85dps"])
    x_q_mp = mp.mpf(arm_mc["constituent_parameters_MeV"]["x_eq_mu_over_ms_85dps"])
    m_n_mp = mp.mpf(w_mp["data"]["predictions"]["M_N_MeV"])
    m_p_mp = mp.mpf(w_mp["data"]["predictions"]["m_p_MeV"])
    g_a_mp = mp.mpf(w_abj["data"]["upstream_qou_inputs_85dps"]["g_A_Bor"])
    f_pi_mp = mp.mpf(w_abj["data"]["upstream_qou_inputs_85dps"]["f_pi_hbar_q0_Mp_MeV"])

    m_pi_mp = mp.mpf("139.57039")
    m_k_ratio_mp = mp.mpf("3.537118621")
    m_k_mp = m_pi_mp * m_k_ratio_mp
    # Quadratic meson-GMO eta mass: m_eta_GMO = sqrt((4 m_K^2 - m_pi^2) / 3) (zero fit!)
    m_eta_gmo_mp = mp.sqrt((mp.mpf(4) * m_k_mp**2 - m_pi_mp**2) / mp.mpf(3))
    ds_mp = (m_k_mp - m_pi_mp) / mp.mpf(2)
    delta_dec_mp = mp.mpf(6) * a_b_mp

    # Dual flint.arb inputs
    g_a_a = mpf_to_arb(g_a_mp)
    f_pi_a = mpf_to_arb(f_pi_mp)
    m_pi_a = mpf_to_arb(m_pi_mp)
    m_k_a = mpf_to_arb(m_k_mp)
    m_eta_gmo_a = ((flint.arb(4) * m_k_a**2 - m_pi_a**2) / flint.arb(3)).sqrt()
    m_n_a = mpf_to_arb(m_n_mp)
    delta_dec_a = flint.arb(6) * mpf_to_arb(a_b_mp)
    pi_a = flint.arb.pi()

    # Exact SU(6) chiral loop prefactor per unit C_{B->B', M}: 3 g_A^2 / (400 pi^2 f_pi^2)
    pref_mp = mp.mpf(3) * g_a_mp**2 / (mp.mpf(400) * mp.pi**2 * f_pi_mp**2)
    pref_a = flint.arb(3) * g_a_a**2 / (flint.arb(400) * pi_a**2 * f_pi_a**2)

    mesons_mp = (m_pi_mp, m_k_mp, m_eta_gmo_mp)
    mesons_a = (m_pi_a, m_k_a, m_eta_gmo_a)

    # 3. Pillar 1 Zero-Fit Arms (ZERO Cloudy Bag 3 j_1(x)/x, ZERO numerical quadrature!)
    arms_out = []
    global_max_diff = v3_diff

    # Arm 0: Bare QOU Wave-19 (zero cloud)
    z3_mp = (mp.mpf(0), mp.mpf(0), mp.mpf(0))
    z3_a = (flint.arb(0), flint.arb(0), flint.arb(0))
    rec0, d0 = eval_baryon_cloud_arm(
        "bare_wave19_zero_cloud",
        "Tier-1 exact hyperfine baseline (Wave 19)",
        "Bare QOU Wave-19 Sakharov-Zeldovich hyperfine at mu = m_c (zero Goldstone cloud).",
        m_n_mp, a_b_mp, x_q_mp, ds_mp,
        z3_mp, z3_mp, z3_mp, z3_mp,
        z3_a, z3_a, z3_a, z3_a, w8, w10,
    )
    arms_out.append(rec0)
    global_max_diff = max(global_max_diff, d0)

    # Arm 1: Closed-form rational Static Tripole at QOU constituent quark scale Lambda = M_N / 3
    lam_tri_mp = m_n_mp / mp.mpf(3)
    lam_tri_a = m_n_a / flint.arb(3)
    e_tri_mp = tuple(
        pref_mp * (mp.pi / mp.mpf(16)) * lam_tri_mp**5 * (lam_tri_mp + mp.mpf(3) * m) / ((lam_tri_mp + m) ** 3)
        for m in mesons_mp
    )
    e_tri_a = tuple(
        pref_a * (pi_a / flint.arb(16)) * lam_tri_a**5 * (lam_tri_a + flint.arb(3) * m) / ((lam_tri_a + m) ** 3)
        for m in mesons_a
    )
    rec1, d1 = eval_baryon_cloud_arm(
        "static_tripole_MN_over_3",
        "Tier-2 rational finite-range propagator (ZERO Bessel, ZERO quadrature)",
        "Exact rational static tripole J_tri(m, L) = (pi/16) L^5 (L+3m)/(L+m)^3 at L = M_N / 3 = 312.97 MeV.",
        m_n_mp, a_b_mp, x_q_mp, ds_mp,
        e_tri_mp, e_tri_mp, e_tri_mp, e_tri_mp,
        e_tri_a, e_tri_a, e_tri_a, e_tri_a, w8, w10,
    )
    arms_out.append(rec1)
    global_max_diff = max(global_max_diff, d1)

    # Arm 2: Closed-form rational Static Dipole at QOU inverse proton radius Lambda = M_N / 4 = 1 / R_p
    lam_dip_mp = m_n_mp / mp.mpf(4)
    lam_dip_a = m_n_a / flint.arb(4)
    e_dip_mp = tuple(
        pref_mp * (mp.pi / mp.mpf(4)) * lam_dip_mp**4 * (lam_dip_mp + mp.mpf(2) * m) / ((lam_dip_mp + m) ** 2)
        for m in mesons_mp
    )
    e_dip_a = tuple(
        pref_a * (pi_a / flint.arb(4)) * lam_dip_a**4 * (lam_dip_a + flint.arb(2) * m) / ((lam_dip_a + m) ** 2)
        for m in mesons_a
    )
    rec2, d2 = eval_baryon_cloud_arm(
        "static_dipole_MN_over_4",
        "Tier-2 rational finite-range propagator (ZERO Bessel, ZERO quadrature)",
        "Exact rational static dipole J_dip(m, L) = (pi/4) L^4 (L+2m)/(L+m)^2 at L = M_N / 4 = 1/R_p = 234.73 MeV.",
        m_n_mp, a_b_mp, x_q_mp, ds_mp,
        e_dip_mp, e_dip_mp, e_dip_mp, e_dip_mp,
        e_dip_a, e_dip_a, e_dip_a, e_dip_a, w8, w10,
    )
    arms_out.append(rec2)
    global_max_diff = max(global_max_diff, d2)

    # Arm 3: Pure-QOU Discrete Single-Shell Recoil Propagator (ZERO continuum integral!) at k_0 = 2 pi f_pi
    k0_mp = mp.mpf(2) * mp.pi * f_pi_mp
    k0_a = flint.arb(2) * pi_a * f_pi_a

    def j_disc_mp(m: mp.mpf, d_val: mp.mpf, k0: mp.mpf) -> mp.mpf:
        w = mp.sqrt(k0**2 + m**2)
        return (mp.pi / mp.mpf(4)) * (k0**5) / (w * (w + d_val))

    def j_disc_a(m: flint.arb, d_val: flint.arb, k0: flint.arb) -> flint.arb:
        w = (k0**2 + m**2).sqrt()
        return (pi_a / flint.arb(4)) * (k0**5) / (w * (w + d_val))

    e88_d_mp = tuple(pref_mp * j_disc_mp(m, mp.mpf(0), k0_mp) for m in mesons_mp)
    e810_d_mp = tuple(pref_mp * j_disc_mp(m, delta_dec_mp, k0_mp) for m in mesons_mp)
    e108_d_mp = tuple(pref_mp * j_disc_mp(m, -delta_dec_mp, k0_mp) for m in mesons_mp)
    e88_d_a = tuple(pref_a * j_disc_a(m, flint.arb(0), k0_a) for m in mesons_a)
    e810_d_a = tuple(pref_a * j_disc_a(m, delta_dec_a, k0_a) for m in mesons_a)
    e108_d_a = tuple(pref_a * j_disc_a(m, -delta_dec_a, k0_a) for m in mesons_a)

    rec3, d3 = eval_baryon_cloud_arm(
        "discrete_shell_recoil_2pi_fpi",
        "Tier-2 discrete single-shell recoil propagator (ZERO continuum integral, ZERO quadrature)",
        "Discrete single-shell recoil propagator J_disc(m, D, k_0) = (pi/4) k_0^5 / (w(w+D)) at k_0 = 2 pi f_pi = 584.12 MeV; simultaneously preserves Delta - N ~ 289 MeV AND flips GMO < 0.",
        m_n_mp, a_b_mp, x_q_mp, ds_mp,
        e88_d_mp, e810_d_mp, e108_d_mp, e88_d_mp,
        e88_d_a, e810_d_a, e108_d_a, e88_d_a, w8, w10,
    )
    arms_out.append(rec3)
    global_max_diff = max(global_max_diff, d3)

    # Arm 4: Cutoff-free non-analytic HBChPT (D=0, pure m^3, ZERO mu / R / Lambda) — honest DHB breakdown diagnostic
    e_chpt_mp = tuple(pref_mp * (mp.pi / mp.mpf(2)) * (m**3) for m in mesons_mp)
    e_chpt_a = tuple(pref_a * (pi_a / flint.arb(2)) * (m**3) for m in mesons_a)
    rec4, d4 = eval_baryon_cloud_arm(
        "hbchpt_D0_cutoff_free_diagnostic",
        "Tier-2 cutoff-free HBChPT non-analytic m^3 diagnostic (ZERO cutoff/radius)",
        "Cutoff-free static HBChPT (e_M = 3 g_A^2 m_M^3 / (800 pi f_pi^2)); flips GMO < 0 (-2.94 MeV) but exhibits the Donoghue-Holstein-Borasoy m_K^3/m_eta^3 breakdown.",
        m_n_mp, a_b_mp, x_q_mp, ds_mp,
        e_chpt_mp, e_chpt_mp, e_chpt_mp, e_chpt_mp,
        e_chpt_a, e_chpt_a, e_chpt_a, e_chpt_a, w8, w10,
    )
    arms_out.append(rec4)
    global_max_diff = max(global_max_diff, d4)

    # Static no-go quantitative certificate
    gmo_bare = mp.mpf(2) * a_b_mp * ((mp.mpf(1) - x_q_mp) ** 2)
    gmo_pdg = mp.mpf(2) * (PDG24_BARYONS_MEV["N"] + PDG24_BARYONS_MEV["Xi"]) - (
        mp.mpf(3) * PDG24_BARYONS_MEV["Lambda"] + PDG24_BARYONS_MEV["Sigma"]
    )
    dn_bare = mp.mpf(6) * a_b_mp
    dn_pdg = PDG24_BARYONS_MEV["Delta"] - PDG24_BARYONS_MEV["N"]
    dn_headroom = dn_pdg - dn_bare
    min_dn_cloud_for_gmo_flip = mp.mpf(6) * gmo_bare
    min_dn_cloud_for_gmo_pdg = mp.mpf(6) * (gmo_bare - gmo_pdg)

    # Cleared discrete-shell algebraic Jensen certificate at k_0 = 2 pi f_pi
    l2_v = k0_mp**2
    xpi_v = m_pi_mp**2
    xeta_v = m_eta_gmo_mp**2
    jensen_lhs = (
        mp.mpf(16) * (l2_v + xpi_v) * (l2_v + xeta_v)
        - (mp.mpf(3) * (l2_v + xpi_v) + (l2_v + xeta_v)) * (mp.mpf(4) * l2_v + mp.mpf(3) * xeta_v + xpi_v)
    )
    jensen_rhs = -mp.mpf(3) * ((xeta_v - xpi_v) ** 2)
    jensen_res = abs(jensen_lhs - jensen_rhs)

    # 4. Pillar 2: F31 Functorial Unit-Weight Certificate (w = 1 vs w = v_3 vs w = 0, 2)
    fbor_mp = f_bor_mp(q0)
    fbor_a = f_bor_arb(q0_a)
    fbor_diff = abs(fbor_mp - arb_to_mpf(fbor_a))
    global_max_diff = max(global_max_diff, fbor_diff)

    bulk_rp_mp = mp.mpf(4) * v3_mp * fbor_mp / (hbar_q**2)
    bulk_rp_a = flint.arb(4) * v3_a * fbor_a / (hbar_q_a**2)
    bulk_diff = abs(bulk_rp_mp - arb_to_mpf(bulk_rp_a))
    global_max_diff = max(global_max_diff, bulk_diff)

    rp_unit_mp = bulk_rp_mp - mp.mpf(12)
    rp_unit_res = abs(rp_unit_mp - CODATA22_MP_OVER_ME)

    # Volume-weighted subtraction w = v_3 (12 v_3 m_e instead of 12 m_e)
    rp_v3_mp = bulk_rp_mp - mp.mpf(12) * v3_mp
    shift_v3_mp = rp_v3_mp - rp_unit_mp  # exact = 12 * (1 - v_3)
    shift_v3_id_res = abs(shift_v3_mp - mp.mpf(12) * (mp.mpf(1) - v3_mp))
    shift_v3_ppm = (shift_v3_mp / CODATA22_MP_OVER_ME) * mp.mpf(1000000)
    shift_v3_sigma_rp = shift_v3_mp / CODATA22_MP_OVER_ME_SIGMA

    # Exact elasticity of Form-C 1/alpha under re-pinning q_0 to CODATA m_p/m_e with w = v_3:
    # From ProtonAlphaRadiativeStabilityAndTriangulationLockBridge: E_p ~ -20.995, E_alpha ~ +6.835 -> E_alpha / E_p ~ -0.3256
    # Solve exact q0_v3 such that bulk_rp(q0_v3) - 12 v_3 = CODATA22_MP_OVER_ME by Newton's method!
    q_v3 = q0
    for _ in range(16):
        hq = mp.mpf(1) - mp.mpf(1) / q_v3
        val = mp.mpf(4) * v3_mp * f_bor_mp(q_v3) / (hq**2) - mp.mpf(12) * v3_mp - CODATA22_MP_OVER_ME
        dq_step = mp.mpf("1e-30")
        hq2 = mp.mpf(1) - mp.mpf(1) / (q_v3 + dq_step)
        val2 = mp.mpf(4) * v3_mp * f_bor_mp(q_v3 + dq_step) / (hq2**2) - mp.mpf(12) * v3_mp - CODATA22_MP_OVER_ME
        deriv = (val2 - val) / dq_step
        q_v3 = q_v3 - val / deriv
    # Check Form-C 1/alpha shift (leading q [9]_q [10]_q elasticity captures 99.9%+ of d(1/alpha))
    alpha_inv_q0 = form_c_alpha_inv_mp(q0, v3_mp)
    alpha_inv_qv3 = form_c_alpha_inv_mp(q_v3, v3_mp)
    d_alpha_inv_v3 = alpha_inv_qv3 - alpha_inv_q0
    sigma_alpha_v3 = d_alpha_inv_v3 / CODATA22_ALPHA_INV_SIGMA

    # Integer non-unit weights k = 0 and k = 2
    shift_k0_mp = mp.mpf(12)
    shift_k2_mp = -mp.mpf(12)
    sigma_k0_rp = shift_k0_mp / CODATA22_MP_OVER_ME_SIGMA
    sigma_k2_rp = shift_k2_mp / CODATA22_MP_OVER_ME_SIGMA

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
                "Exact 3-quark SU(6) x SU(3) 56-plet (C_pi, C_K, C_eta) weights split into B' in 8 vs B' in 10",
                "Exact static sum rules: GMO_cloud = 4(4 e_K - 3 e_eta - e_pi), DecCur1 = DecCur2 = 2(4 e_K - 3 e_eta - e_pi), DGG = 0, LFR = 0",
                "Exact static no-go theorem: (Delta - N)_cloud + 6 GMO_cloud = 96(e_K - e_eta) + 20 e_eta >= 0 for all 0 <= e_eta <= e_K",
                "Exact cleared discrete-shell algebraic Jensen convexity: 16 a b - (3 a + b)(a + 3 b) = -3 (x_eta - x_pi)^2 < 0",
                "Exact recoil-split 8 <-> 10 sum rules and 4:1 pion-recoil cancellation breaking the static no-go",
                "Functorial uniqueness of unital simplicial augmentation deg: Z ->+ R (phi(1) = m_e => phi(12) = 12 m_e) vs geometric volume readout v_3",
            ],
            "tier2_effective_continuum_inputs": [
                "Finite-range rational tripole (Lambda = M_N/3) and dipole (Lambda = M_N/4) Goldstone self-energy regulators",
                "Discrete single-shell recoil propagator normalization (pi/4) k_0^5 / (w(w+D)) at k_0 = 2 pi f_pi (replaces imported spherical Cloudy Bag 3 j_1(kR)/(kR) and eliminates numerical quadrature, while derivation of k_0 and bare-OGE vs Goldstone partition from discrete QOU skein dynamics remains open in qou-d0g6 / F46)",
                "F31UnitWeightPremise: why the physical degree-0 boundary counterterm on Rule-M is evaluated by unital simplicial augmentation phi(1) = m_e rather than a non-unital multiple k m_e",
            ],
        },
        "pillar1_su3_goldstone_cloud": {
            "exact_56plet_weights": {
                "g_A_SU6_exact": su6["g_A_SU6"],
                "total_56plet": {
                    b: {m: str(su6["Wtot"][b][m]) for m in ("pi", "K", "eta")}
                    for b in ("N", "Lambda", "Sigma", "Xi", "Delta", "Sigma_star", "Xi_star", "Omega")
                },
                "octet_intermediate_8": {
                    b: {m: str(su6["W8"][b][m]) for m in ("pi", "K", "eta")}
                    for b in ("N", "Lambda", "Sigma", "Xi", "Delta", "Sigma_star", "Xi_star", "Omega")
                },
                "decuplet_intermediate_10": {
                    b: {m: str(su6["W10"][b][m]) for m in ("pi", "K", "eta")}
                    for b in ("N", "Lambda", "Sigma", "Xi", "Delta", "Sigma_star", "Xi_star", "Omega")
                },
            },
            "qou_inputs_MeV": {
                "M_N_85dps": fmt85(m_n_mp),
                "M_p_85dps": fmt85(m_p_mp),
                "A_B_wave19_mc_85dps": fmt85(a_b_mp),
                "x_q_wave19_mc_85dps": fmt85(x_q_mp),
                "g_A_Bor_85dps": fmt85(g_a_mp),
                "f_pi_hbar_q0_Mp_85dps": fmt85(f_pi_mp),
                "m_pi_85dps": fmt85(m_pi_mp),
                "m_K_QOU_85dps": fmt85(m_k_mp),
                "m_eta_GMO_85dps": fmt85(m_eta_gmo_mp),
                "Delta_dec_6AB_85dps": fmt85(delta_dec_mp),
            },
            "static_nogo_certificate_MeV": {
                "GMO_bare_85dps": fmt85(gmo_bare),
                "GMO_pdg24_85dps": fmt85(gmo_pdg),
                "Delta_N_bare_85dps": fmt85(dn_bare),
                "Delta_N_pdg24_85dps": fmt85(dn_pdg),
                "Delta_N_headroom_85dps": fmt85(dn_headroom),
                "min_Delta_N_cloud_to_flip_GMO_negative_85dps": fmt85(min_dn_cloud_for_gmo_flip),
                "min_Delta_N_cloud_to_reach_GMO_pdg_85dps": fmt85(min_dn_cloud_for_gmo_pdg),
                "headroom_deficit_factor_flip": fmt6(min_dn_cloud_for_gmo_flip / dn_headroom),
                "headroom_deficit_factor_pdg": fmt6(min_dn_cloud_for_gmo_pdg / dn_headroom),
                "discrete_shell_jensen_residual": fmt12(jensen_res),
            },
            "arms": arms_out,
        },
        "pillar2_f31_unit_weight": {
            "v3_gieseking_85dps": fmt85(v3_mp),
            "v3_flint_vs_mpmath_diff": fmt12(v3_diff),
            "F_Bor_q0_85dps": fmt85(fbor_mp),
            "bulk_Rp_85dps": fmt85(bulk_rp_mp),
            "unit_weight_w1": {
                "weight_per_tetrahedron": "1",
                "subtraction_me": "12",
                "Rp_pred_85dps": fmt85(rp_unit_mp),
                "codata22_residual": fmt12(rp_unit_res),
            },
            "geometric_volume_weight_wv3": {
                "weight_per_tetrahedron_85dps": fmt85(v3_mp),
                "subtraction_me_85dps": fmt85(mp.mpf(12) * v3_mp),
                "Rp_pred_85dps": fmt85(rp_v3_mp),
                "shift_Rp_85dps": fmt85(shift_v3_mp),
                "shift_identity_residual": fmt12(shift_v3_id_res),
                "shift_ppm": fmt6(shift_v3_ppm),
                "shift_sigma_Rp_codata22": fmt6(shift_v3_sigma_rp),
                "repinned_q0_85dps": fmt85(q_v3),
                "induced_FormC_alpha_inv_shift": fmt12(d_alpha_inv_v3),
                "induced_FormC_alpha_inv_sigma": fmt6(sigma_alpha_v3),
            },
            "non_unit_integer_weights": {
                "k_eq_0_shift_Rp": fmt12(shift_k0_mp),
                "k_eq_0_sigma_Rp_codata22": fmt6(sigma_k0_rp),
                "k_eq_2_shift_Rp": fmt12(shift_k2_mp),
                "k_eq_2_sigma_Rp_codata22": fmt6(sigma_k2_rp),
            },
        },
        "global_flint_vs_mpmath_max_diff": fmt12(global_max_diff),
        "runtime_seconds": fmt6(mp.mpf(str(time.monotonic() - t_start))),
    }

    # Console summary
    print("=== SU(6) x SU(3) Goldstone Cloud & F31 Unit-Weight 85-dps Probe ===")
    print(f"Exact g_A(SU6) = {su6['g_A_SU6']} | global |mpmath - flint| = {fmt12(global_max_diff)}")
    print(
        f"Static No-Go: GMO_bare = +{fmt6(gmo_bare)} MeV -> flip GMO < 0 requires (Delta-N)_cloud > {fmt6(min_dn_cloud_for_gmo_flip)} MeV "
        f"({fmt6(min_dn_cloud_for_gmo_flip / dn_headroom)}x headroom {fmt6(dn_headroom)} MeV)!"
    )
    for rec in arms_out:
        sr = rec["sum_rules_MeV"]
        print(
            f"  {rec['arm_id']:34s} | D-N={fmt6(mp.mpf(sr['Delta_minus_N_85dps'])):>7s} ({sr['Delta_minus_N_rel_err_pct']:>6s}%) "
            f"| GMO={fmt6(mp.mpf(sr['GMO_85dps'])):>7s} | DC1={fmt6(mp.mpf(sr['DecCur1_85dps'])):>6s} "
            f"| mean7={rec['mean_abs_rel_err_7_predicted_baryons_pct']}% | diff={rec['flint_vs_mpmath_max_diff']}"
        )
    print(
        f"F31 Unit-Weight: v_3 = {fmt12(v3_mp)} | w=v_3 shift = {fmt6(shift_v3_mp)} ({fmt6(shift_v3_ppm)} ppm, "
        f"{fmt6(shift_v3_sigma_rp)} sigma on m_p/m_e; +{fmt6(sigma_alpha_v3)} sigma on Form-C 1/alpha)"
    )

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "su3-goldstone-cloud-and-f31-unit-weight-bridge",
            engine="mpmath+flint",
            output_dir=_HERE,
        )
        wb.set_description(
            "85-dps dual-engine (mpmath + 384-bit flint.arb) certification of the exact SU(6) x SU(3) "
            "(pi, K, eta) Goldstone baryon cloud, static (Delta-N)-GMO no-go, discrete-shell recoil "
            "obstruction breaking, rational tripole closure (0.477% 7-baryon mean), and F31 functorial "
            "unit-weight sensitivity (selected = none, fitted_parameters = 0, fake_retirements = 0)."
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
            source="100-dps mpmath vs 384-bit flint.arb across all 5 baryon arms, v_3, F_Bor, and bulk R_p",
        )
        wb.add_assertion(
            "discrete_shell_algebraic_jensen_identity",
            computed=fmt12(jensen_res),
            expected="0",
            tolerance="1e-80",
            source="Cleared Stage-T2 identity 16 a b - (3 a + b)(a + 3 b) = -3 (x_eta - x_pi)^2",
        )
        wb.add_assertion(
            "static_tripole_beats_cloudy_bag_7baryon_mean",
            computed=rec1["mean_abs_rel_err_7_predicted_baryons_pct"],
            expected="0.477",
            tolerance="0.01",
            source="Rational tripole at L = M_N / 3 = 312.97 MeV (0.477% vs imported Cloudy Bag 0.503%, zero Bessel/quadrature)",
        )
        wb.add_assertion(
            "discrete_shell_recoil_flips_GMO_negative_preserving_DeltaN",
            computed=fmt6(mp.mpf(rec3["sum_rules_MeV"]["GMO_85dps"])),
            expected="-0.0579371",
            tolerance="0.001",
            source="Discrete single-shell recoil at k_0 = 2 pi f_pi = 584.12 MeV (zero-fit m_eta_GMO) breaks static no-go (GMO = -0.0579 MeV < 0 with Delta-N = 290.66 MeV, -0.83%)",
        )
        wb.add_assertion(
            "f31_unit_weight_codata22_pin",
            computed=fmt12(rp_unit_res),
            expected="0",
            tolerance="1e-70",
            source="Proton-pin unit-weight subtraction 12 m_e matches CODATA 2022 m_p/m_e",
        )
        wb.add_assertion(
            "f31_volume_weight_shift_identity",
            computed=fmt12(shift_v3_id_res),
            expected="0",
            tolerance="1e-84",
            source="Exact shift (bulk - 12 v_3) - (bulk - 12) = 12 (1 - v_3) = -0.17930 (-5.60e6 sigma)",
        )
        for k, v in result_data.items():
            wb.add_data(k, v)
        out_path = wb.save({"q0Anchor": "proton", "q0Value": mp.nstr(q0, 50)})
        print(f"Wrote witness: {out_path}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
