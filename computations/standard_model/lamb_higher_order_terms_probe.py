#!/usr/bin/env python3
"""H Lamb shift 2S_1/2 - 2P_1/2: the terms beyond alpha(Z alpha)^5, one by one, each labelled.

Follow-up to the derived chain (lamb_derived_chain_probe.py, PR 19854). That chain stops at
leading + 5 pi/48 + (139/32 - 2 ln 2) pi = 1057.7156 MHz, 0.129 MHz below 1057.845(9).
This probe adds the remaining contributions of the CODATA 2010 hydrogen theory
(Mohr, Taylor, Newell, Rev. Mod. Phys. 84, 1527 (2012), arXiv:1203.5425, Sec. IV.A.1 and
Appendix-equivalent Eqs. (26)-(80)), at Z = 1, n = 2, and labels every term by where its
coefficient comes from:

    closed-form   a closed analytic coefficient from the literature (rational numbers,
                  pi, ln 2, zeta(3), psi(n)); computed here, not derived in the model
    tabulated     a coefficient known only as a published number from an all-order or
                  numerical QED calculation (G_SE, G_VP, B50, B60, B61's N(nS))
    model         an input the model supplies (the proton charge radius, from the Cloudy
                  Bag witness; alpha from Form C; m_p/m_e from the proton pin)
    empirical     a measured or fitted number (hadronic VP ratio 0.671, nuclear
                  polarizability, the C_eta charge-shape constant)

No term is Derived. The sum is the Conditional scorecard row "H Lamb shift, all orders" (owner card
2026-12-27 16:51Z, "A. Full math PR"), resting on the Lean conjecture classes of
QOU/StandardModel/LambHigherOrderTerms.lean.

Inputs: alpha (Form C) from bound-state-qed-positronium-lamb-bridge.witness.json, m_p/m_e
from muon-lepton-radiative-bridge.witness.json, r_E^p (Cloudy Bag mid) from
nucleon-cloudy-bag-radii.witness.json, the derived chain from lamb-derived-chain.witness.json.
CODATA 2022 m_e, m_mu/m_e and hbar. Every number is an `arb` ball (python-flint, 50 digits), so
each printed digit is proved, given the recorded inputs; the bounds are in `error_bounds`. They cover
arithmetic and the rounding of the recorded inputs, not the uncertainty of the published coefficients.

Usage: python3 computations/standard_model/lamb_higher_order_terms_probe.py
"""
from __future__ import annotations

import hashlib
import json
import sys
from datetime import datetime, timezone
from pathlib import Path

from flint import arb, ctx

ctx.dps = 50

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "substrate"))
from witness_base import WitnessBuilder  # noqa: E402
REPO = HERE.parent.parent
OUT = HERE / "lamb-higher-order-terms.witness.json"

EXP_MHZ = arb("1057.845")
EXP_SIGMA_MHZ = arb("0.009")


def read_decimal(s: str, digits: int) -> arb:
    """A value recorded to `digits` significant digits, as a ball: plus or minus one unit in the
    last of them. `digits` is passed because the witnesses strip trailing zeros."""
    head = s.lstrip("-").partition(".")[0].lstrip("0")
    return arb(arb(s).mid(), arb(10) ** (len(head) - digits))


def fmt(x: arb, digits: int) -> str:
    """`digits` significant digits, refused unless the ball proves them all."""
    if x.rad() != 0 and not x.rad() * arb(10) ** digits < abs(x):
        raise ArithmeticError(f"ball too wide for {digits} digits: {x}")
    return x.str(digits, radius=False)


def bound(x: arb) -> str:
    """A proved upper bound for the arithmetic error of the ball's midpoint."""
    return (x.rad() * arb("1.01")).str(3, radius=False)   # 1.01 covers rounding to 3 digits


def _load(rel: str) -> dict:
    return json.loads((REPO / rel).read_text(encoding="utf-8"))


