#!/usr/bin/env python3
"""Bound-neutron Q_beta error budget: weak vertex vs binding gap.

PROBE. Adopts nothing, wires nothing, fits nothing.

Exact frame (atomic masses, electron binding neglected at the eV scale):

    Q_beta(A, Z) = Q_beta(n) - DeltaB,    DeltaB = B(A, Z) - B(A, Z+1).

So a predicted nuclear Q_beta built from a predicted Q_n and a predicted DeltaB
has error  dQ = dQ_n - dDeltaB, and the weak vertex enters only through Q_n.
This script splits each recorded arm into those two parts, for 3H -> 3He and
14C -> 14N. All arithmetic is exact (fractions.Fraction); mpmath only formats.

Inputs are copied from the records named beside them (ACCURACY.md Table 3.4a,
computations/charge-coulomb-tn3he-derived.witness.json,
computations/mirror-nuclei-coulomb-systematics.witness.json). They are recorded
values, not recomputed here. AME2020 / ENSDF numbers are comparison only and
never enter a formal statement.

Preregistration: /mnt/project-files/bound-neutron-qbeta/preregistration.md
(copied to docs/audits/2026-12-03-bound-neutron-qbeta-error-budget.md).
"""
from __future__ import annotations
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402

import json
import os
from fractions import Fraction as F

import mpmath as mp

HERE = os.path.dirname(os.path.abspath(__file__))

# ---- comparison data (AME2020 total binding energies, keV; ENSDF level) ----
AME = {
    "Qn": F("782.347"),        # M(n) - M(1H), AME2020
    "B_3H": F("8481.7987"),
    "B_3He": F("7718.0428"),
    "B_14C": F("105284.477"),
    "B_14N": F("104658.607"),
}
E_T1_ANALOG_14N = F("2312.798")  # 14N 0+ T=1 analog of 14C g.s., ENSDF (decomposition only)

# ---- recorded model arms (keV) ----
QN_ARMS = {
    "T3_weight_trace_split (C1-C3)": F("325.434"),
    "nine_strand_KMS (C9-F,C9-H,C9-Lambda)": F("781.399"),
    "nine_strand_Weyl_sinh (WeylBalancedFiniteQDilogScale)": F("781.56"),
}
DB_3H_ARMS = {
    "AME mirror split (measured input, used by the -4.23% row)": AME["B_3H"] - AME["B_3He"],
    "Watson-FCC Thomson blob (conditional class)": F("757.83"),
    "FccDiscretePoissonCoulomb": F("735.21"),
    "mirror-systematics canonical Coulomb (radius coefficient selected)": F("948.16723171948"),
    "derived categorical Coulomb tanh(ln q0)*B_pp (no selection)": F("45.1659296279203"),
}


def pct(x):
    return mp.nstr(mp.mpf(x.numerator) / x.denominator * 100, 6)


def budget(Qn_exp, DB_exp, qn_arms, db_arms):
    Q_exp = Qn_exp - DB_exp
    rows = []
    for qn_name, qn in qn_arms.items():
        for db_name, db in db_arms.items():
            dQn = qn - Qn_exp
            dDB = db - DB_exp
            Q = qn - db
            weak = dQn / Q_exp
            bind = -dDB / Q_exp
            tot = (Q - Q_exp) / Q_exp
            assert tot == weak + bind  # exact additivity
            denom = abs(weak) + abs(bind)
            rows.append({
                "Qn_arm": qn_name, "DeltaB_arm": db_name,
                "Q_pred_keV": mp.nstr(mp.mpf(Q.numerator) / Q.denominator, 8),
                "total_rel_err_pct": pct(tot),
                "weak_vertex_part_pct": pct(weak),
                "binding_part_pct": pct(bind),
                "binding_share_of_abs_error": pct(abs(bind) / denom) if denom else "0",
            })
    return Q_exp, rows


def main():
    with mp.workdps(max(40, mp.mp.dps)):
        _main()


