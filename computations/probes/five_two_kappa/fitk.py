"""Fit kappa_2, kappa_3 from exact Kashaev values (N=150..500) after removing kappa_1; compare with gauss_exact.py."""
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(50)
exec(open('numhp.py').read().split("res={}")[0])
Ns=[150,200,250,300,350,400,450,500]
rs={N:kashaev(N)/(mp.exp(N*zeta)*N**mp.mpf(1.5)*om) for N in Ns}
k1=(1650*Y**2-3498*Y+2197)/12696+1
k2ex=mp.mpf(9260027)/14016384+mp.mpf(-160429)/584016*Y+mp.mpf(165979)/1168032*Y**2
k3ex=mp.mpf(647242456987)/2669280168960-mp.mpf(19310210179)/148293342720*Y+mp.mpf(11317646873)/148293342720*Y**2
M=len(Ns); A=mp.matrix(M,M); b=mp.matrix(M,1)
for r,N in enumerate(Ns):
    h=2j*mp.pi/N
    for c in range(M): A[r,c]=h**(c+2)
    b[r]=rs[N]-1-k1*h
k=mp.lu_solve(A,b)
print("fit k2",mp.nstr(k[0],14),"exact",mp.nstr(k2ex,14))
print("fit k3",mp.nstr(k[1],10),"exact",mp.nstr(k3ex,10))
