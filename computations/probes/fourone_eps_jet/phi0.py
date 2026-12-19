from fractions import Fraction as Fr
from math import factorial
import sys
M=int(sys.argv[1])  # coefficients of h^{2m}, m<=M
# 2-2cos(jh) = sum_{r>=1} 2(-1)^{r+1} j^{2r} h^{2r}/(2r)!  as series in u=h^2
def fac(j):
    return [Fr(0)]+[Fr(2*(-1)**(r+1)*j**(2*r),factorial(2*r)) for r in range(1,M+1)]
def mul(A,B):
    R=[Fr(0)]*(M+1)
    for i,x in enumerate(A):
        if x==0: continue
        for k in range(M+1-i): R[i+k]+=x*B[k]
    return R
tot=[Fr(0)]*(M+1); tot[0]=Fr(1)
term=[Fr(1)]+[Fr(0)]*M
for k in range(1,M+1):
    term=mul(term,fac(k)); tot=[x+y for x,y in zip(tot,term)]
for m,c in enumerate(tot): print(m,c,float(c))
