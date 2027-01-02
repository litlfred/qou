"""Why the neighbour walk on the reading-3 q-ILP fails: scale, constraints, pure-braid lattice.

Preregistration: PREREGISTRATION.md, Addendum A (committed before this ran). Exact signs.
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
    sg = {s: [P.sgn(p.ev(B.Q0)) for p in polys[s]] for s in states}
    feas_all = {s for s in states if all(x >= 0 for x in sg[s])}
    feas_block = {s for s in states if all(x >= 0 for x in sg[s][:5])}
    feas_cheb = {s for s in states if all(x >= 0 for x in sg[s][5:])}

    def proj(S, i):
        return sorted({s[i] for s in S})

    def moves(s, ks):
        for S in product((0, 1), repeat=5):
            if not any(S):
                continue
            for d in (1, -1):
                yield tuple(x + d * e * (ks if i < 3 else 1) for i, (x, e) in enumerate(zip(s, S)))

    def false_minima(F, ks):
        opt = min(cost[s] for s in F)
        return sorted((s, cost[s]) for s in F if cost[s] > opt
                      and not any(t in F and cost[t] < cost[s] for t in moves(s, ks)))

    scale = {ks: len(false_minima(feas_all, ks)) for ks in (1, 2, 3)}
    out = {
        "S_false_minima_by_k_step": scale,
        "S1_holds": scale[3] == 0 and scale[1] > 0 and scale[2] > 0,
        "C_block_only": {"n": len(feas_block), "k_values": [proj(feas_block, i) for i in range(3)],
                         "m_values": sorted({s[3:] for s in feas_block})},
        "C_cheb_only": {"n": len(feas_cheb), "k_values": [proj(feas_cheb, i) for i in range(3)]},
        "C1_cheb_forces_3Z": all(s[i] % 3 == 0 for s in feas_cheb for i in range(3)),
        "C1_block_alone_does_not": any(s[i] % 3 for s in feas_block for i in range(3)),
        "P1_pure_lattice_local_is_global": scale[3] == 0,
        "rows_failing_k_not_3Z": sorted({tuple(j for j, x in enumerate(sg[s]) if x < 0)
                                         for s in states if any(s[i] % 3 for i in range(3))
                                         and s[3:] in {(1, 2), (2, 1)}}),
    }
    out["C1_holds"] = out["C1_cheb_forces_3Z"] and out["C1_block_alone_does_not"]
    (_HERE / "results_avenues.json").write_text(json.dumps(out, indent=1, default=list))
    print(json.dumps(out, indent=1, default=list))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
