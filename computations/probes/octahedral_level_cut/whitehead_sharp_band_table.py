"""Evaluate the proved Whitehead sharp band (WhiteheadSharpBand.lean) numerically.

log P_M - 2NG/pi + log 2 lies in [lo, hi] with
  lo = c_N - e_N + log((sqrt(pi/b_W) - 2 T_W - 2)/sqrt(N/2))
  hi = c_N + e_N + log((4 + sqrt(pi/(kappa_N h)))/sqrt(N/2)),
window W = floor(sqrt(N log N)).  Width of the 4G cut = (2 pi/N)(hi - lo).
"""
from mpmath import mp, mpf, sin, cos, pi, log, sqrt, catalan, exp, floor, clsin
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(40)

def Lob(t): return clsin(2, 2*t)/2
def kmain(N, k):
    th = k*pi/N
    return -(2*N/pi)*Lob(th) + log(2*N*sin(th)) + pi/(6*N)*cos(th)/sin(th)
def kerr(N, k):
    th = k*pi/N
    return 2*(mpf(1)/(144*k**2) + mpf(7)/12*(pi/N)**2 + (pi/N)**2/(12*sin(th)**2))

def logP(M):
    N = 2*M+1; h = pi/N
    den = 1
    for j in range(1, M+1): den *= 2*sin(j*h)
    tot = 0
    for k in range(M+1):
        num = 1
        for j in range(k+1, k+M+1): num *= (2*sin(j*h))**2
        tot += num/den
    return log(tot)

print(f"{'M':>5} {'N':>5} {'W':>4} {'lo':>12} {'true':>12} {'hi':>12} {'cut width':>12}")
for M in [7, 16, 32, 64, 128, 256, 512, 1024]:
    N = 2*M+1; h = pi/N; k0 = M//2
    th = k0*h; thp = (k0+M)*h
    e = th - pi/4; ep = thp - 3*pi/4
    c = log(2*N*sin(thp)) - log(2*N*sin(th)) + pi/(6*N)*(cos(thp)/sin(thp) - cos(th)/sin(th)) - (N/pi)*(e**2 + ep**2)
    eN = kerr(N, k0+M) + kerr(N, k0) + (2*N/pi)*(4*abs(e)**3/6 + 4*abs(ep)**3/6)
    sig = (M+1)*h/2
    kap = sin(2*sig)/sin(sig)**2
    W = int(floor(sqrt(N*log(N))))
    W = min(W, M - k0)
    while 2*(W*h)**2 >= 1: W -= 1
    b = 2*h/(1 - 2*(W*h)**2)
    T = exp(-b*(W+1)**2)/(b*(W+1))
    L = sqrt(pi/b) - 2*T - 2
    lo = c - eN + log(L/sqrt(N/mpf(2))) if L > 0 else None
    hi = c + eN + log((4 + sqrt(pi/(kap*h)))/sqrt(N/mpf(2)))
    true = logP(M) - 2*N*catalan/pi + log(2)
    los = f"{float(lo):>12.5f}" if lo is not None else f"{'(L<=0)':>12}"
    wid = f"{float(2*pi/N*(hi-lo)):>12.3e}" if lo is not None else f"{'-':>12}"
    print(f"{M:>5} {N:>5} {W:>4} {los} {float(true):>12.5f} {float(hi):>12.5f} {wid}")
