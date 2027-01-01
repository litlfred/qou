"""N8: t P <= 1 for two-component spinors in three dimensions, where the determinant is complex. Sampled."""
import numpy as np, itertools
rng=np.random.default_rng(23)
G=[np.diag([1.+0j,-1]),np.array([[0,1],[1,0]],complex),np.array([[0,-1j],[1j,0]])]; I=np.eye(2)
def box(dims):   # axis 0 periodic, axes 1 and 2 open
    S=list(itertools.product(*map(range,dims))); ix={s:k for k,s in enumerate(S)}; K=[]
    for s in S:
        for mu in range(3):
            r=list(s); r[mu]+=1; w=r[mu]==dims[mu]
            if w and mu: continue
            r[mu]%=dims[mu]; K.append((s,mu,tuple(r),w))
    lx={(s,mu):k for k,(s,mu,_,_) in enumerate(K)}; nb={(s,mu):r for s,mu,r,_ in K}; rows=[]
    for s in S:
        for mu in range(3):
            for nu in range(mu+1,3):
                if (s,mu) in nb and (s,nu) in nb:
                    v=np.zeros(len(K)); v[lx[s,mu]]+=1; v[lx[nb[s,mu],nu]]+=1; v[lx[nb[s,nu],mu]]-=1; v[lx[s,nu]]-=1; rows.append(v)
    d=np.array(rows); w,V=np.linalg.eigh(d.T@d); g=w>1e-9; return S,ix,K,d,V[:,g]/np.sqrt(w[g])
def run(dims,m,t,bs,ns,batch=50):
    S,ix,K,d,R=box(dims); n=2*len(S); wt=[]; val=[[] for _ in bs]
    hol=np.array([1/dims[0] if mu==0 else 0. for _,mu,_,_ in K]); bs=[np.array([f(s,mu) for s,mu,_,_ in K]) for f in bs]; bs=[b/np.linalg.norm(d@b) for b in bs]
    for _ in range(ns//batch):
        A=rng.normal(size=(batch,R.shape[1]))@R.T*t**.5+rng.uniform(0,2*np.pi,(batch,1))*hol
        M=np.zeros((batch,n,n),complex); M[:,range(n),range(n)]=m+3; D1=[np.zeros_like(M) for _ in bs]; D2=[np.zeros_like(M) for _ in bs]
        for l,(s,mu,r,w) in enumerate(K):
            i,j=2*ix[s],2*ix[r]; u=np.exp(1j*A[:,l])[:,None,None]*(-1 if w else 1); f,h=-u*(I-G[mu])/2,-u.conj()*(I+G[mu])/2
            M[:,i:i+2,j:j+2]+=f; M[:,j:j+2,i:i+2]+=h
            for q,b in enumerate(bs):
                if b[l]:
                    D1[q][:,i:i+2,j:j+2]+=1j*b[l]*f; D1[q][:,j:j+2,i:i+2]-=1j*b[l]*h; D2[q][:,i:i+2,j:j+2]-=b[l]**2*f; D2[q][:,j:j+2,i:i+2]-=b[l]**2*h
        sg,ld=np.linalg.slogdet(M); wt.append((sg,ld)); Mi=np.linalg.inv(M)
        for q in range(len(bs)):
            X=Mi@D1[q]; val[q].append(-(np.trace(X,axis1=1,axis2=2)**2-np.einsum('kij,kji->k',X,X)+np.einsum('kij,kji->k',Mi,D2[q])))
    sg=np.concatenate([a for a,_ in wt]); ld=np.concatenate([a for _,a in wt]); W=sg*np.exp(ld-ld.max()); out=[]
    for v in val:
        v=np.concatenate(v); P=(W*v).sum()/W.sum(); e=abs(W*(v-P)).std()*len(W)**.5/abs(W.sum()); out.append((P.real,e,P.imag))
    return out,abs(W.sum())/abs(W).sum(),(sg.real<0).mean()
if __name__=="__main__":
    for dims,ns in (((3,4,4),2000),((4,7,7),600)):
        bs=[lambda s,mu:np.sin(np.pi*s[1]/3) if mu==2 else 0., lambda s,mu,c=dims[1]//2:1. if mu==2 and s[1]==c and s[2]==c else 0.]
        for m in (-.95,-.6):
            for t in (1.,3.):
                o,ph,neg=run(dims,m,t,bs,ns)
                for name,(P,e,im) in zip(("wave","one link"),o):
                    print(f"box {dims} m {m} t {t} {name}: t*P {t*P:.3f} +- {t*e:.3f} (imaginary part {t*im:.3f}), average phase {ph:.2f}, Re det<0 {neg:.3f}, claim {'holds' if t*P<1+5*t*e else 'FAILS'}",flush=True)
