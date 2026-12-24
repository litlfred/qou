"""The predicted set T = {t in Z[phi]: t = +-2 mod 5, |t'| < 2, 2 < t <= Tmax} (t > 0 representative)."""
import math
from q5 import *
from enum_gamma import zphi_in_box


def mod5_pm2(t):
    # t = m + n phi ; t = +-2 mod 5 Z[phi]  <=>  n = 0 mod 5 and m = +-2 mod 5
    m = t.a - t.b; n = 2 * t.b
    return n.denominator == 1 and m.denominator == 1 and n % 5 == 0 and (m % 5) in (2, 3)


def T(Tmax):
    return [t for t in zphi_in_box(2 + 1e-9, Tmax, -2 + 1e-9, 2 - 1e-9) if mod5_pm2(t)]


if __name__ == "__main__":
    for t in sorted(T(100), key=lambda x: x.val()):
        print(repr(t), round(t.val(), 6), round(t.sval(), 6))
