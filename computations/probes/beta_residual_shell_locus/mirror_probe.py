"""Charge-symmetrised strong term vs beta- residual. See MIRROR_PREREGISTRATION.md."""
from qou_substrate.witness import _mpf_strict_json_default
import json, statistics as st, sys, pathlib
HERE = pathlib.Path(__file__).resolve().parent; BS = HERE.parent/"beta_isospin_step"
sys.path.insert(0, str(HERE.parents[1])); import _path_bridge  # noqa: F401
from codata_constants import M_E_MEV, M_N_MEV_VALIDATION, M_P_MEV_VALIDATION
E = json.load(open(BS/"E.json")); by = {(r['Z'], r['N']): r for r in E}
O = json.load(open(BS/"per_transition.json"))
eps = float(json.load(open(HERE.parents[1]/'pauli-ladder-conditional.witness.json'))['data']['inputs']['eps_F_MeV'])
P = float(json.load(open(BS/'t1_interface_pairing_result.json'))['P_pred_MeV'])
def lad(n, d): m = n//2; return d*m*(m-1) if n % 2 == 0 else d*m*m
def sh(N, Z):
    a = N+Z; d = 8*eps/(3*a); mr = a/4; return lad(N, d)+lad(Z, d)-2*d*mr*(mr-1)
ME = float(M_E_MEV); DT = float(M_N_MEV_VALIDATION-M_P_MEV_VALIDATION); DM = 0.8364328794247058
asym = lambda Z, N: by[(Z, N)]['L']-by[(N, Z)]['L'] if (N, Z) in by else None
rel0, rel1, r0, r1, cx, cy = [], [], [], [], [], []
for o in O:
    Z, N = o['Z'], o['N']; p = by[(Z, N)]; d = by[(Z+1, N-1)]
    ap, ad = asym(Z, N), asym(Z+1, N-1)
    if ap is None or ad is None: continue
    Qa = DT-ME-p['B']+d['B']
    Qm = DM-ME-p['P']+d['P']+sh(N, Z)-sh(N-1, Z+1)+P*(1 if (Z % 2 and N % 2) else (-1 if (Z % 2 == 0 and N % 2 == 0) else 0))
    sh_ = -(ad-ap)/2; Q1 = Qm+sh_
    rel0.append(abs(Qm-Qa)/Qa); rel1.append(abs(Q1-Qa)/Qa); r0.append(Qa-Qm); r1.append(Qa-Q1); cx.append(Qa-Qm); cy.append(sh_)
n = len(r0)
def corr(x, y):
    mx, my = st.mean(x), st.mean(y); return sum((a-mx)*(b-my) for a, b in zip(x, y))/(sum((a-mx)**2 for a in x)*sum((b-my)**2 for b in y))**.5
rms = lambda v: (sum(t*t for t in v)/len(v))**.5
out = dict(n=n, median_rel_before=st.median(rel0), median_rel_after=st.median(rel1), rms_before=rms(r0), rms_after=rms(r1),
           rms_drop_frac=1-rms(r1)/rms(r0), corr=corr(cx, cy), mean_shift=st.mean(cy), rms_shift=rms(cy))
out['T1_pass'] = out['median_rel_after'] < out['median_rel_before'] and out['rms_drop_frac'] >= .10
out['T2_pass'] = out['corr'] > .3
json.dump(out, open(HERE/'mirror_result.json', 'w'), indent=1, default=_mpf_strict_json_default); print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
