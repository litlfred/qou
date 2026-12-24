"""Conditional comparison: ladder spacing d(A) = d_radius(A) * F(A), F = harmonic or arithmetic mean coordination of the production FCC cluster.
Reading: conj coordination-stiffness (Lean: QOU.Nuclear.SymmetryContentIdentities.CoordinationStiffnessReading, no instance). Zero parameters; scope (a);
decoy null: d_radius * (A/40)^p scaled to the same median multiplier is NOT used; instead 400 decoys d_radius*(1/(1+k A^-p)), k in U(0.5,4), p in U(0.2,1), seeded."""
import sys, os, json, random
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD); sys.path.insert(0, os.path.join(COMPD, "probes", "spacing_vs_radius_law"))
import mpmath as mp
import spacing_radius_law_probe as P
import tetrahedral_3d_simplicial_binding as TB
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import _mpf_strict_json_default
from q_parameter import q_at
from codata_constants import M_E_MEV
P.DIAG = True
score, var = P.main()
set_compute_dps(40)
summ = json.load(open(os.path.join(COMPD, "mass-table-comprehensive.witness.json")))["data"]["summary"]
ev = TB.TetrahedralSimplicialEvaluator(q_at(85), mp.mpf(str(M_E_MEV)), mp.mpf(summ["m_p_pred_MeV"]), max_a=430)
ev._fcc_pts = TB.build_fcc_shell_ordering(430, layers=False); ev._comp_cache.clear(); ev._zn_cache.clear()
cache = {}
def deg(a):
    if a not in cache:
        c = ev.complex_for_a(a); d = [0]*a
        for u, v, _ in c["edge_caps"]: d[u] += 1; d[v] += 1
        cache[a] = d
    return cache[a]
fh = lambda a: 1/(mp.fsum(mp.mpf(12)/max(z,1) for z in deg(a))/a)
fa = lambda a: mp.fsum(mp.mpf(max(z,1))/12 for z in deg(a))/a
rad = var["radius"]
cands = {"radius": rad, "radius*F_harm": lambda a: rad(a)*fh(a), "radius*F_arith": lambda a: rad(a)*fa(a)}
res = {}
for k, f in cands.items():
    r = score(f); res[k] = {x: r[x] for x in ("bind_mean_pct","bind_median_pct","qbeta_median_pct","qbeta_pair_median_pct","qbeta_median_by_band")}
    res[k]["_q"] = r["_q"]; res[k]["_b"] = r["_b"]; print(k, res[k]["qbeta_median_pct"], res[k]["bind_median_pct"], flush=True)
random.seed(1206); nq=[]; nb=[]
for _ in range(200):
    kk = random.uniform(0.5,4); p = random.uniform(0.2,1)
    r = score(lambda a, kk=kk, p=p: rad(a)/(1+kk*mp.mpf(a)**(-p)))
    nq.append(r["_q"]); nb.append(r["_b"])
for k, r in res.items():
    qv = r.pop("_q"); bv = r.pop("_b")
    r["decoy_pct_qbeta"] = sum(1 for x in nq if x <= qv)/2
    r["decoy_pct_binding"] = sum(1 for x in nb if x <= bv)/2
res["null_range"] = {"qbeta": [mp.nstr(min(nq)*100,5), mp.nstr(max(nq)*100,5)], "binding": [mp.nstr(min(nb)*100,5), mp.nstr(max(nb)*100,5)]}
json.dump(res, open(os.path.join(HERE, "coordination_ladder_result.json"), "w"), indent=1, default=_mpf_strict_json_default)
print(json.dumps(res, indent=1, default=_mpf_strict_json_default))
