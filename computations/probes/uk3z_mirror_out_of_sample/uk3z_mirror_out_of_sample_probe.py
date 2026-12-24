"""uk3z: out-of-sample mirror test of the lambda-bar_pi charge-term length.

Runs exactly the formula, sample and bar fixed in PREREGISTRATION.md (same directory).
AME values enter only the comparison side.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations"))
sys.path.insert(0, str(ROOT / "computations" / "deltalambda"))

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from q_parameter import Q_MP  # noqa: E402
from codata_constants import _ame_binding_mev, M_PI_PM_MEV_VALIDATION  # noqa: E402
from mirror_split_continuum_em_probe import alpha_derived, pred_continuum  # noqa: E402

IN_SAMPLE = {3, 7, 11, 13, 15, 23, 27, 39}
SYM = ["n", "h", "he", "li", "be", "b", "c", "n", "o", "f", "ne", "na", "mg", "al", "si", "p", "s", "cl", "ar",
       "k", "ca", "sc", "ti", "v", "cr", "mn", "fe", "co", "ni", "cu", "zn", "ga", "ge", "as", "se", "br", "kr",
       "rb", "sr", "y", "zr", "nb", "mo", "tc", "ru", "rh", "pd", "ag", "cd", "in", "sn"]


def main() -> int:
    set_compute_dps()
    table = json.loads((ROOT / "library" / "ame-2020" / "values.json").read_text())
    alpha = alpha_derived(Q_MP)
    m_pi = M_PI_PM_MEV_VALIDATION
    rows, excluded = [], []
    for A in range(9, 100, 2):
        if A in IN_SAMPLE:
            continue
        zlo = (A - 1) // 2
        keys = [f"{SYM[zlo]}-{A}", f"{SYM[zlo + 1]}-{A}"]
        ents = [table.get(k) for k in keys]
        if any(e is None or e.get("estimated") for e in ents):
            excluded.append((A, keys, "missing" if any(e is None for e in ents) else "estimated"))
            continue
        s = _ame_binding_mev(zlo, A) - _ame_binding_mev(zlo + 1, A)
        p = pred_continuum(A, zlo, zlo + 1, alpha, m_pi)
        rows.append((A, keys, s, p, s / p))
    print(f"{'pair':<14}{'A':>4}{'split_AME':>11}{'pred':>10}{'ratio':>8}")
    for A, keys, s, p, r in rows:
        print(f"{keys[0]+'/'+keys[1]:<14}{A:>4}{float(s):>11.4f}{float(p):>10.4f}{float(r):>8.4f}")
    n = len(rows)
    rs = [r for *_, r in rows]
    xs = [mp.cbrt(A) for A, *_ in rows]
    mean = sum(rs) / n
    xm = sum(xs) / n
    slope = sum((x - xm) * (r - mean) for x, r in zip(xs, rs)) / sum((x - xm) ** 2 for x in xs)
    p1 = mp.mpf("0.90") <= mean <= mp.mpf("1.10")
    p2 = all(mp.mpf("0.75") <= r <= mp.mpf("1.25") for r in rs)
    p3 = abs(slope) <= mp.mpf("0.05")
    print(f"\nexcluded: {excluded}")
    print(f"n = {n}, mean ratio = {float(mean):.4f}, min = {float(min(rs)):.4f}, max = {float(max(rs)):.4f}")
    print(f"slope of ratio vs A^(1/3) = {float(slope):+.4f}")
    print(f"P1 mean in [0.90,1.10]: {'PASS' if p1 else 'FAIL'}")
    print(f"P2 all in [0.75,1.25]:  {'PASS' if p2 else 'FAIL'}")
    print(f"P3 |slope| <= 0.05:     {'PASS' if p3 else 'FAIL'}")
    print(f"OVERALL: {'PASS' if (p1 and p2 and p3) else 'FAIL'}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
