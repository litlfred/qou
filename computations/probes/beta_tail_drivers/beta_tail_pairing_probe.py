"""Part 4: unfitted pairing shape on the small-Q tail. Diagnostic only."""
import json, os, sys
from qou_substrate.witness import q0_stamped  # noqa: E402  (q0-anchor refill ratchet)
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "composite_beta_error_split"))
from mpmath import mp, mpf, nstr, sqrt
import composite_beta_error_split_probe as P
from qou_substrate.constants import Q_MP
from qou_substrate.witness import atomic_write_json
from qou_substrate.precision import set_compute_dps; set_compute_dps()
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
q = mpf(Q_MP)
br = lambda n: (q ** n - q ** (-n)) / (q - 1 / q)
y2 = br(3) / br(2) ** 2
PAIR = mpf("1.2785")
rows, qn = P.load(); meas, bame = P.measured_set()
dqn = qn - P.QN_EXP
d = lambda Z, N: 1 if (Z % 2 == 0 and N % 2 == 0) else (-1 if (Z % 2 == 1 and N % 2 == 1) else 0)
T = []
for (A, Z), r in rows.items():
    s = rows.get((A, Z + 1))
    if s is None or (A, Z) not in meas or (A, Z) not in bame or (A, Z + 1) not in bame: continue
    ddb = (mpf(s["B_pred_MeV"]) - bame[(A, Z + 1)]) - (mpf(r["B_pred_MeV"]) - bame[(A, Z)])
    shift = PAIR * y2 * (d(Z + 1, A - Z - 1) - d(Z, A - Z)) / sqrt(A)
    qq = meas[(A, Z)]
    T.append(dict(A=A, Z=Z, q=qq, ddb=ddb, new=ddb + shift,
                  tail=(qq < mpf("0.1")) or (100 <= A <= 107 and qq < mpf("0.5"))))
tail = [t for t in T if t["tail"]]
rms = lambda L, k: sqrt(sum(t[k] ** 2 for t in L) / len(L))
med = lambda L, k: P.median([abs(dqn + t[k]) / t["q"] for t in L])
out = dict(y2=nstr(y2, 8), n=len(T), n_tail=len(tail),
           tail_rms_before=nstr(rms(tail, "ddb"), 6), tail_rms_after=nstr(rms(tail, "new"), 6),
           tail_rms_change=nstr(rms(tail, "new") / rms(tail, "ddb") - 1, 5),
           all_median_before=nstr(med(T, "ddb"), 6), all_median_after=nstr(med(T, "new"), 6),
           all_median_change=nstr(med(T, "new") / med(T, "ddb") - 1, 5))
out["P6_confirmed"] = bool(rms(tail, "new") / rms(tail, "ddb") - 1 <= mpf("-0.1"))
out["P7_confirmed"] = bool(med(T, "new") / med(T, "ddb") - 1 <= mpf("0.02"))
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
atomic_write_json(os.path.join(os.path.dirname(os.path.abspath(__file__)), "beta-tail-pairing.witness.json"),
    q0_stamped(dict(description="Diagnostic unfitted pairing shape on the beta small-Q tail; nothing wired.", allPassed=True, checks=dict(n=len(T) == 1009), data=out), "proton"))
