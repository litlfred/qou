# Probe (not a proof): smallest U(N,W) over a W grid N^(0.45..0.69), and 2e_N, for large N.
import sys; sys.path.insert(0,'.')
from mpmath import mp, mpf, log, sqrt
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(30)
exec(open('constant_cut_table.py').read().split('print("N  W*')[0])
for N in [10**5, 10**6, 10**7, 10**8, 10**9, 10**10]:
    a,L,eN,z=parts(N)
    Ws=sorted(set(int(x) for x in [mpf(N)**(mpf(i)/100) for i in range(45,70)]))
    Ws=[W for W in Ws if 12*(W+1)<=N]
    u,W=min(((U(N,W,a,L),W) for W in Ws), key=lambda t:t[0])
    print(N, W, mp.nstr(u,4), mp.nstr(2*eN,4))
