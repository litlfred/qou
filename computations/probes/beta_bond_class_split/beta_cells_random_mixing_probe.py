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
def p_ref(A):
    return parts(A, A // 2)[1]
rm = []; obs = []; keys = []
for (A, Z) in sorted(trans):
    if A % 2: continue
    _, c0 = parts(A, Z); _, c1 = parts(A, Z + 1); cref = p_ref(A)
    p0 = mpf(Z) / A; p1 = mpf(Z + 1) / A
    # random-mixing prediction of the cells step from the N=Z reference: cells ~ cref * 4 p (1-p) (mirror: p = min(Z,N)/A)
    q = lambda z, a: (min(z, a - z) / mpf(a))
    pr = cref * 4 * (q(Z + 1, A) * (1 - q(Z + 1, A)) - q(Z, A) * (1 - q(Z, A)))
    rm.append(pr); obs.append(c1 - c0); keys.append((A, Z))
def mean(v): return sum(v) / len(v)
def rank(v):
    o = sorted(range(len(v)), key=lambda i: v[i]); r = [0] * len(v)
    for k, i in enumerate(o): r[i] = k
    return r
def spearman(a, b):
    ra, rb = rank(a), rank(b); ma, mb = mean(ra), mean(rb)
    n = mp.fsum((x - ma) * (y - mb) for x, y in zip(ra, rb)); d = mp.sqrt(mp.fsum((x - ma) ** 2 for x in ra) * mp.fsum((y - mb) ** 2 for y in rb))
    return n / d
out = dict(n=len(keys), mean_obs_cells_step=mp.nstr(mean(obs), 6), mean_randommix_cells_step=mp.nstr(mean(rm), 6), spearman=mp.nstr(spearman(rm, obs), 5), slope=mp.nstr(mp.fsum(a * b for a, b in zip(rm, obs)) / mp.fsum(a * a for a in rm), 5))
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
atomic_write_json(os.path.join(HERE, "beta-cells-random-mixing.witness.json"), q0_stamped(dict(description="Diagnostic: committed cells Z-step vs a random-mixing (charge-independent) form cref*4p(1-p); model untouched.", allPassed=True, checks=dict(n=len(keys) > 0), data=out), "proton"))
sys.exit(0)
