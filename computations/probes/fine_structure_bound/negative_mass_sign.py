"""N1: fraction of photon fields with negative Wilson determinant, two dimensions."""
import numpy as np
rng=np.random.default_rng(7)
def dets(L,m,t,n,per,flux=0):
    # open: L x L sites, plaquette fluxes iid N(0,t); axial gauge. periodic: total flux 2 pi * flux, uniform holonomies
    s=np.arange(L*L).reshape(L,L); N=2*L*L
    ax=np.zeros((n,L,L)); ay=np.zeros((n,L,L))      # link from (x,y) to x+1, y+1
    if per:
        F=rng.normal(0,t**.5,(n,L,L)); F-=F.mean((1,2),keepdims=True)
        k=2*np.pi*np.fft.fftfreq(L); e=np.exp(1j*k)-1; dx,dy=e[:,None],e[None,:]
        l=abs(dx)**2+abs(dy)**2; l[0,0]=1; f=np.fft.fft2(F)/l   # F=dx ay-dy ax
        ay=np.fft.ifft2(dx.conj()*f).real+rng.uniform(0,2*np.pi,(n,1,1))/L; ax=np.fft.ifft2(-dy.conj()*f).real+rng.uniform(0,2*np.pi,(n,1,1))/L
        B=2*np.pi*flux/L**2; ay=ay+B*np.arange(L)[None,:,None]; ax=ax.copy(); ax[:,L-1,:]-=B*L*np.arange(L)   # uniform field of that total flux
    else:
        F=rng.normal(0,t**.5,(n,L-1,L-1)); ay[:,1:,:-1]=np.cumsum(F,1)
    M=np.zeros((n,N,N),complex); M[:,range(N),range(N)]=m+2
    g=[np.array([[0,1],[1,0]],complex),np.array([[0,-1j],[1j,0]])]; I=np.eye(2)
    for a,mu in ((ax,0),(ay,1)):
        for x in range(L):
            for y in range(L):
                X,Y=(x+1,y) if mu==0 else (x,y+1)
                if not per and max(X,Y)==L: continue
                i,j=2*s[x,y],2*s[X%L,Y%L]; u=np.exp(1j*a[:,x,y])[:,None,None]
                M[:,i:i+2,j:j+2]-=u*(I-g[mu])/2; M[:,j:j+2,i:i+2]-=u.conj()*(I+g[mu])/2
    return np.linalg.slogdet(M)
if __name__=="__main__":
    for per in (False,True):
        for m in (-.05,-.1,-.2,-.5):
            for t in (.03,.1,.3):
                o=[]
                for L,n in ((4,2000),(8,1000),(12,400),(16,200),(20,100)):
                    sg,_=dets(L,m,t,n,per); assert abs(sg.imag).max()<1e-6; o.append(f"{L}:{(sg.real<0).mean():.3f}")
                print("periodic" if per else "open","m",m,"t",t,"fraction det<0 by side",*o,flush=True)
