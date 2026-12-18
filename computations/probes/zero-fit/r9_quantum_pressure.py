# R9: quantum-pressure reading of the R7/R8b profiles; exact (sympy), see exact_inputs.py
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sympy as sp
from exact_inputs import PRIOR, fl
for k in ("R7 min", "R7 mean", "R8b min", "R8b mean"):
    P=PRIOR[k]
    a=[sp.exp(-x) for x in P]
    Q=[-(a[1]/a[0]-1), -(a[0]/a[1]+a[2]/a[1]-2), -(a[1]/a[2]-1)]
    U=[-x for x in Q]
    s=f"{k}: U(s)={[round(fl(u),4) for u in U]}"
    if fl(U[1])<fl(U[0]) and fl(U[1])<fl(U[2]):
        am=sp.log((U[0]-U[1])/(U[2]-U[1]))/2; s+=f"  a={fl(am):+.4f} pred {fl(am*am):.4f} vs 1.994"
    else: s+="  no minimum at s=1 -> FAIL"
    print(s)
