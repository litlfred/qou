"""F16p: (i) the 9-crossing adequate diagram a' of word a has the same framed J_k as a (exact, GF(P),
k = 1..12); (ii) the lowest coefficients of J_k(a) and J_k(b) have the same sign, read exactly at
q = 2^64 (k = 1..6), so the p = (a+b+c+d)/4 minimum degree -7k^2-11k cannot cancel."""
import sys
from fractions import Fraction
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f12f_coloured_jones_exact as E  # noqa: E402
import f12f_jones_modp as J  # noqa: E402
from f12f_jk_table import WORDS  # noqa: E402

A9 = [(0, 1), (1, -1), (0, 1), (1, -1), (0, 1), (0, 1), (1, 1), (1, 1), (0, 1)]

if __name__ == "__main__":
    P = 1000000007
    eng = J.Engine(P, 2, 12)
    same = all(eng.jones_many([WORDS["a"], A9], k)[0] == eng.jones_many([WORDS["a"], A9], k)[1] for k in range(1, 13))
    print(f"(i) J_k(a) == J_k(a') in GF({P}), q = 2, k = 1..12: {same}")
    B = 64
    Rg = E.Ring(Fraction(2 ** B))
    for k in range(1, 7):
        out = []
        for nm in ("a", "b"):
            x = E.jones3(Rg, WORDS[nm], k)
            num, den = x.numerator, x.denominator
            lo = ((num & -num).bit_length() - 1 - ((den & -den).bit_length() - 1)) // B
            # lowest coefficient: x * q^{-lo} mod q, as a signed integer
            y = x / Fraction(2 ** B) ** lo
            c = (y.numerator * pow(y.denominator, -1, 2 ** B)) % (2 ** B)
            c = c - 2 ** B if c >= 2 ** (B - 1) else c
            out.append((nm, lo, c))
        print(f"(ii) k = {k}: " + ";  ".join(f"{nm}: delta_min = {lo}, lowest coeff = {c}" for nm, lo, c in out)
              + f"   predicted (-1)^(7k^2) = {(-1) ** (7 * k * k)}")
