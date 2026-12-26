"""Bond-class split of the strong edge budget as a comparison column. Model untouched; nothing wired."""
import sys, os, json, time
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD); sys.path.insert(0, os.path.join(HERE, "..", "composite_beta_error_split"))
import _path_bridge  # noqa: F401,E402  (puts computations/substrate on the path; qou-pa02)
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
import tetrahedral_3d_simplicial_binding as TB
from q_parameter import q_at
from codata_constants import M_E_MEV
from qou_substrate.witness import atomic_write_json
import composite_beta_error_split_probe as P
mpf = mp.mpf
rows, qn = P.load(); meas, bame = P.measured_set(); dqn = qn - P.QN_EXP
summ = json.load(open(os.path.join(COMPD, "mass-table-comprehensive.witness.json")))["data"]["summary"]
ev = TB.TetrahedralSimplicialEvaluator(q_at(85), mpf(str(M_E_MEV)), mpf(summ["m_p_pred_MeV"]), max_a=430)
ev._fcc_pts = TB.build_fcc_shell_ordering(430, layers=False); ev._comp_cache.clear(); ev._zn_cache.clear()
bu = ev.b_pair_mev; bl = bu * ev.w_like_ratio
need = set()
trans = []
for (A, Z), r in rows.items():
    s = rows.get((A, Z + 1))
    if s is None or (A, Z) not in meas or (A, Z) not in bame or (A, Z + 1) not in bame: continue
    trans.append((A, Z)); need.add((A, Z)); need.add((A, Z + 1))
cnt = {}; t0 = time.time()
for i, (A, Z) in enumerate(sorted(need)):
    if A < 2: continue
    c = ev.complex_for_a(A); pp, npf = c["p_pref"], c["n_pref"]; isp = [False] * A
    for k in (pp[:Z] if Z <= len(pp) else pp + npf[:Z - len(pp)]): isp[k] = True
    npn = sum(1 for u, v, _ in c["edge_caps"] if isp[u] != isp[v]); nall = len(c["edge_caps"])
    cnt[(A, Z)] = (npn, nall - npn)
    if i % 400 == 0: print(i, len(need), f"{time.time()-t0:.0f}s", flush=True)
import json as _j
dump = {f"{A},{Z}": [int(v[0]), int(v[1])] for (A, Z), v in sorted(cnt.items())}
_j.dump(dict(description="n_pn, n_like edge counts of the committed complex per nuclide (A,Z), for the 1009 beta- transitions' parents and daughters; from beta_bond_class_split_probe.py counting", b_unlike_MeV=str(bu), b_like_MeV=str(bl), counts=dump), open(os.path.join(HERE, "edge-counts-per-nuclide.json"), "w"))
print("wrote", len(dump))
