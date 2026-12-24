#!/usr/bin/env python3
"""T3 of PREREGISTRATION.md: at q = 1, for which cell does a network first lose its positive trace?

S(w) = sum over disjoint-cycle subgraphs of prod_C 3 w^|C| is an integer polynomial in w for each
connected simple cubic graph with A <= 12 (112 graphs); its real roots are isolated by flint. A cell
with ratio r = beta/alpha has w = (r - 1) / (3 (1 + r)), so r = (1 + 3w) / (1 - 3w).
"""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
GAS = HERE.parent / "bond_network_loop_gas"
sys.path.insert(0, str(GAS))
import flint  # noqa: E402
import loop_gas_probe as P  # noqa: E402

flint.ctx.prec = 200
X = flint.fmpz_poly([0, 1])


def graphs():
    src = (GAS / "graphs_q1_12.py").read_text().split("gs = simple_children")[0]
    ns = {"__file__": str(GAS / "graphs_q1_12.py"), "__name__": "gen"}
    exec(src, ns)  # the generator of the 85 graphs with A = 12, without its evaluation loop
    return [g for v in P.cubic_graphs(10).values() for g in v] + ns["simple_children"](ns["multigraphs"](10))


def main():
    rows = []
    for g in graphs():
        s = P.S(P.cycles(g), {v: X for v in g}, 3)
        roots = [z.real for z, _ in s.complex_roots() if z.imag == 0 and z.real < 0]
        w = max(roots, key=lambda z: z.mid()) if roots else None
        rows.append({"A": len(g), "S(w)": [int(c) for c in s.coeffs()],
                     "edges": sorted(sorted(e) for e in g.edges()),
                     "first w": w.str(20) if w is not None else None,
                     "first r": ((1 + 3 * w) / (1 - 3 * w)).str(20) if w is not None else None,
                     "_k": w})
    rows.sort(key=lambda r: -r["_k"].mid() if r["_k"] is not None else flint.arb(9))
    assert rows[0]["_k"] > rows[1]["_k"]
    for r in rows:
        del r["_k"]
    print(len(rows), "graphs;", sum(r["first w"] is not None for r in rows), "with a negative root")
    for r in rows[:4]:
        print(r["A"], r["first w"], r["first r"], r["edges"])
    (HERE / "cell_ratio.out.json").write_text("[\n" + ",\n".join(json.dumps(r) for r in rows) + "\n]\n")


if __name__ == "__main__":
    main()
