"""qou-8d6i strategy file (user upload 2026-12-06), Steps 1-3: D0 one-sided vs straddling filter, harmonic/arithmetic coordination factors, secant-bias check.
Scope (a) diagnostic; nothing wired; AME2020 is the comparison boundary; mpmath 30 dps. Row builder reused from asymmetry_shortfall (production radial order, corpus Coulomb)."""
import sys, os, json, time, pickle
from collections import defaultdict
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD)
import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import _mpf_strict_json_default
set_compute_dps(30)
import tetrahedral_3d_simplicial_binding as TB
from coulomb_energy import coulomb_energy_mev
from q_parameter import q_at
from codata_constants import M_E_MEV
summ = json.load(open(os.path.join(COMPD, "mass-table-comprehensive.witness.json")))["data"]["summary"]
ame = json.load(open(os.path.join(COMPD, "data", "ame2020.json")), parse_float=str)["entries"]
ev = TB.TetrahedralSimplicialEvaluator(q_at(85), mp.mpf(str(M_E_MEV)), mp.mpf(summ["m_p_pred_MeV"]), max_a=430)
ev._fcc_pts = TB.build_fcc_shell_ordering(430, layers=False); ev._comp_cache.clear(); ev._zn_cache.clear()
rows = []; deg = {}
for e in ame:
    A = int(e["A"])
    if A < 16 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None: continue
    Z, N = int(e["Z"]), int(e["N"])
    c = ev.complex_for_a(A)
    if A not in deg:
        d = [0] * A
        for u, v, _ in c["edge_caps"]: d[u] += 1; d[v] += 1
        deg[A] = d
    S = ev.strong_contact_budget_mev(Z, N); C = mp.mpf(coulomb_energy_mev(Z, A))
    rows.append(dict(Z=Z, N=N, A=A, B=mp.mpf(str(e["binding_energy_total_keV"])) / 1000, S=S, C=C))
