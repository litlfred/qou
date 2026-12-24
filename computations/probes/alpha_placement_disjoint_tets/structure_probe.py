#!/usr/bin/env python3
import sys, json
from placement_rules import *
rows = {}
for name, f in (("P0", order_P0), ("P1", order_P1), ("G1", order_G1), ("G2", order_G2)):
    rows[name] = {}
    for A in range(4, 41, 4):
        pts = f(A); rows[name][A] = {"edges": edges(pts), "tets": len(tets_in(pts)), "disjoint": max_disjoint(pts)}
print("A   " + "  ".join(f"{n}:E/T/disj" for n in rows))
for A in range(4, 41, 4):
    print(f"{A:2d}  " + "  ".join(f"{rows[n][A]['edges']:3d}/{rows[n][A]['tets']:2d}/{rows[n][A]['disjoint']:d} " for n in rows) + f"  need {A//4}")
print("4He identical across rules:", len({tuple(sorted(f(4))) for f in (order_P0, order_P1, order_G1, order_G2)}) == 1)
json.dump(rows, open("structure.json", "w"), indent=1)
