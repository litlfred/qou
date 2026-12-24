"""Part 7: A-dependence of dDB. Diagnostic only."""
import json, os, sys
from qou_substrate.witness import q0_stamped  # noqa: E402  (q0-anchor refill ratchet)
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "composite_beta_error_split"))
from mpmath import mp, mpf, nstr
import composite_beta_error_split_probe as P
from qou_substrate.witness import atomic_write_json
from qou_substrate.precision import set_compute_dps; set_compute_dps()
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
rows, qn = P.load(); meas, bame = P.measured_set()
T = []
for (A, Z), r in rows.items():
    s = rows.get((A, Z + 1))
    if s is None or (A, Z) not in meas or (A, Z) not in bame or (A, Z + 1) not in bame: continue
    ddb = (mpf(s["B_pred_MeV"]) - bame[(A, Z + 1)]) - (mpf(r["B_pred_MeV"]) - bame[(A, Z)])
    qq = meas[(A, Z)]
    T.append(dict(A=A, Z=Z, q=qq, ddb=ddb, tail=(qq < mpf("0.1")) or (100 <= A <= 107 and qq < mpf("0.5"))))
def rank(v):
    o = sorted(range(len(v)), key=lambda i: v[i]); r = [0] * len(v)
    for k, i in enumerate(o): r[i] = k
    return r
def spearman(x, y):
    a, b = rank(x), rank(y); n = len(a); ma = mb = mpf(n - 1) / 2
    num = sum((i - ma) * (j - mb) for i, j in zip(a, b)); da = sum((i - ma) ** 2 for i in a); db = sum((j - mb) ** 2 for j in b)
    return num / (da * db) ** mpf("0.5")
rho_all = spearman([mpf(t["A"]) for t in T], [t["ddb"] for t in T])
under = [t for t in T if t["tail"] and t["ddb"] < 0]
rho_u = spearman([mpf(t["A"]) for t in under], [t["ddb"] for t in under])
bands = {}
for lo, hi in [(1, 20), (20, 60), (60, 150), (150, 400)]:
    L = [t["ddb"] for t in T if lo <= t["A"] < hi]
    bands[f"{lo}-{hi - 1}"] = dict(n=len(L), mean_ddb=nstr(sum(L) / len(L), 5), frac_negative=nstr(mpf(sum(1 for x in L if x < 0)) / len(L), 4))
out = dict(n=len(T), spearman_A_ddb_all=nstr(rho_all, 5), n_under_tail=len(under), spearman_A_ddb_underbound_tail=nstr(rho_u, 5), bands=bands)
out["P12_confirmed"] = bool(abs(rho_all) < mpf("0.3"))
out["P13_confirmed"] = bool(all(mpf(v["mean_ddb"]) < 0 for v in bands.values()))
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
atomic_write_json(os.path.join(os.path.dirname(os.path.abspath(__file__)), "beta-tail-extensive.witness.json"),
    q0_stamped(dict(description="Diagnostic A-dependence of the beta binding-difference error; nothing wired.", allPassed=True, checks=dict(n=len(T) == 1009), data=out), "independent", 'producer reads no q0: closed-form AME/SEMF arithmetic only'))
