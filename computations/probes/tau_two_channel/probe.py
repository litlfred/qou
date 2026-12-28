"""PREREG.md: two-channel tau. Census volumes from SnapPy (periods); exact q algebra in mpmath at
high precision. Measured values only in the final comparison."""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parents[2] / "substrate"))
from _precision import set_compute_dps  # noqa: E402
import warnings; warnings.filterwarnings("ignore")
import snappy, mpmath as mp
set_compute_dps()
INPUTS = {"q0": "1.109978582751380", "m_mu_over_m_e": "206.7682827", "m_tau_over_m_e": "3477.23"}
vol = {w: mp.mpf(str(snappy.ManifoldHP("b++" + w).volume())) for w in ["LR", "LLR", "LLLLR", "LLLLLR"]}
out = [f"census volumes: {{RL: {mp.nstr(vol['LR'],15)}, R2L: {mp.nstr(vol['LLR'],15)}, R4L: {mp.nstr(vol['LLLLR'],15)}, R5L: {mp.nstr(vol['LLLLLR'],15)}}}"]
meas = mp.mpf(INPUTS["m_tau_over_m_e"]) / mp.mpf(INPUTS["m_mu_over_m_e"])


def rules(q):
    hb = 1 - 1 / q; h = q - 1 / q
    mu = vol["LR"] / hb**2
    r = {}
    for p in (0, 1, 2):
        r[f"C({p})"] = (vol["LR"] / hb**2 + h * vol["LLR"] / hb ** (2 + p)) / mu
        r[f"F({p})"] = 1 + h * hb ** (-p) * vol["LLLLLR"] / vol["LLLLR"]
    return r


q0 = mp.mpf(INPUTS["q0"])
out.append(f"q0 = {q0}, h = {mp.nstr(q0-1/q0,12)}, hbar = {mp.nstr(1-1/q0,12)}; measured tau/mu = {mp.nstr(meas,8)}")
R0 = rules(q0)
for k, v in R0.items():
    scan = [mp.nstr(rules(mp.mpf(x))[k], 4) for x in ("1.01", "1.05", "1.1", "1.2", "1.5", "2")]
    err = v / meas - 1
    out.append(f"{k}: tau/mu = {mp.nstr(v,10)}  err {mp.nstr(err*100,5)} %  {'PASS' if abs(err) < 0.01 else 'fail'}  scan q=1.01,1.05,1.1,1.2,1.5,2 -> {scan}")
open("probe.out.txt", "w").write("\n".join(out) + "\n"); print("\n".join(out))
