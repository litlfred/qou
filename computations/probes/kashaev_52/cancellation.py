# Probe (not a proof): the 5_2 Kashaev sum  <5_2>_N = sum_{0<=k<=l<N} (q)_l^2 / (qbar)_k * q^{-k(l+1)},
# q = e^{2 pi i/N}. Terms are complex, so the 4_1 positivity (level-cut) method does not apply.
# Reports (2pi/N) log|<5_2>_N| against (2pi/N) log max|term| (cancellation), and Vol(5_2) = 2.828122...
from mpmath import mp, mpf, exp, pi, log, fabs, mpc
from qou_substrate.precision import set_compute_dps  # noqa: E402
import sys
set_compute_dps(40)
def run(N):
    q = exp(2j*pi/N); qb = 1/q
    P = [mpc(1)]; Pb = [mpc(1)]
    for j in range(1, N):
        P.append(P[-1]*(1-q**j)); Pb.append(Pb[-1]*(1-qb**j))
    tot = mpc(0); best = mpf(0)
    for l in range(N):
        for k in range(l+1):
            t = P[l]**2/Pb[k]*q**(-k*(l+1))
            tot += t; best = max(best, fabs(t))
    return tot, best
print("N  (2pi/N)log|J|  (2pi/N)log max|term|")
for N in [int(x) for x in sys.argv[1:]] or [50, 100, 200, 400]:
    J, b = run(N)
    print(N, mp.nstr(2*pi/N*log(abs(J)), 8), mp.nstr(2*pi/N*log(b), 8))
