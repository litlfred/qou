# Probe (not a proof): the explicit constant cut of KashaevConstantCut.lean.
# log J_N - N*Vol/2pi - (3/2)log N  in  [zeta_N - e_N + log(1-U), zeta_N + e_N + log(1+U)],
# U = cutU(N, W), W chosen (here) to minimise U subject to 12(W+1) <= N.
from mpmath import mp, mpf, sin, cos, log, pi, clsin, sqrt, exp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(50)
VOL = 2*clsin(2, pi/3)
def logJ(N):
    s = mpf(0); g = mpf(1)
    for k in range(N):
        if k > 0: g *= (2*sin(pi*k/N))**2
        s += g
    return log(s)
def parts(N):
    k = (5*N)//6; th = k*pi/N
    a = -(pi*(cos(th)/sin(th))/N); L = log(2*sin(th))
    cN = log(2*N*sin(th)) + (pi/(6*N))*(cos(th)/sin(th))
    eN = 2*(1/(144*mpf(k)**2) + mpf(7)/12*(pi/N)**2 + (pi/N)**2/(12*sin(th)**2)) \
       + (2*N/pi)*(sqrt(3)*(pi/N)**2/2 + 4*(pi/N)**3/6)
    zeta = (cN - log(N)) + L**2/a + log(pi/(N*a))/2
    return a, L, eN, zeta
def U(N, W, a, L):
    B = 84/mpf(N)**2 + 16*pi**2*mpf(W)**3/(3*mpf(N)**2) + 4*pi*W/mpf(N) + 16*pi**2*W/(6*mpf(N)**2)
    X = 2*exp(-pi**2/a)/(1-exp(-pi**2/a))
    Y = exp(-a*(W+1)**2/4)*(1 + 2*exp(-a/4)/(1-exp(-a/4)))
    s = sqrt(a/pi)
    T = N*exp(-(pi*(W+1)*W/(sqrt(3)*N))) + N*exp(-(sqrt(3)*pi*(W+1)*W/N))
    e = exp(L**2/a)
    return (exp(B)-1)*(1 + X + e*Y*s) + (X + e*Y*s) + (57 + T)*s
print("N  W*  U  x=logJ-NVol/2pi-1.5logN  lower  upper  width  vol-width(2pi/N*width)  target=-log3/4=%s" % mp.nstr(-log(3)/4, 8))
for N in [3072, 10000, 30000, 100000]:
    a, L, eN, z = parts(N)
    best = min(((U(N, W, a, L), W) for W in range(1, (N//12)) ), key=lambda t: t[0])
    u, W = best
    x = logJ(N) - N*VOL/(2*pi) - mpf(3)/2*log(N)
    up = z + eN + log(1+u)
    lo = z - eN + log(1-u) if u < 1 else None
    if lo is not None: assert lo <= x <= up
    w = (up - lo) if lo is not None else None
    print(N, W, mp.nstr(u, 5), mp.nstr(x, 8), mp.nstr(lo, 8) if lo is not None else "-inf (U>=1)",
          mp.nstr(up, 8), mp.nstr(w, 5) if w is not None else "-", mp.nstr(2*pi/N*w, 5) if w is not None else "-")
