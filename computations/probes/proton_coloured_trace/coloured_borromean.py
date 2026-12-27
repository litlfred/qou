#!/usr/bin/env python3
"""Part B: coloured Borromean candidates, exact rational arithmetic (standard library only)."""
import itertools
import json
from decimal import Decimal, localcontext
from fractions import Fraction as Fr
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
data = json.loads((ROOT / "computations/standard_model/topdown-symbolic-proton-mass-ratio.witness.json")
                  .read_text())["data"]
anchors = data["independent_q0_anchors_85dps"]
target = Fr(data["comparison_boundary_experimental"]["m_p_over_m_e_codata2022"]["value"])
q, v = Fr(anchors["q_alpha_formC_pin_85dps"]), Fr(anchors["vol_4_1_85dps"])
h, hbar = q - 1 / q, 1 - 1 / q


def qn(n):
    return sum(q ** (n - 1 - 2 * k) for k in range(n))


def bf(n):  # {n}! = prod (q^k - q^-k)
    r = Fr(1)
    for k in range(1, n + 1):
        r *= q**k - q**-k
    return r


def borromean(cols):
    """Habiro: J(N1,N2,N3) = sum_i (-1)^i ({i}!)^2 prod_a {N_a+i}!/{N_a-1-i}! / ({1} ({2i+1}!)^2)."""
    tot = Fr(0)
    for i in range(min(cols)):
        t = (-1) ** i * bf(i) ** 2 / (bf(1) * bf(2 * i + 1) ** 2)
        for n in cols:
            t *= bf(n + i) / bf(n - 1 - i)
        tot += t
    for n in cols:
        tot /= qn(n)
    return tot


# checks against the braid computation (Part A): N = 2 closed form, N = 3 block characters
assert borromean((2, 2, 2)) == 1 - h**4 * qn(3) / qn(2) ** 2
c2 = -(q**8 - q**4 + 1) * (q**16 - 2 * q**12 - 2 * q**4 + 1) / q**12
c1 = ((q**6 - q**3 + 1) * (q**6 + q**3 + 1) * (q**24 - 3 * q**22 + 7 * q**18 - 6 * q**16 - 3 * q**14
      + 9 * q**12 - 3 * q**10 - 6 * q**8 + 7 * q**6 - 3 * q**2 + 1) / q**18)
assert borromean((3, 3, 3)) == (qn(7) + qn(5) * c2 + qn(3) * c1 + 1) / qn(3) ** 3


def f(x, n):
    with localcontext() as c:
        c.prec = 40
        return f"{Decimal(x.numerator) / Decimal(x.denominator):.{n}f}"


s = qn(3) * qn(2) / q**3
print("colours     m_p/m_e        miss (ppm)")
for cols in itertools.combinations_with_replacement(range(2, 7), 3):
    r = 2 * v * s * borromean(cols) / hbar**2
    miss = (r / target - 1) * 10**6
    print(cols, f"{f(r, 4):>12s} {f(miss, 1):>14s}", "PASS" if abs(miss) <= 1 else "fail")
