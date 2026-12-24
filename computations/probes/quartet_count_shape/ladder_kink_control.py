"""Post-hoc control for ladder_kink.py (not preregistered): same isobars and set sizes, but split at the |N-Z| rank
instead of the ladder's flat set, and a split shifted by one layer step; tests whether the bend sits at the layers."""
import json, os
from statistics import median
H = os.path.dirname(os.path.abspath(__file__))
exec(open(os.path.join(H, "ladder_kink.py")).read().split("kept = []")[0])
K = json.load(open(os.path.join(H, "ladder-kink.witness.json")))["isobars"]
res = {"ladder": [], "rank_same_size": [], "shift_plus4": [], "shift_minus4": []}
for k in K:
    v = sorted(byA[k["A"]]); m = min(l for *_, l in v)
    F = [(d, r) for d, r, l in v if l == m]; S = [(d, r) for d, r, l in v if l != m]
    res["ladder"].append(slope(S) - slope(F))
    dmaxF = max(d for d, _ in F)
    for name, cut in (("shift_plus4", dmaxF + 4), ("shift_minus4", dmaxF - 4)):
        F2 = [(d, r) for d, r, _ in v if d <= cut]; S2 = [(d, r) for d, r, _ in v if d > cut]
        if len({d for d, _ in F2}) >= 2 and len({d for d, _ in S2}) >= 2: res[name].append(slope(S2) - slope(F2))
    n = len(F); F3 = [(d, r) for d, r, _ in v[:n]]; S3 = [(d, r) for d, r, _ in v[n:]]
    if len({d for d, _ in F3}) >= 2 and len({d for d, _ in S3}) >= 2: res["rank_same_size"].append(slope(S3) - slope(F3))
out = {k: {"n": len(x), "median_dslope": median(x), "frac_pos": sum(y > 0 for y in x) / len(x)} for k, x in res.items()}
from qou_substrate.constants import q_at as _q_at_stamp
out["q0Anchor"] = "proton"
out["q0Value"] = str(_q_at_stamp(50))
def _str_f64(o):
    if isinstance(o, bool): return o
    if isinstance(o, float): return str(o)
    if isinstance(o, dict): return {k: _str_f64(v) for k, v in o.items()}
    if isinstance(o, list): return [_str_f64(v) for v in o]
    return o
json.dump(_str_f64(out), open(os.path.join(H, "ladder-kink-control.witness.json"), "w"), indent=0)
print(out)
