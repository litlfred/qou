#!/usr/bin/env python3
"""H2+ rovibrational levels: exact two-centre curve U(R), then Born-Oppenheimer nuclear motion.

Preregistration (committed first): docs/audits/diatomic/2026-12-15-h2plus-born-oppenheimer-preregistration.md
Issue 14736. Scope (a): nothing wired. Non-exact (root finds, eigenvalues): see the preregistration's
non-exactness disclosure. Measured / benchmark values are read from h2plus-inputs.json and used only
as comparison targets.

Model: Hartree units; the only number is mu = m_p/2 (CAL-2 mass ratio, proton pin).
Step 1: U(R) = E_el(R) + 1/R from two_centre.py. Step 2: sinc DVR (Colbert-Miller) for
-chi''/(2 mu) + [U(R) + N(N+1)/(2 mu R^2)] chi = E chi. Pure Born-Oppenheimer.
"""
from __future__ import annotations

import json
import sys
import time
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(ROOT / "computations"))

from two_centre import U  # noqa: E402
from codata_2022_source import MASS_RATIO_P_E  # noqa: E402

mp.mp.dps = 30
DEPTH = 120
INP = json.loads((HERE / "h2plus-inputs.json").read_text())
MU = MASS_RATIO_P_E / 2
CM = mp.mpf(INP["two_rydberg_cm"]["value"])


def curve(grid):
    out, p0, A0 = [], mp.mpf("0.8"), mp.mpf("-0.1")
    for R in grid:
        u, p0, A0 = U(R, p0, A0, DEPTH)
        out.append(u)
    return out


def dvr_levels(R0, R1, h, Ns, k):
    n = int(mp.nint((R1 - R0) / h)) + 1
    grid = [R0 + i * h for i in range(n)]
    pot = curve(grid)
    res = {}
    for N in Ns:
        H = mp.matrix(n, n)
        pref = 1 / (2 * MU * h**2)
        for i in range(n):
            for j in range(n):
                if i == j:
                    H[i, j] = pref * mp.pi**2 / 3 + pot[i] + N * (N + 1) / (2 * MU * grid[i] ** 2)
                else:
                    H[i, j] = pref * 2 * (-1) ** (i - j) / mp.mpf(i - j) ** 2
        E = sorted(mp.eigsy(H, eigvals_only=True))
        res[N] = E[:k]
    return res, n


