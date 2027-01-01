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
import sympy as sp
q=sp.symbols('q',positive=True)
o=(q-1/q)/(q+1/q)
oo=2*o/(1+o**2)
print('C==D exact', sp.simplify(oo-sp.tanh(2*sp.log(q)).rewrite(sp.exp))==0)
print('(1+o)^2=(1+oo)(1+o^2) exact', sp.simplify((1+o)**2-(1+oo)*(1+o**2))==0)
qv=q_PIN
ov=((qv-1/qv)/(qv+1/qv)); oov=2*ov/(1+ov**2)
need=F_REQ
for n,F in [('P (1+o)^-2',(1+ov)**-2),('C 1/(1+o(+)o)',1/(1+oov)),('S 1/(1+o)',1/(1+ov)),('1/(1+2o)',1/(1+2*ov)),('(1-o)^2',(1-ov)**2)]:
    print(n,mp.nstr(F,8),mp.nstr((F/need-1)*100,4),'%')
print('geometric mean of P and C',mp.nstr(mp.sqrt((1+ov)**-2/(1+oov)),8))
