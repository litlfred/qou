from mpmath import mp, mpf, catalan as G, taylor
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at
q = q_at()  # proton pin, full precision
need=12-mpf('11.99955223542')
T=lambda q:(q*q-1)**5*(q**4+q*q+1)/(q*q*(q*q+1)**3)
hb=1-1/q
C={'1':1,'1-hb^2':1-hb**2,'1/(1-hb^2)':1/(1-hb**2),'q':q,'1/q':1/q,'hb':hb,'1/hb^2':1/hb**2,'1/2':mpf(1)/2,'2':2,'[2]/2':(q+1/q)/2,'1/[2]':1/(q+1/q)}
n=0
for k,c in C.items():
    r=T(q)*8*G*c/3/need; h=abs(r-1)<mpf('0.005'); n+=h
    print(f'{k:10s} {mp.nstr(r,8):>12s} {"HIT" if h else ""}')
print('hits',n,'of',len(C))
# order of vanishing in h: with q=e^t, h=2 sinh t ~ 2t; T ~ t^5
f=lambda t:T(mp.e**t)
print('T(t)/t^5 at t=1e-6:', mp.nstr(f(mpf('1e-6'))/mpf('1e-6')**5,8), ' (finite nonzero => O(h^5))')
