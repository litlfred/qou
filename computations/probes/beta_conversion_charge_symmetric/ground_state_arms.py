"""Addendum 2: ground-state placement arms (G0-G3) from PR #12901's strong parts, like for like.
Reads per_transition.json (this probe) and strong-by-placement.pr12901.json (copied from PR #12901 at
branch claude/project-thread-f2d3zf). Comparison only; nothing fitted or wired."""
import json, statistics as st, sys
from pathlib import Path
here = Path(__file__).parent
ROOT = here.parents[2]
sys.path.insert(0, str(ROOT / "computations"))
import _path_bridge  # noqa: F401,E402
from codata_constants import M_E_MEV, M_N_MEV_VALIDATION, M_P_MEV_VALIDATION  # noqa: E402
from pauli_ladder_conditional import pair_count, t1_pair_bonus  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
PAIR = float(t1_pair_bonus()["P_MeV"].mid())
QN = float(M_N_MEV_VALIDATION - M_P_MEV_VALIDATION) - float(M_E_MEV)
S = json.loads((here / "strong-by-placement.pr12901.json").read_text())
tr = json.loads((here / "per_transition.json").read_text())
keys = {"G0": "row_p_pref", "G1": "S_A_average", "G2": "ground_state"}
out, dropped = [], 0
for o in tr:
    a, z, n = o["A"], o["Z"], o["N"]
    p, d = S.get(f"{a},{z}"), S.get(f"{a},{z + 1}")
    if not p or not d:
        dropped += 1
        continue
    rec = {"A": a, "Z": z, "N": n, "need": o["need"]}
    for g, k in keys.items():
        rec[g] = float(d[k]) - float(p[k]) + o["ladder"]
    rec["G3"] = rec["G2"] + PAIR * (pair_count(n - 1, z + 1) - pair_count(n, z))
    for g in ("G0", "G1", "G2", "G3"):
        rec[g + "_relerr"] = abs((QN + rec[g] - o["dC"]) - o["Q_AME"]) / o["Q_AME"]
    out.append(rec)


def summ(rs):
    r = {"n": len(rs), "need_mean": round(st.mean(x["need"] for x in rs), 3)}
    for g in ("G0", "G1", "G2", "G3"):
        r[g] = {"step_mean": round(st.mean(x[g] for x in rs), 3),
                "rms_need_minus_step": round(st.mean((x["need"] - x[g]) ** 2 for x in rs) ** 0.5, 3),
                "median_relerr_pct": round(100 * st.median(x[g + "_relerr"] for x in rs), 2)}
    return r


bands = {f"{lo}-{hi}": summ([x for x in out if lo <= x["A"] <= hi]) for lo, hi in ((2, 16), (17, 56), (57, 150), (151, 300), (2, 300))}
allb = bands["2-300"]
res = {"dropped": dropped, "checks": {"T4_G2_beats_G1": allb["G2"]["median_relerr_pct"] < allb["G1"]["median_relerr_pct"],
                                       "T5_G3_below_26.5pct": allb["G3"]["median_relerr_pct"] < 26.5}, "bands": bands}
(here / "ground_state_arms_result.json").write_text(json.dumps(res, indent=1, default=_mpf_strict_json_default) + "\n")
print(json.dumps(res, indent=1, default=_mpf_strict_json_default))
