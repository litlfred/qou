import os,io,contextlib,numpy as np
src=open(os.path.join(os.path.dirname(os.path.abspath(__file__)),"q0_numbers.py")).read().split("rows=[]")[0]; ns={}; exec(src,ns)
from math import exp,log
ls=ns["ls"]; h,t=ns["h"],ns["t"]; rows=[]
for l in ls:
  lN,w=ns["logN"](l); n=int(min(4000,max(60,3e6/l**2+60))); a,J=np.array([ns["sample"](l,w) for _ in range(n)]).T; f=exp(lN+l*log(h))/l
  v=np.array([a,a*np.exp(-t*J/2),a*np.exp(-t*J/2)-a*(1-t*J/2)]); rows.append((f*v.mean(1),f*v.std(1)/n**.5))
ls=np.array(ls,float); full=np.arange(4,2501,2.); B=np.array([np.interp(np.log(full),np.log(ls),np.eye(len(ls))[i])*ls[i]/full for i in range(len(ls))]).sum(1)
Y=np.array([r[0] for r in rows]); E=np.array([r[1] for r in rows]); v=B@Y; e=np.sqrt(B**2@E**2); s=t*v[0]
print("X %.4e(%.0e)  D_t %.4e(%.0e)  D_t/X %.3f"%(v[0],e[0],v[1],e[1],v[1]/v[0])); print("s %.2e: rest between -%.2e and +%.2e, relative to D_t -%.3f%% +%.3f%%"%(s,s*v[0]/(1-s),2*s*v[0],100*s*v[0]/(1-s)/v[1],200*s*v[0]/v[1]))
