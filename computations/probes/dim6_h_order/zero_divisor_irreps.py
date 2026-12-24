#!/usr/bin/env python3
"""Why the 32 zero-divisor pairs vanish exactly: evaluate each departure D(w) in the
three irreducible representations of H_3 (trivial T->q, sign T->-1/q, 2-dim) at two
rational q values, exact Fractions (bean qou-ase8)."""
import importlib.util, itertools, json, os
from fractions import Fraction as F
here = os.path.dirname(os.path.abspath(__file__))
s = importlib.util.spec_from_file_location("hp", os.path.join(here, "h_order_probe.py"))
m = importlib.util.module_from_spec(s); s.loader.exec_module(m)

def mm(A, B): return [[sum(A[i][k]*B[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
def ma(A, B, c=1): return [[A[i][j]+c*B[i][j] for j in range(2)] for i in range(2)]
I2 = [[F(1), F(0)], [F(0), F(1)]]

def two_dim(q):
    h = q - 1/q
    T0 = [[q, F(0)], [F(0), -1/q]]
    for num in range(-400, 401):
        for den in range(1, 61):
            a = F(num, den)
            T1 = [[a, F(1)], [a*(h-a)+1, h-a]]
            if mm(mm(T0, T1), T0) == mm(mm(T1, T0), T1) and T1 != T0:
                return [T0, T1]
    raise RuntimeError("no rational 2-dim rep found")

def evaluate(d, q):
    h = q - 1/q
    reps = {"trivial": [q, q], "sign": [-1/q, -1/q]}
    out = {}
    for name, (t0, t1) in reps.items():
        tot = F(0)
        for p, c in d.items():
            val = sum(F(a)*h**k[0] for k, a in c.items())
            g = F(1)
            for i in m.reduced_word(p): g *= (t0, t1)[i]
            tot += val*g
        out[name] = tot
    Ts = two_dim(q)
    M = [[F(0)]*2 for _ in range(2)]
    for p, c in d.items():
        val = sum(F(a)*h**k[0] for k, a in c.items())
        g = I2
        for i in m.reduced_word(p): g = mm(g, Ts[i])
        M = ma(M, [[val*g[i][j] for j in range(2)] for i in range(2)])
    det = M[0][0]*M[1][1]-M[0][1]*M[1][0]
    out["2dim_rank"] = 0 if all(x == 0 for r in M for x in r) else (2 if det != 0 else 1)
    return out

letters = [(0, 1), (0, -1), (1, 1), (1, -1)]
reps = {}
for L in range(1, 5):
    for w in itertools.product(letters, repeat=L):
        if any(a[0] == b[0] and a[1] == -b[1] for a, b in zip(w, w[1:])): continue
        e, sec = m.lin(3, [(m.ONE, list(w))]); d = m.departure(e, sec, +1); v = m.hval(d)
        if v is None: continue
        key = json.dumps(sorted((str(p), sorted(c.items())) for p, c in m.leading(d, v).items()))
        reps.setdefault(key, (w, v, d))
R = list(reps.values())
profiles = {}
for w, v, d in R:
    prof = []
    for q in (F(2), F(3)):
        ev = evaluate(d, q)
        prof.append((ev["trivial"] == 0, ev["sign"] == 0, ev["2dim_rank"]))
    profiles[w] = prof
pairs = []
for (w1, v1, d1), (w2, v2, d2) in itertools.product(R, repeat=2):
    if not m.gmul(m.leading(d1, v1), m.leading(d2, v2)):
        pairs.append({"x": w1, "y": w2, "x_profile(triv0,sign0,rank2)": profiles[w1], "y_profile": profiles[w2],
                      "full_product_zero": m.hval(m.emul(d1, d2)) is None})
summary = {}
for p in pairs:
    k = json.dumps([p["x_profile(triv0,sign0,rank2)"][0], p["y_profile"][0]])
    summary[k] = summary.get(k, 0) + 1
out = {"pairs": len(pairs), "profile_pattern_counts(q=2)": summary, "pairs_detail": pairs}
json.dump(out, open(os.path.join(here, "zero_divisor_irreps_results.json"), "w"), indent=1, default=str)
print(json.dumps({k: out[k] for k in ("pairs", "profile_pattern_counts(q=2)")}, indent=1))
