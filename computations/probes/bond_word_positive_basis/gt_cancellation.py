"""gt_cancellation.py — how much sign cancellation is left in the Gelfand–Tsetlin (seminormal) idempotent
decomposition tau(xK) = sum_T y(lambda_T) <T| xK |T> (bean qou-brng, positive-basis probe).

For the prefix x and for each word in a merge-cap / core-extension checkpoint that passes reading 3 at q0,
prints the positive and negative parts of the GT expansion relative to the total, the number of negative
GT diagonal entries, and the irreducible split sum_lambda y(lambda) chi_lambda(xK), all of whose terms are
>= 0 for a passer (reading 3 at the top level). float64 exploration; ratios agree with the corpus path to
1e-12 on the A = 3 passers. Nothing fitted; AME not read.

Usage: gt_cancellation.py A CHECKPOINT
"""
import sys, json, os
import numpy as np
from qou_substrate.constants import Q_MP
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gt_fast as g

Q0 = float(Q_MP)
A = int(sys.argv[1]); CK = sys.argv[2]
N = 3 * A
E = g.Engine(N, Q0)
x = [(s + 3 * a, i) for a in range(A) for (s, i) in g.V(0) * 3]


def split(word):
    d = E.diags(word)
    terms = np.concatenate([g.y(l, Q0) * d[l] for l in d])
    tot = terms.sum()
    irr = [g.y(l, Q0) * d[l].sum() for l in d]
    return tot, terms[terms > 0].sum() / tot, terms[terms < 0].sum() / tot, int((terms < -1e-14).sum()), len(terms), min(irr) / tot


trx, p, n, k, tn, irrmin = split(x)
print(json.dumps({"word": "x", "pos_over_total": p, "neg_over_total": n, "neg_entries": k, "entries": tn}))
for line in open(CK):
    r = json.loads(line)
    if not r.get("pass_q0"):
        continue
    K = [lt for s in r["gens"] for lt in g.V(s)]
    tot, p, n, k, tn, irrmin = split(x + K)
    print(json.dumps({"word": r["word"], "merges": r.get("merges"), "r": tot / trx, "pos_over_total": round(p, 4),
                      "neg_over_total": round(n, 4), "neg_entries": k, "entries": tn,
                      "min_irreducible_term_over_total": round(irrmin, 6)}), flush=True)
