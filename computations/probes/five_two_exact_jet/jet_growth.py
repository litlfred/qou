"""Probe: the exact ℤ[t] values of the five-slot jet (proved in
QOU/Core/FiveTwoShapeDilogJet.lean) evaluated in the geometric (complex)
embedding t = y₀ − 1, against the m!/ρ^{m+1} growth set by the nearest
branch of log z among the surviving slots. Evidence only."""
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(40)
import sys as _sx; from pathlib import Path as _Px  # noqa: E401
_sx.path.insert(0, str(_Px(__file__).resolve().parents[2]))
from exact_algebraic import all_roots_mp  # exact: Z-poly + CRootOf cut (qou-sdx8)
# geometric root of y^3-3y^2+2y-1 (the root of the exact Z-polynomial nearest 0.34+0.56i), as an exact cut
y = min(all_roots_mp([1, -3, 2, -1]), key=lambda r: abs(r - mp.mpc(0.34,0.56))); t = y-1
print('t =', mp.nstr(t,15), ' |t| =', mp.nstr(abs(t),10))
J = {0:(-2,1,1),1:(5,7,4),2:(3,1,-2),3:(437,577,328),4:(75,85,70),5:(112925,149617,85264),
     6:(7923,11581,6478),7:(60341237,79934617,45549928),8:(1619355,2093365,1175830)}
def rad(z): return min(abs(mp.log(z)+2j*mp.pi*k) for k in range(-3,4))
for name,z in [('t',t),('t^-1',1/t),('t^3',t**3),('t^-3',t**-3),('t^2',t**2)]:
    print(name, 'nearest |log z + 2πik| =', mp.nstr(rad(z),8))
for m,(a,b,c) in J.items():
    v = a*t**2+b*t+c
    # cross-check against mpmath polylog at the five slots
    direct = sum(s*mp.polylog(-m,z) for s,z in [(1,t),(1,1/t),(1,t**3),(-1,t**-3),(-1,t**2)])
    print(m, mp.nstr(abs(v),10), ' |direct − exact| =', mp.nstr(abs(direct-v),3))
