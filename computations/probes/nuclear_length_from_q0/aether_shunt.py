# R1-R4 of PREREGISTRATION_AETHER_SHUNT.md. Exact rationals for q-quantities; the two logarithms
# (range in hops, levels per spacing) are computed via mpmath on the exact rational.
from fractions import Fraction as F
import mpmath as mp

q = F('1.109978582751380807')
m2_ladder = q + 1 / q - 2
with mp.workdps(max(50, mp.mp.dps)):
    q_mp = mp.mpf(q.numerator) / mp.mpf(q.denominator)
    m2_mp = mp.mpf(m2_ladder.numerator) / mp.mpf(m2_ladder.denominator)
    print("R1 colour-ladder shunt [2]-2 =", mp.nstr(m2_mp, 17), " = (q-1)^2/q:", m2_ladder == (q - 1)**2 / q)
    lnq = mp.log(q_mp)
    inv_lnq = 1 / lnq
    print("R2 range in hops 1/ln q0 =", mp.nstr(inv_lnq, 17), " vs ruled a/d = 1/3; ratio", mp.nstr(inv_lnq * 3, 17))
    n = 3 / lnq
    print("R3 colour levels per nucleon spacing n = 3/ln q0 =", mp.nstr(n, 17), " distance to nearest integer", mp.nstr(abs(n - mp.nint(n)), 17))
    print("R3 nucleon-hop shunt e^3+e^-3-2 =", mp.nstr(mp.exp(3) + mp.exp(-3) - 2, 17), " vs colour ladder", mp.nstr(m2_mp, 17))
    sl3_shunt = q**2 + 1 + q**-2 - 3
    sl3_mp = mp.mpf(sl3_shunt.numerator) / mp.mpf(sl3_shunt.denominator)
    print("R4 sl3 shunt [3]-3 = h^2:", sl3_shunt == (q - 1 / q)**2, mp.nstr(sl3_mp, 17))
