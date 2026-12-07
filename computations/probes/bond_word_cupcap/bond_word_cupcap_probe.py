#!/usr/bin/env python3
"""Before/after binding table: the bond word V(s)^3 against the cup-cap e = q - sigma.

Owner card 2026-12-07 (option D): the bond word between two nucleons is the
Temperley-Lieb cup-cap e = q - sigma, replacing V^3. This probe changes ONLY the
bond word in the light-nuclei T3 evaluator (crates/qou-gg-eval/src/light_nuclei_t3.rs,
mirrored here): same nucleon cells (bare V^3 cell "v", typed blocks "p"/"n"), same
transport (over/under), same routes, same Convention-D two-row Markov trace on
3A strands, same E0 values read from gg-hadron-datum-table.witness.json. No fitting.

The cup-cap bond on nucleons (i, j) transports strand 3i+2 to 3j-1 exactly as the
V^3 bond does, applies e at generator 3j-1 (the strand pair across the boundary),
and transports back. Exploratory probe; no production rewire.

Arithmetic: python-flint arb at 340 bits (~100 dps), two-row seminormal matrices.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

import flint
from flint import arb, arb_mat

flint.ctx.prec = 340
HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
W = json.loads((REPO / "computations" / "gg-hadron-datum-table.witness.json").read_text())["data"]
Q0S = W["q0_summary"]
q = arb(Q0S["q0"])
h = q - 1 / q
E0T = arb(Q0S["e0_tower_mev"])
E00 = arb(Q0S["e0_order_zero_mev"])
AME = {"2H": "2.224566229", "3H": "8.481796284", "3He": "7.718041308", "4He": "28.295662378"}


class TwoRow:
    """Two-row (Convention D) seminormal representation of H_n(q), with Markov weights."""

    def __init__(self, n: int):
        self.n = n
        self.blocks = []
        two = q + 1 / q
        for r in range(n // 2 + 1):
            syts = []

            def rec(pos, c0, c1, cur):
                if pos == n:
                    syts.append(tuple(cur))
                    return
                if c0 < n - r:
                    rec(pos + 1, c0 + 1, c1, cur + [0])
                if c1 < r and c1 < c0:
                    rec(pos + 1, c0, c1 + 1, cur + [1])

            rec(0, 0, 0, [])
            idx = {s: i for i, s in enumerate(syts)}
            cts = []
            for s in syts:
                c0 = c1 = 0
                ct = []
                for row in s:
                    if row == 0:
                        ct.append(c0); c0 += 1
                    else:
                        ct.append(c1 - 1); c1 += 1
                cts.append(ct)
            dim = len(syts)
            gens = []
            for g in range(n - 1):
                m = arb_mat(dim, dim)
                for i in range(dim):
                    d = cts[i][g + 1] - cts[i][g]
                    if d == 1:
                        m[i, i] = q
                    elif d == -1:
                        m[i, i] = -1 / q
                    else:
                        m[i, i] = h / (1 - q ** (-2 * d))
                        sw = list(syts[i]); sw[g], sw[g + 1] = sw[g + 1], sw[g]
                        j = idx[tuple(sw)]
                        qd = (q ** abs(d) - q ** (-abs(d))) / h
                        m[i, j] = (1 - 1 / (qd * qd)).sqrt()
                gens.append(m)
            mq = n - 2 * r + 1
            weight = ((q ** mq - q ** (-mq)) / h) / two ** n
            self.blocks.append((dim, gens, weight))

    def trace(self, word):
        tot = arb(0)
        for dim, gens, weight in self.blocks:
            one = arb_mat(dim, dim)
            for i in range(dim):
                one[i, i] = 1
            acc = one
            for kind, g in word:
                s = gens[g]
                if kind == "S":
                    L = s
                elif kind == "I":
                    L = s - h * one
                elif kind == "A":
                    L = s - (h / 2) * one
                elif kind == "E":  # cup-cap e = q - sigma
                    L = q * one - s
                else:
                    raise ValueError(kind)
                acc = acc * L
            tot += weight * sum((acc[i, i] for i in range(dim)), arb(0))
        return tot


def v3_at(s):
    return [("S", s), ("I", s + 1)] * 3


def proton(k):
    return v3_at(k) + [("S", k), ("A", k), ("A", k + 1), ("S", k), ("S", k)]


def neutron(k):
    return v3_at(k) + [("A", k), ("A", k), ("I", k + 1), ("S", k), ("S", k)]


def pair_bond(i, j, variant, bond):
    over = variant in ("over", "-")
    gs = list(range(3 * i + 2, 3 * j - 1))
    there = [("S" if over else "I", g) for g in gs]
    back = [("I" if over else "S", g) for g in reversed(gs)]
    core = v3_at(3 * j - 1) if bond == "V3" else [("E", 3 * j - 1)]
    return there + core + back


def atom_word(order, bonds, variant, bond):
    after = [[] for _ in order]
    jmax = 0
    for i, j in bonds:
        jmax = max(jmax, j)
        after[jmax] += pair_bond(i, j, variant, bond)
    word = []
    for k, ch in enumerate(order):
        word += {"v": v3_at, "p": proton, "n": neutron}[ch](3 * k)
        word += after[k]
    return word


K3 = [(0, 1), (1, 2), (0, 2)]
CH3 = [(0, 1), (1, 2)]
K4 = {"D+D pairing a": [(0, 2), (1, 3), (0, 1), (2, 3), (1, 2), (0, 3)]}  # route order as in light_nuclei_t3.rs
CH4 = [(0, 1), (1, 2), (2, 3)]
CASES = [
    ("2H", "vv", "K2", [(0, 1)], ["-"]),
    ("2H", "pn", "K2", [(0, 1)], ["-"]),
    ("3H", "vvv", "K3 all pairs", K3, ["over", "under"]),
    ("3H", "vvv", "chain", CH3, ["-"]),
    ("3H", "pnn", "K3 all pairs", K3, ["over", "under"]),
    ("3He", "ppn", "K3 all pairs", K3, ["over", "under"]),
    ("3H", "pnn", "chain", CH3, ["-"]),
    ("3He", "ppn", "chain", CH3, ["-"]),
    ("4He", "vvvv", "K4 (D+D pairing a)", K4["D+D pairing a"], ["over", "under"]),
    ("4He", "vvvv", "chain", CH4, ["-"]),
    ("4He", "ppnn", "K4 (D+D pairing a)", K4["D+D pairing a"], ["over", "under"]),
    ("4He", "ppnn", "chain", CH4, ["-"]),
]


def fmt(x, n=8):
    return x.str(n, radius=False)


def main():
    reps = {}
    rows = []
    two = q + 1 / q
    for nuc, order, route, bonds, variants in CASES:
        n = 3 * len(order)
        rep = reps.setdefault(n, TwoRow(n))
        free = rep.trace(atom_word(order, [], "-", "V3"))
        for var in variants:
            row = {"nuclide": nuc, "cell": order, "route": route, "transport": var,
                   "n_bonds": len(bonds), "AME_MeV": AME[nuc]}
            for bond in ("V3", "e"):
                tb = rep.trace(atom_word(order, bonds, var, bond))
                r = tb / free
                row[f"ratio_{bond}"] = fmt(r, 20)
                if r > 0:
                    lnr = r.log()
                    row[f"B_{bond}_tower_MeV"] = fmt(-E0T * lnr, 10)
                    row[f"B_{bond}_order0_MeV"] = fmt(-E00 * lnr, 10)
                    row[f"L_{bond}_per_bond_over_ln2q"] = fmt(-lnr / len(bonds) / two.log(), 12)
                else:
                    row[f"B_{bond}_tower_MeV"] = None
            rows.append(row)
            print(nuc, order, route, var, len(bonds),
                  "V3:", row["ratio_V3"][:12], row["B_V3_tower_MeV"],
                  "| e:", row["ratio_e"][:12], row["B_e_tower_MeV"],
                  "L/ln[2]:", row.get("L_e_per_bond_over_ln2q"), "| AME", AME[nuc], flush=True)
    out = {"q0": Q0S["q0"], "ln_two_q": fmt(two.log(), 30),
           "E0_tower_MeV": Q0S["e0_tower_mev"], "E0_order0_MeV": Q0S["e0_order_zero_mev"],
           "rows": rows}
    (HERE / "bond_word_cupcap.out.json").write_text(json.dumps(out, indent=1) + "\n")
    return 0


if __name__ == "__main__":
    sys.exit(main())
