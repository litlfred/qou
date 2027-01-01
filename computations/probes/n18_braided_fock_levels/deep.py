from modp import *
import sys,time
F.p=1000003
q=F(2); tt=q**(-1)
N=int(sys.argv[1])
t0=time.time()
for n in range(N+1):
    a,b,d=deficit(n,q,tt)
    print(n,a,b,d,round(time.time()-t0,1),flush=True)
