# R10: Jackson-lattice reading of the R7-R9 profiles; exact cuts (sympy), see exact_inputs.py
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sympy as sp
from exact_inputs import Q0, MEAS, PRIOR, fl, rational_cut
q0=Q0
def ratio(x): return (1-sp.exp(x*(1-1/q0)))**2/(1-sp.exp(-x*(q0-1)))**2
EPS=sp.Rational(1, 10**9); HI=200
def solve(R):
    if fl(R)<=fl(ratio(EPS)): return None
    if fl(R)>fl(ratio(HI)): return None
    lo,hi=rational_cut(lambda m: ratio(m)-R, EPS, HI)
    return lo
keys={"R7 min":"R7 min","R7 mean":"R7 mean","R8b min":"R8b min","R8b mean":"R8b mean",
      "R9 R7min":"R9 R7min","R9 R7mean":"R9 R7mean","R9 R8bmin":"R9 R8bmin","R9 R8bmean":"R9 R8bmean"}
obs=MEAS["wxB_H2"]
print(f"symmetric-limit ratio {fl(ratio(EPS)):.4f}")
for k in keys:
    U=PRIOR[k]
    R=(U[0]-U[1])/(U[2]-U[1]); x=solve(R)
    print(f"{k}: ratio {fl(R):.4f} -> " + (f"x={fl(x):.3f} pred {fl(x*x):.3f} vs 1.994 miss {fl(100*(obs/(x*x)-1)):+.1f} %" if x else "no positive x (compress side not steeper) FAIL"))
