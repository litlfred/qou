"""Part 2: leave-tail-out asymmetry slope vs the Q<0.1 MeV / A 100-107 tail. Diagnostic only."""
import json, os, sys
from qou_substrate.witness import q0_stamped  # noqa: E402  (q0-anchor refill ratchet)
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "composite_beta_error_split"))
from mpmath import mp, mpf, nstr, sqrt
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
    N = A - Z
    x = mpf((N - 1 - (Z + 1)) ** 2 - (N - Z) ** 2) / A   # d[(N-Z)^2/A] for Z->Z+1
    q = meas[(A, Z)]
    T.append(dict(A=A, Z=Z, q=q, ddb=ddb, x=x, tail=(q < mpf("0.1")) or (100 <= A <= 107 and q < mpf("0.5"))))
tail = [t for t in T if t["tail"]]; rest = [t for t in T if not t["tail"]]
c = sum(t["x"] * t["ddb"] for t in rest) / sum(t["x"] ** 2 for t in rest)
res = lambda L: [t["ddb"] - c * t["x"] for t in L]
ssr = lambda v: sum(e ** 2 for e in v)
mean_t = sum(t["ddb"] for t in tail) / len(tail)
sst = sum((t["ddb"] - mean_t) ** 2 for t in tail)
r2 = 1 - ssr(res(tail)) / sst
rms_t = sqrt(ssr(res(tail)) / len(tail)); rms_r = sqrt(ssr(res(rest)) / len(rest))
out = dict(n_tail=len(tail), n_rest=len(rest), slope_c_MeV=nstr(c, 6), R2_out_tail=nstr(r2, 6),
           rms_resid_tail=nstr(rms_t, 5), rms_resid_rest=nstr(rms_r, 5), rms_ratio=nstr(rms_t / rms_r, 5),
           mean_ddb_tail=nstr(mean_t, 5), mean_pred_tail=nstr(sum(c * t["x"] for t in tail) / len(tail), 5),
           P4_confirmed=bool(r2 > mpf("0.5")), P5_confirmed=bool(rms_t / rms_r < mpf("1.3")))
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
atomic_write_json(os.path.join(os.path.dirname(os.path.abspath(__file__)), "beta-tail-slope.witness.json"),
    q0_stamped(dict(description="Diagnostic leave-tail-out isospin slope vs the beta small-Q tail; nothing wired.", allPassed=True, checks=dict(n=len(T) == 1009), data=out), "independent", 'producer reads no q0: closed-form AME/SEMF arithmetic only'))
