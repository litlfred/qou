#!/usr/bin/env python3
"""Search B_3 words (length <= 4) for pairs whose departure leading symbols
multiply to zero in Z[S_3]: the products where the connected order exceeds
the sum of the factor orders (bean qou-ase8). Exact arithmetic."""
import importlib.util, itertools, json, os
here = os.path.dirname(os.path.abspath(__file__))
s = importlib.util.spec_from_file_location("hp", os.path.join(here, "h_order_probe.py"))
m = importlib.util.module_from_spec(s); s.loader.exec_module(m)
n = 3
letters = [(0, 1), (0, -1), (1, 1), (1, -1)]
info = {}
for L in range(1, 5):
    for w in itertools.product(letters, repeat=L):
        if any(a[0] == b[0] and a[1] == -b[1] for a, b in zip(w, w[1:])):
            continue  # free reduction
        e, sec = m.lin(n, [(m.ONE, list(w))])
        d = m.departure(e, sec, +1)
        v = m.hval(d)
        if v is None:
            continue
        key = json.dumps(sorted((str(p), sorted(c.items())) for p, c in m.leading(d, v).items()))
        info.setdefault(key, (w, v, d))
reps = list(info.values())
hits = []
for (w1, v1, d1), (w2, v2, d2) in itertools.product(reps, repeat=2):
    Lp = m.gmul(m.leading(d1, v1), m.leading(d2, v2))
    if not Lp:
        C = m.emul(d1, d2)
        cv = m.hval(C)
        hits.append({"x": w1, "y": w2, "ord_x": v1, "ord_y": v2,
                     "connected_ord": "inf" if cv is None else cv})
import collections
hist = collections.Counter(str(h["connected_ord"]) for h in hits)
out = {"distinct_leading_symbols": len(reps), "zero_divisor_pairs": len(hits), "connected_ord_histogram": dict(hist),
       "examples": hits[:12]}
json.dump(out, open(os.path.join(here, "zero_divisor_results.json"), "w"), indent=1, default=str)
print(json.dumps(out, indent=1, default=str))
