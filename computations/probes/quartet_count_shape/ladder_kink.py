"""Blind kink test of PREREGISTRATION-ladder-kink.md."""
import json, os, sys
from statistics import median
import sys
from qou_substrate.witness import atomic_write_json  # noqa: E402  (fills engine/scriptFile/commitSha, I14)
H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(H, "..", ".."))
exec(open(os.path.join(H, "isobar_slope_diagnostic.py")).read().split("import statistics as st")[0])
def slope(v):
    xs = [x for x, _ in v]; ys = [y for _, y in v]; mx = sum(xs) / len(xs); my = sum(ys) / len(ys)
    vx = sum((x - mx) ** 2 for x in xs)
    return sum((x - mx) * (y - my) for x, y in zip(xs, ys)) / vx
kept = []
for A, v in sorted(byA.items()):
    if len(v) < 6: continue
    m = min(l for *_, l in v)
    F = [(d, r) for d, r, l in v if l == m]; S = [(d, r) for d, r, l in v if l != m]
    if len(F) < 3 or len(S) < 3 or len({d for d, _ in F}) < 2 or len({d for d, _ in S}) < 2: continue
    ds = slope(S) - slope(F); hw2 = ST.hbar_omega(A) / 2
    kept.append({"A": A, "nF": len(F), "nS": len(S), "dslope": ds, "ratio": ds / hw2})
out = {"n_kept": len(kept), "median_dslope": median(k["dslope"] for k in kept),
       "frac_pos": sum(k["dslope"] > 0 for k in kept) / len(kept), "median_ratio": median(k["ratio"] for k in kept)}
out["pred1"] = out["median_dslope"] > 0; out["pred2"] = out["frac_pos"] >= 0.6; out["pred3"] = 0.5 <= out["median_ratio"] <= 2
for lo, hi in ((1, 40), (41, 100), (101, 150), (151, 300)):
    ks = [k for k in kept if lo <= k["A"] <= hi]
    if ks: out[f"band_{lo}_{hi}"] = {"n": len(ks), "median_dslope": median(k["dslope"] for k in ks), "frac_pos": sum(k["dslope"] > 0 for k in ks) / len(ks), "median_ratio": median(k["ratio"] for k in ks)}
out["isobars"] = kept
from qou_substrate.constants import q_at as _q_at_stamp
out["q0Anchor"] = "proton"
out["q0Value"] = str(_q_at_stamp(50))
def _str_f64(o):
    if isinstance(o, bool): return o
    if isinstance(o, float): return str(o)
    if isinstance(o, dict): return {k: _str_f64(v) for k, v in o.items()}
    if isinstance(o, list): return [_str_f64(v) for v in o]
    return o
atomic_write_json(os.path.join(H, "ladder-kink.witness.json"), _str_f64(out), indent=0, ensure_ascii=True)
print({k: v for k, v in out.items() if k != "isobars"})
