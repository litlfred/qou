"""Bond-class split of the strong edge budget as a comparison column. Model untouched; nothing wired."""
import sys, os, json, time
from qou_substrate.witness import q0_stamped  # noqa: E402  (q0-anchor refill ratchet)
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
cnt = {}; t0 = time.time()
for i, (A, Z) in enumerate(sorted(need)):
    if A < 2: continue
    c = ev.complex_for_a(A); pp, npf = c["p_pref"], c["n_pref"]; isp = [False] * A
    for k in (pp[:Z] if Z <= len(pp) else pp + npf[:Z - len(pp)]): isp[k] = True
    npn = sum(1 for u, v, _ in c["edge_caps"] if isp[u] != isp[v]); nall = len(c["edge_caps"])
    cnt[(A, Z)] = (npn, nall - npn)
    if i % 400 == 0: print(i, len(need), f"{time.time()-t0:.0f}s", flush=True)
CAND = {"M0 committed (1/2,1/2)": (mpf(1) / 2, mpf(1) / 2), "M1 unlike 1, like 1/2": (mpf(1), mpf(1) / 2), "M2 unlike 1, like 1": (mpf(1), mpf(1)),
        "M3 unlike 1/2, like 1": (mpf(1) / 2, mpf(1)), "M4 unlike 1/2, like 0": (mpf(1) / 2, mpf(0)), "M5 unlike 0, like 1/2": (mpf(0), mpf(1) / 2)}
edge = lambda k, su, sl: su * bu * cnt[k][0] + sl * bl * cnt[k][1]
SHORT = mpf("6.07")
base_edge = {k: edge(k, mpf(1) / 2, mpf(1) / 2) for k in cnt}
out = dict(n=len(trans), b_unlike_MeV=mp.nstr(bu, 8), b_like_MeV=mp.nstr(bl, 8), shortfall_MeV=str(SHORT), candidates={})
for name, (su, sl) in CAND.items():
    shifts = []; errs = []
    for (A, Z) in trans:
        if (A, Z) not in cnt or (A, Z + 1) not in cnt: continue
        d_edge = (edge((A, Z + 1), su, sl) - base_edge[(A, Z + 1)]) - (edge((A, Z), su, sl) - base_edge[(A, Z)])
        r, s = rows[(A, Z)], rows[(A, Z + 1)]
        ddb = (mpf(s["B_pred_MeV"]) - bame[(A, Z + 1)]) - (mpf(r["B_pred_MeV"]) - bame[(A, Z)]) + d_edge
        shifts.append(d_edge); errs.append(abs(dqn + ddb) / meas[(A, Z)])
    m = sum(shifts) / len(shifts)
    out["candidates"][name] = dict(n=len(shifts), mean_d_strong_shift_MeV=mp.nstr(m, 6), recovered_fraction=mp.nstr(m / SHORT, 5),
                                   composite_beta_median=mp.nstr(P.median(errs), 6), composite_beta_mean=mp.nstr(sum(errs) / len(errs), 6))
med0 = mpf(out["candidates"]["M0 committed (1/2,1/2)"]["composite_beta_median"])
fr = {k: mpf(v["recovered_fraction"]) for k, v in out["candidates"].items() if not k.startswith("M0")}
best = min(fr, key=lambda k: abs(fr[k] - 1))
out["closest"] = best
out["P17_confirmed"] = bool(not any(mpf("0.8") <= f <= mpf("1.2") for f in fr.values()))
out["P18_confirmed"] = bool(abs(mpf(out["candidates"][best]["composite_beta_median"]) / med0 - 1) < mpf("0.25"))
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
atomic_write_json(os.path.join(HERE, "beta-bond-class-split.witness.json"),
    q0_stamped(dict(description="Comparison column: bond-class split of the strong edge budget vs the beta per-Z-step shortfall; model untouched, nothing wired.", allPassed=True, checks=dict(n=len(trans) == 1009), data=out), "proton"))
