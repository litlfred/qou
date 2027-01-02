"""F10j(b) amendment, kinematic control for projector gluing: the vacuum element projected onto a TL block.

R^(P_lam . 1) = chi_lam(1)/(w_lam chi_lam(1)^2) = 1/(w_lam d_lam) = 1/tau(P_lam), so projecting the vacuum
already "binds" by B_0 = h ln(1/tau(P_lam)). The nucleon-dependent part of the projector-gluing binding is
B - B_0 (read against f10j_rhat_probe.out.txt).

Run from the repository root:
    python3 computations/probes/mtower/f10j_rhat_control.py
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import sys
from math import comb
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1] / "substrate"))
sys.path.insert(0, str(HERE))
import f10j_cable_probe as C  # noqa: E402
from _precision import set_compute_dps  # noqa: E402

mp, q, h, qi = C.mp, C.q, C.h, C.qi
set_compute_dps(80)
B = {("2H", "[4,2]"): mp.mpf("0.6546395394"), ("2H", "[3,3]"): mp.mpf("0.4560020061"),
     ("3H", "[5,4]"): mp.mpf("1.194577917"), ("3He", "[5,4]"): mp.mpf("1.056491459"),
     ("4He", "[6,6]"): mp.mpf("0.9549081802")}            # from f10j_rhat_probe.out.txt (10 digits)
N = {"2H": 6, "3H": 9, "3He": 9, "4He": 12}
print(f"q0 = {mp.nstr(q, 25)}")
print("  nucleus block | tau(P_lam) | B_0 = h ln(1/tau(P)) | B (probe) | B - B_0 (nucleon-dependent)")
res = {}
for (nm, lam), b in B.items():
    n = N[nm]
    j = int(lam.strip("[]").split(",")[1])
    d = comb(n, j) - comb(n, j - 1)
    tP = d * qi(n - 2 * j + 1) / qi(2) ** n
    b0 = h * mp.log(1 / tP)
    res[(nm, lam)] = b - b0
    print(f"  {nm} {lam}: {mp.nstr(tP, 10)} | {mp.nstr(b0, 10)} | {mp.nstr(b, 10)} | {mp.nstr(b - b0, 10)}")
b2 = res[("2H", "[3,3]")]
print("  nucleon-dependent ratios (lowest-spin blocks): "
      + "  ".join(f"{nm}/2H = {mp.nstr(res[(nm, lam)] / b2, 6)}" for nm, lam in (("3H", "[5,4]"), ("3He", "[5,4]"), ("4He", "[6,6]"))))
