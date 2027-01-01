from modp import *
import sys
n=5
for p in [10007,10009,10037,10039,10061,10067,10069,10079,10091,10093,10099,10103,10111,10133,10139,10141,10151,10159,10163,10169]:
    F.p=p
    rts=[x for x in range(1,p) if (x**4-17*x**3-68*x**2-272*x+256)%p==0]
    if not rts: continue
    q=F(2)
    print(p, [deficit(n,q,F(x)) for x in rts], deficit(n,q,F(12345)), flush=True)
