from qou_substrate.constants import q_muon_at  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default, WitnessBuilder as _WB
from qou_substrate.witness import q0_stamped  # noqa: E402
import json
from qou_substrate.precision import set_compute_dps  # noqa: E402
from mpmath import mp,mpf,sqrt,cbrt
set_compute_dps(30)
hbarc=mpf('197.3269804'); mpi=mpf('139.57039'); lam=hbarc/mpi
rho0=mpf('0.170')
d=cbrt(sqrt(2)/rho0); print("d fm",d,"d/lam",d/lam,"lam",lam)
rho=lambda x: sqrt(2)/(x*lam)**3
res={"lam_fm":str(lam),"d_cook_fm":str(d),"d_over_lam":str(d/lam)}
for name,x in [("3/2",mpf(3)/2),("d*",mpf('1.4746')),("1.37",mpf('1.37')),("1.45",mpf('1.45'))]:
    r=rho(x); print(name,r,r/rho0-1); res[name]=dict(rho=str(r),rel=str(r/rho0-1))
q0=q_muon_at(30)
fam={"q0^3":q0**3,"q0^4":q0**4,"1+1/2":mpf(3)/2,"1+1/3":mpf(4)/3}
t=d/lam
for k,v in fam.items(): print(k,v,v/t-1); res[k]=dict(v=str(v),rel=str(v/t-1))
json.dump(_WB.stamp_staleness_metadata(q0_stamped(res,"independent","q0 appears only as a hardcoded comparison literal for candidate d/lambda ratios; the anchor is not read"), script_path=__file__, engine="mpmath", q0_anchor=False),open("cook-density.witness.json","w"),indent=1, default=_mpf_strict_json_default)
