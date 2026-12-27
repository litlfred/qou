#!/usr/bin/env python3
"""Does the amplitude A(K) survive on a true volume? (bean qou-a3lh)

    A(K) = Vol(K)/[8]_q · [3]_q^{2(Z-1)} · (q^{1/2} + q^{-1/2})^{4N}

`delta_lambda_z4N_phase4.py` accepted this formula because it met four targets
|Δ_λ*(K)| within 3 %. The targets are solved from measured masses, so this is an audit
of a comparison and gives no prediction. The formula and the targets recorded on
2026-05-19 are unchanged here; only Vol is replaced. Preregistered in
PREREGISTRATION.md, items 2 and 3.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1]))
import _path_bridge  # noqa: F401, E402

import mpmath as mp  # noqa: E402

from _precision import set_compute_dps  # noqa: E402

set_compute_dps(60)

from _li_2_q_util import load_q_50dps  # noqa: E402
from atom_closure_volume import atom_volume  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

ZN = {"D": (1, 1), "T": (1, 2), "3He": (2, 1), "4He": (2, 2)}
# |Δ_λ*| tabulated in docs/audits/2026-05-19-delta-lambda-phase4-z4N-closure.md
TARGET = {"D": "22.9594", "T": "366.3269", "3He": "210.9708", "4He": "3451.1437"}
OLD = {"D": "12.776", "T": "12.776", "3He": "12.554", "4He": "12.554"}
ACCEPTED = mp.mpf("0.03")


def main() -> int:
    q, _, _ = load_q_50dps()

    def qint(m):
        return (q**m - q**(-m)) / (q - 1 / q)

    def amplitude(vol, Z, N):
        return (vol / qint(8) * qint(3) ** (2 * (Z - 1))
                * (mp.sqrt(q) + 1 / mp.sqrt(q)) ** (4 * N))

    arms = {
        "superseded": lambda a: mp.mpf(OLD[a]),
        "branch_mean": lambda a: atom_volume(*ZN[a]),
        "core": lambda a: atom_volume(*ZN[a], arm="core"),
    }
    w = WitnessBuilder("a3lh-amplitude-closure")
    w.set_description("A(K) against its recorded targets, on the superseded numbers and "
                      "on two true volumes. Audit of a comparison, not a prediction.")
    worst = {}
    for arm, vol in arms.items():
        rows = {}
        for a, zn in ZN.items():
            v, t = vol(a), mp.mpf(TARGET[a])
            pred = amplitude(v, *zn)
            rows[a] = {"volume": mp.nstr(v, 40), "A": mp.nstr(pred, 40), "target": TARGET[a],
                       "rel_err": mp.nstr((pred - t) / t, 20)}
            print(f"{arm:12} {a:4} Vol {mp.nstr(v, 8):>10}  A {mp.nstr(pred, 8):>12}  "
                  f"target {TARGET[a]:>9}  {mp.nstr(100 * (pred - t) / t, 4)}%")
        worst[arm] = max(mp.fabs(mp.mpf(r["rel_err"])) for r in rows.values())
        w.add_data(arm, {"per_atom": rows, "worst_rel_err": mp.nstr(worst[arm], 20),
                         "within_3_percent": bool(worst[arm] <= ACCEPTED)})
    w.add_data("verdict", (
        "A(K) meets its 3 % acceptance bound only on the superseded numbers, which are "
        "not volumes. On both true volumes it fails. The amplitude has no support as "
        "computed; no other use of the volume is tested here."))
    w.add_assertion("superseded_numbers_reproduce_the_accepted_closure",
                    computed=mp.nstr(worst["superseded"], 20), expected="0", tolerance="0.03",
                    unit="rel_err", source="2026-05-19-delta-lambda-phase4-z4N-closure.md")
    w.save({"q0Anchor": "proton"})
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
