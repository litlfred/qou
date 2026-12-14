#!/usr/bin/env python3
"""β step follows the S_A average, binding follows the arranged state: preregistered checks A2, C1-C4
(PREREGISTRATION.md). Scope (a): comparison only, nothing wired, nothing fitted.

Strong parts per nuclide are read from PR #12901's table (decimal strings, parsed exactly as Fractions);
the binding arm C3 reuses PR #12901's row construction (strong_ground_state_placement/probe.py) with only
the strong part replaced. AME enters only through the existing need / Q_AME / AME fields (comparison).
"""
import importlib.util, json, math, sys
from fractions import Fraction as F
from pathlib import Path
HERE = Path(__file__).resolve().parent
PROBES = HERE.parent
S = {tuple(map(int, k.split(","))): {n: F(v) for n, v in d.items()}
     for k, d in json.loads((PROBES / "strong_ground_state_placement" / "strong-by-placement.json").read_text()).items()}
TR = json.loads((PROBES / "beta_conversion_charge_symmetric" / "per_transition.json").read_text())
GS, AV = "ground_state", "S_A_average"


def step(name, a, z):
    return S[(a, z + 1)][name] - S[(a, z)][name]


def fmean(xs):
    xs = list(xs)
    return sum(xs, F(0)) / len(xs)


def num(x, d=4):
    return round(float(x), d)


out = {"prereg": "PREREGISTRATION.md"}
trs = [t for t in TR if (t["A"], t["Z"]) in S and (t["A"], t["Z"] + 1) in S]
out["transitions_used"] = len(trs)

# A2: mean |δD| along the β line
dD = [step(GS, t["A"], t["Z"]) - step(AV, t["A"], t["Z"]) for t in trs]
a2 = fmean(abs(x) for x in dD)
out["A2"] = {"mean_abs_dD_MeV": num(a2), "mean_dD_MeV": num(fmean(dD)),
             "min_dD_MeV": num(min(dD)), "max_dD_MeV": num(max(dD)),
             "by_band_mean_dD_MeV": {f"{lo}-{hi}": num(fmean(x for x, t in zip(dD, trs) if lo <= t["A"] <= hi))
                                     for lo, hi in ((2, 16), (17, 56), (57, 150), (151, 300))},
             "pass": a2 < F(1, 2)}

