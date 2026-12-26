#!/usr/bin/env python3
"""Score the screened (V^{N-1} Hartree-Fock) one-valence runs against NIST.

Input: runs/Z<Z>_L<L>.txt (stdout of screened_mbpt.py --order 2). For each level
the second-order term DeltaE2(L) is extrapolated in the partial-wave cut-off L
with the last two increments fitted to A (L+1/2)^-4 + B (L+1/2)^-5 (as in the
bare-route scorers; with only two L values the last value is used and the
extrapolation is reported as missing). Removal energy IP = -eps_v - DeltaE2.
NIST level centroids (2J+1 weights) and the series limit come from
library/nist-asd-2026-12 through sodium_like_second_order.observed; they enter
the comparison column only. Bare-route errors for Na I and Mg II are read from
../sodium_like_third_order/sodium-like-third-order.witness.json.

Usage: python3 score_screened.py [--write]
"""
import glob
import json
import os
import re
import sys
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-3f7a)

import mpmath as mpm

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "sodium_like_second_order"))
sys.path.insert(0, os.path.join(HERE, "..", "one_valence_second_order"))
sys.path.insert(0, os.path.join(HERE, "..", "one_valence_route_z"))
from sodium_like_second_order import observed  # noqa: E402
from one_valence_route_z import CODATA  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402

mpm.mp.dps = 40
SPECTRA = {11: ("Na I", "Na_I", "2p6"), 12: ("Mg II", "Mg_II", "2p6"), 19: ("K I", "K_I", "3p6"),
           20: ("Ca II", "Ca_II", "3p6")}
LETTER = "spdf"


def load():
    data = {}
    for f in glob.glob(os.path.join(HERE, "runs", "Z*_L*.txt")):
        m = re.search(r"Z(\d+)_L(\d+)\.txt$", f)
        Z, L = int(m.group(1)), int(m.group(2))
        for line in open(f):
            p = line.split()
            if len(p) >= 3 and p[1] == "eps_v":
                data.setdefault((Z, p[0]), {"L": {}})["eps"] = mpm.mpf(p[2])
            elif len(p) >= 3 and p[1] == "DeltaE2":
                data.setdefault((Z, p[0]), {"L": {}})["L"][L] = mpm.mpf(re.search(r"\[([-0-9.e]+)", line).group(1))
            elif len(p) >= 3 and p[1] == "min_abs_denominator":
                data.setdefault((Z, p[0]), {"L": {}}).setdefault("dmin", {})[L] = mpm.mpf(p[2])
    return data


def extrapolate(seq):
    Ls = sorted(seq)
    if len(Ls) < 3 or Ls[-1] - Ls[-2] != 1 or Ls[-2] - Ls[-3] != 1:
        return seq[Ls[-1]], None
    L1, L2 = Ls[-2], Ls[-1]
    d1, d2 = seq[L1] - seq[L1 - 1], seq[L2] - seq[L2 - 1]
    x1, x2 = mpm.mpf(L1) + mpm.mpf(1) / 2, mpm.mpf(L2) + mpm.mpf(1) / 2
    det = x1 ** -4 * x2 ** -5 - x2 ** -4 * x1 ** -5
    A = (d1 * x2 ** -5 - d2 * x1 ** -5) / det
    B = (x1 ** -4 * d2 - x2 ** -4 * d1) / det
    a = mpm.mpf(L2) + mpm.mpf(3) / 2
    tail = A * mpm.zeta(4, a) + B * mpm.zeta(5, a)
    return seq[L2] + tail, tail


def bare_errors():
    w = json.load(open(os.path.join(HERE, "..", "sodium_like_third_order", "sodium-like-third-order.witness.json")))
    return {(r["spectrum"], r["level"]): r["rel_error_third_pct"] for r in w["comparison"]}


def main():
    hartree_cm = mpm.mpf(json.load(open(CODATA))["hartree-inverse-meter-relationship"]["value"]) / 100
    bare = bare_errors()
    rows = []
    for (Z, lev), d in sorted(load().items()):
        name, stem, tag = SPECTRA[Z]
        limit, obs = observed(stem, tag)
        nl = (int(lev[0]), LETTER.index(lev[1]))
        ipo = (limit - obs[nl]) / hartree_cm
        dE2, tail = extrapolate(d["L"])
        ip0 = -d["eps"]
        ip2 = ip0 - dE2
        Ls = sorted(d["L"])
        rows.append({
            "spectrum": name, "Z": Z, "level": lev,
            "IP_obs": mpm.nstr(ipo, 10),
            "eps_v": mpm.nstr(d["eps"], 12),
            "DeltaE2_by_L": {str(L): mpm.nstr(d["L"][L], 10) for L in Ls},
            "DeltaE2_tail": None if tail is None else mpm.nstr(tail, 6),
            "DeltaE2": mpm.nstr(dE2, 10),
            "IP_screened_second": mpm.nstr(ip2, 10),
            "rel_error_HF_pct": mpm.nstr(100 * (ip0 - ipo) / ipo, 4),
            "rel_error_second_pct": mpm.nstr(100 * (ip2 - ipo) / ipo, 4),
            "rel_error_bare_third_pct": bare.get((name, lev)),
            "min_abs_denominator": mpm.nstr(min(d.get("dmin", {0: mpm.inf}).values()), 6),
        })
    print(f"{'spectrum':8} {'lvl':3} {'IP_obs':>11} {'HF %':>8} {'2nd %':>8} {'bare 3rd %':>10} {'tail':>10} Ls  dmin")
    for r in rows:
        print(f"{r['spectrum']:8} {r['level']:3} {r['IP_obs']:>11} {r['rel_error_HF_pct']:>8} "
              f"{r['rel_error_second_pct']:>8} {str(r['rel_error_bare_third_pct']):>10} {str(r['DeltaE2_tail']):>10} "
              f"{','.join(r['DeltaE2_by_L'])} {r['min_abs_denominator']}")
    if "--write" in sys.argv:
        w = {
            "schema": "qou-witness/v1",
            "description": "Screened (V^{N-1} Hartree-Fock core potential) zeroth order plus second-order "
                           "core polarisation for one valence electron: Na I, Mg II, K I removal energies.",
            "preregistration": "computations/probes/screened_one_valence/PREREGISTRATION.md",
            "producer": "computations/probes/screened_one_valence/score_screened.py",
            "engine": "computations/probes/screened_one_valence/screened_mbpt.py",
            "measured_inputs_in_model": "none",
            "comparison_source": "library/nist-asd-2026-12 (NIST ASD 5.12), comparison column only",
            "units": "hartree",
            "rows": rows,
        }
        json.dump(q0_stamped(w, "independent",
            reason="reads no value of q0: screened 1/Z sodium-like IP scoring using CODATA 2022 Hartree conversion against NIST ASD"), open(os.path.join(HERE, "screened-one-valence.witness.json"), "w"), indent=1, sort_keys=True, default=_mpf_strict_json_default)
        print("witness written")


if __name__ == "__main__":
    main()
