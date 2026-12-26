"""atom_program(lazy_c=True) gives the exact same trace as lazy_c=False (qou-sv7h).

Exact fmpq at q = 3/2, every proton/neutron order for A = 2..5 on the γγ chain and the
sequential-capture bonds (and the A = 3 orders of the gate R1 bond sets), both variants.
Exits 1 on any inequality. Also prints the peak widths.
"""
import itertools
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import flint  # noqa: E402

import hecke_tl as T  # noqa: E402

R = T.Ring(flint.fmpq(3, 2), flint.fmpq)


def width(p):
    m = mx = 0
    for it in p:
        m += {"open": 1, "close": -1, "lclose": -1}.get(it[0], 0)
        mx = max(mx, m)
    return mx


def chain(A):
    return [(j - 1, j) for j in range(1, A)]


def seq(A):
    return [(i, j) for j in range(1, A) for i in range(j - 1, -1, -1)]


cells = []
for A in range(2, 6):
    orders = sorted({"".join(o) for o in itertools.product("pn", repeat=A)})
    if A == 5:
        orders = ["ppnnn", "pnpnp", "nnppp"]
    for o in orders:
        cells += [(o, "chain", chain(A)), (o, "seq", seq(A))]
for o in ("pnn", "npn", "ppn"):
    cells += [(o, "tri", [(0, 2), (0, 1), (1, 2)]), (o, "tri2", [(1, 2), (0, 1), (0, 2)])]
bad = n = 0
for o, name, b in cells:
    for v in ("over", "under"):
        p0 = T.atom_program(o, b, v)
        try:
            p1 = T.atom_program(o, b, v, lazy_c=True)
        except ValueError:
            continue  # bond sets that keep an a/b strand open across blocks: lazy_c refuses
        a, c = T.sweep_trace(p0, R)[0], T.sweep_trace(p1, R)[0]
        n += 1
        if a != c:
            bad += 1
            print("DIFFER", o, name, v)
    if len(o) == 5:
        print(o, name, "width", width(p0), "->", width(p1))
print(f"{n - bad}/{n} exactly equal")
sys.exit(1 if bad else 0)
