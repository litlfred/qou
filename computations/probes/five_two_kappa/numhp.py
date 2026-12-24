"""High-precision <5_2>_N from Ohtsuki (7): N^2 q sum_{i+j<N} q^{-ij}/((q)_i (q)_j^2), ratio to e^{N zeta} N^{3/2} omega."""
import mpmath as mp, pickle
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(60)
import sys as _sx; from pathlib import Path as _Px  # noqa: E401
_sx.path.insert(0, str(_Px(__file__).resolve().parents[2]))
from exact_algebraic import all_roots_mp  # exact: Z-poly + CRootOf cut (qou-sdx8)
Y=min(all_roots_mp([1, -3, 2, -1]), key=lambda r: abs(r - mp.mpc('0.3376','0.5623'))); X=1-1/Y  # (y-1)^3 - y = y^3-3y^2+2y-1: exact Z-polynomial root, cut
L2=mp.polylog
zeta=(L2(2,X*Y)+L2(2,1/(X*Y))+L2(2,Y)-L2(2,1/Y)-L2(2,1/X)-mp.pi**2/6)/(2j*mp.pi)
om=mp.sqrt(1j*(Y-1)/(2*Y+1))
def kashaev(N):
    q=mp.exp(2j*mp.pi/N)
    p=[mp.mpc(1)]
    for j in range(1,N): p.append(p[-1]*(1-q**j))
    qp=[q**(-k) for k in range(N)]
    s=mp.mpc(0)
    for i in range(N):
        qi=q**(-i); w=mp.mpc(1)
        for j in range(N-i):
            s+= w/(p[i]*p[j]**2)
            w*=qi
    return s*N**2*q
res={}
for N in (40,60,80,100,120,160,200):
    r=kashaev(N)/(mp.exp(N*zeta)*N**mp.mpf(1.5)*om)
    res[N]=r; print(N, mp.nstr(r,25),flush=True)
pickle.dump({k:str(v) for k,v in res.items()},open('kash.pkl','wb'))
