"""Arms L1, I1, I1m of PREREGISTRATION.md. mpmath only, scope (a), nothing wired.
Reads ../edge_share_gibbs_level_average/edge_buckets_cache.json (PR 12539; merge it first) and binding_error_budget/rows_cache.json."""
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
bk = json.load(open(os.path.join(COMP, "probes", "edge_share_gibbs_level_average", "edge_buckets_cache.json")))
half = mp.mpf(1) / 2
p = q ** 2 / (1 + q ** 2)
assert abs(zD - q * p) < mp.mpf(10) ** -25          # z_D = q p exactly
assert abs((p + (1 - p)) / 2 - half) < mp.mpf(10) ** -25
one = {"L1": zD, "I1": p, "I1m": 1 - p}
CL = {"all": lambda A: True, "light A<=20": lambda A: A <= 20, "medium 20<A<60": lambda A: 20 < A < 60, "heavy A>=60": lambda A: A >= 60}
def B(r, arm):
    d = {int(k): F(v) for k, v in bk[f"{r['Z']},{r['N']}"].items()}
    eu = F(r["edge_unc"]); assert abs(sum(d.values()) - eu) < mp.mpf(10) ** -20 * eu
    e = one[arm] * (d.get(0, 0) + d.get(1, 0)) + half * d.get(2, 0)
    return e + F(r["face"]) + F(r["tet"]) + F(r["hinge"]) - F(r["Cc"]) + F(r["shell"])
out = {"one_cell_values": {k: mp.nstr(v, 12) for k, v in one.items()}, "zD_over_p": mp.nstr(zD / p, 15), "q": mp.nstr(q, 15)}
for arm in one:
    for cn, f in CL.items():
        e = []; ep = []; bs = []
        for r in rows:
            if not f(r["Z"] + r["N"]): continue
            Ba = F(r["Bame"]); b = B(r, arm); e.append(b - Ba); ep.append((b - Ba) / Ba); bs.append(Ba)
        n = len(ep); s = sorted(ep)
        out[f"{arm}|{cn}"] = {"n": n, "mean_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in ep) / n, 4),
            "weighted_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in e) / mp.fsum(bs), 4), "median_signed_pct": mp.nstr(100 * s[n // 2], 4)}
w = lambda a: F(out[f"{a}|all"]["weighted_abs_pct"])
out["I1_passes_bar"] = bool(w("I1") - w("L1") <= mp.mpf("0.10"))
json.dump(q0_stamped(out, "proton"), open(os.path.join(H, "idempotent-pair.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
for k, v in out.items(): print(k, v)