print(len(rows), "rows", flush=True)
med = lambda xs: sorted(xs)[len(xs)//2]
BANDS = ((16,40),(41,90),(91,150),(151,250))
half = mp.mpf(1)/2
def curv(ts, ys):  # quadratic least squares coefficient of t^2
    k=3; cols=[[mp.mpf(1)]*len(ts), ts, [t*t for t in ts]]
    M=mp.matrix(k,k); v=mp.matrix(k,1)
    for i in range(k):
        for j in range(k): M[i,j]=mp.fsum(a*b for a,b in zip(cols[i],cols[j]))
        v[i]=mp.fsum(a*b for a,b in zip(cols[i],ys))
    return mp.lu_solve(M,v)[2]
chains = defaultdict(list)
for r in rows:
    if r["A"] % 2: chains[r["A"]].append(r)
out = {"n_rows": len(rows)}
per = []
for A, ch in sorted(chains.items()):
    tz = [mp.mpf(r["N"]-r["Z"])/2 for r in ch]
    pts = list(zip(tz, [r["B"]+r["C"] for r in ch], [r["S"] for r in ch]))
    if len(pts) < 4: continue
    allc = (curv([p[0] for p in pts],[p[1] for p in pts])*A, curv([p[0] for p in pts],[p[2] for p in pts])*A)
    one = [p for p in pts if p[0] >= mp.mpf(3)/2]
    straddle = any(p[0] < 0 for p in pts)
    o = None
    if len(one) >= 4:
        o = (curv([p[0] for p in one],[p[1] for p in one])*A, curv([p[0] for p in one],[p[2] for p in one])*A)
    per.append(dict(A=A, strad=straddle, all_=allc, one=o, n=len(pts), n_one=len(one)))
def band(sel, key):
    r = {}
    for lo, hi in BANDS:
        s = [d for d in per if lo <= d["A"] <= hi and sel(d) and d[key] is not None]
        if s:
            g = lambda d: d[key][0]-d[key][1]
            r[f"{lo}-{hi}"] = {"n": len(s), "ame_c2A": mp.nstr(med([d[key][0] for d in s]),5), "model_c2A": mp.nstr(med([d[key][1] for d in s]),5), "missing_c2A": mp.nstr(med([g(d) for d in s]),5)}
    return r
out["D0_all_points_all_chains"] = band(lambda d: True, "all_")
out["D0_all_points_straddling_chains"] = band(lambda d: d["strad"], "all_")
out["D0_all_points_one_sided_chains"] = band(lambda d: not d["strad"], "all_")
out["D0_one_sided_points_only"] = band(lambda d: True, "one")
out["per_chain"] = [{"A": d["A"], "strad": d["strad"], "n_one": d["n_one"], "one_missing": (mp.nstr(d["one"][0]-d["one"][1],12) if d["one"] else None), "all_missing": mp.nstr(d["all_"][0]-d["all_"][1],12)} for d in per]
out["chain_counts"] = {f"{lo}-{hi}": {"straddling": sum(1 for d in per if lo<=d["A"]<=hi and d["strad"]), "one_sided": sum(1 for d in per if lo<=d["A"]<=hi and not d["strad"])} for lo,hi in BANDS}
# Step 3 cusp/secant: straddlers with explicit |Tz| column, model vs AME cusp as function of A
def fit4(ts, ys):
    cols=[[mp.mpf(1)]*len(ts), ts, [t*t for t in ts], [abs(t) for t in ts]]; k=4
    M=mp.matrix(k,k); v=mp.matrix(k,1)
    for i in range(k):
        for j in range(k): M[i,j]=mp.fsum(a*b for a,b in zip(cols[i],cols[j]))
        v[i]=mp.fsum(a*b for a,b in zip(cols[i],ys))
    return mp.lu_solve(M,v)
cus = []
for A, ch in sorted(chains.items()):
    tz = [mp.mpf(r["N"]-r["Z"])/2 for r in ch]
    if len(ch) < 6 or min(tz) >= 0: continue
    ba = fit4(tz, [r["B"]+r["C"] for r in ch]); bm = fit4(tz, [r["S"] for r in ch])
    cus.append((A, ba[3], bm[3], ba[2], bm[2]))
out["cusp_vs_A"] = [{"A": a, "AME_cusp": mp.nstr(x,5), "model_cusp": mp.nstr(y,5), "AME_c2": mp.nstr(c,5), "model_c2": mp.nstr(d,5)} for a,x,y,c,d in cus]
# model cusp times A: O(1) test (slope of log|model cusp| vs log A)
if len(cus) >= 4:
    xs=[mp.log(c[0]) for c in cus if c[2]!=0]; ys=[mp.log(abs(c[2])) for c in cus if c[2]!=0]
    mx=mp.fsum(xs)/len(xs); my=mp.fsum(ys)/len(ys)
    out["model_cusp_loglog_slope"] = mp.nstr(mp.fsum((x-mx)*(y-my) for x,y in zip(xs,ys))/mp.fsum((x-mx)**2 for x in xs),5)
    xs=[mp.log(c[0]) for c in cus]; ys=[mp.log(abs(c[1])) for c in cus]
    mx=mp.fsum(xs)/len(xs); my=mp.fsum(ys)/len(ys)
    out["AME_cusp_loglog_slope"] = mp.nstr(mp.fsum((x-mx)*(y-my) for x,y in zip(xs,ys))/mp.fsum((x-mx)**2 for x in xs),5)
# Step 2: coordination factors
fh = lambda A: 1/(mp.fsum(mp.mpf(12)/z for z in deg[A])/A)
fa = lambda A: mp.fsum(mp.mpf(z)/12 for z in deg[A])/A
bandA = {f"{lo}-{hi}": int(med([d["A"] for d in per if lo<=d["A"]<=hi])) for lo,hi in BANDS}
out["coordination_at_band_median_A"] = {k: {"A": a, "F_harm": mp.nstr(fh(a),5), "F_arith": mp.nstr(fa(a),5), "min_z": min(deg[a]), "1-F_arith_over_A^-1/3": mp.nstr((1-fa(a))*mp.mpf(a)**(mp.mpf(1)/3),4)} for k,a in bandA.items()}
for d in out["per_chain"]:
    d["F_harm"] = mp.nstr(fh(d["A"]),12); d["F_arith"] = mp.nstr(fa(d["A"]),12)
# shape test: target band missing c2A (all-points all-chains baseline from existing probe convention) over candidate shape; flat ratio = shape fits
tgt = {k: abs(mp.mpf(v["missing_c2A"])) for k,v in out["D0_all_points_all_chains"].items()}
tgt1 = {k: abs(mp.mpf(v["missing_c2A"])) for k,v in out["D0_one_sided_points_only"].items()}
def shape_test(t):
    res = {}
    for name, f in (("F_harm", lambda a: fh(a)), ("F_arith", lambda a: fa(a)), ("A^-1/3 pade eta=2", lambda a: 1/(1+2*mp.mpf(a)**(-mp.mpf(1)/3))),
                    ("constant", lambda a: mp.mpf(1)), ("A (extensive)", lambda a: mp.mpf(a)/100)):
        r = [t[k]/f(bandA[k]) for k in t]
        res[name] = {"ratios": [mp.nstr(x,5) for x in r], "spread_max/min": mp.nstr(max(r)/min(r),4)}
    return res
out["shape_test_all_points"] = shape_test(tgt); out["shape_test_one_sided"] = shape_test(tgt1)
json.dump(out, open(os.path.join(HERE,"result.json"),"w"), indent=1, default=_mpf_strict_json_default)
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))

