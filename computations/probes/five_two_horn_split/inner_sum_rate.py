import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(50)
res={}
for N in [150,300,600]:
    z=mp.exp(2j*mp.pi/N); P=[mp.mpc(1)]
    for j in range(1,N): P.append(P[-1]*(1-z**j))
    iP2=[1/p**2 for p in P]
    zi=[z**(-i) for i in range(N)]
    best=-1e9; tot=0
    for i in range(N):
        x=zi[i]; s=0; xp=mp.mpc(1)
        for j in range(N-i):
            s+=xp*iP2[j]; xp*=x
        v=s/P[i]; tot+=v
        best=max(best,mp.log(abs(v)))
    res[N]=(best,mp.log(abs(tot)))
    print(N,res[N],flush=True)
ks=sorted(res)
for a,b in zip(ks,ks[1:]):
    print("rate j-first",(res[b][0]-res[a][0])/(b-a)," total",(res[b][1]-res[a][1])/(b-a))
