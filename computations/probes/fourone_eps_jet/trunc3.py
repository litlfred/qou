import os
HERE = os.path.dirname(os.path.abspath(__file__))
from mpmath import mp, mpf, sqrt, pi, polylog, exp, im, sin, log, fsum, nstr
mp.dps=80
from fractions import Fraction as Fr
L=[l.split() for l in open(os.path.join(HERE, 'jet60.txt'))]
co=[(Fr(l[1]),Fr(l[3].split('*')[0])) for l in L]
a=[mpf(x.numerator)/x.denominator + mpf(y.numerator)/y.denominator*sqrt(3) for x,y in co]
b=[mpf(Fr(l.split()[1]).numerator)/Fr(l.split()[1]).denominator for l in open(os.path.join(HERE, 'phi0.txt'))]
V=2*im(polylog(2,exp(1j*pi/3)))
def J(N):
    s=mpf(0); p=mpf(1)
    for k in range(N):
        s+=p; p*=4*sin(pi*(k+1)/N)**2
    return s
for N in range(12,64,4):
    h=2*pi/N
    lead=3**(-mpf(1)/4)*N**1.5*exp(N*V/(2*pi))
    j=J(N)
    t1=[a[n]*h**n for n in range(61)]; n1=min(range(61),key=lambda n:abs(t1[n]))
    t0=[b[m]*h**(2*m) for m in range(41)]; n0=min(range(41),key=lambda n:abs(t0[n]))
    r=j-lead*fsum(t1[:n1])-fsum(t0[:n0])
    scale=3**(-mpf(1)/4)*N**1.5*exp(-N*V/(2*pi))
    print(N,n1,n0,nstr(r,6),'r/scale',nstr(r/scale,6),' min terms/scale',nstr(lead*t1[n1]/scale,4),nstr(t0[n0]/scale,4))
