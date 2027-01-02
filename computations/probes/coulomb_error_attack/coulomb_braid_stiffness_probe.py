#!/usr/bin/env python3
# polynomial_q_not_applicable: archimedean graph-Coulomb probe at proton-pinned q_0.
"""E14 of issue #10973: braid-eigenvalue bond stiffness (preregistration.md, addendum E14).

Bond stiffness |eigenvalue of sigma|^2: q0^2 in the T=1 pair channel, q0^-2 in T=0. Mean T=1 projector over pairs
p1 = [3 C(A,2) + 2T(T+1) - 3A/2] / (4 C(A,2)). Through the H1 anchor (R ~ 1/sqrt(lambda0), lambda0 ~ w) the Coulomb
energy picks up sqrt(wbar(A)). Applied on top of the E12 witness (Pauli filling). mpmath throughout.
"""
import json
import sys
from pathlib import Path
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default
from qou_substrate.witness import q0_stamped  # noqa: E402

HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent.parent
sys.path.insert(0, str(REPO / "tools/qou-substrate/python"))
sys.path.insert(0, str(REPO / "computations"))
sys.path.insert(0, str(REPO / "computations/substrate"))
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from mpmath import mpf  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402

set_compute_dps(30)
Q0 = mpf(Q_50_DIGIT_STR)
e12 = json.loads((HERE / "coulomb-graph-pauli.witness.json").read_text())["data"]
ZA = {r["pair"]: r["A"] for r in e12["absolute_rows"]}
TT = {}
for r in e12["absolute_rows"]:
    TT[r["pair"]] = mpf(1) if r["pair"].startswith("14C") else mpf(1) / 2


def p1(A, T):
    C = mpf(A) * (A - 1) / 2
    return (3 * C + 2 * T * (T + 1) - mpf(3) * A / 2) / (4 * C)


def wbar(A, T):
    p = p1(A, T)
    return Q0 ** 2 * p + Q0 ** -2 * (1 - p)


w3 = wbar(3, mpf(1) / 2)
rows, dev = [], {"HF": [], "direct": []}
for r in e12["c_free_rows"]:
    A, T = ZA[r["pair"]], TT[r["pair"]]
    fac = mp.sqrt(wbar(A, T) / w3)
    out = {"pair": r["pair"], "A": A, "p1": mp.nstr(p1(A, T), 6), "sqrt_w_ratio": mp.nstr(fac, 8)}
    for tag in dev:
        x = mpf(r[tag + "_rho_over_cmp"]) * fac
        out[tag + "_rho_over_cmp"] = mp.nstr(x, 6)
        if A != 14:
            dev[tag].append(abs(x - 1))
    rows.append(out)
    print(out)
med = {k: sorted(v)[len(v) // 2] for k, v in dev.items()}
p14b = med["direct"] < mpf("0.1713")
print("median", {k: mp.nstr(v, 4) for k, v in med.items()}, " P14b", p14b)
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped({
    "schema": "qou-probe-witness", "scriptFile": "coulomb_braid_stiffness_probe.py", "issue": 10973,
    "q0": Q_50_DIGIT_STR, "dps": 30, "input": "coulomb-graph-pauli.witness.json (E12)",
    "data": {"c_free_rows": rows, "median_c_free": {k: mp.nstr(v, 12) for k, v in med.items()},
             "P14b_direct_below_E12": p14b, "P14c": "d not derived",
             "note": "E12 inputs are 6-sig-fig strings; ratios good to ~1e-6"}}, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
(HERE / "coulomb-braid-stiffness.witness.json").write_text(json.dumps(_payload, indent=1, default=_mpf_json_default) + "\n")
