import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import sys, json
from pathlib import Path
_ROOT = Path(__file__).resolve().parents[3]
for _p in ("tools/qou-substrate/python","computations/substrate","computations","computations/probes"):
    sys.path.insert(0, str(_ROOT / _p))
import mpmath as mp  # noqa: E402
from mpmath import mpf  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from q_parameter import Q_MP  # noqa: E402
set_compute_dps(30)
q_PIN = Q_MP
F_REQ = mpf(json.loads((Path(__file__).resolve().parents[1]/"neutron_vertex_factor"/"result.json").read_text())["F_req"])
import random
def vals(q):
    o=(q-1/q)/(q+1/q); t=q+1/q; q2=lambda n:(q**n-q**-n)/(q-1/q)
    return o,{'1':mpf(1),'[3]/[2]^2':q2(3)/q2(2)**2,'1/[2]^2':1/q2(2)**2,'[2]^2/[3]':q2(2)**2/q2(3),
     'q^-2':q**-2,'q^2':q**2,'1-o^2':1-o*o,'1/(1+o^2)':1/(1+o*o),'1+o^2':1+o*o,'2/[2]^2':2/q2(2)**2,
     '[3]/[2]^3':q2(3)/q2(2)**3,'1/[3]':1/q2(3),'o':o,'2o':2*o,'1-o':1-o,'(1-o)^2':(1-o)**2,'1/2':mpf(1)/2,'1/3':mpf(1)/3,'2/5':mpf(2)/5}
q=q_PIN; need=F_REQ
o,V=vals(q)
w=(1/need-1-2*o)/o**2
w2=(need-1+2*o)/o**2
print('w (1/F=1+2o+w o^2)=',mp.nstr(w,8),'  w2 (F=1-2o+w2 o^2)=',mp.nstr(w2,8))
for name,wt in (('w',w),('w2',w2)):
    print('--',name)
    for k,v in V.items():
        d=abs(v/wt-1)*100
        if d<10: print('  ',k,mp.nstr(v,6),'dev %',mp.nstr(d,3))
# decoy: same candidate list at wrong q, and random small rationals
random.seed(1)
hits=0;N=2000
for _ in range(N):
    a,b=random.randint(1,9),random.randint(1,9)
    if abs(mpf(a)/b/w-1)<0.01: hits+=1
print('decoy rational a/b (1..9) within 1 % of w:',hits,'/',N)
q3=mpf(13)/10; o3,V3=vals(q3)
w3=(1/need-1-2*o3)/o3**2
print('decoy q=1.3 w=',mp.nstr(w3,6),[k for k,v in V3.items() if abs(v/w3-1)<0.01])
