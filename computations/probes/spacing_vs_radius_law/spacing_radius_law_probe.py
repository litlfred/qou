#!/usr/bin/env python3
"""Layer spacing omega(A): radius law vs fixed omega vs crossover, scored on binding and composite Q_beta-.

Thread "Trace origin of each binding term", coordinator ask 2026-12-06 ("Try spacing and radius law").
Scope (a): each variant is a reading of the ladder spacing d(A); nothing is fitted. Production
(radius law) is the d = 8 eps_F/(3A) row of pauli_ladder_conditional.py and is reproduced exactly.

Lean law (QOU/Nuclear/FoldLevelLadder.lean, closure_mul_spacing): d(A) = (2/3)(n+2) omega / A with
3A = 2 n (n+1)(n+2) (n continuous). Radius law <=> omega_R(A) = 4 eps_F/(n+2). Variants:
  radius  : omega_R(A)                         (production, A*d constant)
  fixed16 : omega = omega_R at the A=16 closure (n=2)   [backup: A=40 (n=3), A=80 (n=4)]
  fixedE0 : omega = E0 [3]_q                   (corpus scale, 12.74 MeV; selection hazard noted)
  cross   : omega = max(omega_R(A), omega_ref) with omega_ref = omega_R(A=16): fixed spacing while
            the surface is not saturated, radius law once it is.
Decoy null: d_R(A) (A/40)^p, p ~ U(-1/2, 1/2), 400 draws (seeded); percentile of each variant.
Float64 is not used for results; random exponents only choose the decoy shape.
"""
from __future__ import annotations
import json, random, sys
from pathlib import Path
from mpmath import mp, mpf, pi, sqrt
from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.precision import set_compute_dps

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path.insert(0, str(COMP))
import _path_bridge  # noqa
from coulomb_energy import HBAR_C_MEV_FM, R0_FM
from q_parameter import q_at
from codata_constants import M_E_MEV
import pauli_ladder_conditional as plc

set_compute_dps(40)
H = mpf(100)
MASS = COMP / "mass-table-comprehensive.witness.json"
T3D = COMP / "probes/tetrahedral-3d-electrical-stokes-binding-table-probe.witness.json"
AME = COMP / "data/ame2020.json"
BANDS = plc.BANDS


def n_of_a(a):
    """Real root n of 2n(n+1)(n+2) = 3a in closed form: n = m - 1, m^3 - m = 3a/2 (Cardano, exact radicals)."""
    h = mpf(3) * mpf(a) / 4
    d = mp.sqrt(h * h - mpf(1) / 27)
    return mp.cbrt(h + d) + mp.cbrt(h - d) - 1


DIAG = False


