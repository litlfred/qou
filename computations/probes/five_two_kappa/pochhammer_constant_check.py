"""Euler-Maclaurin check: log (q;q)_n minus its Li_2/Bernoulli expansion equals 1/2 log N + i pi/4 - pi i/(12N) (= -hbar/24), q = e^{2 pi i/N}, n = alpha N."""
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(40)
def D(N,n,M=4):
    h=2j*mp.pi/N; z=mp.exp(h); x=z**n
    lp=mp.fsum(mp.log(1-z**j) for j in range(1,n+1))
    main=(mp.pi**2/6-mp.polylog(2,x))/h+0.5*mp.log(1-x)
    for m in range(1,M+1):
        main-= mp.bernoulli(2*m)/mp.factorial(2*m)*h**(2*m-1)*mp.polylog(2-2*m,x)
    return lp-main
for N in (200,400,800,1600):
    d=[D(N,int(N*a)) for a in (0.3,0.5,0.7)]
    print(N,[mp.nstr(v-0.5*mp.log(N),12) for v in d])
print("resid")
for N in (101,200,400):
    print(N, mp.nstr(D(N,int(N*0.37),M=8)-0.5*mp.log(N)-1j*mp.pi/4+1j*mp.pi/(12*N),5))
