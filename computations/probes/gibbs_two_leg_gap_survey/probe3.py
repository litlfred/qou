import mpmath as mp, json
import sys
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3]
for _p in ('computations','computations/qbeta','tools/qou-substrate/python'): sys.path.insert(0,str(ROOT/_p))
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at
from qou_substrate.witness import atomic_write_json, _mpf_strict_json_default  # noqa: E402
q=mp.mp.mpf(str(q_at())); o=(q**2-1)/(q**2+1)
Freq=mp.mpf(json.load(open(ROOT/'computations/probes/neutron_vertex_factor/result.json'))['F_req'])
c={'(1+o)^-2':(1+o)**-2,'(1+o)^-3':(1+o)**-3,'(1+o)^-4':(1+o)**-4,'(1-o^2)^-2 (E.F product)':(1-o**2)**-2,'1/(1+2o)':1/(1+2*o),'(1-o)^-2 (F)':(1-o)**-2}
res={'q0':mp.nstr(q,12),'o':mp.nstr(o,8),'F_req':mp.nstr(Freq,8),
 'T_V1_F_over_E':mp.nstr(((1-o)**-2)/((1+o)**-2),10),'T_V1_q4':mp.nstr(q**4,10),
 'T_V3':{k:{'amp':mp.nstr(v,8),'rate(amp^2)':mp.nstr(v**2,8),'dev_vs_Freq_pct':mp.nstr((v/Freq-1)*100,4)} for k,v in c.items()}}
print(json.dumps(res,indent=1,default=_mpf_strict_json_default)); atomic_write_json('computations/probes/gibbs_two_leg_gap_survey/probe3_out.json',res,indent=1)