def main():
    mt = json.loads(MASS.read_text())["data"]
    summ = mt["summary"]
    m_n = (mpf(summ["m_p_pred_MeV"]) + mpf(summ["m_n_pred_MeV"])) / 2
    r0 = (mpf(3) / (4 * pi * sqrt(2))) ** (mpf(1) / 3) * (mpf(3) / 2) * R0_FM
    eps_f = (9 * pi / 8) ** (mpf(2) / 3) * HBAR_C_MEV_FM ** 2 / (2 * m_n * r0 ** 2)
    q = q_at(mp.dps)
    e0 = mpf("4.18598")  # qbeta_e0.order_zero_scaled, MeV (corpus value, read-only)
    q3 = (q ** 3 - q ** -3) / (q - 1 / q)
    omega_e0 = e0 * q3
    w_r = lambda a: 4 * eps_f / (n_of_a(a) + 2)
    ref = {k: w_r(v) for k, v in (("16", 16), ("40", 40), ("80", 80))}
    ref_n = {"16": 2, "40": 3, "80": 4}

    def d_from_omega(a, om):
        return (mpf(2) / 3) * (n_of_a(a) + 2) * om / a

    variants = {
        "radius": lambda a: 8 * eps_f / (3 * a),
        "fixed16": lambda a: d_from_omega(a, ref["16"]),
        "fixed40": lambda a: d_from_omega(a, ref["40"]),
        "fixed80": lambda a: d_from_omega(a, ref["80"]),
        "fixedE0": lambda a: d_from_omega(a, omega_e0),
        "cross16": lambda a: d_from_omega(a, max(w_r(a), ref["16"])),
        "cross40": lambda a: d_from_omega(a, max(w_r(a), ref["40"])),
    }
    # reproduction check of the production row
    for a in (16, 40, 100, 208):
        assert abs(d_from_omega(a, w_r(a)) - variants["radius"](a)) < mpf(10) ** -30

    b_pred = {(int(r["A"]), int(r["Z"])): mpf(r["B_pred_MeV"]) for r in mt["rows"] if r.get("B_pred_MeV") is not None}
    ame = json.loads(AME.read_text(), parse_float=str)["entries"]
    b_ame = {}
    for e in ame:
        z, a = int(e["Z"]), int(e["A"])
        if a < 2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None:
            continue
        if (a, z) in b_pred:
            b_ame[(a, z)] = mpf(str(e["binding_energy_total_keV"])) / 1000
    t3d = json.loads(T3D.read_text())["data"]["downstream_composite_qbeta_1009"]
    q_n = mpf(t3d["qbeta_free_neutron_qou_MeV"])
    meas, has_b = {}, set()
    for e in ame:
        z, a = int(e["Z"]), int(e["A"])
        if e.get("binding_energy_total_keV") is not None:
            has_b.add((a, z))
        if a < 2 or e.get("beta_decay_energy_estimated") or e.get("beta_decay_energy_keV") is None:
            continue
        v = mpf(str(e["beta_decay_energy_keV"])) / 1000
        if v > mpf("0.01"):
            meas[(a, z)] = v
    trans = sorted((a, z) for (a, z) in b_pred if (a, z + 1) in b_pred and (a, z) in meas and (a, z) in has_b and (a, z + 1) in has_b)
    keys = sorted(b_ame)
    pair = plc.t1_pair_bonus()["P_MeV"]

    def shift(nn, z, dfun):
        a = nn + z
        d = dfun(a)
        m_ref = mpf(a) / 4
        return plc.ladder(nn, d) + plc.ladder(z, d) - 2 * d * m_ref * (m_ref - 1)

    def score(dfun):
        cache_d = {}
        dc = lambda a: cache_d.setdefault(a, dfun(a)) if a in cache_d else cache_d.setdefault(a, dfun(a))
        rel = [abs(b_pred[k] - shift(k[0] - k[1], k[1], dc) - b_ame[k]) / b_ame[k] for k in keys]
        qe, qs = [], []
        for a, z in trans:
            qp = q_n + b_pred[(a, z + 1)] - b_pred[(a, z)]
            qc = qp - shift(a - z - 1, z + 1, dc) + shift(a - z, z, dc)
            qcp = qc + pair * (plc.pair_count(a - z - 1, z + 1) - plc.pair_count(a - z, z))
            qe.append((a, abs(qc - meas[(a, z)]) / meas[(a, z)], abs(qcp - meas[(a, z)]) / meas[(a, z)]))
        med = plc.median
        out = {"bind_mean_pct": plc.s(plc.mean(rel) * H, 6), "bind_median_pct": plc.s(med(rel) * H, 6),
               "qbeta_median_pct": plc.s(med([x[1] for x in qe]) * H, 6),
               "qbeta_pair_median_pct": plc.s(med([x[2] for x in qe]) * H, 6),
               "qbeta_median_by_band": {n: plc.s(med([x[1] for x in qe if lo <= x[0] <= hi]) * H, 5)
                                         for n, lo, hi in BANDS if any(lo <= x[0] <= hi for x in qe)}}
        out["_q"] = med([x[1] for x in qe]); out["_b"] = med(rel)
        return out

    if DIAG: return score, variants
    res = {k: score(f) for k, f in variants.items()}
    prod_q = res["radius"]["_q"]
    random.seed(20261206)
    null_q, null_b = [], []
    for _ in range(400):
        p = mpf(random.uniform(-0.5, 0.5))
        r = score(lambda a, p=p: variants["radius"](a) * (mpf(a) / 40) ** p)
        null_q.append(r["_q"]); null_b.append(r["_b"])
    for k, r in res.items():
        r["decoy_pct_q_beta"] = sum(1 for x in null_q if x <= r["_q"]) / 4
        r["decoy_pct_binding"] = sum(1 for x in null_b if x <= r["_b"]) / 4
        r.pop("_q"); r.pop("_b")
    out = {"eps_F": plc.s(eps_f, 10), "omega_E0_3q": plc.s(omega_e0, 8),
           "omega_ref": {k: plc.s(v, 8) for k, v in ref.items()}, "variants": res,
           "null": {"draws": 400, "binding_median_range": [plc.s(min(null_b) * H, 5), plc.s(max(null_b) * H, 5)],
                    "qbeta_median_range": [plc.s(min(null_q) * H, 5), plc.s(max(null_q) * H, 5)]}}
    (HERE / "result.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default))
    print(json.dumps(out, indent=1, default=_mpf_strict_json_default))


if __name__ == "__main__":
    main()
