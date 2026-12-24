"""Issue 12270 / qou-o16c (reuses the row builder of asymmetry_on_contact_base): which part of the asymmetry energy is missing on the contact-budget base. Trials in PREREGISTRATION.md.
Diagnostic only (scope a); AME2020 is the comparison boundary; nothing wired. mpmath at 30 dps, no float64 arithmetic."""
import sys, os, json, time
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
ev._fcc_pts = TB.build_fcc_shell_ordering(430, layers=False); ev._comp_cache.clear(); ev._zn_cache.clear()  # radial = production
bl = ev.b_pair_mev * ev.w_like_ratio
half = mp.mpf(1) / 2
t0 = time.time(); rows = []
for e in ame:
    A = int(e["A"])
    if A < 16 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None: continue
    Z, N = int(e["Z"]), int(e["N"])
    c = ev.complex_for_a(A); pp, npf = c["p_pref"], c["n_pref"]; isp = [False] * A
    for i in (pp[:Z] if Z <= len(pp) else pp + npf[:Z - len(pp)]): isp[i] = True
    n_pn = sum(1 for u, v, _ in c["edge_caps"] if isp[u] != isp[v]); n_all = len(c["edge_caps"])
    edge = half * (ev.b_pair_mev * n_pn + bl * (n_all - n_pn))
    S = ev.strong_contact_budget_mev(Z, N)
    C = mp.mpf(coulomb_energy_mev(Z, A))
    rows.append(dict(Z=Z, N=N, A=A, B=mp.mpf(str(e["binding_energy_total_keV"])) / 1000, S=S, edge=edge, cells=S - edge, C=C))
    if len(rows) % 300 == 0: print(len(rows), f"{time.time()-t0:.0f}s", flush=True)
print(len(rows), "nuclides", f"{time.time()-t0:.0f}s", flush=True)


import pickle
def lsq(cols, ys):
    k=len(cols); M=mp.matrix(k,k); v=mp.matrix(k,1)
    for i in range(k):
        for j in range(k): M[i,j]=mp.fsum(a*b for a,b in zip(cols[i],cols[j]))
        v[i]=mp.fsum(a*b for a,b in zip(cols[i],ys))
    return mp.lu_solve(M,v)
