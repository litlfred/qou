"""Bean qou-2tuv, owner's plan rank 3: does the p(3A) wall still block heavy atoms?

Under convention D (weight_scheme="jones_wenzl", the Markov trace) the H_{3A} slot volumes have
an O(A) closed form (mass_at_3A_proper._V_hat_3A_jones_wenzl_exact), as the cut lemma predicts.
This probe (1) checks the closed form against the H_{3A} character sum where that sum runs,
(2) evaluates the paper's tower (term "tower_term" = -Li_2^q(-x), no clip) and the historical
Phi_q form on p, n, 2H, 4He, and (3) times the closed form on 56Fe, 208Pb, 238U.
No measured value is used. Run: python3 computations/probes/heavy_atoms/convention_d_tower_heavy_atoms.py
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations"))
sys.path.insert(0, str(ROOT / "computations" / "substrate"))
from _precision import set_compute_dps  # noqa: E402

set_compute_dps()
import mpmath as mp  # noqa: E402
import mass_at_3A_proper as M  # noqa: E402


def vols(Z, N, **kw):
    V = M.per_generator_V_hat_3A(Z, N, weight_scheme="jones_wenzl", **kw)
    return [v if isinstance(v, dict) else {"full": v} for v in V]


def main():
    print("(1) closed form vs H_{3A} character sum (the sum path is float64):")
    for Z, N in [(1, 0), (1, 1), (2, 1)]:
        a, b = vols(Z, N), vols(Z, N, jw_closed_form=False)
        d = max(abs(mp.mpf(x["full"]) - mp.mpf(y["full"])) for x, y in zip(a, b))
        print(f"    Z={Z} N={N}: max diff {mp.nstr(d, 3)}")
    print("(2) tower (desc, single, cross, total) on convention-D volumes:")
    for name, (Z, N) in {"p": (1, 0), "n": (0, 1), "2H": (1, 1), "4He": (2, 2)}.items():
        v = vols(Z, N)
        print(f"    {name:4s} max V = {mp.nstr(max(x['full'] for x in v), 8)}")
        for term in ("tower_term", "phi_q"):
            r = M.mass_from_tower_safe(v, term=term)
            print(f"         {term:10s} {[mp.nstr(x, 10) for x in r]}")
    print("(3) heavy atoms, paper tower:")
    for name, (Z, N) in {"56Fe": (26, 30), "208Pb": (82, 126), "238U": (92, 146)}.items():
        t = time.time(); v = vols(Z, N); r = M.mass_from_tower_safe(v, term="tower_term")
        print(f"    {name:6s} {len(v)} slots, {time.time() - t:.1f} s, total {mp.nstr(r[3], 10)}")


if __name__ == "__main__":
    main()