def main():
    t0 = time.time()
    # P1: literature check and equilibrium
    u2 = U(2, mp.mpf("1.485"), mp.mpf("-0.8"), DEPTH)[0]
    u2_deep = U(2, mp.mpf("1.485"), mp.mpf("-0.8"), 2 * DEPTH)[0]
    dU = lambda R: mp.diff(lambda r: U(r, mp.mpf("1.485"), mp.mpf("-0.8"), DEPTH)[0], R)
    Re = mp.findroot(dU, mp.mpf(2))
    Ue = U(Re, mp.mpf("1.485"), mp.mpf("-0.8"), DEPTH)[0]
    k2 = mp.diff(lambda r: U(r, mp.mpf("1.485"), mp.mpf("-0.8"), DEPTH)[0], Re, 2)
    we = mp.sqrt(k2 / MU) * CM
    Be = 1 / (2 * MU * Re**2) * CM
    # far-end convergence of the continued fraction
    far = [U(mp.mpf("6.5"), mp.mpf("4.6"), mp.mpf("-14"), d)[0] for d in (DEPTH, 2 * DEPTH)]

    runs = {}
    for h in ("0.05", "0.04"):
        lv, n = dvr_levels(mp.mpf("0.7"), mp.mpf("6.5"), mp.mpf(h), (0, 1, 2), 3)
        runs[h] = (lv, n)
    lv = runs["0.04"][0]
    half = mp.mpf("-0.5")
    pred = {
        "D0": (half - lv[0][0]) * CM,
        "dG12": (lv[0][1] - lv[0][0]) * CM,
        "G2mG0": (lv[0][2] - lv[0][0]) * CM,
        "N1": (lv[1][0] - lv[0][0]) * CM,
        "N2": (lv[2][0] - lv[0][0]) * CM,
    }
    T = {k: mp.mpf(v) for k, v in INP["targets_cm"].items() if k.startswith("D")}
    tgt = {
        "D0": T["D0_v0N0"],
        "dG12": T["D0_v0N0"] - T["D_v1N0"],
        "G2mG0": T["D0_v0N0"] - T["D_v2N0"],
        "N1": T["D0_v0N0"] - T["D_v0N1"],
        "N2": T["D0_v0N0"] - T["D_v0N2"],
    }
    pred["ratio"] = pred["dG12"] / pred["N1"]
    tgt["ratio"] = tgt["dG12"] / tgt["N1"]
    rel = {k: (pred[k] - tgt[k]) / tgt[k] for k in pred}
    grid_shift = max(abs((runs["0.05"][0][N][i] - runs["0.04"][0][N][i]) * CM)
                     for N in (0, 1, 2) for i in range(1 if N else 3))

    s = lambda x, d=12: mp.nstr(x, d)
    asserts = [
        {"name": "P1_literature_U_at_R2", "computed": s(u2, 16), "expected": INP["literature_check"]["U"],
         "passed": bool(abs(u2 - mp.mpf(INP["literature_check"]["U"])) < mp.mpf("1e-12")), "source": "BLS 1953"},
        {"name": "P1_Re_and_Ue", "computed": [s(Re, 8), s(Ue, 9)], "expected": ["1.99719", "-0.602634"],
         "passed": bool(abs(Re - mp.mpf("1.99719")) < mp.mpf("5e-6") and abs(Ue - mp.mpf("-0.602634")) < mp.mpf("5e-7")),
         "source": "prediction P1"},
    ]
    for key, name in (("dG12", "P2_fundamental"), ("N1", "P3_N1"), ("N2", "P3_N2"), ("D0", "P4_D0"),
                      ("ratio", "P5_ratio_dG_over_N1"), ("G2mG0", "P6_G2_minus_G0")):
        asserts.append({"name": name, "computed": s(pred[key]), "expected": s(tgt[key]),
                        "relative_error": s(rel[key], 4), "passed": bool(abs(rel[key]) < mp.mpf("1e-3")),
                        "tolerance": "0.1 %", "source": INP["targets_cm"]["source"]})
    asserts.append({"name": "P2_error_above_1e-5", "computed": s(abs(rel["dG12"]), 4), "expected": "> 1e-5",
                    "passed": bool(abs(rel["dG12"]) > mp.mpf("1e-5")), "source": "prediction P2 (missing adiabatic term)"})
    out = {
        "computation": "h2plus-bo-probe", "engine": "mpmath", "engineVersion": mp.__version__,
        "issue": 14736, "scope": "a",
        "preregistration": "docs/audits/diatomic/2026-12-15-h2plus-born-oppenheimer-preregistration.md",
        "inputs": {"mu_over_me": s(MU, 15), "mass_ratio_source": "computations/codata_2022_source.MASS_RATIO_P_E (CAL-2)",
                   "two_rydberg_cm": INP["two_rydberg_cm"]["value"], "dps": mp.mp.dps, "cf_depth": DEPTH},
        "convergence": {"U_R2_depth_vs_2depth": s(abs(u2 - u2_deep), 3),
                        "U_R6.5_depth_vs_2depth": s(abs(far[0] - far[1]), 3),
                        "max_level_shift_h0.05_vs_h0.04_cm": s(grid_shift, 3),
                        "grid_points": {h: runs[h][1] for h in runs}},
        "dunham_record": {"Re_a0": s(Re, 10), "Ue_Eh": s(Ue, 12), "omega_e_cm": s(we, 10), "B_e_cm": s(Be, 10)},
        "levels_Eh": {str(N): [s(e, 15) for e in lv[N]] for N in lv},
        "measured_fundamental_cm": INP["measured_fundamental_cm"],
        "assertions": asserts,
        "allPassed": all(a["passed"] for a in asserts),
        "durationMs": int(1000 * (time.time() - t0)),
        "reproduce": "python3 -u computations/probes/h2plus/h2plus_bo_probe.py",
    }
    (HERE / "h2plus-bo-probe.witness.json").write_text(json.dumps(out, indent=2) + "\n")
    print(json.dumps({k: out[k] for k in ("convergence", "dunham_record", "allPassed")}, indent=1))
    for a in asserts:
        print(a["name"], a["computed"], a["expected"], a.get("relative_error", ""), "PASS" if a["passed"] else "FAIL")


if __name__ == "__main__":
    main()
