"""M_tower wiring and diagnostic routes (front F7b, 2026-12-01).

Owner, 2026-12-01 (relayed by the M_tower lead): "wire o=up all slots/biding we can to compute... what still
outstanding that is tracatable?". Nothing here is a new choice and nothing is fitted. This producer
  (1) asserts the derived slot function: f(x) = h Sum_m ln(1 + x q^-(2m+1)) = -Li_2^q(-x), its closed-form slot
      constant (F18 N1, PR #10607: f(1) = h(pi^2/(24 ln q) - ln q/24) + O(e^(-pi^2/ln q)), from E(1) = p^(1/48) 𝔣(tau),
      𝔣 the Weber function) and the Gaussian orientation identity (F18 N3: f(x) + f(1/x) = 2 f(1) + h ln^2 x/(4 ln q)
      + O(e^(-pi^2/ln q))). The remainder is asserted at the size F18 states, not tighter;
  (2) checks the scored production row (form S, PR #10545) against its definition;
  (3)-(5) records the diagnostic (UNSCORED) binding routes and side quantities with their verdicts and Lean
      citations, reading their numbers from the merged probe outputs.

Run from the repository root:
    python3 computations/mtower_diagnostics.py
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parent
for _p in (str(HERE), str(HERE / "substrate"), str(REPO / "tools" / "qou-substrate" / "python")):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402

WORK_DPS = 100
OUT_DPS = 40
mp.mp.dps = WORK_DPS

from _li_2_q_util import load_q_50dps  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

PRODUCTION = REPO / "computations" / "mtower-colour-fidelity.witness.json"


def fmt(v, d=OUT_DPS):
    return mp.nstr(v, d)


def slot_function(q):
    h = q - 1 / q

    def f(x):
        tot, t, step = mp.mpf(0), x / q, q ** -2
        while True:
            term = mp.log1p(t)
            tot += term
            if abs(term) < mp.mpf(10) ** (-(WORK_DPS + 5)):
                return h * tot
            t *= step

    lnq = mp.log(q)
    f1 = f(mp.mpf(1))
    f1_closed = h * (mp.pi ** 2 / (24 * lnq) - lnq / 24)
    remainder_scale = mp.exp(-mp.pi ** 2 / lnq)
    gauss = []
    for x in (mp.mpf("0.2475"), mp.mpf("1.69"), mp.mpf(5), mp.mpf("0.01"), mp.mpf(100)):
        lhs = f(x) + f(1 / x)
        rhs = 2 * f1 + h * mp.log(x) ** 2 / (4 * lnq)
        gauss.append({"x": fmt(x, 10), "lhs": fmt(lhs), "rhs": fmt(rhs), "residual": fmt(lhs - rhs, 5)})
    return f, f1, f1_closed, remainder_scale, gauss