def main() -> None:
    bs = _load("computations/standard_model/bound-state-qed-positronium-lamb-bridge.witness.json")["data"]
    mu = _load("computations/standard_model/muon-lepton-radiative-bridge.witness.json")["data"]
    cb = _load("computations/standard_model/nucleon-cloudy-bag-radii.witness.json")["data"]["headline_summary"]
    ch = _load("computations/standard_model/lamb-derived-chain.witness.json")

    a = 1 / read_decimal(bs["qou_zero_fit_inputs_85dps"]["alpha_inv_formC"], 85)
    R = read_decimal(mu["proton_pin_and_elasticities"]["m_p_over_m_e_roundtrip_85dps"], 85)   # m_N/m_e
    r_p = (read_decimal(cb["rE_p_borromean_KSRF_GT_fm_85dps"], 85) + read_decimal(cb["rE_p_borromean_KSRF_hbar_q_fm_85dps"], 85)) / 2
    chain = read_decimal(ch["lamb_derived_MHz_30_digits"], 30)

    m_e_MeV = arb("0.51099895069")
    hbar_MeVs = arb("6.582119569e-22")
    hbar_c_MeVfm = arb("197.3269804")
    E0 = m_e_MeV / (2 * arb.pi() * hbar_MeVs) / arb(10) ** 6      # m_e c^2 / h in MHz
    lamC = hbar_c_MeVfm / m_e_MeV                                    # reduced Compton wavelength, fm
    r_mu = arb("206.7682827")                                     # m_mu/m_e, CODATA 2022
    mf = R / (R + 1)                                                 # m_r/m_e
    n = 2
    ln2, z3, gam = arb(2).log(), arb(3).zeta(), arb.const_euler()
    psi2 = arb(2).digamma()
    lnk0S, lnk0P = arb("2.811769893120563"), arb("-0.030016708630213")   # Drake-Swainson
    L = arb(1 / (mf * a ** 2)).log()      # ln[(m_e/m_r)(Z alpha)^-2]
    Lp = arb(a ** -2).log()               # plain ln (Z alpha)^-2

    P1 = a ** 5 / (arb.pi() * n ** 3) * E0           # alpha (Z alpha)^4 m c^2 / (pi n^3)
    P2 = a ** 6 / (arb.pi() ** 2 * n ** 3) * E0      # (alpha/pi)^2 (Z alpha)^4 m c^2 / n^3
    terms: list[tuple[str, str, arb, str]] = []

    def add(key, cls, val, src):
        terms.append((key, cls, val, src))

    # --- one-loop self energy beyond A50 (Eq. 37-38) ------------------------------------------
    A61S = 4 * (1 + arb(1) / 2) + arb(28) / 3 * ln2 - 4 * arb(n).log() - arb(601) / 180 - arb(77) / (45 * n ** 2)
    A61P = (1 - arb(2) / n ** 2) * (arb(2) / 15 + arb(1) / 3) \
        + (96 * n ** 2 - 32 * 2) / arb(3 * n ** 2 * 1 * 2 * 3 * 4 * 5)
    add("SE_A62_log2", "closed-form", P1 * mf ** 3 * a ** 2 * (-1) * L ** 2, "A62 = -1 (S); Eq. 38")
    add("SE_A61_log", "closed-form", P1 * mf ** 3 * a ** 2 * L * (A61S - A61P), "A61(2S) - A61(2P1/2); Eq. 38")
    add("SE_G_all_order", "tabulated", P1 * mf ** 3 * a ** 2 * (arb("-31.185150") - arb("-0.97350")),
        "G_SE(alpha) 2S -31.185150(90), 2P1/2 -0.97350(20); Table VI")
    # --- vacuum polarisation beyond V50 (Eq. 45-51) ---------------------------------------------
    add("VP_V61_log", "closed-form", P1 * mf ** 3 * a ** 2 * L * (-arb(2) / 15), "V61 = -2/15 (S); Eq. 48")
    add("VP_G1_all_order", "tabulated", P1 * mf ** 3 * a ** 2 * (arb("-0.808872") - arb("-0.064006")),
        "G_VP^(1) 2S -0.808872, 2P1/2 -0.064006; Table VIII")
    wk = (arb(19) / 45 - arb.pi() ** 2 / 27) + (arb(1) / 16 - 31 * arb.pi() ** 2 / 2880) * arb.pi() * a
    add("VP_Wichmann_Kroll", "closed-form", P1 * mf ** 3 * a ** 2 * wk, "G_VP^(R), Eq. 49")
    e_muvp = P1 * (-arb(4) / 15) * (1 / r_mu) ** 2 * mf ** 3
    add("VP_muon_loop", "closed-form", e_muvp, "Eq. 50")
    add("VP_hadronic", "empirical", arb("0.671") * e_muvp, "0.671(15) x muon VP; Eq. 51")
    # --- two-photon (Eq. 52-69) ---------------------------------------------------------------
    B40S = 3 * arb.pi() ** 2 * ln2 / 2 - 10 * arb.pi() ** 2 / 27 - arb(2179) / 648 - 9 * z3 / 4
    B40P = (arb.pi() ** 2 * ln2 / 2 - arb.pi() ** 2 / 12 - arb(197) / 144 - 3 * z3 / 4) / 3   # 1/[kappa(2l+1)], kappa = 1
    add("TwoLoop_B40", "closed-form", P2 * (mf ** 3 * B40S - mf ** 2 * B40P), "B40; Eq. 54 (P part is a magnetic term, (m_r/m_e)^2)")
    add("TwoLoop_B50", "tabulated", P2 * mf ** 3 * a * arb("-21.55447"), "B50 = -21.55447(13); Eq. 55")
    add("TwoLoop_B63", "closed-form", P2 * mf ** 3 * a ** 2 * L ** 3 * (-arb(8) / 27), "B63 = -8/27; Eq. 56")
    B62S = arb(16) / 9 * (arb(71) / 60 - ln2 + gam + psi2 - arb(n).log() - arb(1) / n + arb(1) / (4 * n ** 2))
    B62P = arb(4) / 27 * (n ** 2 - 1) / arb(n ** 2)
    add("TwoLoop_B62", "closed-form", P2 * mf ** 3 * a ** 2 * L ** 2 * (B62S - B62P), "B62; Eqs. 57-58")
    add("TwoLoop_B61", "tabulated", P2 * mf ** 3 * a ** 2 * L * (arb("41.06216431") - arb("0.004400847")),
        "B61 2S 41.06216431, 2P1/2 0.004400847 (contain the numerical N(nS)); Table IX")
    add("TwoLoop_B60", "tabulated", P2 * mf ** 3 * a ** 2 * (arb("-66.2") - arb("-1.6")), "B60 2S -66.2(19.7), 2P1/2 -1.6(3); Table X")
    add("TwoLoop_dB71", "tabulated", P2 * mf ** 3 * a ** 3 * arb(16), "Delta B71(2S) = 16(8); Table X")
    # --- recoil (Eqs. 26-33, 79, 80) --------------------------------------------------------------
    anS = -2 * (arb(arb(2) / n).log() + 1 + arb(1) / 2 + 1 - arb(1) / (2 * n))
    anP = arb(1) / 6
    pref_S = mf ** 3 / R * a ** 5 / (arb.pi() * n ** 3) * E0
    massterm = 2 / (R ** 2 - 1) * (R ** 2 * arb(1 / mf).log() - arb(R / mf).log())
    sal_S = arb(1) / 3 * Lp - arb(8) / 3 * lnk0S - arb(1) / 9 - arb(7) / 3 * anS - massterm
    sal_P = -arb(8) / 3 * lnk0P - arb(7) / 3 * anP
    add("Recoil_Salpeter", "closed-form", pref_S * (sal_S - sal_P), "E_S, Eqs. 28-29 (Bethe logs as in the leading term)")
    D60S, D60P = 4 * ln2 - arb(7) / 2, (3 - arb(2) / n ** 2) * 2 / arb(3 * 5)
    add("Recoil_D60_D72", "closed-form",
        (a ** 6 / n ** 3) * E0 / R * (D60S - D60P + (-arb(11) / (60 * arb.pi())) * a * Lp ** 2),
        "E_R, Eqs. 30-33")
    add("Recoil_Barker_Glover", "closed-form", -(arb(1) / 3) * a ** 4 * mf ** 3 * E0 / (2 * n ** 3 * R ** 2),
        "(1 - delta_l0)/[kappa(2l+1)] term of Eq. 26 (2P1/2 only)")
    add("RadRecoil", "closed-form",
        mf ** 3 * a ** 6 / (R * arb.pi() ** 2 * n ** 3) * E0
        * (6 * z3 - 2 * arb.pi() ** 2 * ln2 + 35 * arb.pi() ** 2 / 36 - arb(448) / 27 + arb(2) / 3 * arb.pi() * a * Lp ** 2),
        "E_RR, Eq. 79")
    add("Nucleus_self_energy", "closed-form",
        4 * a ** 5 * mf ** 3 / (3 * arb.pi() * n ** 3 * R ** 2) * E0 * ((arb(R / (mf * a ** 2)).log() - lnk0S) - (-lnk0P)),
        "E_SEN, Eq. 80")
    # --- finite nuclear size (Eqs. 73-78) ---------------------------------------------------------
    ENS0 = arb(2) / 3 * mf ** 3 * a ** 2 / n ** 3 * E0 * (a * r_p / lamC) ** 2
    add("Size_leading", "model", ENS0, f"E_NS, Eq. 74, r_E^p = {fmt(r_p, 8)} fm (Cloudy Bag mid)")
    x = mf * r_p / lamC * a
    hi = ENS0 * (-arb("1.7") * x * (arb(x / n).log() + arb(n).digamma() + gam - arb((5 * n + 9) * (n - 1)) / (4 * n ** 2))
                 - arb("0.47") * a ** 2)
    add("Size_higher_order", "empirical", hi, "Eq. 75, C_eta = 1.7(1), C_theta = 0.47(4) (charge-shape constants)")
    add("Size_P1/2", "model", -ENS0 * a ** 2 * (n ** 2 - 1) / arb(4 * n ** 2), "Eq. 76 (2P1/2 shift, enters with minus)")
    add("Size_SE_VP", "closed-form", ENS0 * a * a * ((4 * ln2 - arb(23) / 4) + arb(3) / 4), "E_NSE + E_NVP, Eqs. 77-78")
    add("Polarizability", "empirical", arb("-0.070e-3") / n ** 3, "E_P(H) = -0.070(13) kHz/n^3; Eq. 34")

    by_cls: dict[str, arb] = {}
    for _, cls, v, _ in terms:
        by_cls[cls] = by_cls.get(cls, arb(0)) + v
    total_add = sum(by_cls.values())
    lamb = chain + total_add
    resid = lamb - EXP_MHZ
    # Cumulative pictures: what each class contributes when switched on in order.
    cumul = {}
    run = chain
    for cls in ("closed-form", "model", "tabulated", "empirical"):
        run += by_cls.get(cls, arb(0))
        cumul[cls] = {"lamb_MHz": fmt(run, 10), "residual_MHz": fmt(run - EXP_MHZ, 6),
                      "residual_sigma": fmt((run - EXP_MHZ) / EXP_SIGMA_MHZ, 5)}

    checks = {
        "chain_matches_witness": abs(chain - arb(ch["lamb_derived_MHz"])) < arb("1e-6"),
        "all_terms_finite": all(v.is_finite() for _, _, v, _ in terms),
        # The coefficient values agree with the statements of the Lean classes in
        # QOU/StandardModel/LambHigherOrderTerms.lean (a61_diff, b62S_gamma_free, b62_diff, d60_diff).
        "lean_a61_diff": abs(180 * (A61S - A61P) - (320 + 960 * ln2)) < arb("1e-40"),
        "lean_b62S_gamma_free": abs(135 * B62S - (419 - 480 * ln2)) < arb("1e-40"),
        "lean_b62_diff": abs(135 * (B62S - B62P) - (404 - 480 * ln2)) < arb("1e-40"),
        "lean_d60_diff": abs(6 * (D60S - D60P) - (24 * ln2 - 23)) < arb("1e-40"),
        "lean_anS": anS == -arb(9) / 2,
        "size_leading_matches_bridge_coefficient": abs(
            ENS0 - arb(bs["lamb_shift_muH_and_H_85dps"]["C_FS_H_LO_MHz_per_fm2"]) * r_p ** 2) < arb("1e-4"),
    }
    out = {
        "description": "H Lamb shift 2S1/2-2P1/2: higher-order terms beyond alpha(Z alpha)^5, each labelled "
                       "closed-form / tabulated / model / empirical (CODATA 2010 theory, arXiv:1203.5425). Wired as the Conditional scorecard row 'H Lamb shift, all orders' (owner card 2026-12-27 16:51Z).",
        "producer": "computations/standard_model/lamb_higher_order_terms_probe.py",
        "scriptFile": Path(__file__).name,
        "scriptHash": hashlib.sha256(Path(__file__).read_bytes()).hexdigest()[:12],
        "computedAt": datetime.now(timezone.utc).isoformat(timespec="seconds"),
        "q0Anchor": "proton",
        "inputs": {"alpha_inv_formC": fmt(1 / a, 20), "m_p_over_m_e": fmt(R, 15),
                   "rE_p_fm_cloudy_bag_mid": fmt(r_p, 15), "derived_chain_MHz": fmt(chain, 12)},
        "terms_MHz": [{"term": k, "class": c, "MHz": fmt(v, 10), "source": s} for k, c, v, s in terms],
        "sum_by_class_MHz": {k: fmt(v, 10) for k, v in by_cls.items()},
        "cumulative": cumul,
        "lamb_total_MHz": fmt(lamb, 10),
        "experiment_MHz": "1057.845(9)",
        "residual_MHz": fmt(resid, 6),
        "residual_sigma_exp": fmt(resid / EXP_SIGMA_MHZ, 5),
        "not_included": "three-photon C40 (order alpha^3 (Z alpha)^4, about 1 kHz) and four-photon terms",
        "error_bounds": {
            "scope": "arithmetic and the last recorded digit of each witness input; not the published "
                     "uncertainties of the tabulated and empirical coefficients",
            "lamb_total_MHz": bound(lamb),
            "residual_MHz": bound(resid),
            "residual_sigma_exp": bound(resid / EXP_SIGMA_MHZ),
        },
        "status": "Conditional",
        "conditional_on": [
            "QOU.StandardModel.LambSelfEnergyRealState.RealStateCutMoment (via the derived chain)",
            "QOU.StandardModel.LambHigherOrderTerms.CitedClosedFormCoefficients",
            "QOU.StandardModel.LambHigherOrderTerms.TabulatedLambCoefficients",
            "proton charge radius from the Cloudy Bag bridge (nucleon-cloudy-bag-radii)",
        ],
        "lean": "folio/quantum-observable-universe/lean/QOU/StandardModel/LambHigherOrderTerms.lean",
        "checks": {k: bool(v) for k, v in checks.items()},
        "allPassed": all(bool(v) for v in checks.values()),
    }
    WitnessBuilder.stamp_staleness_metadata(out, script_path=__file__, engine="python-flint", q0_anchor="proton")
    OUT.write_text(json.dumps(out, indent=2, ensure_ascii=False) + "\n")
    for k, c, v, _ in terms:
        print(f"{k:24s} {c:12s} {fmt(v, 8):>16s} MHz")
    print("by class", {k: fmt(v, 8) for k, v in by_cls.items()})
    print("cumulative", json.dumps(cumul, indent=1))
    print("total", fmt(lamb, 10), "resid", fmt(resid, 6), "sigma", fmt(resid / EXP_SIGMA_MHZ, 4))
    print("checks", out["checks"])


if __name__ == "__main__":
    main()
