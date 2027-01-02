#!/usr/bin/env python3
"""Repulsive partner for the strand-pair bond (bean qou-mbfv). See PREREGISTRATION.md. mpmath, proton pin q0."""
from __future__ import annotations
import json, sys
from pathlib import Path
_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE.parent / "surface_width_from_strands"))
import surface_width_probe as SW  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402
mp = SW.mp
P = SW.P
n = lambda x, k=7: mp.nstr(x, k)  # noqa: E731
MPI = P.ALPHA.M_PI_CHARGED_MEV


def re_(c, kp):
    return mp.log(kp * c / 2) / (kp - 2)


def curv(kp, r):  # |V''| / (eps e^{-2r}) at the minimum
    return 2 * (kp - 2)


def main():
    q0 = P.q_at(dps=P.WORK_DPS)
    # d* from its producer, not a 7-digit paste (bean qou-q5pf). The bisection
    # there runs 120 halvings of [0.5, 3], so the 30 digits it emits are good.
    dstar = mp.mpf(json.loads((_HERE.parent / "bond_length_d_derivation" / "bond-length-d.witness.json")
                              .read_text())["d_star_R2"])
    qint = lambda k: (q0 ** k - q0 ** (-k)) / (q0 - 1 / q0)  # noqa: E731
    cand = {"4/5": mp.mpf(4) / 5, "4": 4, "5": 5, "42": 42, "41": 41, "461": 461, "[2]_q0": qint(2), "[3]_q0": qint(3)}
    for m in range(1, 9):
        cand[f"q0^{m}"] = q0 ** m
    out = {"id": "repulsive-partner-bond", "prereg": "PREREGISTRATION.md", "needed_c": {}, "candidates": {}}
    for kp in (3, 4):
        for lab, d in (("3/2", mp.mpf(3) / 2), ("d*", dstar)):
            out["needed_c"][f"k'={kp},d={lab}"] = n(2 * mp.exp((kp - 2) * d) / kp, 30)
        hits = []
        for lab, c in cand.items():
            c = mp.mpf(c)
            if kp * c / 2 <= 1:
                out["candidates"][f"k'={kp},{lab}"] = "no minimum (c too small)"
                continue
            r = re_(c, kp)
            out["candidates"][f"k'={kp},{lab}"] = {"r_e_over_lam": n(r), "vs_dstar_pct": n(100 * (r / dstar - 1), 4)}
            if abs(r / dstar - 1) < mp.mpf("0.03"):
                hits.append(lab)
        out[f"hits_k'={kp}"] = hits
    # Q1: k'=4 curvature equals formal 4 eps e^{-2 r}
    out["Q1_curv_k4_equals_formal"] = bool(curv(4, 0) == 4)
    N = len(cand)
    out["trial_count_per_kp"] = N
    out["checks"] = {
        "Q1_curvature_matches_formal": out["Q1_curv_k4_equals_formal"],
        "Q2_needed_c_k4_d32_is_e3_over_2": bool(abs(mp.mpf(out["needed_c"]["k'=4,d=3/2"]) - mp.exp(3) / 2) < mp.mpf("1e-5")),
        "Q3_at_most_one_hit_k4": len(out["hits_k'=4"]) <= 1,
        "Q4_at_most_one_hit_k3": len(out["hits_k'=3"]) <= 1,
    }
    for k, v in out["candidates"].items():
        print(k, v)
    print("needed c:", out["needed_c"], " hits:", out["hits_k'=3"], out["hits_k'=4"], " N=", N)
    print(json.dumps(out["checks"], indent=1))
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = q0_stamped(out, "proton")
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
    (_HERE / "repulsive-partner.witness.json").write_text(json.dumps(_payload, indent=1) + "\n")


main()
