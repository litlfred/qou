"""Illustration for P4: mu = D/C of the N50 candidate and of N50 itself at C_K = rho (q-1)/2.

q0 is the proton pin, used only to illustrate; no statement depends on it. compute precision from _precision.
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import sys
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[3]
for _p in ("tools/qou-substrate/python", "computations/substrate", "computations"):
    sys.path.insert(0, str(_ROOT / _p))

import mpmath as mp  # noqa: E402

from _precision import set_compute_dps  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402

set_compute_dps()
q = mp.mpf(Q_50_DIGIT_STR)  # proton pin, illustration only


def qint(n):
    return (q**n - q**(-n)) / (q - 1 / q)


rho = mp.sqrt(qint(2) * qint(3) / qint(4))
c_k = rho * (q - 1) / 2
rows = [
    ("N43(d) Thomas, any common normalisation", mp.mpf(1) / 2),
    ("N50 candidate q^-2 (q-1)/4 over C_K = 1/(2 rho q^2)", (q - 1) / (4 * q**2) / c_k),
    ("N50 value 11/500 over C_K", mp.mpf(11) / 500 / c_k),
]
print("rho =", mp.nstr(rho, 12), " C_K =", mp.nstr(c_k, 12))
print("chamber mu window: (1/4, 17/41) =", mp.nstr(mp.mpf(1) / 4, 6), mp.nstr(mp.mpf(17) / 41, 6))
for name, mu in rows:
    print(f"{name}: mu = {mp.nstr(mu, 10)}  in window: {mp.mpf(1)/4 < mu < mp.mpf(17)/41}")
