"""
isospin_ground_block_probe.py — gap G5: which isospin block does a nucleus occupy?
Preregistration: preregistration.md in this directory (committed first, 85ccb899c).

Three state principles on the T_z weight space of n doublet strands (n = 3A and n = A):
  S1  ruled Markov state conditioned on T_z: uniform on the sector, block weight f^lambda;
  S2  ground state: least orientation-free twist energy alpha*ln(q^{2c}+q^{-2c});
  S3  thermal interpolation p_T ~ f^lambda * s_T^{-b}; b* = least b selecting the lowest block.
Exact integers for f^lambda and content sums; mpmath for q powers and logs.
No measured value enters; the odd-odd N = Z comparison is prose in the audit.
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
from fractions import Fraction
from pathlib import Path


def comb(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    res = 1
    for i in range(1, k + 1):
        res = res * (n - k + i) // i
    return res

import mpmath as mp

HERE = Path(__file__).resolve().parent
COMP = HERE.parent.parent
sys.path.insert(0, str(COMP / "substrate"))
sys.path.insert(0, str(COMP))
from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[3] / "tools" / "qou-substrate" / "python"))
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)

try:
    from witness_base import WitnessBuilder  # noqa: E402
except ImportError:  # pragma: no cover
    WitnessBuilder = None

set_compute_dps()

NUCLEI = {_lab: _nuclide(_lab).zn for _lab in ("2H", "3H", "3He", "4He", "6He", "6Li", "12C", "14C", "14N", "16O", "34Cl", "40Ca", "42Sc", "48Ca", "56Fe", "120Sn", "208Pb", "238U")}


def blocks(n: int, t0: int):
    """(t = 2T, f^lambda, c) for the blocks T >= |T_z|; t0 = |2T_z| (integers, exact)."""
    out = []
    for t in range(t0, n + 1, 2):
        b = (n - t) // 2
        f = comb(n, b) - (comb(n, b - 1) if b >= 1 else 0)
        four_c = t * (t + 2) + n * (n - 4)
        assert four_c % 4 == 0
        out.append((t, f, four_c // 4))
    return out


def ratio_identity_holds(n: int, t0: int) -> bool:
    """f(T+1)/f(T) == b(t+3)/((t+1)(b+t+2)), exact (Lean: twoRowMult_step)."""
    bl = blocks(n, t0)
    for (t, f, _), (_, f1, _) in zip(bl, bl[1:]):
        b = (n - t) // 2
        if Fraction(f1, f) != Fraction(b * (t + 3), (t + 1) * (b + t + 2)):
            return False
    return True


def analyse(q, n: int, t0: int):
    bl = blocks(n, t0)
    total = sum(f for _, f, _ in bl)
    assert total == comb(n, (n - t0) // 2)  # sector dimension
    s1_mode = max(bl, key=lambda x: x[1])[0]
    s1_lowest_share = Fraction(bl[0][1], total)
    s = [q ** (2 * c) + q ** (-2 * c) for _, _, c in bl]
    # S2: least twist energy (n >= 4 => c >= 0 => s strictly increasing in t)
    s2_block = bl[min(range(len(bl)), key=lambda i: s[i])][0]
    # S3: b* = max_T ln(f_T/f_0)/ln(s_T/s_0) over T with f_T > f_0
    bstar = mp.mpf(0)
    for i in range(1, len(bl)):
        if bl[i][1] > bl[0][1]:
            bstar = max(bstar, mp.log(mp.mpf(bl[i][1]) / bl[0][1]) / mp.log(s[i] / s[0]))
    w1 = [bl[i][1] / s[i] for i in range(len(bl))]
    mode_b1 = bl[max(range(len(bl)), key=lambda i: w1[i])][0]
    lowest_share_b1 = w1[0] / mp.fsum(w1)
    boundary = 2 * ((n - t0) // 2) > (t0 + 1) * (t0 + 2)  # S1 first step rises
    return {
        "n": n, "t0": t0, "n_blocks": len(bl),
        "S1_mode_2T": s1_mode, "S1_lowest_share": s1_lowest_share,
        "S1_first_step_rises": boundary, "S2_block_2T": s2_block,
        "S3_bstar": bstar, "S3_mode_2T_at_b1": mode_b1, "S3_lowest_share_at_b1": lowest_share_b1,
        "ratio_identity": ratio_identity_holds(n, t0),
    }


def main() -> int:
    q = q_at(60)
    rows = {}
    print(f"q0 = {mp.nstr(q, 20)}")
    print(f"{'nucleus':7} {'lvl':4} {'n':>4} {'2|Tz|':>5} | S1 mode 2T  lowest share | "
          f"S2 2T | S3 b*   mode@b=1  lowest share@b=1")
    for name, (z, nn) in NUCLEI.items():
        a = z + nn
        t0 = abs(z - nn)
        for lvl, n in (("3A", 3 * a), ("A", a)):
            if n < 4:
                continue
            # quark level: #u = 2Z+N, #d = Z+2N, so 2T_z(quark) = Z - N (same as nucleon level)
            tq = t0
            r = analyse(q, n, tq)
            rows[f"{name}|{lvl}"] = r
            print(f"{name:7} {lvl:4} {n:>4} {tq:>5} | {r['S1_mode_2T']:>11} "
                  f"{mp.nstr(r['S1_lowest_share'], 4):>12} | {r['S2_block_2T']:>5} | "
                  f"{mp.nstr(r['S3_bstar'], 6):>7} {r['S3_mode_2T_at_b1']:>9} "
                  f"{mp.nstr(r['S3_lowest_share_at_b1'], 4):>10}")
    r14 = rows["14N|3A"]
    checks = {
        "S1_ratio_identity_all": all(r["ratio_identity"] for r in rows.values()),
        "S1_mode_iff_first_step_falls": all(
            (r["S1_mode_2T"] == r["t0"]) == (not r["S1_first_step_rises"]) for r in rows.values()),
        "S1_light_valley_not_lowest_3A": all(
            rows[f"{k}|3A"]["S1_mode_2T"] != rows[f"{k}|3A"]["t0"]
            for k in ("2H", "4He", "12C", "14C", "14N", "16O", "40Ca", "56Fe")),
        "S1_208Pb_lowest_is_mode_3A": rows["208Pb|3A"]["S1_mode_2T"] == rows["208Pb|3A"]["t0"],
        "S2_always_lowest": all(r["S2_block_2T"] == r["t0"] for r in rows.values()),
        "S3_bstar_14N_gt_1": r14["S3_bstar"] > 1,
        "S3_b1_14N_not_T0": r14["S3_mode_2T_at_b1"] != 0,
    }
    for k, v in checks.items():
        print(f"check {k}: {'PASS' if v else 'FAIL'}")
    if WitnessBuilder is not None:
        wb = WitnessBuilder("isospin-ground-block", engine="mpmath")
        wb.set_description(
            "Gap G5: which U_q(sl2) isospin block of the T_z weight space a nucleus occupies, under "
            "three state principles (ruled Markov state; least twist energy; thermal b). Exact "
            "integer multiplicities, mpmath twist scalars at the proton-pinned q0. Probe only.")
        for key, r in rows.items():
            wb.add_data(key, {k: (mp.nstr(v, 20) if isinstance(v, mp.mpf) else
                                  (str(v) if isinstance(v, Fraction) else v))
                              for k, v in r.items()})
        wb.add_data("checks", {k: bool(v) for k, v in checks.items()})
        for k, v in checks.items():
            wb.add_assertion(k, bool(v), True)
        print(f"witness: {wb.save({'q0Anchor': 'proton'})}")
    return 0 if all(checks.values()) else 1


if __name__ == "__main__":
    sys.exit(main())
