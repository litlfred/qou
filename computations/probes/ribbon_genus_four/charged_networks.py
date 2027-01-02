"""Connected sets of eight curves from a part of the 20 arrows: full exchange, and -1 for each meeting positive. Exact."""
import os, sys
from itertools import combinations
from collections import Counter
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from networks import I, lab, n, det, positive_det
V, k3 = {0, 1}, lambda a: (a[0] in (0, 1)) != (a[1] in (0, 1))
parts = {"between V and W": [i for i in range(n) if k3(lab[i])],
         "electric charge (all but inside W)": [i for i in range(n) if k3(lab[i]) or set(lab[i]) == V]}
for name, P in parts.items():
    con = full = 0; kinds = Counter(); loops = Counter()
    for s in combinations(P, 8):
        seen, todo = {s[0]}, [s[0]]
        while todo:
            x = todo.pop()
            for y in s:
                if y not in seen and I[x][y]: seen.add(y); todo.append(y)
        if len(seen) < 8: continue
        con += 1
        if abs(det([[I[a][b] for b in s] for a in s])) != 1: continue
        full += 1
        e = sum(1 for a, b in combinations(s, 2) if I[a][b]); loops[e-7] += 1
        d = positive_det([[2 if a == b else -abs(I[a][b]) for b in s] for a in s])
        if d: kinds[({9: "A8", 1: "E8"}.get(d, d), "meetings", e)] += 1
    print(name, len(P), "| connected", con, "| full exchange", full, "by extra loops", dict(loops), "| least action", dict(kinds))
