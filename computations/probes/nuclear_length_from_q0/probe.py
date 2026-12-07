# Nuclear length from q0: tower bound and Planck-step reading, with a look-elsewhere count.
# Measured masses appear only on the comparison side. mpmath 30 dps.
from mpmath import mp, mpf, log, fabs
import itertools
mp.dps = 30
q = mpf('1.109978582751380807')          # proton pin (Q_50_DIGIT_STR, first 19 digits)
hq = 1 - 1/q
hbarc = mpf('197.3269804'); me = mpf('0.51099895069')
mp_ = mpf('938.27208943'); mn = mpf('939.56542194'); mN = (mp_+mn)/2
mpi = mpf('139.57039'); mpi0 = mpf('134.9768')
B = ((q+1/q)**2-1)*(q**4+1); Q = q**2*(q**2-1)
print("tower bound m/m_e <=", B/Q)
print("tower Compton length >= fm", hbarc/me*Q/B)
print("lam_pi fm", hbarc/mpi, " d=(3/2)lam_pi fm", 1.5*hbarc/mpi)
print("planck-step d = lam_p/hq fm", hbarc/mp_/hq, " lam_N/hq", hbarc/mN/hq)
print("predicted m_pi=(3/2)hq m_p", 1.5*hq*mp_, " rel", 1.5*hq*mp_/mpi-1)
print("predicted m_pi=(3/2)hq m_N", 1.5*hq*mN, " rel", 1.5*hq*mN/mpi-1)
# look-elsewhere: coefficient c * X(q) * m_nuc / m_pi = 1 ?
two = q+1/q; three = q**2+1+q**-2
Xs = {'1/hq':1/hq,'q/hq':q/hq,'1/hq^2':1/hq**2,'hq':hq,'[2]/hq':two/hq,'[3]/hq':three/hq,
      '1/(q-1)':1/(q-1),'q^2/hq':q**2/hq,'1/(hq*[2])':1/(hq*two),'1/sqrt(hq)':1/hq**0.5}
cs = {'1':1,'3/2':mpf(3)/2,'2':2,'1/2':mpf(1)/2,'3':3,'2/3':mpf(2)/3,'4/3':mpf(4)/3,'3/4':mpf(3)/4}
nucs = {'p':mp_,'n':mn,'N':mN}; pis={'pi+':mpi,'pi0':mpi0}
hits=[]; n=0
for (xn,X),(cn,c),(nn,M),(pn,P) in itertools.product(Xs.items(),cs.items(),nucs.items(),pis.items()):
    # reading: d = c * lam_pi equals lam_M * X   <=>  c*M/(P*X) = 1
    n+=1; r = c*M/(P*X)-1
    if fabs(r) < mpf('1e-3'): hits.append((float(r),xn,cn,nn,pn))
print("tries", n, "hits |rel|<1e-3:", sorted(hits, key=lambda t: abs(t[0])))
