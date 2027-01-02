"""N4: 0 <= P <= 1/t for one spin 1/2 strand, three dimensions; axes 0 and a periodic, axis i open. Sampled."""
import numpy as np, sys
rng=np.random.default_rng(11)
dims=(3,3,2); per=(1,1,0)
S=[(x,y,z) for x in range(3) for y in range(3) for z in range(2)]; ix={s:k for k,s in enumerate(S)}
def nb(s,mu):
    r=list(s); r[mu]+=1
    if r[mu]==dims[mu]:
        if not per[mu]: return None,0
        r[mu]=0; return tuple(r),1
    return tuple(r),0
links=[(s,mu)+nb(s,mu) for s in S for mu in range(3) if nb(s,mu)[0]]; lx={(s,mu):k for k,(s,mu,_,_) in enumerate(links)}
rows=[]
for s in S:
    for mu in range(3):
        for nu in range(mu+1,3):
            a,b=nb(s,mu)[0],nb(s,nu)[0]
            if a is None or b is None: continue
            v=np.zeros(len(links)); v[lx[s,mu]]+=1; v[lx[a,nu]]+=1; v[lx[b,mu]]-=1; v[lx[s,nu]]-=1; rows.append(v)
d=np.array(rows); w,V=np.linalg.eigh(d.T@d); good=w>1e-9; R=V[:,good]/np.sqrt(w[good])
harm=np.array([[1/3*(mu==h) for (_,mu,_,_) in links] for h in (0,1)])
B=2*np.pi/9
flux=np.array([(B*s[0] if mu==1 else -B*3*s[1] if mu==0 and wr else 0) for (s,mu,_,wr) in links])
sx=np.array([[0,1],[1,0]],complex); sy=np.array([[0,-1j],[1j,0]]); sz=np.diag([1.+0j,-1]); G=[np.kron(sx,p) for p in (sx,sy,sz)]
n=len(S)*4
def run(m,t,b,ns):
    b=b/np.linalg.norm(d@b); I=np.eye(4); num=[];den=[]
    k=np.arange(-6,7); pk=np.exp(-k**2*(B**2*18)/(2*t)); pk/=pk.sum()
    for _ in range(ns//500):
        N=500; A=rng.normal(size=(N,R.shape[1]))@R.T*t**.5+rng.uniform(0,2*np.pi,(N,2))@harm+rng.choice(k,size=N,p=pk)[:,None]*flux
        M=np.zeros((N,n,n),complex); M[:,range(n),range(n)]=m+3; M1=np.zeros_like(M); M2=np.zeros_like(M)
        for l,(s,mu,r,wr) in enumerate(links):
            i,j=4*ix[s],4*ix[r]; u=np.exp(1j*A[:,l])[:,None,None]*(-1 if wr else 1)
            f,g=-u*(I-G[mu])/2,-u.conj()*(I+G[mu])/2
            M[:,i:i+4,j:j+4]+=f; M[:,j:j+4,i:i+4]+=g; M1[:,i:i+4,j:j+4]+=1j*b[l]*f; M1[:,j:j+4,i:i+4]-=1j*b[l]*g; M2[:,i:i+4,j:j+4]-=b[l]**2*f; M2[:,j:j+4,i:i+4]-=b[l]**2*g
        det=np.linalg.det(M).real; X=np.linalg.solve(M,M1); T=np.trace(X,axis1=1,axis2=2)
        dd=T**2-np.einsum('kij,kji->k',X,X)+np.trace(np.linalg.solve(M,M2),axis1=1,axis2=2)
        num.append(-(det*dd.real)); den.append(det)
    num=np.concatenate(num);den=np.concatenate(den); P=num.mean()/den.mean(); e=(num-P*den).std()/abs(den.mean())/len(den)**.5
    return P,e,(den<0).mean()
if __name__=="__main__":
    bE=np.array([np.cos(2*np.pi*s[0]/3) if mu==2 else 0. for (s,mu,_,_) in links])
    a0=rng.normal(size=len(S)); bR=np.array([a0[ix[s]] if mu==0 else 0. for (s,mu,_,_) in links])
    for m in (-.95,-.6,-.3,0,.3):
        for t in (.1,1.,5.):
            for name,b in (("wave",bE),("random potential",bR)):
                P,e,neg=run(m,t,b,4000); ok=P>-5*e and (name!="wave" or P<1/t+5*e)
                print(f"m {m} t {t} {name}: P {P:.4f} +- {e:.4f}, t*P {t*P:.4f}, det<0 {neg:.3f}, claim {'holds' if ok else 'FAILS'}",flush=True)
