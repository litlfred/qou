"""Exact compressions of the joining crossing between Hecke slot projectors in H_6(q), q = 2."""
import json
from base import *
e3, e21, _ = blocks()
slots = {"(3)": e3, "(2,1)": e21}
T3 = lambda x: rmul(x, 2)
res = {"q": "2"}
for na, a in slots.items():
    for nb, b in slots.items():
        x = tensor(a, b)
        c = mul(T3(x), x, 6)
        res[f"C[{na},{nb}]_terms"] = len(c)
        y = tensor(b, a)
        xx = mul(T3(x), y, 6)
        res[f"X[{na},{nb}]_terms"] = len(xx)
print(json.dumps(res, indent=1)); json.dump(res, open("h2_selection_results.json", "w"), indent=1)
