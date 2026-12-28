"""PREREG.md: multiplicative generation step. Census periods via SnapPy; measured values only in the comparison."""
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
INPUTS = {"q0": "1.109978582751380", "m_mu_over_m_e": "206.7682827", "m_tau_over_m_e": "3477.23", "sig_tau_over_m_e": "0.176"}
vR = mp.mpf(str(snappy.ManifoldHP("b++LLLR").volume())) / mp.mpf(str(snappy.ManifoldHP("b++LR").volume()))
meas = mp.mpf(INPUTS["m_tau_over_m_e"]) / mp.mpf(INPUTS["m_mu_over_m_e"])
sig = mp.mpf(INPUTS["sig_tau_over_m_e"]) / mp.mpf(INPUTS["m_mu_over_m_e"])


def rules(q):
    hb = 1 - 1 / q
    lam = {"1": 1, "q^2": q**2, "q^-2": q**-2, "(q^2+q^-2)/2": (q**2 + q**-2) / 2}
    return {f"R={Rn}, lam={ln}": R * l / hb for Rn, R in (("1", 1), ("VolRatio", vR)) for ln, l in lam.items()}


q0 = mp.mpf(INPUTS["q0"])
out = [f"Vol(R3L)/Vol(RL) = {mp.nstr(vR, 15)}; measured tau/mu = {mp.nstr(meas, 8)} +- {mp.nstr(sig, 2)}"]
for k, v in rules(q0).items():
    scan = [mp.nstr(rules(mp.mpf(x))[k], 4) for x in ("1.01", "1.05", "1.1", "1.2", "1.5", "2")]
    err = v / meas - 1
    out.append(f"{k}: {mp.nstr(v, 10)}  err {mp.nstr(err*100, 5)} % ({mp.nstr(err*1e6, 6)} ppm, {mp.nstr((v-meas)/sig, 4)} sigma)  {'PASS' if abs(err) < 0.01 else 'fail'}  scan -> {scan}")
open("probe.out.txt", "w").write("\n".join(out) + "\n"); print("\n".join(out))
