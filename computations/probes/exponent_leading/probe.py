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
from mpmath import log,exp,tanh,sinh  # noqa: E402
q=q_PIN; lam=log(q); need=F_REQ
X={'o=tanh(lam)':tanh(lam),'s=sinh(lam)':sinh(lam),'lam':lam,'t=2tanh(lam/2)':2*tanh(lam/2)}
def forms(x,k): return {'(1+x)^-k':(1+x)**-k,'1/(1+kx)':1/(1+k*x),'exp(-kx)':exp(-k*x),'(1-x)^k':(1-x)**k}
print('F_req',need)
for xn,x in X.items():
    print('==',xn,mp.nstr(x,8))
    for k in (1,2,3):
        for fn,F in forms(x,k).items():
            print(f'  k={k} {fn:9s} F={mp.nstr(F,7)} resid={mp.nstr((F/need-1)*100,3)}%')
    # implied k
    print('  implied k: (1+x)^-k',mp.nstr(-log(need)/log(1+x),6),' 1/(1+kx)',mp.nstr((1/need-1)/x,6),' exp(-kx)',mp.nstr(-log(need)/x,6),' (1-x)^k',mp.nstr(log(need)/log(1-x),6))
