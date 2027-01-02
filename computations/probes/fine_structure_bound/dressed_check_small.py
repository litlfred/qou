import sys,os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from uniform_check import dets,four,H,nm,G2
bad=0
for spin,G in (("spinless",None),("spin1/2",G2)):
  for dims in ((2,2),(2,3),(2,4),(2,5),(3,3)):
    for m in (.5,1.5):
      n=(dims[0]-1)*(dims[1]-1); K={1:64,2:32,3:20,4:12}[n]; d,J,n=dets(dims,G,K,m); q=(J*J).sum(1)
      lw=np.log(d/d.mean()); w=four(lw if G is not None else -lw,n,K); w[0]=0; g=nm((J*np.abs(w)[:,None]).T@J); c=four(d if G is not None else d.mean()/d,n,K)
      for s in (.0005,.002,.01):
        t=s/g; e=np.linalg.eigvalsh(H(c,J,q,t)-(J*(w*np.exp(-t*q/2))[:,None]).T@J)/(s*g)
        ok=max(abs(e))<=3/(1-s) and (G is not None or (e[0]>=-1/(1-s) and e[-1]<=2)); bad+=not ok
        print(spin,dims,m,"s",s,"t %.2f |D|/g %.3f"%(t,nm((J*(w*np.exp(-t*q/2))[:,None]).T@J)/g),"eigenvalues of rest/(s g): min %.3f max %.3f"%(e[0],e[-1]),ok)
print("violations",bad)
