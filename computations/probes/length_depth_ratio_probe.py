"""Depth-ratio route: unit-free r_e ratios in homologous series (preregistered, scope a)."""
import json, random, math
import mpmath as mp
from qou_substrate import constants as C
from qou_substrate.precision import set_compute_dps
set_compute_dps()
q = mp.mpf(str(C.q_at()))
def qi(n): return (q**n - q**-n) / (q - 1/q)
S = {
 "X2": dict(r=[mp.mpf("1.412"), mp.mpf("1.988"), mp.mpf("2.281"), mp.mpf("2.666")], m=[2, 3, 4, 5], Z=[9, 17, 35, 53]),
 "M2": dict(r=[mp.mpf("2.673"), mp.mpf("3.079"), mp.mpf("3.905"), mp.mpf("4.17"), mp.mpf("4.648")], m=[2, 3, 4, 5, 6], Z=[3, 11, 19, 37, 55]),
 "HX": dict(r=[mp.mpf("0.917"), mp.mpf("1.275"), mp.mpf("1.414"), mp.mpf("1.609")], m=[1.5, 2, 2.5, 3], Z=[5, 9, 18, 27]),
}
cand = {
 "m": lambda m, Z: mp.mpf(m), "m^1/2": lambda m, Z: mp.mpf(m)**0.5, "m^1/3": lambda m, Z: mp.mpf(m)**(mp.mpf(1)/3),
 "[m]_q": lambda m, Z: qi(mp.mpf(m)), "[m]_q^1/3": lambda m, Z: qi(mp.mpf(m))**(mp.mpf(1)/3),
 "q^(m-1)": lambda m, Z: q**(mp.mpf(m) - 1), "q^((m-1)/2)": lambda m, Z: q**((mp.mpf(m) - 1) / 2),
 "Z^1/3": lambda m, Z: mp.mpf(Z)**(mp.mpf(1)/3), "Z^1/2": lambda m, Z: mp.mpf(Z)**0.5, "Z^1/4": lambda m, Z: mp.mpf(Z)**0.25,
}
def err(f, d):
    s = [f(m, Z) for m, Z in zip(d["m"], d["Z"])]
    return [mp.mpf((s[i] / s[0]) / (mp.mpf(d["r"][i]) / d["r"][0]) - 1) * 100 for i in range(1, len(s))]
out = {"candidates": {}, "null": {}, "best_power_exponent": {}}
for name, f in cand.items():
    out["candidates"][name] = {}
    for sn, d in S.items():
        e = err(f, d); out["candidates"][name][sn] = {"errs_pct": [round(x, 1) for x in e], "mean_abs": round(sum(abs(x) for x in e) / len(e), 1)}
for sn, d in S.items():
    out["best_power_exponent"][sn] = [round(math.log(d["r"][i] / d["r"][0]) / math.log(d["m"][i] / d["m"][0]), 3) for i in range(1, len(d["r"]))]
rng = random.Random(1); 
for sn, d in S.items():
    ok = 0
    for _ in range(2000):
        g = rng.uniform(0.2, 1.5)
        e = [((d["m"][i] / d["m"][0])**g / (d["r"][i] / d["r"][0]) - 1) * 100 for i in range(1, len(d["r"]))]
        ok += sum(abs(x) for x in e) / len(e) < 10
    out["null"][sn] = ok / 2000
out["pass_all3"] = [n for n, v in out["candidates"].items() if all(v[s]["mean_abs"] < 10 for s in S)]
out["pass_X2"] = [n for n, v in out["candidates"].items() if v["X2"]["mean_abs"] < 10]
print(json.dumps(out, indent=1, default=str))
json.dump(out, open("docs/audits/length-dimensional/2026-12-12-depth-ratio-output.json", "w"), indent=1, default=str)
