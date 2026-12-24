"""Cycle-rank exponent arm vs triangle-count arm. mpmath only, scope (a), nothing wired."""
from qou_substrate.witness import _mpf_strict_json_default
import os, sys, json, mpmath as mp
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate")]
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
F = lambda x: mp.mpf(str(x))
d = json.load(open(os.path.join(COMP, "probes", "binding_error_budget", "rows_cache.json"))); zD = F(d["zD"]); rows = d["rows"]
CL = {"all": lambda A: True, "light A<=20": lambda A: A <= 20, "medium 20<A<60": lambda A: 20 < A < 60, "heavy A>=60": lambda A: A >= 60}
def expo(r, arm):
    A = r["Z"] + r["N"]; ne = F(r["n_e"]); nt = F(r["n_t"])
    return nt / ne if arm == "T" else (ne - A + 1) / ne
def B(r, arm):
    s = zD ** expo(r, arm)
    return s * F(r["edge_unc"]) + F(r["face"]) + F(r["tet"]) + F(r["hinge"]) - F(r["Cc"]) + F(r["shell"])
out = {}
p1 = [r for r in rows if r["n_t"] > 0 and r["n_e"] > r["Z"] + r["N"]]
out["P1_b1_lt_nt"] = {"n": len(p1), "holds": sum(1 for r in p1 if (r["n_e"] - r["Z"] - r["N"] + 1) < r["n_t"])}
for arm in ("T", "C"):
    for cn, f in CL.items():
        ep = []; e = []; bs = []
        for r in rows:
            if not f(r["Z"] + r["N"]): continue
            Ba = F(r["Bame"]); b = B(r, arm); e.append(b - Ba); ep.append((b - Ba) / Ba); bs.append(Ba)
        n = len(ep)
        out[f"{arm}|{cn}"] = {"n": n, "mean_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in ep) / n, 4),
            "weighted_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in e) / mp.fsum(bs), 4),
            "median_signed_pct": mp.nstr(100 * sorted(ep)[n // 2], 4)}
from qou_substrate.witness import q0_stamped
json.dump(q0_stamped(out, "proton"), open(os.path.join(H, "cycle-rank.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
for k, v in out.items(): print(k, v)
