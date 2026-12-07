"""Probe (numerical evidence, not a proof): size of the remainder in Ohtsuki's
expansion of the 5₂ Kashaev invariant after the κ₁ term. Compares moduli only,
which is mirror-invariant (mirror = complex conjugation)."""
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
from kashaev_masbaum import kashaev
set_compute_dps(80)
import sys as _sx; from pathlib import Path as _Px  # noqa: E401
_sx.path.insert(0, str(_Px(__file__).resolve().parents[2]))
from exact_algebraic import all_roots_mp  # exact: Z-poly + CRootOf cut (qou-sdx8)
# geometric root of y^3-3y^2+2y-1 (the root of the exact Z-polynomial nearest 0.34+0.56i), as an exact cut
y = min(all_roots_mp([1, -3, 2, -1]), key=lambda r: abs(r - mp.mpc('0.34','0.56')))
x = 1-1/y
L = mp.polylog
zeta = (L(2,x*y)+L(2,1/(x*y))+L(2,y)-L(2,1/y)-L(2,1/x)-mp.pi**2/6)/(mp.mpc(0,2)*mp.pi)
omega2 = mp.mpc(0,1)*(y-1)/(2*y+1)
kappa1 = (1650*y**2-3498*y+2197)/12696+1
print('zeta', mp.nstr(zeta,20), ' 2πReζ', mp.nstr(2*mp.pi*zeta.real,20))
print('kappa1', mp.nstr(kappa1,15))
for N in (50,100,150,200,300):
    K = kashaev(N,2)
    base = abs(mp.exp(N*zeta))*mp.mpf(N)**(mp.mpf(3)/2)*mp.sqrt(abs(omega2))
    r = K and abs(K)/base
    r1 = abs(1+kappa1*(mp.mpc(0,2)*mp.pi/N))
    print(N, 'ratio', mp.nstr(r,12), ' 1+κ₁ model', mp.nstr(r1,12), ' N²·(ratio−model)', mp.nstr((r-r1)*N**2,8))
