"""
weight_space_twist_probe.py — step 1 of the ranked plan in
docs/audits/2026-12-03-nuclear-qbeta-binding-pieces.md. Preregistration:
preregistration-weight-space-twist.md (committed first).

Twist Φ_n traced over the whole T_z weight space of n = 3A doublet strands (no block chosen),
against the lowest-block reading of PR #10932. Exact integers for d(n,T) and c(n,T); mpmath for
q^{2c} and the log. Comparison values are prose only.
"""
from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import sys
def comb(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    r = 1
    for i in range(k):
        r = r * (n - i) // (i + 1)
    return r
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
COMP = HERE.parent.parent
sys.path.insert(0, str(COMP / "substrate"))
sys.path.insert(0, str(COMP))
from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402

try:
    from witness_base import WitnessBuilder  # noqa: E402
except ImportError:  # pragma: no cover
    WitnessBuilder = None

set_compute_dps()
from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
M_E = +_CODATA_M_E


def blocks(n: int, two_tz: int):
    """(2T, d(n,T), 4c) for every two-row block containing weight T_z."""
    out = []
    for two_t in range(abs(two_tz), n + 1, 2):
        k = (n - two_t) // 2  # second-row length
        d = comb(n, k) - (comb(n, k - 1) if k >= 1 else 0)
        four_c = two_t * (two_t + 2) + n * (n - 4)
        out.append((two_t, d, four_c))
    return out


def W(q, n, two_tz, bar_sym=False):
    s = mp.mpf(0)
    for _, d, four_c in blocks(n, two_tz):
        x = q ** (mp.mpf(four_c) / 2)
        s += d * (x + 1 / x if bar_sym else x)
    return s


def main() -> int:
    q = q_at(60)
    alpha = 8 * mp.catalan * M_E
    out = {}
    for name, (a, tz_par, tz_dau) in {"14C": (14, -2, 0), "3H": (3, -1, 1)}.items():
        n = 3 * a
        tp, td = abs(tz_par) / 2, abs(tz_dau) / 2
        lowest = 2 * alpha * mp.log(q) * (mp.mpf(tp * (tp + 1)) - mp.mpf(td * (td + 1)))
        res = {"lowest_block_MeV": lowest}
        for bs in (False, True):
            wp, wd = W(q, n, tz_par, bs), W(q, n, tz_dau, bs)
            res["bar_symmetric" if bs else "plain"] = alpha * (mp.log(wp) - mp.log(wd))
        top = blocks(n, 0)[-1]
        res["top_block_share_daughter"] = top[1] * q ** (mp.mpf(top[2]) / 2) / W(q, n, tz_dau)
        out[name] = res
        print(f"{name}: lowest-block twist = {mp.nstr(lowest, 10)} MeV; weight-space plain = "
              f"{mp.nstr(res['plain'], 6)} MeV; bar-sym = {mp.nstr(res['bar_symmetric'], 6)} MeV; "
              f"top-block share = {mp.nstr(res['top_block_share_daughter'], 15)}")
    checks = {
        "E1_14C_weight_space_splitting_below_1e-6": abs(out["14C"]["plain"]) < mp.mpf("1e-6"),
        "E2_14C_bar_sym_below_1e-6": abs(out["14C"]["bar_symmetric"]) < mp.mpf("1e-6"),
    }
    for k, v in checks.items():
        print(f"check {k}: {'PASS' if v else 'FAIL'}")
    if WitnessBuilder is not None:
        wb = WitnessBuilder("weight-space-twist", engine="mpmath")
        wb.set_description(
            "Isospin twist Phi_n traced over the whole T_z weight space (no block chosen) vs the "
            "lowest-block reading, 14C and 3H, log law with proxy scale 8G m_e. Scope (b) for the "
            "weight-space trace: the top block dominates and is shared by every isobar.")
        wb.add_data("rows", out)
        for k, v in checks.items():
            wb.add_assertion(name=k, computed=str(int(bool(v))), expected="1", tolerance=0,
                             source="preregistered E1/E2")
        print(f"witness: {wb.save({'q0Anchor': 'proton'})}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
