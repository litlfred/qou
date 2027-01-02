"""L-natural (discrete midpoint) convexity of the reading-3 q-ILP cost.

Preregistration: PREREGISTRATION.md in this directory (committed before this ran).
Exact arithmetic only (integers; feasibility from the q-ILP probe's exact fmpq/arb test).
Mathematics only; model units.
"""
from __future__ import annotations

import json
import sys
from itertools import product
from pathlib import Path

_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE.parent / "q_ilp"))
sys.path.insert(0, str(_HERE.parent))

import q_ilp_partition_probe as P  # noqa: E402
from flint import ctx  # noqa: E402


def main() -> int:
    ctx.prec = 300
    B = P.B
    states, polys, cost = P.build()
    feas = {s for s in states if all(P.sgn(p.ev(B.Q0)) >= 0 for p in polys[s])}
    fl = sorted(feas)
    opt = min(cost[s] for s in fl)
    optima = sorted(s for s in fl if cost[s] == opt)

    def up(a, b):
        return tuple(-((-(x + y)) // 2) for x, y in zip(a, b))

    def dn(a, b):
        return tuple((x + y) // 2 for x, y in zip(a, b))

    bad = []
    for i, p in enumerate(fl):
        for q in fl[i + 1:]:
            u, d = up(p, q), dn(p, q)
            if u not in feas or d not in feas:
                bad.append({"p": p, "q": q, "ceil": u, "floor": d,
                            "ceil_feasible": u in feas, "floor_feasible": d in feas})

    def nbrs_lnat(s):
        for S in product((0, 1), repeat=5):
            if not any(S):
                continue
            for sg in (1, -1):
                yield tuple(x + sg * e for x, e in zip(s, S))

    def nbrs_coord(s):
        for i in range(5):
            for sg in (1, -1):
                t = list(s); t[i] += sg
                yield tuple(t)

    def local_minima(nb):
        return sorted(s for s in fl
                      if not any(t in feas and cost[t] < cost[s] for t in nb(s)))

    lm_l, lm_c = local_minima(nbrs_lnat), local_minima(nbrs_coord)
    false_l = [s for s in lm_l if cost[s] > opt]
    false_c = [s for s in lm_c if cost[s] > opt]
    out = {
        "n_states": len(states), "n_feasible": len(fl), "optimum": opt, "optima": optima,
        "C1_pairs": len(fl) * (len(fl) - 1) // 2, "C1_violations": len(bad),
        "C1_examples": bad[:10],
        "C2_local_minima_lnat": [(s, cost[s]) for s in lm_l], "C2_false": false_l,
        "C3_local_minima_coord": [(s, cost[s]) for s in lm_c], "C3_false": false_c,
        "P1_holds": len(bad) > 0, "P2_holds": len(false_l) > 0,
        "P3_holds": len(false_c) > len(false_l),
        "feasible": [(s, cost[s]) for s in fl],
    }
    (_HERE / "results.json").write_text(json.dumps(out, indent=1, default=list))
    print({k: out[k] for k in ("n_feasible", "optimum", "C1_pairs", "C1_violations",
                                "P1_holds", "P2_holds", "P3_holds")})
    print("false L-nat local minima:", [(s, cost[s]) for s in false_l])
    print("false coord local minima:", [(s, cost[s]) for s in false_c])
    print("feasible:", [(s, cost[s]) for s in fl])
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
