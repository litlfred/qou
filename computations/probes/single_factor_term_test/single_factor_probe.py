#!/usr/bin/env python3
"""Single-missing-scaling-factor test per binding term, against a decoy null (thread "Trace origin of each binding term").
Scope (a): diagnostic only; nothing is wired. Terms (production B_pred = edge/2 + face + tet + hinge - Coulomb + shell) are read from
probes/binding_error_budget/rows_cache.json (mpmath strings). For each term T the model is B(f) = B_pred + (f-1)*T, one global f.
Scores: median relative binding error, median |dB error| over same-A (Z -> Z+1) pairs (the differential that feeds Q_beta).
Decoy: T shuffled among nuclides of equal A (keeps the A trend, destroys the Z/N structure); seeded; the best-f gain of the real term
is compared with the decoy gains (percentile). The best f is a fit location, reported as a needed factor, not a result."""
import json, random, sys
from pathlib import Path
from mpmath import mp, mpf
from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
HERE = Path(__file__).resolve().parent
rows = json.loads((HERE.parents[0] / "binding_error_budget" / "rows_cache.json").read_text())["rows"]
F = mpf
data = []
for r in rows:
    A = r["Z"] + r["N"]
    t = {"edge": F(r["edge_unc"]) / 2, "face": F(r["face"]), "tet": F(r["tet"]), "hinge": F(r["hinge"]),
         "coulomb": -F(r["Cc"]), "shell": F(r["shell"])}
    data.append((r["Z"], r["N"], A, F(r["Bwit"]), F(r["Bame"]), t))
idx = {(z, n): i for i, (z, n, *_r) in enumerate(data)}
pairs = [(idx[(z, n)], idx[(z + 1, n - 1)]) for (z, n, *_r) in data if (z + 1, n - 1) in idx and n >= 1]
GRID = [mpf(i) / 40 for i in range(20, 61)]  # 0.5 .. 1.5, step 0.025
med = lambda v: sorted(v)[len(v) // 2]

def scores(term):
    out = []
    for f in GRID:
        d = f - 1
        err = [abs(b + d * term[i] - a) / a for i, (_z, _n, _A, b, a, _t) in enumerate(data)]
        dbe = [abs((data[j][3] + d * term[j] - data[i][3] - d * term[i]) - (data[j][4] - data[i][4])) for i, j in pairs]
        out.append((f, med(err), med(dbe)))
    return out

def best(sc, k):
    return min(sc, key=lambda x: x[k])

base = scores([mpf(0)] * len(data))[20]  # f=1 row
b1, q1 = base[1], base[2]
res = {"baseline": {"bind_median_pct": mp.nstr(b1 * 100, 6), "dB_median_MeV": mp.nstr(q1, 6), "rows": len(data), "pairs": len(pairs)}, "terms": {}}
random.seed(20261206)
byA = {}
for i, (_z, _n, A, *_r) in enumerate(data):
    byA.setdefault(A, []).append(i)
NDEC = 40
for name in ("edge", "face", "tet", "hinge", "coulomb", "shell"):
    real = [d[5][name] for d in data]
    sc = scores(real)
    bf_b, bf_q = best(sc, 1), best(sc, 2)
    gains_b, gains_q = [], []
    for _ in range(NDEC):
        t = list(real)
        for A, ids in byA.items():
            vals = [real[i] for i in ids]
            random.shuffle(vals)
            for i, v in zip(ids, vals):
                t[i] = v
        s2 = scores(t)
        gains_b.append(b1 - best(s2, 1)[1]); gains_q.append(q1 - best(s2, 2)[2])
    gb, gq = b1 - bf_b[1], q1 - bf_q[2]
    res["terms"][name] = {
        "best_f_binding": mp.nstr(bf_b[0], 4), "bind_median_pct_at_best": mp.nstr(bf_b[1] * 100, 6),
        "bind_gain_pct_pts": mp.nstr(gb * 100, 5),
        "decoy_pct_binding": sum(1 for g in gains_b if g <= gb) * 100 / NDEC,
        "best_f_dB": mp.nstr(bf_q[0], 4), "dB_median_at_best_MeV": mp.nstr(bf_q[2], 6),
        "dB_gain_MeV": mp.nstr(gq, 5), "decoy_pct_dB": sum(1 for g in gains_q if g <= gq) * 100 / NDEC,
        "f_at_grid_edge": bf_b[0] in (GRID[0], GRID[-1]) or bf_q[0] in (GRID[0], GRID[-1]),
    }
    print(name, res["terms"][name], flush=True)
(HERE / "result.json").write_text(json.dumps(res, indent=1, default=_mpf_strict_json_default))
