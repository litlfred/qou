import os
HERE = os.path.dirname(os.path.abspath(__file__))
from mpmath import mp, mpf, gamma, sqrt, pi, polylog, exp, im, log
mp.dps=60
from fractions import Fraction as Fr
L=[l.split() for l in open(os.path.join(HERE, 'jet60.txt'))]
def parse(l):
    a=Fr(l[1]); b=Fr(l[3].split('*')[0]); return a,b
co=[parse(l) for l in L]
a=[mpf(x.numerator)/x.denominator + mpf(y.numerator)/y.denominator*sqrt(3) for x,y in co]
V=2*im(polylog(2,exp(1j*pi/3)))  # 2*Cl2(pi/3)
A=2*V
s=[a[n]*A**n/gamma(n) for n in range(1,61)]
# Richardson in 1/n
def rich(seq,n0,k):
    from math import comb
    return sum((-1)**(k+j)*comb(k,j)*(n0+j)**k*seq[n0+j-1] for j in range(k+1))/mp.factorial(k)
for k in [4,8,12,16]: print(k, rich(s,60-k,k))
print('3/2pi', 3/(2*pi))
# test full form: a_n ~ (3/2pi) sum_k a_k (-1)^k Gamma(n-k) A^(k-n)
for n in [20,40,60]:
    approx=sum(3/(2*pi)*a[k]*(-1)**k*gamma(n-k)*A**(k-n) for k in range(0,n//2))
    print(n, a[n]/approx-1)
