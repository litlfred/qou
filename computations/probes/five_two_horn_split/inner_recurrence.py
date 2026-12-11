"""5₂ inner sum F(y)=Σ_j y^j/(ζ;ζ)_j²: (1) checks the cyclic recurrence; (2) measures K_N = max_i |F(ζ^{-i})|·∏_{k≤i}2sin(πk/2N); (3) the rate max_a (2Λ(πa/2)+Λ(πa))/π."""
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(60)
for N in [30,60,120,240]:
    z=mp.exp(2j*mp.pi/N); P=[mp.mpc(1)]
    for j in range(1,N): P.append(P[-1]*(1-z**j))
    iP2=[1/p**2 for p in P]
    S2=[mp.mpf(1)]
    for k in range(1,N+1): S2.append(S2[-1]*2*mp.sin(k*mp.pi/(2*N)))
    Ks=[]
    for i in range(N):
        x=z**(-i); F=mp.fsum(x**j*iP2[j] for j in range(N))
        Ks.append(abs(F)*S2[i])
    print(N,"max_i |F_i|*sinProd(2N,i) =",mp.nstr(max(Ks),6),"at i/N=",Ks.index(max(Ks))/N, " K(0)",mp.nstr(Ks[0],4)," K(N/3)",mp.nstr(Ks[N//3],4)," K(N-1)",mp.nstr(Ks[-1],4))
L=lambda t: mp.clsin(2,2*t)/2
g=lambda a:(2*L(mp.pi*a/2)+L(mp.pi*a))/mp.pi
import sys as _sx; from pathlib import Path as _Px  # noqa: E401
_sx.path.insert(0, str(_Px(__file__).resolve().parents[2]))
from exact_algebraic import real_roots_mp  # exact: Z-poly + CRootOf cut (qou-sdx8)
# 4 sin(pi a/2) sin(pi a) = 1 with c = cos(pi a/2): 8 sin^2 cos = 1, i.e. 8c^3 - 8c + 1 = 0.
# The root of the exact Z-polynomial in (0.9, 1) gives a = (2/pi) acos(c) (the former findroot started at 0.4).
a=2*mp.acos([c for c in real_roots_mp([8,0,-8,1]) if 0.9<c<1][0])/mp.pi
print("argmax a",a," rate",g(a), " grid",max(g(k/1000) for k in range(1,1000)))
# check recurrence numerically
N=13; z=mp.exp(2j*mp.pi/N); P=[mp.mpc(1)]
for j in range(1,N): P.append(P[-1]*(1-z**j))
F=[sum(z**(-i*j)/P[j]**2 for j in range(N)) for i in range(N)]
print(max(abs((1-z**(-i))*F[i]-2*F[i-1]+F[i-2]+mp.mpf(1)/N**2) for i in range(N)))
