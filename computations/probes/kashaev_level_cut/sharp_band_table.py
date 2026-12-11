# Probe (not a proof): the O(1)-in-log band of KashaevSharpBand.lean against the exact 4_1 sum.
# lower = peakLogMain - peakLogErr + log m - 1,  m = isqrt(N // 6)
# upper = peakLogMain + peakLogErr + log kashaevUpperConst(N, w),  w = (2N+5)//3
from mpmath import mp, mpf, sin, cos, log, pi, clsin, sqrt, exp
from qou_substrate.precision import set_compute_dps  # noqa: E402
from math import isqrt
set_compute_dps(60)
VOL = 2*clsin(2, pi/3)
def J(N):
    s = mpf(0); g = mpf(1)
    for k in range(N):
        if k > 0: g *= (2*sin(pi*k/N))**2
        s += g
    return s
def Lob(t): return clsin(2, 2*t)/2
def peak(N):
    k = (5*N)//6; th = k*pi/N
    main = -(2*N/pi)*Lob(5*pi/6) + log(2*N*sin(th)) + (pi/(6*N))*(cos(th)/sin(th))
    err = 2*(1/(144*mpf(k)**2) + mpf(7)/12*(pi/N)**2 + (pi/N)**2/(12*sin(th)**2)) \
        + (2*N/pi)*(sqrt(3)*(pi/N)**2/2 + 4*(pi/N)**3/6)
    return main, err
def upperConst(N, w):
    D = (5*N)//6 - w
    return mpf(w)/N**2 + w*sqrt(3)*N/(pi*D*(D-1)) + 2 + sqrt(sqrt(3)*N)/2 + 2 + sqrt(N/sqrt(3))/2
print("N  logJ-N*Vol/2pi  lower  upper  width  scaled_width(2pi/N*width)")
for N in [36, 96, 192, 384, 768, 1536, 3072]:
    lj = log(J(N)); c = N*VOL/(2*pi)
    main, err = peak(N)
    m = isqrt(N//6); w = (2*N+5)//3
    lo = main - err + log(m) - 1 - c
    up = main + err + log(upperConst(N, w)) - c
    x = lj - c
    assert lo <= x <= up
    print(N, mp.nstr(x, 8), mp.nstr(lo, 8), mp.nstr(up, 8), mp.nstr(up-lo, 6), mp.nstr(2*pi/N*(up-lo), 6))
