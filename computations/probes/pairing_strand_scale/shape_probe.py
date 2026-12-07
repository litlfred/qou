"""PREREGISTRATION_SHAPE.md. Diagnostic only."""
import sys, os, json, math
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path[:0] = [COMPD, os.path.join(COMPD, "substrate")]
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
import tetrahedral_3d_simplicial_binding as TB
from q_parameter import q_at
from codata_constants import M_E_MEV
summ = json.load(open(os.path.join(COMPD, "mass-table-comprehensive.witness.json")))["data"]["summary"]
ev = TB.TetrahedralSimplicialEvaluator(q_at(85), mp.mpf(str(M_E_MEV)), mp.mpf(summ["m_p_pred_MeV"]), max_a=430)
ev._fcc_pts = TB.build_fcc_shell_ordering(430, layers=False); ev._comp_cache.clear(); ev._zn_cache.clear()  # radial placement as in PR 12115
ame = json.load(open(os.path.join(COMPD, "data", "ame2020.json")), parse_float=str)["entries"]
Bm = {(int(e["Z"]), int(e["N"])): float(e["binding_energy_total_keV"])/1000 for e in ame if int(e["A"]) >= 4 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None}
S1 = json.load(open(os.path.join(HERE, "structure.witness.json")))["S1"]
bins = [(17,30),(31,56),(57,100),(101,150),(151,220),(221,400)]
pa = {b: [] for b in bins}
for (Z, N), b in Bm.items():
    for cond in (N % 2 and (Z, N-1) in Bm and (Z, N+1) in Bm, Z % 2 and (Z-1, N) in Bm and (Z+1, N) in Bm):
        if cond:
            for bb in bins:
                if bb[0] <= Z+N <= bb[1]: pa[bb].append(Z+N)
res = {"rows": []}
cN = [float(S1[f"{lo}-{hi}"]["N"][0]) for lo, hi in bins]
qb = q_at(85); bulk = float((qb**2 + 1 + qb**-2) ** 2 * (qb**4 + 1 + qb**-4))  # dim_q(27) = [3]^2[6]/[2] closed form (PairClosure27.dimq27_eq) at the pinned q
for (lo, hi), c in zip(bins, cN):
    v = sorted(pa[(lo, hi)]); A = v[len(v)//2]
    cx = ev.complex_for_a(A)
    ft = len(cx["tet_caps"])/(2*A); fe = len(cx["edge_caps"])/(6*A)
    res["rows"].append({"bin": f"{lo}-{hi}", "A": A, "c_measured_N": c, "f_tet": round(ft, 4), "f_edge": round(fe, 4),
                        "F1": round(bulk*ft, 2), "F2": round(bulk*fe, 2)})
def rms(key): return round(math.sqrt(sum(((r[key]-r["c_measured_N"])/r["c_measured_N"])**2 for r in res["rows"])/6), 3)
res["rms_rel"] = {"constant_29.43": round(math.sqrt(sum(((bulk-r["c_measured_N"])/r["c_measured_N"])**2 for r in res["rows"])/6), 3), "F1": rms("F1"), "F2": rms("F2")}
print(json.dumps(res, indent=1)); json.dump(res, open(os.path.join(HERE, "shape.witness.json"), "w"), indent=1)
