"""qou-8d6i strategy file (user upload 2026-12-06), Steps 1-3: D0 one-sided vs straddling filter, harmonic/arithmetic coordination factors, secant-bias check.
Scope (a) diagnostic; nothing wired; AME2020 is the comparison boundary; mpmath 30 dps. Row builder reused from asymmetry_shortfall (production radial order, corpus Coulomb)."""
import sys, os, json, time, pickle
from collections import defaultdict
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD)
import mpmath as mp
from qou_substrate.precision import set_compute_dps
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
json.dump(out, open(os.path.join(HERE,"result.json"),"w"), indent=1, default=str)
print(json.dumps(out, indent=1, default=str))
