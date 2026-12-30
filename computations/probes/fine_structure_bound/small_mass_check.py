import sys,os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from uniform_check import dets,four,H,nm,G2
bad=0
for dims,K in (((2,2),64),((2,3),48),((2,4),32)):
  for m in (.02,.1,.3):
    d,J,n=dets(dims,G2,K,m); assert d.min()>0; q=(J*J).sum(1); w=-four(-np.log(d),n,K); w[0]=0; c=four(d,n,K)   # V=-log d=-sum w cos
    ev=lambda co: np.fft.ifftn(co.reshape((K,)*n)).real.ravel()*K**n
    he=np.stack([np.stack([ev(w*J[:,i]*J[:,j]) for j in range(n)],-1) for i in range(n)],-2); G=np.abs(np.linalg.eigvalsh(he)).max(); H0=(J*w[:,None]).T@J; _,U=np.linalg.eigh(H0)
    gabs=nm((J*np.abs(w)[:,None]).T@J)
    for nb,b in (("top",U[:,-1]),("low",U[:,0])):
      f=w*(J@b)**2; h4=np.stack([np.stack([ev(f*J[:,i]*J[:,j]) for j in range(n)],-1) for i in range(n)],-2); B=np.abs(np.linalg.eigvalsh(h4)).sum(-1).max()
      for s in (.01,.1,.5):
        t=s/G; e=s/(2*(1-s)); R=b@H(c,J,q,t)@b; D=(f*np.exp(-t*q/2)).sum(); bd=t*e*(1+e/2)*B+s*G/(1-s); ok=abs(R-D)<=bd; bad+=not ok
        print(dims,m,nb,"s",s,"t %.2f one-loop %.4f |H0| %.4f G %.4f sum|w| %.4f B %.3f D %.4f P-D %.2e bound %.2e"%(t,b@H0@b,nm(H0),G,gabs,B,D,R-D,bd),ok)
print("violations",bad)
