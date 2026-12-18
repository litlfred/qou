import sys, json, time
from probe import *
def case(q,u,betas,label):
    out=[]
    for beta in betas:
        n=max([abs(g) for g in beta]+[0])+1  # cables in beta (generators 1..n-1) -> n cables; at least 1
        n=max(n,1)
        for sgn in (1,-1):
            t0=time.time()
            tb=cabled_trace(beta,n,q,u)
            ts=cabled_trace(beta+[sgn*n],n+1,q,u)
            # normalise: tr(P) per extra cable
            trP=(u*(q-1/q)/(u-1/u)+1/q)/qint(2,q)
            ratio=(ts/trP**(n+1))/(tb/trP**n)
            out.append((label,str(beta),sgn,str(ratio),round(time.time()-t0,1)))
            print(out[-1],flush=True)
    return out
def pred(q,u):
    N=lambda c:(u*q**c-1/(u*q**c))/(q-1/q)
    dim=N(0)*N(1)/qint(2,q)
    th=u**2*q**2
    return th/dim, (1/th)/dim  # candidate (Reading) for negative
if __name__=="__main__":
    q=F(2); 
    res=[]
    for u,lab in ((q**2,"N=2 (u=q^2)"),(F(5,3),"generic u")):
        print(lab,"pred z_2 =",pred(q,u)[0], flush=True)
        res+=case(q,u,[[],[1],[-1],[1,1]],lab)
    json.dump([list(map(str,r)) for r in res],open("result_n12.json","w"),indent=1)
