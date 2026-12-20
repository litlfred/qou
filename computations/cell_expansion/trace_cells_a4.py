#!/usr/bin/env python3
"""Cup–cap trace cell terms for A <= 4 (audit section 5), scripted.

Reads the P1 route binding energies of PR 13472
(computations/probes/cupcap_cycle_term/{k3,he4}_port_rule.out.json) and the
bond unit E0·ln[2]_q from the same engine, and inverts them in the uniform
convention: one pair cell b2 for every pair, b3 for every triangle (typed by
its charge content), b4 for the tetrahedron.

    b2         = E0 ln[2]_q            (one bond, deuteron route)
    b3(3H/3He) = B(A=3) - 3 b2
    b4(4He)    = B(4He) - 6 b2 - 2 b3(3H) - 2 b3(3He)

Primary relabelling weights q^{2l}/[A]_{q^2}!; over and under are the χ mirror
bit, both reported. AME2020 values are comparison targets only.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
PROBE = _HERE.parent / "probes" / "cupcap_cycle_term"
sys.path.insert(0, str(PROBE.parent / "bond_word_cupcap"))


def bond_unit() -> float:
    import flint
    import bond_word_cupcap_probe as B
    flint.ctx.prec = 200
    q = B.q
    return float((B.E0T * (q + 1 / q).log()).mid())


def cells(k3: dict, he4: dict, b2: float) -> dict:
    out = {"b2": b2}
    for var in ("over", "under"):
        t = k3[f"3H_{var}_primary"] - 3 * b2
        h = k3[f"3He_{var}_primary"] - 3 * b2
        f = he4[f"{var}_primary"]["B_MeV"] - 6 * b2 - 2 * t - 2 * h
        out[var] = {"b3_3H": t, "b3_3He": h, "b4_4He": f}
    return out


def main() -> int:
    k3 = json.loads((PROBE / "k3_port_rule.out.json").read_text())
    he4 = json.loads((PROBE / "he4_port_rule.out.json").read_text())
    c = cells(k3, he4, bond_unit())
    L = ["Cup–cap trace cell terms, A <= 4, uniform convention (MeV).", ""]
    L.append(f"- pair b2 = {c['b2']:.7f}")
    for var in ("over", "under"):
        v = c[var]
        L.append(f"- {var}: triangle 3H {v['b3_3H']:+.4f}, triangle 3He {v['b3_3He']:+.4f}, tetrahedron 4He {v['b4_4He']:+.4f}")
    (_HERE / "trace_cells_a4.out.md").write_text("\n".join(L) + "\n")
    (_HERE / "trace_cells_a4.out.json").write_text(json.dumps(c, indent=1) + "\n")
    print("\n".join(L))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
