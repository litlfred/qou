"""PREREG.md: vertex inside the trace. Exact sympy characters (from lepton_folding_tower); SnapPy periods."""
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
import sympy as sp, snappy, mpmath as mp
set_compute_dps()
INPUTS = {"q0": "1.109978582751380", "m_mu_over_m_e": "206.7682827", "m_tau_over_m_e": "3477.23", "sig_tau_over_m_e": "0.176"}
q = sp.symbols("q", positive=True)
# connector values from lepton_folding_tower/probe.out.txt (exact, conjugacy invariant)
W = {"trM": (q**2 / (q**2 + 1) ** 2, (q**6 + q**2 - 1) / (q**2 * (q**2 + 1) ** 2)),
     "chi21": ((q**4 - q**2 + 1) / q**2, (q**8 - q**6 + q**4 - q**2 + 1) / q**4)}
vR = mp.mpf(str(snappy.ManifoldHP("b++LLLR").volume())) / mp.mpf(str(snappy.ManifoldHP("b++LR").volume()))
meas = mp.mpf(INPUTS["m_tau_over_m_e"]) / mp.mpf(INPUTS["m_mu_over_m_e"])
sig = mp.mpf(INPUTS["sig_tau_over_m_e"]) / mp.mpf(INPUTS["m_mu_over_m_e"])
out = [f"measured tau/mu = {mp.nstr(meas, 8)} +- {mp.nstr(sig, 2)}"]
for wn, (wm, wt) in W.items():
    ratio = sp.factor(sp.simplify(wt / wm))
    out.append(f"W={wn}: W_tau/W_mu = {ratio}")
    for Rn, R in (("1", 1), ("VolRatio", vR)):
        f = lambda x: R * mp.mpf(str(sp.N(ratio.subs(q, sp.Rational(x)), 50))) / (1 - 1 / mp.mpf(x))
        v = f(INPUTS["q0"]); err = v / meas - 1
        scan = [mp.nstr(f(x), 4) for x in ("1.01", "1.05", "1.1", "1.2", "1.5", "2")]
        out.append(f"  R={Rn}: {mp.nstr(v, 10)}  err {mp.nstr(err*100, 5)} % ({mp.nstr((v-meas)/sig, 4)} sigma)  {'PASS' if abs(err) < 0.01 else 'fail'}  scan -> {scan}")
open("probe.out.txt", "w").write("\n".join(out) + "\n"); print("\n".join(out))
