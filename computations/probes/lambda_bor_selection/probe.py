from mpmath import mp, mpf, catalan as G, clsin, pi, zeta, log, e
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at
q = q_at()  # proton pin, full precision
need = 12 - mpf('11.99955223542')
T = (q*q-1)**5*(q**4+q*q+1)/(q*q*(q*q+1)**3)
V41 = 2*clsin(2, pi/3)
C = {'G':G,'2G':2*G,'4G':4*G,'8G':8*G,'16G':16*G,'V41':V41,'2V41':2*V41,'4V41':4*V41,
     '1':mpf(1),'2':mpf(2),'4':mpf(4),'8':mpf(8),'pi':pi,'2pi':2*pi,'4pi':4*pi,'8pi':8*pi,
     'pi^2':pi**2,'4pi^2':4*pi**2,'zeta3':zeta(3),'8zeta3':8*zeta(3),'log2':log(2),'e':e}
hits = 0
for k, X in C.items():
    r = T*X/3/need
    h = abs(r-1) < mpf('0.005'); hits += h
    print(f'{k:8s} ratio {mp.nstr(r,8):>12s} {"HIT" if h else ""}')
print('hits', hits, 'of', len(C))
