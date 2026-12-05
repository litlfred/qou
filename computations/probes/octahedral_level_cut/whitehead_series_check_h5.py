import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(60)
exec(open('whitehead_series_check.py').read().split('for M in')[0])
for M in (48,96,192,384):
    N=2*M+1; h=pi/N
    r=logP(M)-(2*N*mp.catalan/pi-mp.log(2)+h/6+17*h**3/1440+h**4/64)
    print(N, mp.nstr(r/h**5,10), 1042889/967680)
