"""Surface-conversion test (PREREGISTRATION.md). Scope (a); nothing wired. Depends on PR #12901's probe module."""
import importlib.util, json, statistics as st, sys
from pathlib import Path
import numpy as np
HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("gsp", HERE.parent / "strong_ground_state_placement" / "probe.py")
G = importlib.util.module_from_spec(spec); spec.loader.exec_module(G)
from codata_constants import M_E_MEV, M_N_MEV_VALIDATION, M_P_MEV_VALIDATION  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
QN = float(M_N_MEV_VALIDATION - M_P_MEV_VALIDATION) - float(M_E_MEV)
tr = json.loads((HERE / "per_transition_routeC.json").read_text())
out = []
for n_, o in enumerate(tr):
    a, z = o["A"], o["Z"]
    d = G.arrays(a)
    s, _ = G.ground_state(a, z, G.pref_placement(a, z))
    e0 = G.energy(d, s)
    coord = np.bincount(d["E"].ravel(), minlength=a) if len(d["E"]) else np.zeros(a, int)
    nsites = np.where(s == 0)[0]
    gains = {}
    for i in nsites:
        s[i] = 1
        gains[int(i)] = G.energy(d, s) - e0
        s[i] = 0
    cn = coord[nsites]
    lo, hi = cn.min(), cn.max()
    k1 = st.mean(gains[int(i)] for i in nsites if coord[i] == lo)
    k2 = st.mean(gains[int(i)] for i in nsites if coord[i] == hi)
    k3 = st.mean(gains.values())
    k4 = max(gains.values())
    rec = {"A": a, "Z": z, "need": o["need"]}
    for k, v in (("K1", k1), ("K2", k2), ("K3", k3), ("K4", k4)):
        rec[k] = float(v) + o["ladder"]
        rec[k + "_relerr"] = abs((QN + rec[k] - o["dC"]) - o["Q_AME"]) / o["Q_AME"]
    out.append(rec)
    if n_ % 200 == 0:
        print("progress", n_, len(tr), a, z, flush=True)


def summ(rs):
    r = {"n": len(rs), "need_mean": round(st.mean(x["need"] for x in rs), 3)}
    for g in ("K1", "K2", "K3", "K4"):
        r[g] = {"step_mean": round(st.mean(x[g] for x in rs), 3),
                "rms_need_minus_step": round(st.mean((x["need"] - x[g]) ** 2 for x in rs) ** 0.5, 3),
                "median_relerr_pct": round(100 * st.median(x[g + "_relerr"] for x in rs), 2)}
    return r


bands = {f"{lo}-{hi}": summ([x for x in out if lo <= x["A"] <= hi]) for lo, hi in ((2, 16), (17, 56), (57, 150), (151, 300), (2, 300))}
allb = bands["2-300"]
res = {"checks": {"H1": bool(allb["K1"]["median_relerr_pct"] < min(allb["K2"]["median_relerr_pct"], allb["K3"]["median_relerr_pct"])),
                  "H2": bool(allb["K1"]["median_relerr_pct"] <= 30)}, "bands": bands}
(HERE / "result.json").write_text(json.dumps(res, indent=1, default=_mpf_strict_json_default) + "\n")
print(json.dumps(res, indent=1, default=_mpf_strict_json_default))
