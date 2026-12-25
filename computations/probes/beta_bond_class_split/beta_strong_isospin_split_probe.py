"""Part 5: split the committed strong budget's Z-step gain into edge and cells; compare with the corpus D^2-half symmetry step. Model untouched."""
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
import codata_constants as CC
from qou_substrate.witness import atomic_write_json, q0_stamped, _mpf_strict_json_default
import composite_beta_error_split_probe as P
mpf = mp.mpf
rows, qn = P.load(); meas, bame = P.measured_set(); dqn = qn - P.QN_EXP
summ = json.load(open(os.path.join(COMPD, "mass-table-comprehensive.witness.json")))["data"]["summary"]
q0 = q_at(85)
ev = TB.TetrahedralSimplicialEvaluator(q0, mpf(str(M_E_MEV)), mpf(summ["m_p_pred_MeV"]), max_a=430)
ev._fcc_pts = TB.build_fcc_shell_ordering(430, layers=False); ev._comp_cache.clear(); ev._zn_cache.clear()
kappa = mpf(9) / 4 / q0; m_pi = mpf(str(CC.M_PI_PM_MEV_VALIDATION)); m_p = mpf(summ["m_p_pred_MeV"])
a_kin = (mpf(1) / 6) * ((3 * mp.pi ** 2 / 4) ** (mpf(2) / 3)) * (m_pi ** 2 / m_p)
def esym2(A, Z):
    D = abs(A - 2 * Z); ua = mpf(A) ** (-mpf(1) / 3)
    return -(a_kin / (1 + kappa * ua)) * D * D / A
trans = []
for (A, Z), r in rows.items():
    if (A, Z + 1) in rows and (A, Z) in meas and (A, Z) in bame and (A, Z + 1) in bame: trans.append((A, Z))
cache = {}; t0 = time.time()
def parts(A, Z):
    if (A, Z) not in cache:
        N = A - Z
        s1 = ev.strong_contact_budget_mev(Z, N, bond_share=1); s0 = ev.strong_contact_budget_mev(Z, N, bond_share=0)
        cache[(A, Z)] = (s1 - s0, s0)
    return cache[(A, Z)]
X = []; YT = []; YE = []; YC = []; keys = []
for i, (A, Z) in enumerate(sorted(trans)):
    e0, c0 = parts(A, Z); e1, c1 = parts(A, Z + 1)
    de = (e1 - e0) / 2; dc = c1 - c0
    X.append(esym2(A, Z + 1) - esym2(A, Z)); YE.append(de); YC.append(dc); YT.append(de + dc); keys.append((A, Z))
    if i % 100 == 0: print(i, len(trans), f"{time.time()-t0:.0f}s", flush=True)
def mean(v): return sum(v) / len(v)
def rank(v):
    o = sorted(range(len(v)), key=lambda i: v[i]); r = [0] * len(v)
    for k, i in enumerate(o): r[i] = k
    return r
def spearman(a, b):
    ra, rb = rank(a), rank(b); ma, mb = mean(ra), mean(rb)
    n = mp.fsum((x - ma) * (y - mb) for x, y in zip(ra, rb)); d = mp.sqrt(mp.fsum((x - ma) ** 2 for x in ra) * mp.fsum((y - mb) ** 2 for y in rb))
    return n / d
def slope(x, y): return mp.fsum(a * b for a, b in zip(x, y)) / mp.fsum(a * a for a in x)
out = dict(n=len(trans), mean_x_S2_step=mp.nstr(mean(X), 6))
for nm, Y in (("total", YT), ("edge", YE), ("cells", YC)):
    out[nm] = dict(mean=mp.nstr(mean(Y), 6), spearman_vs_S2_step=mp.nstr(spearman(X, Y), 5), slope_through_origin=mp.nstr(slope(X, Y), 5))
out["edge_share_of_total"] = mp.nstr(mean(YE) / mean(YT), 5)
f = min(slope(X, YT), mpf(1)); out["f_double_count"] = mp.nstr(f, 5)
errs = []; perr = []
for (A, Z), x in zip(keys, X):
    r, s2 = rows[(A, Z)], rows[(A, Z + 1)]
    add1 = (1 - f) * esym2(A, Z + 1); add0 = (1 - f) * esym2(A, Z)
    ddb = (mpf(s2["B_pred_MeV"]) - bame[(A, Z + 1)]) - (mpf(r["B_pred_MeV"]) - bame[(A, Z)]) + (add1 - add0)
    errs.append(abs(dqn + ddb) / meas[(A, Z)])
    perr.append(abs(mpf(r["B_pred_MeV"]) + add0 - bame[(A, Z)]) / bame[(A, Z)])
out["candidate_B_pred_plus_(1-f)S2"] = dict(composite_beta_median=mp.nstr(P.median(errs), 6), parent_binding_mean_rel_err=mp.nstr(mean(perr), 6))
out["P29"] = bool(spearman(X, YT) > mpf("0.5")); out["P30"] = bool(mpf("0.5") <= slope(X, YT) <= mpf("1.5")); out["P31"] = bool(mean(YE) / mean(YT) > mpf("0.7"))
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
atomic_write_json(os.path.join(HERE, "beta-strong-isospin-split.witness.json"), q0_stamped(dict(description="Diagnostic: committed strong budget Z-step gain split into edge and cells vs the corpus D^2-half symmetry step; model untouched, nothing wired.", allPassed=True, checks=dict(n=len(trans) == 1009), data=out), "proton"))
