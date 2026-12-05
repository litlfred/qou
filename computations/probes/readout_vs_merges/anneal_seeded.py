"""anneal_seeded.py — annealing over bond words for large -ln r or large -ln r - merges (exploration; adapted from
bond_word_positive_basis/anneal_search.py, PR 11703). Env START = starting word (JSON list), T0 = start temperature;
6th arg "excess" maximises bits - merges instead of bits.

Simulated annealing over bond words K on x K (x = V(0)^3 per nucleon). Objective: -ln r / ln 2 for words
that pass reading 3 at q0 with merges <= MMAX and bond every junction; otherwise a penalty from the most
negative level character. float64 GT engine (gt_fast); every reported hit is re-checked by
recheck_hits.py with the corpus mpmath path. Purpose: test whether a uniform bound "binding <= f(merges)"
can hold over all word lengths. Ratio not used to select physics (ruling B). Nothing fitted; AME not read.

Usage: anneal_search.py A MMAX LMAX STEPS SEED
"""
import sys, math, random, json, os
import numpy as np
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gt_fast as g

from qou_substrate.constants import Q as Q0  # proton-pinned q0, derived (no typed digits); float64 engine by design
A, MMAX, LMAX, STEPS, SEED = (int(v) for v in sys.argv[1:6])
EXCESS = len(sys.argv) > 6 and sys.argv[6] == "excess"  # objective: bits - merges
N = 3 * A
E = g.Engine(N, Q0)
x = [(s + 3 * a, i) for a in range(A) for (s, i) in g.V(0) * 3]
PX = {lam: R.word(x) for lam, R in E.irr.items()}
VM = {lam: [R.inv[s + 1] @ R.gen[s] for s in range(N - 2)] for lam, R in E.irr.items()}
trx = E.trace({l: np.diag(M) for l, M in PX.items()})
JUN = [{3 * j - 2, 3 * j - 1} for j in range(1, A)]
rng = random.Random(SEED)


def score(w):
    if not all(J & set(w) for J in JUN):
        return -50, None, None
    m = N - g.n_cycles(g.perm([lt for s in w for lt in g.V(s)], N))
    d = {}
    for l, M in PX.items():
        X = M
        for s in w:
            X = VM[l][s] @ X
        d[l] = np.diag(X)
    worst = E.level_min(d)
    r = E.trace(d) / trx
    pen = max(0, m - MMAX)
    if worst >= -1e-10 and pen == 0 and r > 0:
        return -math.log(r) / math.log(2) - (m if EXCESS else 0), r, m
    return -10 - 20 * pen + 50 * min(worst, 0), None, m


w = json.loads(os.environ['START']) if os.environ.get('START') else [rng.randrange(N - 2) for _ in range(max(2, A))]
cur = score(w)
best = (cur[0], list(w), cur)
T0 = float(os.environ.get('T0', '1.0'))
for it in range(STEPS):
    T = T0 * (1 - it / STEPS) + 0.02
    w2 = list(w)
    mv = rng.random()
    if mv < 0.33 and len(w2) < LMAX:
        w2.insert(rng.randrange(len(w2) + 1), rng.randrange(N - 2))
    elif mv < 0.55 and len(w2) > 1:
        del w2[rng.randrange(len(w2))]
    else:
        w2[rng.randrange(len(w2))] = rng.randrange(N - 2)
    s2 = score(w2)
    if s2[0] >= cur[0] or rng.random() < math.exp((s2[0] - cur[0]) / T):
        w, cur = w2, s2
        if cur[1] is not None and cur[0] > best[0]:
            best = (cur[0], list(w), cur)
print(json.dumps({"A": A, "MMAX": MMAX, "LMAX": LMAX, "seed": SEED, "best_objective": best[0], "excess_mode": EXCESS,
                  "word": best[1], "merges": best[2][2], "r": best[2][1]}), flush=True)
