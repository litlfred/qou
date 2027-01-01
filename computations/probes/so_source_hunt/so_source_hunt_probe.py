#!/usr/bin/env python3
"""Score a frozen list of derived (spin-orbit C, orbit-orbit D) pairs with the exact gap test.

Preregistered in PREREGISTRATION.md (same folder) before the first run. Levels (N, l, j),
N <= 8, energy in units of hbar*omega:

    plain:    e = N + D l(l+1) + C ls
    centroid: e = N + D (l(l+1) - N(N+3)/2) + C ls

Criterion: the 7 largest gaps up to a cumulative cut-off fall exactly at the ladder
2, 8, 20, 28, 50, 82, 126, with no tie at the 7th place. Each (C, D) is evaluated from the
repo's exact q0 string at the substrate's compute precision and converted to an exact
Fraction (55 significant digits) before any comparison, so ordering and gaps are exact for
that rational point. auditOnly; nothing wired; no measured value.
"""
from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import sys
from fractions import Fraction as F
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
_root = next(p for p in HERE.parents if (p / "computations").is_dir())
sys.path.insert(0, str(_root / "tools/qou-substrate/python"))
sys.path.insert(0, str(_root / "computations" / "substrate"))
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402

NMAX = 8
LADDER = [2, 8, 20, 28, 50, 82, 126]
CUTOFFS = (140, 168, 184)


def levels():
    out = []
    for N in range(NMAX + 1):
        for l in range(N, -1, -2):
            for twoj in ((2 * l + 1, 2 * l - 1) if l > 0 else (1,)):
                ls = F(l, 2) if twoj == 2 * l + 1 else F(-(l + 1), 2)
                out.append((N, l, twoj, ls))
    return out


def energy(lv, C, D, conv):
    N, l, _, ls = lv
    d = F(l * (l + 1))
    if conv == "centroid":
        d -= F(N * (N + 3), 2)
    return F(N) + D * d + C * ls


def gap_test(C, D, conv, cap):
    es = {}
    for lv in levels():
        e = energy(lv, C, D, conv)
        es[e] = es.get(e, 0) + lv[2] + 1
    order = sorted(es)
    cum, gaps = 0, []
    for i in range(len(order) - 1):
        cum += es[order[i]]
        if cum > cap:
            break
        gaps.append((order[i + 1] - order[i], cum))
    gaps.sort(key=lambda g: -g[0])
    top = sorted(c for _, c in gaps[:7])
    ok = top == LADDER and len(gaps) > 7 and gaps[6][0] > gaps[7][0]
    return ok, len(set(top) & set(LADDER)), top


def candidates(q):
    c_so = (1 / q) * (1 - 1 / q)
    c_reeb = (1 - 1 / q) ** 2
    h = q - 1 / q
    return [
        ("K1", "C=-2c_so, D=-c_reeb", -2 * c_so, -c_reeb),
        ("K2", "C=-c_so, D=-c_reeb", -c_so, -c_reeb),
        ("K3", "C=-2c_so, D=-c_reeb/2", -2 * c_so, -c_reeb / 2),
        ("K4", "C=-(q-1), D=-(q-1)^2 [control]", -(q - 1), -(q - 1) ** 2),
        ("K5", "C=-(q-1/q), D=-(q-1/q)^2/4", -h, -h ** 2 / 4),
        ("K6", "C=-2c_so, D=-c_so/2", -2 * c_so, -c_so / 2),
        ("K7", "C=-(1-1/q), D=-(1-1/q)/4", -(1 - 1 / q), -(1 - 1 / q) / 4),
        ("K8", "C=-(q-1), D=-(q-1)/4 [control]", -(q - 1), -(q - 1) / 4),
    ]


def main():
    set_compute_dps()
    q = mp.mpf(Q_50_DIGIT_STR)
    wb = WitnessBuilder("so-source-hunt", engine="python", output_dir=HERE)
    wb.set_description(
        "Frozen, preregistered list of derived (C, D) spin-orbit/orbit-orbit pairs at q0, "
        "scored with the exact 7-largest-gaps test at cut-offs 140, 168, 184, plain and "
        "centroid conventions. auditOnly; nothing wired; no measured value.")
    wb.set_content_block("conj:magic-numbers-from-q")
    wb.add_parameter("q0", Q_50_DIGIT_STR)
    rows = {}
    for cid, desc, Cm, Dm in candidates(q):
        C = F(mp.nstr(Cm, 55))
        D = F(mp.nstr(Dm, 55))
        rec = {"desc": desc, "C": mp.nstr(Cm, 20), "D": mp.nstr(Dm, 20),
               "C_over_D": mp.nstr(Cm / Dm, 12), "scores": {}}
        for conv in ("plain", "centroid"):
            for cap in CUTOFFS:
                ok, hits, top = gap_test(C, D, conv, cap)
                rec["scores"][f"{conv}_{cap}"] = {"seven_of_seven": ok, "hits": hits, "top7": top}
        rows[cid] = rec
        line = " ".join(f"{k}:{v['hits']}{'*' if v['seven_of_seven'] else ''}"
                        for k, v in rec["scores"].items())
        print(f"{cid} {desc:34s} C/D={rec['C_over_D']:>10s}  {line}")
    wb.add_data("candidates", rows)
    p10 = not any(rows[k]["scores"][f"{c}_184"]["seven_of_seven"]
                  for k in ("K1", "K2", "K3", "K4", "K5", "K6", "K7") for c in ("plain", "centroid"))
    p11 = all(v["hits"] <= 5 for v in rows["K4"]["scores"].values())
    p12 = (rows["K8"]["scores"]["centroid_140"]["seven_of_seven"]
           and not rows["K8"]["scores"]["centroid_184"]["seven_of_seven"])
    preds = {"P10_no_K1_K7_at_184": p10, "P11_K4_at_most_5": p11, "P12_K8_control": p12,
             "n_scored": len(rows) * 2 * len(CUTOFFS)}
    wb.add_data("preregistered_predictions", preds)
    print("predictions:", preds)
    wb.add_assertion("all_candidates_scored", computed=str(len(rows)), expected="8",
                     tolerance=0, source="the frozen list has 8 pairs")
    wb.save()


if __name__ == "__main__":
    main()
