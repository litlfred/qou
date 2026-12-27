"""Coulomb/shell correlation check of PREREGISTRATION-coulomb-shell.md (Spearman, exact rationals ranked)."""
import json, os
from fractions import Fraction as Fr
H = os.path.dirname(os.path.abspath(__file__))
c = json.load(open(os.path.join(H, "..", "binding_error_budget", "rows_cache.json")))
def ranks(v):
    o = sorted(range(len(v)), key=lambda i: v[i]); r = [0.0] * len(v); i = 0
    while i < len(o):
        j = i
        while j + 1 < len(o) and v[o[j + 1]] == v[o[i]]: j += 1
        for k in range(i, j + 1): r[o[k]] = (i + j) / 2
        i = j + 1
    return r
def spearman(x, y):
    rx, ry = ranks(x), ranks(y); n = len(x); mx, my = sum(rx) / n, sum(ry) / n
    cov = sum((a - mx) * (b - my) for a, b in zip(rx, ry)); vx = sum((a - mx) ** 2 for a in rx); vy = sum((b - my) ** 2 for b in ry)
    return cov / (vx * vy) ** 0.5
D = []
for r in c["rows"]:
    Z, N = r["Z"], r["N"]; A = Z + N; nq = min(Z // 2, N // 2)
    if A < 21 or nq == 0: continue
    e, f, t, h, C, sh, B = (Fr(r[k]) for k in ("edge_unc", "face", "tet", "hinge", "Cc", "shell", "Bame"))
    R = B - (e / 2 + f + t + h - C + sh)
    D.append((A, R / nq, C / A, sh / A))
out = {"all": {x: spearman([d[1] for d in D], [d[i] for d in D]) for x, i in (("A", 0), ("coulomb", 2), ("shell", 3))}, "bands": {}}
for lo, hi in [(21, 40), (41, 60), (61, 100), (101, 150), (151, 300)]:
    s = [d for d in D if lo <= d[0] <= hi]
    out["bands"][f"{lo}-{hi}"] = {"n": len(s), "rho_coulomb": spearman([d[1] for d in s], [d[2] for d in s]), "rho_shell": spearman([d[1] for d in s], [d[3] for d in s])}
from qou_substrate.constants import q_at as _q_at_stamp
out["q0Anchor"] = "proton"
out["q0Value"] = str(_q_at_stamp(50))
def _str_f64(o):
    if isinstance(o, bool): return o
    if isinstance(o, float): return str(o)
    if isinstance(o, dict): return {k: _str_f64(v) for k, v in o.items()}
    if isinstance(o, list): return [_str_f64(v) for v in o]
    return o
json.dump(_str_f64(out), open(os.path.join(H, "coulomb-shell-check.witness.json"), "w"), indent=1)
print(json.dumps(out, indent=1))
