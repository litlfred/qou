"""Diagnostic: what drives the mean-error tail of the composite beta- Q. See PREREGISTRATION.md."""
import json, os, sys
from qou_substrate.witness import q0_stamped  # noqa: E402  (q0-anchor refill ratchet)
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "composite_beta_error_split"))
from mpmath import mp, mpf, nstr, sqrt
import composite_beta_error_split_probe as P
from qou_substrate.witness import atomic_write_json
from qou_substrate.precision import set_compute_dps; set_compute_dps()
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
rows, qn_model = P.load(); meas, bame = P.measured_set()
dqn = qn_model - P.QN_EXP
T = []
for (A, Z), r in rows.items():
    s = rows.get((A, Z + 1))
    if s is None or (A, Z) not in meas or (A, Z) not in bame or (A, Z + 1) not in bame: continue
    ddb = (mpf(s["B_pred_MeV"]) - bame[(A, Z + 1)]) - (mpf(r["B_pred_MeV"]) - bame[(A, Z)])
    q = meas[(A, Z)]
    T.append(dict(A=A, Z=Z, q=q, ddb=ddb, rel=abs(dqn + ddb) / q))
n = len(T); tot = sum(t["rel"] for t in T)
S = sorted(T, key=lambda t: -t["rel"]); k = n // 20
tail, rest = S[:k], S[k:]
rms = lambda L: sqrt(sum(t["ddb"] ** 2 for t in L) / len(L))
med = P.median
bins = [(0, "0.1"), ("0.1", "0.5"), ("0.5", 2), (2, 5), (5, 10 ** 4)]
bo = []
for lo, hi in bins:
    L = [t for t in T if mpf(lo) <= t["q"] < mpf(hi)]
    if L: bo.append(dict(lo=str(lo), hi=str(hi), n=len(L), mean=nstr(sum(t["rel"] for t in L) / len(L), 6), median=nstr(med([t["rel"] for t in L]), 6), rms_ddb=nstr(rms(L), 5)))
big = [t for t in T if t["q"] >= mpf("0.5")]
bandres = {}
for lo, hi in [(20, 60), (60, 150)]:
    L = [t for t in T if lo <= t["A"] < hi]; Lb = [t for t in L if t["q"] >= mpf("0.5")]
    bandres[f"{lo}-{hi}"] = dict(n=len(L), mean=nstr(sum(t["rel"] for t in L) / len(L), 6), mean_q_ge_0p5=nstr(sum(t["rel"] for t in Lb) / len(Lb), 6), n_q_ge_0p5=len(Lb))
out = dict(n=n, mean=nstr(tot / n, 8), median=nstr(med([t["rel"] for t in T]), 8),
    tail_k=k, tail_share_of_sum=nstr(sum(t["rel"] for t in tail) / tot, 6),
    tail_q_median_MeV=nstr(med([t["q"] for t in tail]), 5), rest_q_median_MeV=nstr(med([t["q"] for t in rest]), 5),
    tail_n_q_lt_0p5=sum(1 for t in tail if t["q"] < mpf("0.5")),
    rms_ddb_tail=nstr(rms(tail), 5), rms_ddb_rest=nstr(rms(rest), 5),
    by_q_bin=bo, bands=bandres,
    sensitivity_mean_q_ge_0p5=nstr(sum(t["rel"] for t in big) / len(big), 6), sensitivity_n_q_ge_0p5=len(big),
    worst15=[dict(A=t["A"], Z=t["Z"], q_exp=nstr(t["q"], 5), ddb=nstr(t["ddb"], 5), rel=nstr(t["rel"], 5)) for t in S[:15]])
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
atomic_write_json(os.path.join(os.path.dirname(os.path.abspath(__file__)), "beta-tail-drivers.witness.json"),
    q0_stamped(dict(description="Diagnostic: drivers of the composite beta- mean-error tail; nothing wired, nothing fitted.", allPassed=n == 1009, checks=dict(n_is_1009=n == 1009), data=out), "independent", 'producer reads no q0: closed-form AME/SEMF arithmetic only'))