# ---- D0-b: first-difference secant check on one-sided odd-A chains (strategy Round 4 s3.1) ----
R = lambda r: (r["B"] + r["C"]) - r["S"]          # missing = AME(+Coulomb) minus model strong, sign as the curvature rows
def linfit(xs, ys):
    n = len(xs); mx = mp.fsum(xs)/n; my = mp.fsum(ys)/n
    sl = mp.fsum((x-mx)*(y-my) for x,y in zip(xs,ys))/mp.fsum((x-mx)**2 for x in xs)
    return my - sl*mx, sl
b0s = []
for A, ch in sorted(chains.items()):
    pts = sorted((mp.mpf(r["N"]-r["Z"])/2, R(r)) for r in ch if mp.mpf(r["N"]-r["Z"])/2 >= mp.mpf(3)/2)
    if len(pts) < 4: continue
    mids = [(pts[i][0]+pts[i+1][0])/2 for i in range(len(pts)-1)]
    d1 = [pts[i+1][1]-pts[i][1] for i in range(len(pts)-1)]
    b0, sl = linfit(mids, d1)
    b0s.append((A, b0, sl/2))      # d1 ~ b0 + 2*c2*t  => c2 = slope/2
db = {}
for lo, hi in BANDS:
    s = [x for x in b0s if lo <= x[0] <= hi]
    if s: db[f"{lo}-{hi}"] = {"n": len(s), "median_b0_MeV": mp.nstr(med([x[1] for x in s]), 5), "median_c2_MeV": mp.nstr(med([x[2] for x in s]), 5),
                              "median_valley_tz_b0_over_2absc2": mp.nstr(med([x[1]/(2*abs(x[2])) for x in s if x[2] != 0]), 5)}
pos = [(x[0], x[1]) for x in b0s if x[1] > 0]
sl_b0 = None
if len(pos) >= 4:
    xs = [mp.log(a) for a, _ in pos]; ys = [mp.log(b) for _, b in pos]
    mx = mp.fsum(xs)/len(xs); my = mp.fsum(ys)/len(ys)
    sl_b0 = mp.nstr(mp.fsum((x-mx)*(y-my) for x,y in zip(xs,ys))/mp.fsum((x-mx)**2 for x in xs), 5)
out["D0b_secant"] = {"chains": len(b0s), "chains_b0_positive": len(pos), "loglog_slope_b0_vs_A_positive_only": sl_b0, "bands": db,
                     "note": "model |Tz| cusp slope vs A is out['model_cusp_loglog_slope'] (straddling chains); b0 in MeV per unit T_z step"}
# ---- D0-c: even-A step-2 second differences, ee and oo subchains separately (strategy s3.2) ----
ev_ch = defaultdict(list)
for r in rows:
    if r["A"] % 2 == 0 and r["N"] >= r["Z"]: ev_ch[r["A"]].append(r)
dc = {"strict_min_Tz_ge_2": defaultdict(list), "min_Tz_ge_1": defaultdict(list)}
for A, ch in sorted(ev_ch.items()):
    by = {int(r["N"]-r["Z"])//2: R(r) for r in ch if (r["N"]-r["Z"]) % 2 == 0}
    for t in by:
        if t-2 in by and t+2 in by:
            val = (by[t-2] - 2*by[t] + by[t+2]) / 8 * A
            cls = "ee" if (( (A+ (2*t))//2) % 2 == 0) else "oo"   # N = A/2 + t ; ee iff N even (Z = A/2 - t same parity)
            if t-2 >= 2: dc["strict_min_Tz_ge_2"][(cls, A)].append(val)
            if t-2 >= 1: dc["min_Tz_ge_1"][(cls, A)].append(val)
res_c = {}
for k, dct in dc.items():
    res_c[k] = {}
    for cls in ("ee", "oo"):
        res_c[k][cls] = {}
        for lo, hi in BANDS:
            v = [x for (c, A), xs in dct.items() if c == cls and lo <= A <= hi for x in xs]
            if v: res_c[k][cls][f"{lo}-{hi}"] = {"n": len(v), "median_missing_c2A": mp.nstr(med(v), 5)}
out["D0c_even_A_step2"] = res_c
json.dump(out, open(os.path.join(HERE,"result.json"),"w"), indent=1, default=_mpf_strict_json_default)
print(json.dumps({k: out[k] for k in ("D0b_secant","D0c_even_A_step2")}, indent=1, default=_mpf_strict_json_default))
