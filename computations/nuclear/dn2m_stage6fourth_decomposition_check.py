#!/usr/bin/env python3
"""mpf audit of the stage 6'''' decomposition arithmetic (review request on PR 13734).

Reads dn2m-stage6fourth-proton-l2-decomposition.result.json (written by the float64 finite-difference probe,
float64 declared in that probe's header) and recomputes, in mpf, every quantity the RESULTS section quotes:
shape part P1-P0, radius part P2-P0, chamber membership, and the sign claims. The numerical phase-shift solver is
float64 by declaration; this script does NOT re-solve it. It checks that the stated conclusions follow from the
stored D_F values. Run: python3 computations/nuclear/dn2m_stage6fourth_decomposition_check.py
"""
import json
from pathlib import Path
import mpmath as mp

HERE = Path(__file__).resolve().parent


def main() -> None:
    with mp.workdps(50):
        ch = (mp.mpf("0.020137"), mp.mpf("0.025560"))
        d = json.loads((HERE / "dn2m-stage6fourth-proton-l2-decomposition.result.json").read_text())["nuclides"]
        rows = {}
        for k, r in d.items():
            p0, p1, p2 = (mp.mpf(str(r[f"Z_P{i}"]["D_F"])) if isinstance(r[f"Z_P{i}"], dict) else mp.mpf(str(r[f"Z_P{i}"])) for i in (0, 1, 2))
            rows[k] = dict(P0=p0, P1=p1, P2=p2, shape=p0 - p1, radius=p2 - p0,
                           in_chamber={n: bool(ch[0] <= v <= ch[1]) for n, v in (("P0", p0), ("P1", p1), ("P2", p2))})
            print(k, {a: mp.nstr(b, 6) for a, b in rows[k].items() if a != "in_chamber"}, rows[k]["in_chamber"])
        claim_shape = all(v["shape"] > 0 for v in rows.values())
        claim_radius_small = all(abs(v["radius"]) < abs(v["shape"]) for v in rows.values())
        print("shape part positive for all four:", claim_shape)
        print("radius part smaller in magnitude than shape part for all four:", claim_radius_small)


if __name__ == "__main__":
    main()
