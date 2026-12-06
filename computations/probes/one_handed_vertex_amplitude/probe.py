import sys, json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3]
for _p in ('computations','computations/qbeta','tools/qou-substrate/python'): sys.path.insert(0,str(ROOT/_p))
from mpmath import mp, mpf, tanh, log
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at
q=mpf(str(q_at())); o=tanh(log(q))
_m=json.load(open(ROOT/'computations/probes/tau_n_rc_gA_matrix/result.json'))
tau0=mpf(str(_m[3]['tau']))   # shared-G, Seng/CMS baseline row
tau_t=tau0/(1+mpf(str(_m[3]['err_pct']))/100)
Freq=mpf(json.load(open(ROOT/'computations/probes/neutron_vertex_factor/result.json'))['F_req'])
cands={'(1+o)^-2':(1+o)**-2,'1/(1+2o)':1/(1+2*o),'(1-o)^2':(1-o)**2,'q^-4 (2 vtx)':q**-4,'q^-2 (1 vtx)':q**-2,'uniform':mpf(1),'(1+o)^-1 (1 vtx)':1/(1+o)}
print('o',o,'(1+o)/(1-o)=q^2',(1+o)/(1-o),q**2)
for k,R in cands.items():
    tau=tau0/R   # rate factor R multiplies the rate
    print(f'{k:18s} R={mp.nstr(R,6)} tau={mp.nstr(tau,6)} err%={mp.nstr((tau/tau_t-1)*100,4)}  vs F_req {mp.nstr((R/Freq-1)*100,3)}%  Q-equiv R^(1/5)={mp.nstr(R**mpf('0.2'),6)}')