def _main():
    out = {"probe": "qbeta-bound-neutron-error-budget", "adopts": "nothing",
           "frame": "Q(A,Z) = Q_n - [B(A,Z) - B(A,Z+1)], exact; weak vertex enters only via Q_n",
           "q0Anchor": "proton",
           "q0AnchorReason": "reads no q0 itself; the q0-derived Coulomb arms are copied from witnesses computed at the proton pin"}
    checks = []

    # 3H
    DB3 = AME["B_3H"] - AME["B_3He"]
    Q3, rows3 = budget(AME["Qn"], DB3, QN_ARMS, DB_3H_ARMS)
    amp3 = AME["Qn"] / Q3
    out["3H"] = {"Q_exp_keV": str(Q3), "DeltaB_exp_keV": str(DB3),
                 "amplification_Qn_over_Q": mp.nstr(mp.mpf(amp3.numerator) / amp3.denominator, 8),
                 "needed_for_1pct": {
                     "Qn_rel_ppm": mp.nstr(mp.mpf(Q3.numerator) / Q3.denominator / (mp.mpf(AME['Qn'].numerator) / AME['Qn'].denominator) * 1e4, 6),
                     "DeltaB_abs_eV": mp.nstr(mp.mpf(Q3.numerator) / Q3.denominator * 10, 6)},
                 "rows": rows3}
    checks.append(("AME identity reproduces Q(3H)=18.591 keV", abs(Q3 - F("18.591")) < F("0.001")))

    # preregistered E2: the -4.23% row is the Q_n error amplified, binding part exactly 0
    r = [x for x in rows3 if x["Qn_arm"].startswith("nine_strand_Weyl") and x["DeltaB_arm"].startswith("AME")][0]
    checks.append(("E2: AME-input row has zero binding part", r["binding_part_pct"] == "0.0"))

    # 14C (not a mirror pair)
    DB14 = AME["B_14C"] - AME["B_14N"]
    Q14 = AME["Qn"] - DB14
    coul_plus_csb = AME["B_14C"] - (AME["B_14N"] - E_T1_ANALOG_14N)
    amp14 = AME["Qn"] / Q14
    out["14C"] = {
        "Q_exp_keV": str(Q14), "DeltaB_exp_keV": str(DB14),
        "decomposition_keV": {
            "Coulomb_displacement_plus_CSB_to_T1_analog": str(coul_plus_csb),
            "T1_minus_T0_splitting_in_14N (strong, does not cancel)": str(E_T1_ANALOG_14N),
            "identity": "DeltaB = (Coulomb+CSB) - (T=1/T=0 splitting)"},
        "amplification_Qn_over_Q": mp.nstr(mp.mpf(amp14.numerator) / amp14.denominator, 8),
        "amplification_Coulomb_over_Q": mp.nstr(mp.mpf(coul_plus_csb.numerator) / coul_plus_csb.denominator / (mp.mpf(Q14.numerator) / Q14.denominator), 8),
        "amplification_Tsplit_over_Q": mp.nstr(mp.mpf(E_T1_ANALOG_14N.numerator) / E_T1_ANALOG_14N.denominator / (mp.mpf(Q14.numerator) / Q14.denominator), 8),
        "weak_part_only_pct_per_Qn_arm": {k: pct((v - AME["Qn"]) / Q14) for k, v in QN_ARMS.items()},
    }
    checks.append(("AME identity reproduces Q(14C)=156.48 keV", abs(Q14 - F("156.477")) < F("0.002")))

    # Charge symmetry in the live gamma-gamma chain (issue #9039 witness). The K3 reduction
    # assumes chi_pp = chi_nn; here we read what the model's own A = 3 rows give.
    lw = os.path.join(HERE, "..", "probes", "light_nuclei_a2_a3", "light-nuclei-a2-a3.witness.json")
    with open(lw) as fh:
        live = json.load(fh)
    rows = {(r["nucleus"], r["order"]): r for r in live["rows"]}
    swap = str.maketrans("pn", "np")
    mirror = []
    for o in ("nnp", "npn", "pnn"):
        h3, he3 = rows[("3H", o)], rows[("3He", o.translate(swap))]
        ent = {}
        for form in ("B_diff_keV", "B_log_keV"):
            dB = F(h3[form]) - F(he3[form])  # B(3H) - B(3He), strong part only
            ent[form] = {"DeltaB_strong_keV": mp.nstr(mp.mpf(dB.numerator) / dB.denominator, 10),
                         "shift_of_Q3H_pct": pct(-dB / Q3),
                         "times_1pct_tolerance": mp.nstr(abs(mp.mpf(dB.numerator) / dB.denominator) / (mp.mpf(Q3.numerator) / Q3.denominator / 100), 6)}
        mirror.append({"3H_order": o, "3He_order": o.translate(swap),
                       "entered_3H": h3["bonds_enter"], "entered_3He": he3["bonds_enter"], **ent})
    out["live_chain_charge_symmetry"] = {
        "source": "computations/probes/light_nuclei_a2_a3/light-nuclei-a2-a3.witness.json (issue #9039, order not ruled)",
        "note": "live chain unbinds every A=3 row (keV, wrong sign); only the mirror difference is read here",
        "mirror_pairs": mirror}
    blog = {m["3H_order"]: m["B_log_keV"]["DeltaB_strong_keV"] for m in mirror}
    checks.append(("A1: B_log cancels for nnp/ppn and npn/pnp",
                   F(rows[("3H", "nnp")]["B_log_keV"]) == F(rows[("3He", "ppn")]["B_log_keV"])
                   and F(rows[("3H", "npn")]["B_log_keV"]) == F(rows[("3He", "pnp")]["B_log_keV"])))
    checks.append(("A1: B_log does not cancel for pnn/npp",
                   F(rows[("3H", "pnn")]["B_log_keV"]) != F(rows[("3He", "npp")]["B_log_keV"])))
    checks.append(("A2: B_diff cancels for no mirror pair",
                   all(F(m["B_diff_keV"]["DeltaB_strong_keV"]) != 0 for m in mirror)))

    out["checks"] = [{"name": n, "passed": bool(p)} for n, p in checks]
    out["allPassed"] = all(p for _, p in checks)
    path = os.path.join(HERE, "qbeta-bound-neutron-error-budget.witness.json")
    with open(path, "w") as fh:
        json.dump(_WB.stamp_staleness_metadata(out, script_path=__file__, engine="mpmath", q0_anchor="proton"), fh, indent=1, ensure_ascii=False, default=str)
    print(json.dumps(out, indent=1, ensure_ascii=False, default=str))
    for n, p in checks:
        print(("PASS " if p else "FAIL ") + n)
    return 0 if out["allPassed"] else 1


if __name__ == "__main__":
    raise SystemExit(main())
