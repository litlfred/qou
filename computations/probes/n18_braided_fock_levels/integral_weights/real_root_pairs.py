import sys,os
sys.path.insert(0,__import__('os').path.join(__import__('os').path.dirname(__file__),'..'))
exec(open(__import__('os').path.join(__import__('os').path.dirname(__file__),'sign_scan.py')).read().split("n=int(sys.argv[1])")[0].replace("sys.path.insert(0,'.')",""))
from fractions import Fraction
n=int(sys.argv[1]); q=FR(2)
def D(tt):
    A,B=AB(n,q,tt,0)
    keys=sorted({k for v in A+B for k in v}); cols=[k for k in keys if k[0]==0]
    return det([[v.get(k,FR(0)) for k in cols] for v in A+B])
def sg(tt):
    try: s=D(tt)
    except AssertionError: return None
    return (s>0)-(s<0)
# log grid: t = 2^(k/24) approximated by rationals
import math
pts=[FR(Fraction(2**(k/24)).limit_denominator(10**6)) for k in range(-24*3, 24*(n+2)+1)]
roots=[];prev=None;pt=None
for tt in pts:
    s=sg(tt)
    if s is None or s==0: continue
    if prev is not None and s!=prev:
        lo,hi=pt,tt
        for _ in range(30):
            mid=FR((lo+hi)/2); sm=sg(mid)
            if sm is None or sm==0: break
            if sm==prev: lo=mid
            else: hi=mid
        roots.append(float(lo))
    prev,pt=s,tt
c=2**(n-1)
print(n,'sign-change roots t:',[round(r,6) for r in roots],flush=True)
print(n,'lambda:',[round(math.log2(r),4) for r in roots],flush=True)
print(n,'reflected images q^(n-1)/t:',[round(c/r,6) for r in roots],flush=True)
