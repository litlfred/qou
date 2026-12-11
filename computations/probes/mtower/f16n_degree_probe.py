"""F16n: exact max/min q-degree of the framed coloured Jones J_k of the nucleon words.

Pre-registration: f16n_preregistration.md.  J_k is a Laurent polynomial in q; evaluating it
exactly at q = 2^B (B = 64, re-checked at B = 96) reads off delta_max(k), delta_min(k) from the
bit length and the 2-adic valuation, valid while every coefficient is < 2^(B-2) in size
(checked by agreement of the two B values).  Exact Fractions only.
Run from the repository root: python3 computations/probes/mtower/f16n_degree_probe.py [KMAX]
"""
import sys
from fractions import Fraction
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f12f_coloured_jones_exact as E  # noqa: E402
from f12f_jk_table import WORDS  # noqa: E402

CONTROLS = {"trefoil": [(0, 1)] * 3 + [(1, 1)], "Hopf": [(0, 1), (0, 1), (1, 1)],
            "trefoil#trefoil": [(0, 1)] * 3 + [(1, 1)] * 3}


def v2(n):
    return (n & -n).bit_length() - 1


def degrees(x, B):
    num, den = x.numerator, x.denominator
    lo = v2(abs(num)) - v2(den)
    mag = abs(num).bit_length() - den.bit_length()  # log2|x| within +-1
    return lo // B, (mag + 2) // B


def table(kmax):
    out = {}
    for B in (64, 96):
        Rg = E.Ring(Fraction(2 ** B))
        res = {}
        for nm, w in list(CONTROLS.items()) + list(WORDS.items()):
            res[nm] = [degrees(E.jones3(Rg, w, k), B) for k in range(1, kmax + 1)]
        res["p"] = [degrees(sum(E.jones3(Rg, WORDS[c], k) for c in "abcd") / 4, B) for k in range(1, kmax + 1)]
        res["n"] = [degrees(sum(E.jones3(Rg, WORDS[c], k) for c in "bdef") / 4, B) for k in range(1, kmax + 1)]
        out[B] = res
    return out


def second_difference(seq):
    return [seq[i + 2] - 2 * seq[i + 1] + seq[i] for i in range(len(seq) - 2)]


if __name__ == "__main__":
    kmax = int(sys.argv[1]) if len(sys.argv) > 1 else 8
    T = table(kmax)
    agree = T[64] == T[96]
    print(f"degree readings at q = 2^64 and q = 2^96 agree: {agree}")
    for nm, ds in T[64].items():
        lo = [d[0] for d in ds]
        hi = [d[1] for d in ds]
        print(f"{nm:16s} delta_max {hi}\n{'':16s} delta_min {lo}\n"
              f"{'':16s} 2nd diff max {second_difference(hi)}  2nd diff min {second_difference(lo)}")
