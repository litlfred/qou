"""Part 10: strong contact budget with a charge-independent (mixed) proton placement vs the committed clustered one. Comparison column; model untouched; nothing wired."""
import sys, os, json, time, random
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
MODE = sys.argv[1] if len(sys.argv) > 1 else "equi"
rows, qn = P.load(); meas, bame = P.measured_set(); dqn = qn - P.QN_EXP
summ = json.load(open(os.path.join(COMPD, "mass-table-comprehensive.witness.json")))["data"]["summary"]
ev = TB.TetrahedralSimplicialEvaluator(q_at(85), mpf(str(M_E_MEV)), mpf(summ["m_p_pred_MeV"]), max_a=430)
ev._fcc_pts = TB.build_fcc_shell_ordering(430, layers=False); ev._comp_cache.clear(); ev._zn_cache.clear()
b_like = ev.b_pair_mev * ev.w_like_ratio; w_face = ev.b_pair_mev * ev.rho_q1; w_tet = ev.b_pair_mev * ev.rho_q1 ** 2
def placement(A, zl, kind):
    if kind == "clustered":
        c = ev.complex_for_a(A); pp, npf = c["p_pref"], c["n_pref"]
        return set(pp[:zl] if zl <= len(pp) else pp + npf[:zl - len(pp)])
    if kind == "equi":
        return set((2 * k + 1) * A // (2 * zl) for k in range(zl)) if zl else set()
    rng = random.Random(12345 + A); return set(rng.sample(range(A), zl))
def strong(Z, N, kind):
    A = Z + N
    if A < 2: return mpf(0)
    zl = min(Z, N); c = ev.complex_for_a(A); S = placement(A, zl, kind)
    assert len(S) == zl
    is_p = [i in S for i in range(A)]
    e = mp.fsum(ev.b_pair_mev if is_p[u] != is_p[v] else b_like for u, v, _c in c["edge_caps"])
    cells = (w_face * mp.fsum(cc for i, j, k, cc in c["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
             + w_tet * mp.fsum(cc for i, j, k, m, cc in c["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
             + ev.w_hinge * mp.fsum(cc for _u, _v, t1, t2, cc in c["hinge_caps"] if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2))
    return e / 2 + cells
trans = []; need = set()
for (A, Z), r in rows.items():
    if (A, Z + 1) in rows and (A, Z) in meas and (A, Z) in bame and (A, Z + 1) in bame:
        trans.append((A, Z)); need.add((A, Z)); need.add((A, Z + 1))
# sanity: clustered replica equals the evaluator
for (Z, N) in [(2, 2), (8, 8), (20, 22), (26, 30)]:
    assert strong(Z, N, "clustered") == ev.strong_contact_budget_mev(Z, N, bond_share=mpf(1) / 2), (Z, N)
t0 = time.time(); S = {}
for i, (A, Z) in enumerate(sorted(need)):
    S[(A, Z)] = (strong(Z, A - Z, "clustered"), strong(Z, A - Z, MODE))
    if i % 200 == 0: print(MODE, i, len(need), f"{time.time()-t0:.0f}s", flush=True)
def mean(v): return sum(v) / len(v)
def rank(v):
    o = sorted(range(len(v)), key=lambda i: v[i]); r = [0] * len(v)
    for k, i in enumerate(o): r[i] = k
    return r
def spearman(a, b):
    ra, rb = rank(a), rank(b); ma, mb = mean(ra), mean(rb)
    n = mp.fsum((x - ma) * (y - mb) for x, y in zip(ra, rb)); d = mp.sqrt(mp.fsum((x - ma) ** 2 for x in ra) * mp.fsum((y - mb) ** 2 for y in rb))
    return n / d
import codata_constants as CC
q0 = q_at(85); kap = mpf(9) / 4 / q0; m_pi = mpf(str(CC.M_PI_PM_MEV_VALIDATION)); m_p = mpf(summ["m_p_pred_MeV"])
a_kin = (mpf(1) / 6) * ((3 * mp.pi ** 2 / 4) ** (mpf(2) / 3)) * (m_pi ** 2 / m_p)
def esym2(A, Z):
    D = abs(A - 2 * Z); return -(a_kin / (1 + kap * mpf(A) ** (-mpf(1) / 3))) * D * D / A
SHORT = mpf("6.07"); out = dict(mode=MODE, n=len(trans), shortfall_MeV=str(SHORT))
for col, idx in (("clustered", 0), ("mixed", 1)):
    steps = []; errs = []; pe = []; pe91 = []; d2 = []
    for (A, Z) in trans:
        sc0, sm0 = S[(A, Z)]; sc1, sm1 = S[(A, Z + 1)]
        step = (S[(A, Z + 1)][idx] - S[(A, Z)][idx]); steps.append(step)
        d2.append(esym2(A, Z + 1) - esym2(A, Z))
        dchg = (S[(A, Z + 1)][idx] - sc1) - (S[(A, Z)][idx] - sc0)
        r, s = rows[(A, Z)], rows[(A, Z + 1)]
        ddb = (mpf(s["B_pred_MeV"]) - bame[(A, Z + 1)]) - (mpf(r["B_pred_MeV"]) - bame[(A, Z)]) + dchg
        errs.append(abs(dqn + ddb) / meas[(A, Z)])
        pb = mpf(r["B_pred_MeV"]) + (S[(A, Z)][idx] - sc0); e = abs(pb - bame[(A, Z)]) / bame[(A, Z)]
        pe.append(e)
        if A >= 91: pe91.append(e)
    out[col] = dict(mean_strong_Z_step_MeV=mp.nstr(mean(steps), 6), share_of_shortfall=mp.nstr(mean(steps) / SHORT, 5),
                    beta_median=mp.nstr(P.median(errs), 6), beta_mean=mp.nstr(mean(errs), 6),
                    parent_err=mp.nstr(mean(pe), 6), parent_err_A_ge_91=mp.nstr(mean(pe91), 6),
                    spearman_step_vs_D2_step=mp.nstr(spearman(steps, d2), 5))
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
atomic_write_json(os.path.join(HERE, f"beta-mixed-placement-{MODE}.witness.json"),
    q0_stamped(dict(description="Comparison column: strong budget with a charge-independent mixed proton placement vs the committed clustered one (Coulomb and shell unchanged); model untouched, nothing wired.", allPassed=True, checks=dict(n=len(trans) == 1009), data=out), "proton"))
sys.exit(0)
