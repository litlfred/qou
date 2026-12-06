"""Euler-count state-sum exponent candidates. mpmath only, scope (a), nothing wired."""
from qou_substrate.witness import _mpf_strict_json_default
import os, sys, json, mpmath as mp
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate")]
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
F = lambda x: mp.mpf(str(x))
d = json.load(open(os.path.join(COMP, "probes", "binding_error_budget", "rows_cache.json"))); zD = F(d["zD"]); rows = d["rows"]
CL = {"all": lambda A: True, "A<=8": lambda A: A <= 8, "light A<=20": lambda A: A <= 20, "medium 20<A<60": lambda A: 20 < A < 60, "heavy A>=60": lambda A: A >= 60}
def expo(r, arm):
    A = r["Z"] + r["N"]; ne = F(r["n_e"]); nt = F(r["n_t"]); chi = A - ne + nt
    return {"T": nt / ne, "S1": chi / ne, "S2": (nt + 1) / ne, "S3": (nt - 1) / ne}[arm]
def B(r, arm):
    return zD ** expo(r, arm) * F(r["edge_unc"]) + F(r["face"]) + F(r["tet"]) + F(r["hinge"]) - F(r["Cc"]) + F(r["shell"])
out = {}
for arm in ("T", "S1", "S2", "S3"):
    for cn, f in CL.items():
        ep = []; e = []; bs = []
        for r in rows:
            if not f(r["Z"] + r["N"]) or r["n_e"] == 0: continue
            Ba = F(r["Bame"]); b = B(r, arm); e.append(b - Ba); ep.append((b - Ba) / Ba); bs.append(Ba)
        n = len(ep)
        if n == 0: continue
        out[f"{arm}|{cn}"] = {"n": n, "mean_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in ep) / n, 4),
            "weighted_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in e) / mp.fsum(bs), 4), "median_signed_pct": mp.nstr(100 * sorted(ep)[n // 2], 4)}
from qou_substrate.witness import q0_stamped
json.dump(q0_stamped(out, "proton"), open(os.path.join(H, "state-sum.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
for k, v in out.items(): print(k, v)
