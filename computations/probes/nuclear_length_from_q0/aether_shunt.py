# R1-R4 of PREREGISTRATION_AETHER_SHUNT.md. Exact rationals for q-quantities; the two logarithms
# (range in hops, levels per spacing) are printed as decimals via math.log on exact rationals.
from fractions import Fraction as F
import math
q = F('1.109978582751380807')
m2_ladder = q + 1/q - 2
print("R1 colour-ladder shunt [2]-2 =", float(m2_ladder), " = (q-1)^2/q:", m2_ladder == (q-1)**2/q)
lnq = math.log(float(q))
print("R2 range in hops 1/ln q0 =", 1/lnq, " vs ruled a/d = 1/3; ratio", (1/lnq)/(1/3))
n = 3/lnq
print("R3 colour levels per nucleon spacing n = 3/ln q0 =", n, " distance to nearest integer", abs(n-round(n)))
print("R3 nucleon-hop shunt e^3+e^-3-2 =", math.exp(3)+math.exp(-3)-2, " vs colour ladder", float(m2_ladder))
print("R4 sl3 shunt [3]-3 = h^2:", (q**2+1+q**-2-3) == (q-1/q)**2, float(q**2+1+q**-2-3))
