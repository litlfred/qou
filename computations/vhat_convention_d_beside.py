"""Convention-D slot volumes BESIDE the retained mixture (owner card 2026-12-07, option A).

The eight producers labelled VHAT_WEIGHTS_LABEL keep the pre-convention-D q-Plancherel mixture
(owner ruling 2026-11-20). On 2026-12-07 the owner chose to report convention D beside it and
switch nothing. This script prints both columns for the nucleons and light nuclei, under the
paper's tower (term "tower_term" = -Li_2^q(-x), no clip) and the historical Phi_q form.
No number in any producer moves. Measured values are not used.
Run: python3 computations/vhat_convention_d_beside.py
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

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "computations"))
sys.path.insert(0, str(ROOT / "computations" / "substrate"))
from _precision import set_compute_dps  # noqa: E402

set_compute_dps()
import mpmath as mp  # noqa: E402
import mass_at_3A_proper as M  # noqa: E402
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[1] / "tools" / "qou-substrate" / "python"))
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)

SCHEMES = (("mixture (retained)", "normalized_plancherel"), ("convention D", "jones_wenzl"))
NUCLEI = {_lab: _nuclide(_lab).zn for _lab in ("p", "n", "2H", "3H", "3He")}  # the mixture has no closed form; A <= 3 keeps its H_{3A} sum cheap


def vols(Z, N, ws):
    return [v if isinstance(v, dict) else {"full": v}
            for v in M.per_generator_V_hat_3A(Z, N, weight_scheme=ws)]


def main():
    print(f"{'':5s} {'scheme':20s} {'max V':>10s} {'tower Li2q (paper)':>20s} {'tower Phi_q (hist.)':>20s}")
    tot = {}
    for name, (Z, N) in NUCLEI.items():
        for label, ws in SCHEMES:
            v = vols(Z, N, ws)
            li = M.mass_from_tower_safe(v, term="tower_term")[3]
            ph = M.mass_from_tower_safe(v, term="phi_q")[3]
            tot[(name, label)] = li
            print(f"{name:5s} {label:20s} {mp.nstr(max(x['full'] for x in v), 8):>10s}"
                  f" {mp.nstr(li, 12):>20s} {mp.nstr(ph, 10):>20s}")
    for _, label in [(None, s[0]) for s in SCHEMES]:
        print(f"n/p on the paper's tower, {label}: {mp.nstr(tot[('n', label)] / tot[('p', label)], 10)}")


if __name__ == "__main__":
    main()
