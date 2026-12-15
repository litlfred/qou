"""Part 3: do the Casimir-replacement (R3) per-transition errors move the small-Q tail? Reads PR 13722's witness copy; diagnostic only."""
import json, sys
from mpmath import mp, mpf, nstr
import qou_substrate.precision as _P
mp.dps = max(mp.dps, _P.COMPUTE_DPS)
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
src = sys.argv[1]
dqn = mpf("0.349879") - mpf("0.78233")
p = json.load(open(src))["data"]["per_transition"]
def stats(rows, key):
    r = [abs(dqn + mpf(t[key])) / mpf(t["Q_exp_MeV"]) for t in rows]
    s = sorted(r); n = len(s)
    return dict(n=n, mean=nstr(sum(r) / n, 6), median=nstr(s[n // 2], 6))
tail = [t for t in p if mpf(t["Q_exp_MeV"]) < mpf("0.1") or (100 <= t["A"] <= 107 and mpf(t["Q_exp_MeV"]) < mpf("0.5"))]
small = [t for t in p if mpf(t["Q_exp_MeV"]) < mpf("0.5")]
out = {nm: {k: stats(L, k) for k in ("dDB_BASELINE_MeV", "dDB_R3_MeV")} for nm, L in (("all", p), ("tail16", tail), ("Q_lt_0p5", small))}
moved = sorted(tail, key=lambda t: abs(abs(dqn + mpf(t["dDB_R3_MeV"])) - abs(dqn + mpf(t["dDB_BASELINE_MeV"]))) / mpf(t["Q_exp_MeV"]), reverse=True)[:5]
out["tail_rows_improved"] = sum(1 for t in tail if abs(dqn + mpf(t["dDB_R3_MeV"])) < abs(dqn + mpf(t["dDB_BASELINE_MeV"])))
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
