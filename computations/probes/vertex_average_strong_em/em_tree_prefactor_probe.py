# Preregistered in PREREGISTRATION_EM2.md: is the EM tree prefactor q the handed weight W_R (avg/f_1)? mpmath only.
from qou_substrate.precision import set_compute_dps
import mpmath as mp
set_compute_dps()
from qou_substrate.constants import Q_MP  # noqa: E402  (proton pin, full precision)
q=Q_MP
n=lambda k:(q**k-q**-k)/(q-1/q)
T=q*n(9)*n(10)
Tavg=(q+1/q)/2*n(9)*n(10)
f1=((q+1/q)/2)/q
print('tree q[9][10]=',mp.nstr(T,15)); print('with symmetric avg in place of q=',mp.nstr(Tavg,15))
print('ratio',mp.nstr(Tavg/T,15),'f1',mp.nstr(f1,15),'equal',abs(Tavg/T-f1)<mp.mpf(10)**-50)
print('tree term alone vs measured 1/alpha 137.035999: ',mp.nstr((T/mp.mpf('137.035999177')-1)*100,6),'% ; with avg:',mp.nstr((Tavg/mp.mpf('137.035999177')-1)*100,6),'%')
