"""Arms P, L1, G2 and decoys of PREREGISTRATION.md. mpmath only. Reads edge_buckets_cache.json (bucket_probe.py) and binding_error_budget/rows_cache.json."""
import os, sys, json
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate")]
import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import _mpf_strict_json_default, q0_stamped
from qou_substrate.constants import q_at
set_compute_dps(30)
F = lambda x: mp.mpf(str(x))
q = q_at(30)
cache = json.load(open(os.path.join(COMP, "probes", "binding_error_budget", "rows_cache.json"))); zD = F(cache["zD"]); rows = cache["rows"]
assert abs(zD - q ** 3 / (q ** 2 + 1)) < mp.mpf(10) ** -20
bk = json.load(open(os.path.join(H, "edge_buckets_cache.json")))
half = mp.mpf(1) / 2
bulk = {"P": half, "L1": half, "G2": (zD + zD ** 2) / 2, "D1": 1 / (q + 1 / q), "D2": 1 / (q ** 2 + 1),
        "D5": zD ** (mp.mpf(3) / 2), "D6": (1 + zD) / 3, "D7_posthoc_boltzmann": zD}
CL = {"all": lambda A: True, "light A<=20": lambda A: A <= 20, "medium 20<A<60": lambda A: 20 < A < 60, "heavy A>=60": lambda A: A >= 60}
def B(r, arm):
    d = {int(k): F(v) for k, v in bk[f"{r['Z']},{r['N']}"].items()}
    eu = F(r["edge_unc"]); assert abs(sum(d.values()) - eu) < mp.mpf(10) ** -20 * eu
    if arm == "P": e = half * eu
    else: e = zD * (d.get(0, 0) + d.get(1, 0)) + bulk[arm] * d.get(2, 0)
    return e + F(r["face"]) + F(r["tet"]) + F(r["hinge"]) - F(r["Cc"]) + F(r["shell"])
out = {"bulk_values": {k: mp.nstr(v, 8) for k, v in bulk.items()}}
for arm in bulk:
    for cn, f in CL.items():
        ep = []; e = []; bs = []
        for r in rows:
            if not f(r["Z"] + r["N"]): continue
            Ba = F(r["Bame"]); b = B(r, arm); e.append(b - Ba); ep.append((b - Ba) / Ba); bs.append(Ba)
        n = len(ep)
        out[f"{arm}|{cn}"] = {"n": n, "mean_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in ep) / n, 4),
            "weighted_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in e) / mp.fsum(bs), 4)}
    r4 = [r for r in rows if (r["Z"], r["N"]) == (2, 2)]
    if r4: out[f"{arm}|4He"] = mp.nstr(100 * (B(r4[0], arm) - F(r4[0]["Bame"])) / F(r4[0]["Bame"]), 5)
# bulk scan (diagnostic only, not an arm): best constant
best = {}
for lab, key in (("mean", "mean_abs_pct"), ("weighted", "weighted_abs_pct")):
    sc = []
    for i in range(440, 521):
        s = mp.mpf(i) / 1000; bulk["S"] = s
        ep = []; e = []; bs = []
        for r in rows:
            Ba = F(r["Bame"]); b = B(r, "S"); e.append(b - Ba); ep.append((b - Ba) / Ba); bs.append(Ba)
        v = 100 * mp.fsum(abs(x) for x in ep) / len(ep) if lab == "mean" else 100 * mp.fsum(abs(x) for x in e) / mp.fsum(bs)
        sc.append((v, s))
    v, s = min(sc); best[lab] = (mp.nstr(s, 4), mp.nstr(v, 4))
out["scan_best_bulk"] = best
json.dump(q0_stamped(out, "proton"), open(os.path.join(H, "gibbs-level-average.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
for k, v in out.items(): print(k, v)