# C1: cusp at the conversion into N = Z (even A >= 40)
c1 = []
for a in sorted({k[0] for k in S}):
    if a % 2 or a < 40 or (a, a // 2 - 1) not in S or (a, a // 2) not in S:
        continue
    g, v = step(GS, a, a // 2 - 1), step(AV, a, a // 2 - 1)
    c1.append({"A": a, "gs_step": num(g), "avg_step": num(v), "ok": abs(g) >= 3 * abs(v)})
frac = F(sum(r["ok"] for r in c1), len(c1)) if c1 else F(0)
out["C1"] = {"isobars": len(c1), "fraction_ok": num(frac), "rows": c1, "pass": bool(c1) and frac >= F(4, 5)}

# C2: dependence of the step on the parent asymmetry I = (N - Z)/A, A >= 57
edges = [F(0), F(8, 100), F(16, 100), F(24, 100), None]
bins = {}
for t in trs:
    if t["A"] < 57:
        continue
    i = F(t["N"] - t["Z"], t["A"])
    b = max(j for j in range(4) if i >= edges[j])
    need_strong = F(str(t["need"])) - F(str(t["ladder"]))
    bins.setdefault(b, []).append((step(GS, t["A"], t["Z"]), step(AV, t["A"], t["Z"]), need_strong))
c2 = {"bins": {}}
for b in sorted(bins):
    rs = bins[b]
    c2["bins"][f"[{float(edges[b])},{'inf' if edges[b + 1] is None else float(edges[b + 1])})"] = {
        "n": len(rs), "gs": num(fmean(r[0] for r in rs)), "avg": num(fmean(r[1] for r in rs)), "need_strong": num(fmean(r[2] for r in rs))}
lo, hi = min(bins), max(bins)
m = {k: (fmean(r[j] for r in bins[lo]), fmean(r[j] for r in bins[hi])) for j, k in enumerate(("gs", "avg", "need"))}
if all(v[0] > 0 and v[1] > 0 for v in m.values()):
    R = {k: v[1] / v[0] for k, v in m.items()}
    c2["R"] = {k: num(v) for k, v in R.items()}
    dg, da = abs(math.log(R["gs"]) - math.log(R["need"])), abs(math.log(R["avg"]) - math.log(R["need"]))
    c2["log_dist_to_need"] = {"gs": round(dg, 4), "avg": round(da, 4)}
    c2["pass"] = da < dg
else:
    c2["pass"] = "not evaluable (a lowest-bin mean <= 0)"
    c2["lowest_bin_means"] = {k: num(v[0]) for k, v in m.items()}
out["C2"] = c2

# per-transition rows for the audit
rows = [{"A": t["A"], "Z": t["Z"], "dD": num(x), "gs_step": num(step(GS, t["A"], t["Z"])), "avg_step": num(step(AV, t["A"], t["Z"])),
         "need_strong": num(F(str(t["need"])) - F(str(t["ladder"])))} for t, x in zip(trs, dD)]
(HERE / "per_transition.json").write_text(json.dumps(rows, indent=0) + "\n")

# C4 and C3 need PR #12901's evaluator
spec = importlib.util.spec_from_file_location("sgsp", PROBES / "strong_ground_state_placement" / "probe.py")
G = importlib.util.module_from_spec(spec); spec.loader.exec_module(G)
P, mp, OD, O = G.P, G.mp, G.OD, G.O

# C4: Casimir cusp on the complete graph, rescaled to the averaged edge weight
c4 = {}
for a in sorted({k[0] for k in S}):
    if a < 40:
        continue
    comp = P.prep(a)
    sh = mp.fsum(P.share(G.VAR, *c_) for c_ in comp["cls"])
    c4[a] = (G.B_PN - G.B_LIKE) * sh / (a * (a - 1) / 2)
out["C4"] = {"max_cA_MeV_A>=40": mp.nstr(max(c4.values()), 5), "cA_MeV": {str(a): mp.nstr(c4[a], 4) for a in (40, 56, 100, 208) if a in c4},
             "pass": bool(max(c4.values()) < mp.mpf("0.3"))}
print(json.dumps({k: v for k, v in out.items() if k != "C1"} | {"C1": {k: v for k, v in out["C1"].items() if k != "rows"}}, indent=1), flush=True)

# C3: hybrid S_H = S_gs(Z0) + S_avg(Z) - S_avg(Z0), binding on PR #12901's row
G.set_compute_dps(OD.WORK_DPS)
mt = json.loads(OD.MASS_TABLE.read_text())["data"]
shell = OD.ShellAtCell(mp.mpf(mt["summary"]["m_p_pred_MeV"]), OD.Q0, OD.C_FCC)
rowsmt = {(int(r["A"]), int(r["Z"])): (mp.mpf(r["B_pred_MeV"]), mp.mpf(r["E_C_corpus_MeV"] or 0), mp.mpf(r["B_shell_MeV"] or 0))
          for r in mt["rows"] if r.get("B_pred_MeV") is not None and int(r["A"]) >= 2}
BB = json.loads((PROBES / "strong_ground_state_placement" / "binding-by-placement.json").read_text())
keys = sorted(tuple(map(int, k.split(","))) for k in BB)
q = lambda fr: mp.mpf(fr.numerator) / fr.denominator
res, gs_check = {}, []
SGS0, search_repro = {}, []  # Amendment 1: S_gs(A, Z0) by PR #12901's search where the table lacks it


def sgs0(A):
    z0 = A // 2
    if A not in SGS0:
        if (A, z0) in S:
            SGS0[A] = S[(A, z0)][GS]
        else:
            sg, _it = G.ground_state(A, z0, G.pref_placement(A, z0))
            SGS0[A] = F(mp.nstr(G.strong_mp(A, sg), 30)); G.set_compute_dps(OD.WORK_DPS)
    return SGS0[A]


for A in sorted({k[0] for k in S if k[0] >= 20 and (k[0], k[0] // 2) in S})[::4][:10]:
    sg, _it = G.ground_state(A, A // 2, G.pref_placement(A, A // 2))
    search_repro.append(float(abs(F(mp.nstr(G.strong_mp(A, sg), 30)) - S[(A, A // 2)][GS])))
    G.set_compute_dps(OD.WORK_DPS)
for i, (A, Z) in enumerate(keys):
    z0 = A // 2
    s_h = sgs0(A) + S[(A, Z)][AV] - (S[(A, z0)][AV] if (A, z0) in S else F(mp.nstr(G.strong_avg(z0, A - z0), 30)))
    bp, ec, bs = rowsmt[(A, Z)]
    base = bp - bs + ec - P.strong(Z, A - Z, "S0") + O.oct_term(Z, A - Z, "OV-any") - OD.coulomb_site_sum(Z, A)
    G.set_compute_dps(OD.WORK_DPS)
    pre_h, pre_g = base + q(s_h), base + q(S[(A, Z)][GS])
    res[(A, Z)] = pre_h + shell.delta_b(Z, A - Z, pre_h)
    if i % 97 == 0:  # spot-check that the reconstructed row reproduces PR #12901's ground-state binding
        gs_check.append(float(abs(pre_g + shell.delta_b(Z, A - Z, pre_g) - mp.mpf(BB[f"{A},{Z}"]["ground_state"]))))
    if i % 400 == 0:
        print("progress", i, len(keys), flush=True)
ame = {k: mp.mpf(BB[f"{k[0]},{k[1]}"]["AME"]) for k in keys}
used = [k for k in keys if res[k] is not None]
err = {k: (res[k] - ame[k]) / ame[k] for k in used}
gerr = {k: (mp.mpf(BB[f"{k[0]},{k[1]}"]["ground_state"]) - ame[k]) / ame[k] for k in used}
srt = sorted(abs(err[k]) for k in used)
bands = ((2, 16), (17, 56), (57, 150), (151, 300))
c3 = {"nuclides": len(used), "dropped_no_Z0": len(keys) - len(used),
      "symmetric_points_by_search": sum(1 for A in SGS0 if (A, A // 2) not in S),
      "search_reproduces_table_max_abs_MeV": max(search_repro),
      "row_reproduction_max_abs_MeV": max(gs_check),
      "hybrid": {"mean_abs_pct": mp.nstr(100 * mp.fsum(abs(err[k]) for k in used) / len(used), 5),
                 "median_abs_pct": mp.nstr(100 * srt[len(srt) // 2], 5),
                 "signed_by_band_pct": {f"{lo}-{hi}": mp.nstr(100 * mp.fsum(err[k] for k in used if lo <= k[0] <= hi) / sum(1 for k in used if lo <= k[0] <= hi), 4) for lo, hi in bands}},
      "ground_state_same_set": {"mean_abs_pct": mp.nstr(100 * mp.fsum(abs(gerr[k]) for k in used) / len(used), 5),
                                "signed_by_band_pct": {f"{lo}-{hi}": mp.nstr(100 * mp.fsum(gerr[k] for k in used if lo <= k[0] <= hi) / sum(1 for k in used if lo <= k[0] <= hi), 4) for lo, hi in bands}}}
hm = mp.mpf(c3["hybrid"]["mean_abs_pct"]); hh = mp.mpf(c3["hybrid"]["signed_by_band_pct"]["151-300"])
gh = mp.mpf(c3["ground_state_same_set"]["signed_by_band_pct"]["151-300"])
c3["pass"] = bool(hm < mp.mpf("4.48") and abs(hh) < abs(gh))
c3["light_overbound_gt_20pct"] = bool(mp.mpf(c3["hybrid"]["signed_by_band_pct"]["2-16"]) > 20)
out["C3"] = c3
(HERE / "binding-hybrid.json").write_text(json.dumps({f"{a},{z}": mp.nstr(res[(a, z)], 12) for a, z in used}, indent=0) + "\n")
(HERE / "result.json").write_text(json.dumps(out, indent=1) + "\n")
print(json.dumps(c3, indent=1))
