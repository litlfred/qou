"""Cell-level edge share rules R0,R1,N1,N3 on the full 2542-nuclide table (PREREGISTRATION_CELL_SHARE_FULL.md). mpmath."""
from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.witness import q0_stamped  # noqa: E402
import os, json, mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(30)
H = os.path.dirname(os.path.abspath(__file__)); F = lambda x: mp.mpf(str(x))
d = json.load(open(os.path.join(H, "rows_cache.json"))); zD = F(d["zD"]); rows = d["rows"]
CL = {"all": lambda A: True, "light A<=20": lambda A: A <= 20, "medium 20<A<60": lambda A: 20 < A < 60, "heavy A>=60": lambda A: A >= 60}
def share(rule, r):
    x = F(r["n_t"]) / F(r["n_e"])
    return {"R0": mp.mpf(1) / 2, "R1": zD, "N1": zD ** min(mp.mpf(1), x), "N3": zD ** x}[rule]
out = {}
for rule in ("R0", "R1", "N1", "N3"):
    for cn, f in CL.items():
        e = []; ep = []
        for r in rows:
            A = r["Z"] + r["N"]
            if not f(A): continue
            B = share(rule, r) * F(r["edge_unc"]) + F(r["face"]) + F(r["tet"]) + F(r["hinge"]) - F(r["Cc"]) + F(r["shell"])
            Ba = F(r["Bame"]); e.append(B - Ba); ep.append((B - Ba) / Ba)
        ep_s = sorted(ep); n = len(ep)
        out[f"{rule}|{cn}"] = {"n": n, "mean_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in ep) / n, 4),
            "median_signed_pct": mp.nstr(100 * ep_s[n // 2], 4), "rms_MeV": mp.nstr(mp.sqrt(mp.fsum(x * x for x in e) / n), 4)}
xs = {}
for r in rows:
    A = r["Z"] + r["N"]; b = "A<=20" if A <= 20 else ("20-59" if A < 60 else ("60-119" if A < 120 else "120+"))
    xs.setdefault(b, []).append(F(r["n_t"]) / F(r["n_e"]))
out["n_t_over_n_e_mean_by_A"] = {b: mp.nstr(mp.fsum(v) / len(v), 4) for b, v in xs.items()}
json.dump(q0_stamped(out, "proton"), open(os.path.join(H, "share-full.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
for k, v in out.items(): print(k, v)
