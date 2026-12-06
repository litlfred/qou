#!/usr/bin/env python3
"""Conditional row: production binding minus the Pauli-ladder energy at the layer-spacing law.

Hypothesis (conj:layer-spacing-law, Lean class QOU.Nuclear.LayerSpacingConjectures.LayerSpacingLaw, no
instance): the ladder spacing d = 8 a / A is set by the asymmetry coefficient a(A) with
12 a(A) = c0 + (L(A)+2) w, where L(A) is the fold-layer index of the tetrahedral shell ordering
(3A = 2 L (L+1)(L+2)). Two instances are wired together, as owner chose 2026-12-06 ("One family row, both
instances"): the radius law (w = 0, flat a = a_kin, the existing row) and the fixed layer
spacing (c0 = 0, a = (L+2) w / 12) with w = E0 [3]_q, E0 = m_e/(q(q-1)), [3]_q = q^2 + 1 + q^-2.

This script scores the FIXED instance on the production binding set (2542) and the composite beta- Q set (1009),
with the same frame as pauli_ladder_conditional.py, plus a shape null: 200 flat-coefficient decoys.
Readings: the omega value E0[3]_q is the one candidate that was scored beside others (selection hazard); it is not derived
(docs/audits/2026-12-06-layer-spacing-and-radius-law.md). Nothing is fitted. Never Derived.

Usage: python3 computations/layer_spacing_conditional.py
"""
from __future__ import annotations
import json, sys
from pathlib import Path
from mpmath import mp, mpf, pi

HERE = Path(__file__).resolve().parent
REPO = HERE.parent
sys.path.insert(0, str(HERE))
import _path_bridge  # noqa: E402, F401
import pauli_ladder_conditional as P  # noqa: E402
from fold_level_spacing import fold_L  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
from q_parameter import q_at  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402

HUND = mpf(100)


