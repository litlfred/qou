"""Exact check: every photon-pair-chain bond matrix satisfies (B - 1)(B + q^2)(B + q^-2) = 0 over Q at q0.

So B^m = P_1 + (-q^2)^m P_+ + (-q^-2)^m P_- (Lagrange projectors): the m direction of the q-ILP is the
hyperbolic twin of the strand's elliptic form CO[k] = U (1, cos k theta, sin k theta). Exact fmpq
arithmetic, no floats. Mathematics only; model units. Writes q_ilp_bond_minpoly.witness.json.
"""
from __future__ import annotations
import json, sys
from pathlib import Path
from qou_substrate.witness import q0_stamped  # noqa: E402
_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE.parent)); sys.path.insert(0, str(_HERE))
import photon_pair_chain_hadic_probe as B  # noqa: E402
import q_ilp_box_fast as F  # noqa: E402
from flint import fmpq, fmpq_mat  # noqa: E402


def main() -> int:
    Q = B.Q0
    N, D = int(Q.p), int(Q.q)
    rows = []
    for li in range(5):
        for i in (0, 1):
            w = B.bondw(i)
            M = fmpq_mat(F.word_matrix(9, li, w, N, D)) / fmpq(N * D) ** len(w)
            n = M.nrows()
            I = fmpq_mat(n, n, [1 if a == b else 0 for a in range(n) for b in range(n)])
            P = (M - I) * (M + Q ** 2 * I) * (M + Q ** -2 * I)
            zero = all(P[a, b] == 0 for a in range(n) for b in range(n))
            rows.append({"block": li, "bond": i, "dim": n, "minpoly_vanishes": zero})
            assert zero
    out = {"q0": str(Q), "polynomial": "(B - 1)(B + q^2)(B + q^-2)", "rows": rows}
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = q0_stamped(out, "proton")
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="python-flint", q0_anchor="proton")
    txt = json.dumps(_payload, indent=1)
    print(txt)
    (_HERE / "q_ilp_bond_minpoly.witness.json").write_text(txt + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
