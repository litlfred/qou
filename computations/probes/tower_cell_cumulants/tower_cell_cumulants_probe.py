"""
tower_cell_cumulants_probe.py — three- and four-nucleon cell terms of the braid tower (Möbius expansion).

Preregistered in PREREGISTRATION.md (same directory) before the first run. Exploration only.
The tower is the production pair term V0 of `pair_term_connected_probe.towers`, on the word [p..p n..n].
"""
from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import sys
from itertools import combinations
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent.parent))
sys.path.insert(0, str(HERE.parent / "pair_term_connected"))

import mpmath as mp

import binding_block_multiplicative as bbm
from _precision import set_compute_dps, fmt
from _li_2_q_util import load_q_50dps, li_2_q
from witness_base import WitnessBuilder
from mass_at_3A_proper import E_0_CALIBRATION_MEV
from pair_term_connected_probe import towers, units

set_compute_dps(85)

# AME2020 cell terms for A <= 4 as listed in computations/cell_expansion/literal_cells_a4.out.md (comparison only)
DATA_CELLS = {"pn": mp.mpf("2.2246"), "pp": mp.mpf(0), "nn": mp.mpf(0),
              "pnn": mp.mpf("4.0327"), "ppn": mp.mpf("3.2689"), "ppnn": mp.mpf("4.7943")}


def main() -> int:
    q, q_inv, z = load_q_50dps()
    f = bbm.load_block_unit_factors(q)
    E0 = mp.mpf(str(E_0_CALIBRATION_MEV))
    signs = {"script_sign": lambda x: li_2_q(mp.fabs(x), q, q_inv),
             "paper_sign": lambda x: -li_2_q(-mp.fabs(x), q, q_inv)}
    wb = WitnessBuilder("tower-cell-cumulants-probe")
    wb.set_description("Moebius cell terms of the braid-tower binding over nucleon subsets, A <= 4, both signs; "
                       "preregistered, exploration only.")
    wb.add_parameter("q0", fmt(q))
    res, worst = {}, mp.mpf(0)
    for sname, g in signs.items():
        cacheB: dict = {}

        def B(Z, N):
            if Z + N <= 1:
                return mp.mpf(0)
            if (Z, N) not in cacheB:
                cacheB[(Z, N)] = E0 * (towers(units(Z, N, f, True), g, z)["V0"]
                                       - towers(units(Z, N, f, False), g, z)["V0"])
            return cacheB[(Z, N)]

        nuclei = {"pn": "pn", "pp": "pp", "nn": "nn", "ppn": "ppn", "pnn": "pnn", "ppnn": "ppnn"}
        cells = {}
        for name, word in nuclei.items():
            S = list(range(len(word)))
            phi = mp.mpf(0)
            for r in range(len(S) + 1):
                for T in combinations(S, r):
                    zt = sum(1 for i in T if word[i] == "p")
                    phi += (-1) ** (len(S) - r) * B(zt, r - zt)
            cells[name] = phi
        # exactness: B(ppnn) = sum of cell terms over all subsets of {p,p,n,n}
        w = "ppnn"
        tot = mp.mpf(0)
        for r in range(2, 5):
            for T in combinations(range(4), r):
                key = "".join(sorted((w[i] for i in T), key=lambda c: c != "p"))
                tot += cells[key]
        resid = abs(tot - B(2, 2))
        worst = max(worst, resid)
        res[sname] = {k: {"tower_MeV": fmt(v), "data_MeV": fmt(DATA_CELLS[k])} for k, v in cells.items()}
        res[sname]["B_4He_MeV"] = fmt(B(2, 2))
        print(f"\n== {sname}   B(4He) tower = {mp.nstr(B(2, 2), 6)} MeV")
        for k, v in cells.items():
            print(f"  {k:<5} tower {mp.nstr(v, 7):>10}   data {mp.nstr(DATA_CELLS[k], 6):>8}")
        res[sname]["exactness_residual"] = fmt(resid)
    wb.add_data("cells", res)
    wb.add_assertion("P1: Moebius expansion exact (residual < 1e-40)", computed=int(worst < mp.mpf("1e-40")),
                     expected=1, tolerance=0, source="PREREGISTRATION.md prediction 1")
    p2 = all(abs(mp.mpf(res[s][k]["tower_MeV"])) > mp.mpf("0.1") for s in signs for k in ("ppn", "pnn", "ppnn"))
    wb.add_assertion("P2: tower three- and four-nucleon cells exceed 0.1 MeV in both signs", computed=int(p2),
                     expected=1, tolerance=0, source="PREREGISTRATION.md prediction 2")
    p3 = mp.mpf(res["paper_sign"]["ppnn"]["tower_MeV"]) > 0
    wb.add_assertion("P3: paper-sign ppnn cell is positive like the data", computed=int(p3), expected=1,
                     tolerance=0, source="PREREGISTRATION.md prediction 3")
    wb.save()
    return 0


if __name__ == "__main__":
    sys.exit(main())