def med(v):
    v = sorted(v); n = len(v)
    return v[n // 2] if n % 2 else (v[n // 2 - 1] + v[n // 2]) / 2


def mean(v):
    return sum(v, mpf(0)) / len(v)


def main() -> int:
    mt = json.loads(P.MASS_TABLE.read_text())["data"]; summ = mt["summary"]
    m_n = (mpf(summ["m_p_pred_MeV"]) + mpf(summ["m_n_pred_MeV"])) / 2
    r0 = (mpf(3) / (4 * pi * mp.sqrt(2))) ** (mpf(1) / 3) * (mpf(3) / 2) * P.R0_FM
    eps = (9 * pi / 8) ** (mpf(2) / 3) * P.HBAR_C_MEV_FM ** 2 / (2 * m_n * r0 ** 2)
    a_kin = eps / 3
    q = q_at(mp.dps)
    e0 = mpf(str(M_E_MEV)) / (q * (q - 1))
    omega = e0 * (q ** 2 + 1 + q ** -2)
    bp = {(int(r["A"]), int(r["Z"])): mpf(r["B_pred_MeV"]) for r in mt["rows"] if r.get("B_pred_MeV") is not None}
    ame = json.loads(P.AME.read_text(), parse_float=str)["entries"]
    brow = []
    for e in ame:
        z, a = int(e["Z"]), int(e["A"])
        if a < 2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None:
            continue
        if (a, z) in bp:
            brow.append((a, z, bp[(a, z)], mpf(str(e["binding_energy_total_keV"])) / 1000))
    q_n = mpf(json.loads(P.T3D.read_text())["data"]["downstream_composite_qbeta_1009"]["qbeta_free_neutron_qou_MeV"])
    meas, hasb = {}, set()
    for e in ame:
        z, a = int(e["Z"]), int(e["A"])
        if e.get("binding_energy_total_keV") is not None:
            hasb.add((a, z))
        if a < 2 or e.get("beta_decay_energy_estimated") or e.get("beta_decay_energy_keV") is None:
            continue
        qq = mpf(str(e["beta_decay_energy_keV"])) / 1000
        if qq > mpf("0.01"):
            meas[(a, z)] = qq
    trans = sorted((a, z) for (a, z) in bp if (a, z + 1) in bp and (a, z) in meas and (a, z) in hasb and (a, z + 1) in hasb)
    uc: dict = {}

    def unit(n, z):  # shift is linear in a: eps = 3 gives a = 1
        if (n, z) not in uc:
            uc[(n, z)] = P.ladder_shift(n, z, mpf(3))
        return uc[(n, z)]

    lc: dict = {}

    def lp2(a):
        if a not in lc:
            lc[a] = fold_L(a) + 2
        return lc[a]

    bands = P.BANDS

    def score(coef):
        rb, bb = [], {b[0]: [] for b in bands}
        for a, z, b, be in brow:
            e = abs(b - coef(a) * unit(a - z, z) - be) / be
            rb.append(e)
            for nm, lo, hi in bands:
                if lo <= a <= hi:
                    bb[nm].append(e)
        rq, qb, exo = [], {b[0]: [] for b in bands}, 0
        for a, z in trans:
            qc = q_n + bp[(a, z + 1)] - bp[(a, z)] - coef(a) * (unit(a - z - 1, z + 1) - unit(a - z, z))
            exo += int(qc > 0)
            e = abs(qc - meas[(a, z)]) / meas[(a, z)]
            rq.append(e)
            for nm, lo, hi in bands:
                if lo <= a <= hi:
                    qb[nm].append(e)
        return {"B_mean": mean(rb) * HUND, "B_med": med(rb) * HUND, "Q_mean": mean(rq) * HUND, "Q_med": med(rq) * HUND,
                "exo": exo, "B_band_mean": {k: mean(v) * HUND for k, v in bb.items() if v},
                "Q_band_med": {k: med(v) * HUND for k, v in qb.items() if v}}

    fixed = score(lambda a: lp2(a) * omega / 12)
    radius = score(lambda a: a_kin)
    none = score(lambda a: mpf(0))
    flat = []
    for k in range(200):
        c = a_kin * mpf(10) ** (-1 + mpf(2) * k / 199)
        r = score(lambda a, c=c: c)
        flat.append((r["B_mean"], r["Q_med"]))
    beat_b = sum(1 for b, _ in flat if b < fixed["B_mean"])
    beat_q = sum(1 for _, qm in flat if qm < fixed["Q_med"])
    s = lambda x, n=8: mp.nstr(x, n)  # noqa: E731
    fmt = lambda r: {"binding_mean_abs_pct": s(r["B_mean"]), "binding_median_abs_pct": s(r["B_med"]),  # noqa: E731
                     "qbeta_mean_abs_pct": s(r["Q_mean"]), "qbeta_median_abs_pct": s(r["Q_med"]), "qbeta_exothermic": r["exo"],
                     "binding_mean_abs_pct_by_band": {k: s(v, 6) for k, v in r["B_band_mean"].items()},
                     "qbeta_median_abs_pct_by_band": {k: s(v, 6) for k, v in r["Q_band_med"].items()}}
    wb = WitnessBuilder("layer-spacing-conditional", engine="mpmath 30 dps", output_dir=HERE)
    wb.set_description(
        "Production binding B_pred minus the Pauli-ladder energy at the fixed layer spacing a(A) = (L(A)+2) w / 12, "
        "w = E0 [3]_q (instance of conj:layer-spacing-law, with the radius law as the w = 0 instance), plus the composite "
        "Q_beta- row on that binding. Conditional, never Derived; shape null against 200 flat-coefficient decoys.")
    wb.add_data("hypothesis", {
        "conjecture": "conj:layer-spacing-law", "lean_class": "QOU.Nuclear.LayerSpacingConjectures.LayerSpacingLaw",
        "instances": ["fixed spacing: c0 = 0, a(A) = (L+2) w / 12, w = E0 [3]_q", "radius law: w = 0, a = a_kin (row binding_pauli_ladder)"],
        "readings": ["omega = E0 [3]_q is one of four candidates scored; it is not derived (bean qou-8d6i audit)",
                     "fold-layer index L(A) from 3A = 2L(L+1)(L+2)"],
        "no_fit": "no parameter fitted; the candidate omega was named before this scoring but scored beside others"})
    wb.add_data("inputs", {"E0_MeV": s(e0, 15), "omega_MeV": s(omega, 15), "a_kin_MeV": s(a_kin, 15), "eps_F_MeV": s(eps, 15)})
    wb.add_data("binding", {"count": len(brow), "production_mean_abs_pct": s(none["B_mean"]), "production_median_abs_pct": s(none["B_med"]),
                            **fmt(fixed)})
    wb.add_data("composite_qbeta", {"count": len(trans), "production_median_abs_pct": s(none["Q_med"]), "production_mean_abs_pct": s(none["Q_mean"]),
                                    "radius_law_median_abs_pct": s(radius["Q_med"]), "radius_law_binding_mean_abs_pct": s(radius["B_mean"]), **fmt(fixed)})
    wb.add_data("shape_null", {"flat_decoys": 200, "range": "0.1 to 10 times a_kin, log grid",
                               "flat_decoys_beating_on_binding_mean": beat_b, "flat_decoys_beating_on_qbeta_median": beat_q,
                               "verdict": "the gain over the radius law is not evidence for the layer shape: a flat coefficient at the same size does as well"})
    wb.add_assertion("omega_is_E0_times_3q", computed=s(omega, 12), expected=s(e0 * (q ** 2 + 1 + q ** -2), 12), tolerance="0", source="E0 = m_e/(q(q-1)), [3]_q")
    wb.add_assertion("binding_set_is_production_set", computed=str(len(brow)), expected=str(summ["ame2020_2542_3d_simplicial"]["nuclides_compared"]), tolerance="0", source="mass-table-comprehensive summary")
    wb.add_assertion("qbeta_set_size", computed=str(len(trans)), expected="1009", tolerance="0", source="composite Q_beta- set of the scorecard")
    wb.save({"q0Anchor": "proton", "q0AnchorReason": "reads the proton-pinned production mass table; E0 and [3]_q at the proton q0", "q0Value": s(q, 30)})
    print(json.dumps({"fixed": fmt(fixed), "radius_Q": s(radius["Q_med"]), "null": [beat_b, beat_q]}, indent=1, default=str))
    return 0


if __name__ == "__main__":
    with mp.workdps(30):
        raise SystemExit(main())