med=lambda xs: sorted(xs)[len(xs)//2]
EPS_F=None
AKIN=mp.mpf("8.025")   # derived, PR 11262 / docs/audits/2026-12-04-pauli-ladder-asymmetry-and-odd-even.md (P1); not retuned
from collections import defaultdict
odd=[r for r in rows if r["A"]%2]
chains=defaultdict(list)
for r in odd: chains[r["A"]].append(r)
BANDS=((16,40),(41,90),(91,150),(151,250))
per=[]
for A,ch in sorted(chains.items()):
    if len(ch)<4: continue
    tz=[mp.mpf(r["N"]-r["Z"])/2 for r in ch]; one=[mp.mpf(1)]*len(ch); t2=[t*t for t in tz]
    ame=lsq([one,tz,t2],[r["B"]+r["C"] for r in ch])[2]*A      # strong part, corpus C added back
    mod=lsq([one,tz,t2],[r["S"] for r in ch])[2]*A
    lad=-4*AKIN
    per.append(dict(A=A,n=len(ch),ame=ame,mod=mod,mod_lad=mod+lad))
out={"n_rows":len(rows),"n_chains":len(per),"a_kin_MeV":str(AKIN)}
fr=lambda d,k: d[k]/d["ame"]
out["overall_fraction"]={"base":mp.nstr(med([fr(d,"mod") for d in per]),5),"M1":mp.nstr(med([fr(d,"mod_lad") for d in per]),5)}
bands={}
for lo,hi in BANDS:
    s=[d for d in per if lo<=d["A"]<=hi]
    if not s: continue
    bands[f"{lo}-{hi}"]={"n":len(s),"ame_c2A":mp.nstr(med([d["ame"] for d in s]),5),"model_c2A":mp.nstr(med([d["mod"] for d in s]),5),
      "base_fraction":mp.nstr(med([fr(d,"mod") for d in s]),4),"M1_fraction":mp.nstr(med([fr(d,"mod_lad") for d in s]),4),
      "post_M1_resid_c2A":mp.nstr(med([d["ame"]-d["mod_lad"] for d in s]),5),"medA":med([d["A"] for d in s])}
out["bands"]=bands
# P3: correlation of band-median post-M1 residual with A^{-1/3} and monotonic growth
xs=[mp.mpf(b["medA"])**(-mp.mpf(1)/3) for b in bands.values()]; ys=[mp.mpf(b["post_M1_resid_c2A"]) for b in bands.values()]
mx=mp.fsum(xs)/len(xs); my=mp.fsum(ys)/len(ys)
r=mp.fsum((x-mx)*(y-my) for x,y in zip(xs,ys))/mp.sqrt(mp.fsum((x-mx)**2 for x in xs)*mp.fsum((y-my)**2 for y in ys))
out["P3"]={"corr_resid_vs_A^-1/3":mp.nstr(r,5),"resid_by_band":[mp.nstr(y,5) for y in ys],"monotone_growing_magnitude":all(abs(ys[i+1])>abs(ys[i]) for i in range(len(ys)-1))}
# P4/P5/M3/M4: straddling odd-A chains A<=80
sk=[]
for A,ch in sorted(chains.items()):
    tz=[mp.mpf(r["N"]-r["Z"])/2 for r in ch]
    if len(ch)<6 or min(tz)>=0 or A>80: continue
    cols=[[mp.mpf(1)]*len(ch),tz,[t*t for t in tz],[abs(t) for t in tz]]
    ba=lsq(cols,[r["B"]+r["C"] for r in ch]); bm=lsq(cols,[r["S"] for r in ch])
    sk.append(dict(A=A,ac2=ba[2],acusp=ba[3],mc2=bm[2],mcusp=bm[3]))
out["straddle"]={"n":len(sk),"median_AME_c2":mp.nstr(med([d["ac2"] for d in sk]),5),"median_AME_cusp":mp.nstr(med([d["acusp"] for d in sk]),5),
  "median_model_cusp":mp.nstr(med([d["mcusp"] for d in sk]),5),
  "model_cusp_over_AME_cusp_median":mp.nstr(med([d["mcusp"]/d["acusp"] for d in sk if d["acusp"]!=0]),5),
  "M1_changes_model_cusp":False,
  "AME_cusp_over_c2_in_[0.5,2]_fraction":mp.nstr(mp.mpf(sum(1 for d in sk if d["ac2"]!=0 and 0.5<=d["acusp"]/d["ac2"]<=2))/len(sk),4),
  "AME_cusp_over_c2_median":mp.nstr(med([d["acusp"]/d["ac2"] for d in sk if d["ac2"]!=0]),5),
  "model_cusp_over_c2_median":mp.nstr(med([d["mcusp"]/d["mc2"] for d in sk if d["mc2"]!=0]),5)}
# M4 exact: T(T+1)-form two-coupling ratio for S=1/2 odd A, T=|Tz|: E = kappa*Cas4 + mu*(S(S+1)-T(T+1)); the T-dependence of the mu-term
# alone is -mu(T^2+T) -> cusp/c2 = 1; the Casimir part at fixed (S,T) supermultiplet adds no further T dependence beyond the spin-zero form
# kappa*(t^2)+8kappa*t quoted in NucleonSU4TwoCoupling (S=0): linear/quadratic = (8k-2mu)/(k-mu) = 5.36 at mu/k=-0.786.
rho=mp.mpf("-0.786"); out["M4"]={"S0_linear_over_quadratic":mp.nstr((8-2*rho)/(1-rho),5),"T(T+1)_only":"1"}
from qou_substrate.witness import WitnessBuilder as _WB, atomic_write_json, _mpf_strict_json_default as _mj
w={"probe":"asymmetry_shortfall","issue":12270,"data":out,"scriptFile":os.path.basename(__file__),"status":"diagnostic scope (a); preregistered; nothing wired; shell excluded; odd A"}
_WB.stamp_staleness_metadata(w,script_path=__file__,q0_anchor="proton",q0_anchor_reason="evaluator at q_at(85), proton pin")
atomic_write_json(os.path.join(HERE,"asymmetry-shortfall.witness.json"),w)
print(json.dumps(out,indent=1,default=_mj))
