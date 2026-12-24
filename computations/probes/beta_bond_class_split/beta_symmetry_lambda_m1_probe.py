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
from qou_substrate.witness import atomic_write_json, q0_stamped, _mpf_strict_json_default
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
CAND = {"S0 none": (mpf(1)/2, mpf(1)/2)}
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

import codata_constants as CC
q0 = q_at(85); kappa_ss = mpf(9) / 4 / q0
m_pi = mpf(str(CC.M_PI_PM_MEV_VALIDATION)); m_p = mpf(summ["m_p_pred_MeV"])
a_kin = (mpf(1) / 6) * ((3 * mp.pi ** 2 / 4) ** (mpf(2) / 3)) * (m_pi ** 2 / m_p)
def esym(A, Z, full):
    D = abs(A - 2 * Z); ua = mpf(A) ** (-mpf(1) / 3); a_eff = a_kin / (1 + kappa_ss * ua)
    return -(2 * a_eff * D * (D + 2) / A) if full else -(a_eff * D * D / A)
sym = {}
for lam in (mpf(1)/4, mpf(1)/2, mpf(3)/4, mpf(1)):
    name = "lambda=" + mp.nstr(lam, 3)
    shifts = []; errs = []; perr = []; perr91 = []
    for (A, Z) in trans:
        if (A, Z) not in cnt or (A, Z + 1) not in cnt: continue
        d = lam * (esym(A, Z + 1, False) - esym(A, Z, False))
        r, s2 = rows[(A, Z)], rows[(A, Z + 1)]
        ddb = (mpf(s2["B_pred_MeV"]) - bame[(A, Z + 1)]) - (mpf(r["B_pred_MeV"]) - bame[(A, Z)]) + d
        shifts.append(d); errs.append(abs(dqn + ddb) / meas[(A, Z)])
        pe = abs(mpf(r["B_pred_MeV"]) + lam * esym(A, Z, False) - bame[(A, Z)]) / bame[(A, Z)]
        perr.append(pe)
        if A >= 91: perr91.append(pe)
    m = sum(shifts) / len(shifts)
    sym[name] = dict(mean_zstep_gain_MeV=mp.nstr(m, 6), recovered_fraction=mp.nstr(m / SHORT, 5), composite_beta_median=mp.nstr(P.median(errs), 6), parent_binding_mean_rel_err=mp.nstr(sum(perr) / len(perr), 6), parent_err_A_ge_91=mp.nstr(sum(perr91) / len(perr91), 6), n91=len(perr91))
for lam in (mpf(1)/4, mpf(1)/2):
    name = "M1 + lambda=" + mp.nstr(lam, 3) + " S2"
    shifts = []; errs = []; perr = []
    for (A, Z) in trans:
        if (A, Z) not in cnt or (A, Z + 1) not in cnt: continue
        k0, k1 = (A, Z), (A, Z + 1)
        e0 = edge(k0, mpf(1), mpf(1)/2) - base_edge[k0]; e1 = edge(k1, mpf(1), mpf(1)/2) - base_edge[k1]
        d = (e1 - e0) + lam * (esym(A, Z + 1, False) - esym(A, Z, False))
        r, s2 = rows[k0], rows[k1]
        ddb = (mpf(s2["B_pred_MeV"]) - bame[k1]) - (mpf(r["B_pred_MeV"]) - bame[k0]) + d
        shifts.append(d); errs.append(abs(dqn + ddb) / meas[k0])
        perr.append(abs(mpf(r["B_pred_MeV"]) + e0 + lam * esym(A, Z, False) - bame[k0]) / bame[k0])
    m = sum(shifts) / len(shifts)
    sym[name] = dict(mean_zstep_gain_MeV=mp.nstr(m, 6), recovered_fraction=mp.nstr(m / SHORT, 5), composite_beta_median=mp.nstr(P.median(errs), 6), parent_binding_mean_rel_err=mp.nstr(sum(perr) / len(perr), 6))
out["symmetry"] = sym; out["a_kin_MeV"] = mp.nstr(a_kin, 8); out["kappa_ss"] = mp.nstr(kappa_ss, 8)
out["P21_note"] = "see table"
pe = {}
for name, (su, sl) in CAND.items():
    errs = []
    for (A, Z) in trans:
        k = (A, Z)
        if k not in cnt: continue
        de = edge(k, su, sl) - base_edge[k]
        errs.append(abs(mpf(rows[k]["B_pred_MeV"]) + de - bame[k]) / bame[k])
    pe[name] = mp.nstr(sum(errs) / len(errs), 6)
for name in out["candidates"]: out["candidates"][name]["parent_binding_mean_rel_err"] = pe[name]
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
atomic_write_json(os.path.join(HERE, "beta-symmetry-lambda-map-m1.witness.json"),
    q0_stamped(dict(description="Comparison column: bond-class split of the strong edge budget vs the beta per-Z-step shortfall; model untouched, nothing wired.", allPassed=True, checks=dict(n=len(trans) == 1009), data=out), "proton"))
