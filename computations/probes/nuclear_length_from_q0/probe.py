# Nuclear length from q0: tower bound and Planck-step reading, with a look-elsewhere count.
# Exact rational arithmetic (fractions.Fraction): every quantity is a rational function of q0.
# Measured masses appear only on the comparison side.
from fractions import Fraction as F
import itertools
q = F('1.109978582751380807')          # proton pin (Q_50_DIGIT_STR, first 19 digits)
hq = 1 - 1/q
hbarc = F('197.3269804'); me = F('0.51099895069')
mp_ = F('938.27208943'); mn = F('939.56542194'); mN = (mp_+mn)/2
mpi = F('139.57039'); mpi0 = F('134.9768')
B = ((q+1/q)**2-1)*(q**4+1); Q = q**2*(q**2-1)
f = lambda x, n=12: f"{float(x):.{n}g}"
print("tower bound m/m_e <=", f(B/Q))
print("tower Compton length >= fm", f(hbarc/me*Q/B))
print("lam_pi fm", f(hbarc/mpi), " d=(3/2)lam_pi fm", f(F(3,2)*hbarc/mpi))
print("planck-step d = lam_p/hq fm", f(hbarc/mp_/hq), " lam_N/hq", f(hbarc/mN/hq))
print("predicted m_pi=(3/2)hq m_p", f(F(3,2)*hq*mp_), " rel", f(F(3,2)*hq*mp_/mpi-1))
print("predicted m_pi=(3/2)hq m_N", f(F(3,2)*hq*mN), " rel", f(F(3,2)*hq*mN/mpi-1))
two = q+1/q; three = q**2+1+q**-2
Xs = {'1/hq':1/hq,'q/hq':q/hq,'1/hq^2':1/hq**2,'hq':hq,'[2]/hq':two/hq,'[3]/hq':three/hq,
      '1/(q-1)':1/(q-1),'q^2/hq':q**2/hq,'1/(hq*[2])':1/(hq*two),'q^2':q**2}
cs = {'1':F(1),'3/2':F(3,2),'2':F(2),'1/2':F(1,2),'3':F(3),'2/3':F(2,3),'4/3':F(4,3),'3/4':F(3,4)}
nucs = {'p':mp_,'n':mn,'N':mN}; pis = {'pi+':mpi,'pi0':mpi0}
hits = []; n = 0
for (xn,X),(cn,c),(nn,M),(pn,P) in itertools.product(Xs.items(),cs.items(),nucs.items(),pis.items()):
    n += 1; r = c*M/(P*X)-1          # reading: d = c*lam_pi equals lam_M*X
    if abs(r) < F(1,1000): hits.append((float(r),xn,cn,nn,pn))
print("tries", n, "hits |rel|<1e-3:", sorted(hits, key=lambda t: abs(t[0])))
