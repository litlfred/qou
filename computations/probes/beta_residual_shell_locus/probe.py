"""Shell-closure locus of the composite beta- residual. See PREREGISTRATION.md. Reuses beta_isospin_step/score.py inputs."""
from qou_substrate.witness import _mpf_strict_json_default
import json, statistics as st, sys, pathlib
HERE = pathlib.Path(__file__).resolve().parent
BS = HERE.parent / "beta_isospin_step"
sys.path.insert(0, str(HERE.parents[1])); import _path_bridge  # noqa: F401
from codata_constants import M_E_MEV, M_N_MEV_VALIDATION, M_P_MEV_VALIDATION
E = json.load(open(BS / "E.json")); by = {(r['Z'], r['N']): r for r in E}
O = json.load(open(BS / "per_transition.json"))
eps = float(json.load(open(HERE.parents[1] / 'pauli-ladder-conditional.witness.json'))['data']['inputs']['eps_F_MeV'])
P = float(json.load(open(BS / 't1_interface_pairing_result.json'))['P_pred_MeV'])
def lad(n, d): m = n // 2; return d*m*(m-1) if n % 2 == 0 else d*m*m
def sh(N, Z):
    a = N+Z; d = 8*eps/(3*a); mr = a/4; return lad(N, d)+lad(Z, d)-2*d*mr*(mr-1)
ME = float(M_E_MEV); DNP_T = float(M_N_MEV_VALIDATION - M_P_MEV_VALIDATION); DNP_M = 0.8364328794247058
MAG = (2, 8, 20, 28, 50, 82, 126)
near = lambda x: min(abs(x-m) for m in MAG) <= 2
rows = []
for o in O:
    Z, N = o['Z'], o['N']; p = by[(Z, N)]; d = by[(Z+1, N-1)]
    Qa = DNP_T-ME-p['B']+d['B']; Qm = DNP_M-ME-p['P']+d['P']
    Qm += sh(N, Z)-sh(N-1, Z+1) + P*(1 if (Z % 2 and N % 2) else (-1 if (Z % 2 == 0 and N % 2 == 0) else 0))
    r = Qa-Qm
    nm = near(N) or near(Z) or near(N-1) or near(Z+1)
    into = (N-1 in MAG) or (Z+1 in MAG)
    rows.append((o['A'], Z, N, r, nm, into))
n = len(rows); sq = sum(r*r for *_, r, _, _ in [(0,0,0,x[3],0,0) for x in rows])
nmr = [x for x in rows if x[4]]; f = len(nmr)/n; s = sum(x[3]**2 for x in nmr)/sq
t1 = s >= 2*f or (s >= 0.5 and f < 0.25)
into = [x[3] for x in rows if x[5]]
m = st.mean(into) if into else float('nan'); se = (st.stdev(into)/len(into)**.5) if len(into) > 1 else float('nan')
t2 = bool(into) and m > 0 and abs(m)/se > 3
grp = {}
for A, Z, N, r, *_ in rows: grp.setdefault((min(A//50, 5), (Z % 2, N % 2)), []).append(r)
res = [r - st.mean(grp[(min(A//50, 5), (Z % 2, N % 2))]) for A, Z, N, r, *_ in rows]
out = dict(n=n, frac_near_magic=f, share_sq_resid_near_magic=s, T1_pass=t1,
           n_into_closure=len(into), mean_r_into=m, se=se, T2_pass=t2,
           rms_r=(sum(x[3]**2 for x in rows)/n)**.5, rms_after_band_parity=(sum(x*x for x in res)/n)**.5,
           mean_r_all=st.mean(x[3] for x in rows))
json.dump(out, open(HERE/'result.json', 'w'), indent=1, default=_mpf_strict_json_default); print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
