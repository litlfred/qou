#!/usr/bin/env python3
"""Hinge weight as the Markov-trace connected part (PREREGISTRATION.md, candidate #6).

Uses the route-C / qou-hkab bond-graph trace machinery as is (project files nucleus-3d-probes: t3lib, exactpoly,
analyse). Exact integer polynomials (modular contraction + CRT), each re-verified at a fresh prime; evaluated at the
muon pin (and the proton pin as a check) with 250 digits. c_h = R(H) - 2 R(K4) + R(K2). No AME; nothing wired.
Usage: hinge_trace.py
"""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
P = "/mnt/project-files/accuracy-gap-problems-2026-11-29/nucleus-3d-probes/"
REPO = HERE.parents[2]
sys.path[:0] = [P, str(REPO / "tools/qou-substrate/python")]
import mpmath as mp  # noqa: E402
from t3lib import assemble  # noqa: E402
from exactpoly import exact_poly  # noqa: E402
from analyse import verify  # noqa: E402
from qou_substrate._constants_mp import Q_MUON_50_DIGIT_STR  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402  (reference-literal ratchet)

GRAPHS = {
    "K2": (2, [(0, 1)]),
    "K4": (4, [(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)]),
    "H": (6, [(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3), (0, 4), (0, 5), (1, 4), (1, 5), (4, 5)]),
    "H_alt": (6, [(2, 3), (0, 2), (1, 2), (0, 3), (1, 3), (0, 1), (2, 4), (2, 5), (3, 4), (3, 5), (4, 5)]),
}


def pv(c, x):
    r = 0
    for a in reversed(c):
        r = r * x + a
    return r


def polys(A, E):
    n = 3 * A
    bonds = sorted([tuple(sorted(e)) for e in E], key=lambda e: (e[1], e[0]))
    rec = {"A": A, "edges": E}
    fw = assemble(A, [], "over")
    rec["free_poly"], rec["free_len"] = exact_poly(fw, n, lambda *a: None), len(fw)
    ok = verify(rec["free_poly"], fw, n)
    for v in ("over", "under"):
        w = assemble(A, bonds, v)
        rec[v + "_poly"], rec[v + "_len"] = exact_poly(w, n, lambda *a: None), len(w)
        ok = ok and verify(rec[v + "_poly"], w, n)
    rec["verify"] = ok
    return rec


def R_of(rec, q0):
    n = 3 * rec["A"]
    s0 = (q0 - 1 / q0) ** 2
    t1 = 1 - s0 ** 2 * (3 + s0) / (4 + s0)
    t4 = 1 - s0 ** 2 * (3 + s0) * (2 + s0) / (4 + s0)
    L2 = -mp.log(t4 / t1)
    tr = lambda PW, LW: pv(PW, q0) / (q0 ** LW * (q0 ** 2 + 1) ** n)  # noqa: E731
    trF = tr(rec["free_poly"], rec["free_len"])
    mir = (tr(rec["over_poly"], rec["over_len"]) + tr(rec["under_poly"], rec["under_len"])) / 2
    return -mp.log(mir / trF) / L2


def main():
    with mp.workdps(250):
        pins = {
            "muon": mp.mpf(Q_MUON_50_DIGIT_STR),
            "proton": q_at(mp.mp.dps),  # solved at the working 250 digits
        }
        recs = {k: polys(*g) for k, g in GRAPHS.items()}
        W = json.loads((HERE.parent / "bulk_coefficients_derived" / "derive.json").read_text(), parse_float=str)["weights_MeV"]
        D6 = json.loads((HERE.parent / "bulk_coefficients_derived" / "d6.json").read_text())["classes"]["hinge"]
        b, wh = mp.mpf(W["b_pair"]), mp.mpf(W["w_hinge"])
        dem = (mp.mpf("0.0208") * mp.mpf("15.3787651787"), mp.mpf("0.0479") * mp.mpf("18.3601072482"))
        out = {"verify": {k: r["verify"] for k, r in recs.items()}, "pins": {}}
        for pin, q0 in pins.items():
            R = {k: R_of(r, q0) for k, r in recs.items()}
            row = {"R": R}
            for hk in ("H", "H_alt"):
                c = R[hk] - 2 * R["K4"] + R["K2"]
                wM = c * b
                lam = wM / wh - 1
                dv, ds = lam * mp.mpf(D6["v"]), lam * mp.mpf(D6["s"])
                row[hk] = {"c_h": c, "w_hinge_M": wM, "ratio_to_prod": wM / wh, "d_avol": dv, "d_asurf": ds,
                           "pass": bool(dem[0] / 2 <= dv <= 2 * dem[0] and dem[1] / 2 <= ds <= 2 * dem[1])}
            out["pins"][pin] = row
        out["P1_holds"] = bool(abs(out["pins"]["muon"]["H"]["c_h"]) > mp.mpf("1e-10"))
        out["P2_holds"] = bool(out["pins"]["muon"]["H"]["c_h"] > 0)
        out["pass"] = out["pins"]["muon"]["H"]["pass"]
        print(json.dumps(out, indent=1, default=lambda x: mp.nstr(x, 12)))
        (HERE / "hinge_trace.json").write_text(json.dumps(out, indent=1, default=lambda x: mp.nstr(x, 25)) + "\n")


if __name__ == "__main__":
    main()
