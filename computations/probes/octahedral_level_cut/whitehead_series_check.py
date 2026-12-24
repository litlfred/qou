import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(40)
pi=mp.pi
def logP(M):
    N=2*M+1; h=pi/N
    s=[mp.mpf(0)]
    for j in range(1,N): s.append(s[-1]+mp.log(2*mp.sin(j*h)))
    logs=[2*(s[k+M]-s[k])-s[M] for k in range(M+1)]
    m=max(logs); return m+mp.log(mp.fsum(mp.e**(x-m) for x in logs))
for M in (12,48,192,768):
    N=2*M+1
    r=logP(M)-(2*N*mp.catalan/pi-mp.log(2)+pi/(6*N))
    print(N, mp.nstr(r*N**3,10), mp.nstr(17*pi**3/1440,10), mp.nstr((r-17*pi**3/(1440*N**3))*N**5,8))
