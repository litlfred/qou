# Probe (not a proof): per-level band of KashaevLevelCut.lean vs the exact 4_1 Kashaev sum.
# Also reports J_N / (3^{-1/4} N^{3/2} e^{N Vol/2pi}) - 1 (Andersen-Hansen model). Needs mpmath.
from mpmath import mp, mpf, sin, log, pi, clsin, sqrt, exp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(60)
VOL=2*clsin(2,pi/3)
def J(N):
    s=mpf(0); g=mpf(1)
    for k in range(N):
        if k>0: g*= (2*sin(pi*k/N))**2
        s+=g
    return s
def E(N):
    h=pi/N; f=abs(log(2*sin(h)))
    return abs(-clsin(2,2*h)/2)+h*f+7*h*(f+log(2))
print("N  scaled  Vol-scaled  lowerGap  upperGap  AH-model-relerr")
for N in [6,12,24,48,96,192,384,768,1536,3072]:
    j=J(N); sc=2*pi/N*log(j)
    lo=VOL-4*E(N)-5*pi*log(3)/(3*N)
    up=VOL+2*pi/N*log(N)+4*E(N)
    model=3**mpf(-0.25)*N**mpf(1.5)*exp(N*VOL/(2*pi))
    print(N, mp.nstr(sc,10), mp.nstr(VOL-sc,6), mp.nstr(sc-lo,6), mp.nstr(up-sc,6), mp.nstr(j/model-1,6))
print("Vol", VOL)
