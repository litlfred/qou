"""Diagnostic: composite beta-minus medians for production, + Pauli ladder, + T=1 pair bonus. E.json = production B and AME B per nuclide (from mass_table witness + ame2020)."""
import json,statistics as st
import sys, pathlib; sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[2])); import _path_bridge  # noqa: F401
from codata_constants import M_E_MEV, M_N_MEV_VALIDATION, M_P_MEV_VALIDATION
E=json.load(open(__import__('pathlib').Path(__file__).with_name('E.json'))); by={(r['Z'],r['N']):r for r in E}
O=json.load(open(__import__('pathlib').Path(__file__).with_name('per_transition.json')))
eps=float(__import__('json').load(open(__import__('pathlib').Path(__file__).resolve().parents[2] / 'pauli-ladder-conditional.witness.json'))['data']['inputs']['eps_F_MeV'])
def lad(n,d): m=n//2; return d*m*(m-1) if n%2==0 else d*m*m
def sh(N,Z):
    a=N+Z; d=8*eps/(3*a); mr=a/4; return lad(N,d)+lad(Z,d)-2*d*mr*(mr-1)
ME=float(M_E_MEV); DNP_T=float(M_N_MEV_VALIDATION - M_P_MEV_VALIDATION); DNP_M=0.8364328794247058; P=float(json.load(open(pathlib.Path(__file__).with_name('t1_interface_pairing_result.json')))['P_pred_MeV'])
res={'prod':[], 'pauli':[], 'pauli+pair':[]}; exo={k:0 for k in res}; bands={}
for o in O:
    Z,N=o['Z'],o['N']; p=by[(Z,N)]; d=by[(Z+1,N-1)]
    Qa=DNP_T-ME-p['B']+d['B']; Qp=DNP_M-ME-p['P']+d['P']
    pa=sh(N,Z)-sh(N-1,Z+1); s=1 if (Z%2 and N%2) else (-1 if (Z%2==0 and N%2==0) else 0)
    for k,Q in (('prod',Qp),('pauli',Qp+pa),('pauli+pair',Qp+pa+P*s)):
        res[k].append(abs(Q-Qa)/Qa); exo[k]+=Q>0
        bands.setdefault((k,o['A']>56 and (2 if o['A']>150 else 1) or 0),[]).append(abs(Q-Qa)/Qa)
for k in res: print(k,'median',round(st.median(res[k])*100,1),'mean',round(st.mean(res[k])*100,1),'exo',exo[k],'/',len(res[k]))
for k,v in sorted(bands.items()): print(k, len(v), round(st.median(v)*100,1))
