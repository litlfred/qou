"""Part 15 emission: face, tetrahedron and hinge cap sums and mixed-class cap sums per nuclide, from the committed complex. Model untouched; nothing wired."""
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
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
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
cells = {}; per_a = {}; t0 = time.time()
ssum = lambda xs: mp.nstr(mp.fsum(xs), 25)
for i, (A, Z) in enumerate(sorted(need)):
    if A < 4: continue
    c = ev.complex_for_a(A); pp, npf = c["p_pref"], c["n_pref"]; N = A - Z; zl = min(Z, N); isp = [False] * A
    for k in (pp[:zl] if zl <= len(pp) else pp + npf[:zl - len(pp)]): isp[k] = True
    if A not in per_a:
        per_a[A] = dict(n_edge=len(c["edge_caps"]), n_tri=len(c["tri_caps"]), n_tet=len(c["tet_caps"]), n_hinge=len(c["hinge_caps"]),
                        tri_cap_sum=ssum(x[3] for x in c["tri_caps"]), tet_cap_sum=ssum(x[4] for x in c["tet_caps"]), hinge_cap_sum=ssum(x[4] for x in c["hinge_caps"]))
    cells[f"{A},{Z}"] = dict(
        tri_mixed_cap=ssum(cc for i2, j, k, cc in c["tri_caps"] if (isp[i2] + isp[j] + isp[k]) in (1, 2)),
        tet_two_cap=ssum(cc for i2, j, k, m, cc in c["tet_caps"] if isp[i2] + isp[j] + isp[k] + isp[m] == 2),
        hinge_two_cap=ssum(cc for _u, _v, t1, t2, cc in c["hinge_caps"] if sum(isp[x] for x in t1) == 2 and sum(isp[x] for x in t2) == 2))
    if i % 100 == 0: print(i, len(need), f"{time.time()-t0:.0f}s", flush=True)
dump = dict(description="Cap sums of the faces, tetrahedra and hinges of the committed complex per A, and the mixed-class cap sums per nuclide (mirror rule z_lab = min(Z,N)), for the parents and daughters of the 1009 beta- transitions. Same counting as strong_contact_budget_mev. Emission only; model untouched.",
            w_face_MeV=mp.nstr(ev.b_pair_mev * ev.rho_q1, 25), w_tet_MeV=mp.nstr(ev.b_pair_mev * ev.rho_q1 ** 2, 25), w_hinge_MeV=mp.nstr(ev.w_hinge, 25), per_A=per_a, per_nuclide=cells)
json.dump(dump, open(os.path.join(HERE, "cell-counts-per-nuclide.json"), "w"), indent=0, default=_mpf_strict_json_default)
print("wrote", len(cells), len(per_a))
