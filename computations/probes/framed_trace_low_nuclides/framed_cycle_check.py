"""Framed trace (N=2, tr(1)=1) of 3-strand words: path (tree) vs triangle (cycle). Scope (a)."""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import sys, os
sys.path[:0] = [os.path.join(os.path.dirname(__file__), p) for p in ("../..", "../../substrate")]
import mpmath as mp
from q_parameter import Q_MP as q
from _precision import set_compute_dps
set_compute_dps(30)
h = q - 1/q; z = q**3/(q**2+1); mu = q + 1/q; f = lambda e: q**(-2*e)
cells = {
 "path sigma1 sigma2 (tree, e=2)": z*z,
 "triangle sigma1 sigma2 sigma1 (cycle, e=3)": z*(h*z+1),
}
for k, t in cells.items():
    e = int(k.split("e=")[1].rstrip(")"))
    print(k, "raw", mp.nstr(t, 12), "framed", mp.nstr(t*f(e), 12))
print("tree prediction 1/[2]^2 =", mp.nstr(1/mu**2, 12))
print("triangle framed / tree prediction =", mp.nstr(z*(h*z+1)*f(3)*mu**2, 12))
