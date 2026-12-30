"""After the preregistered run: the same comparison with 50 digits, same weights c_j (doubles taken as exact)."""
import os,io,contextlib
import mpmath as mp
here=os.path.dirname(os.path.abspath(__file__)); ns={}
src=open(os.path.join(here,"error_formula_check.py")).read().split("\nok=True")[0]; exec(src,ns)
mp.mp.dps=50; f=mp.factorial; ok=True
for name,dims,G,K in (("3x3",(3,3),ns["G2"],3),("cube",(2,2,2),ns["G4"],5)):
  c,Q,a=ns["currents"](dims,G,K,.5); g={}
  for x,y,z in zip(c,Q,a):
    k=round(float(y),9); u=g.setdefault(k,[mp.mpf(0),mp.mpf(0)]); u[0]+=mp.mpf(float(x)); u[1]+=mp.mpf(float(x))*mp.mpf(float(z))
  T=[(mp.mpf(k),v[0],v[1]) for k,v in g.items()]; print(name,"distinct Q:",len(T))
  k=[(-1)**m/f(m)*mp.fsum(y*q**m for q,x,y in T) for m in range(5)]; z=[(-1)**m/f(m)*mp.fsum(x*q**m for q,x,y in T) for m in range(5)]; p=[]
  for m in range(5): p.append((k[m]-mp.fsum(p[i]*z[m-i] for i in range(m)))/z[0])
  def E(i,n,t):  # the integral by Gauss-Legendre in 50 digits
    return (-t)**n/f(n-1)*mp.quad(lambda v:(1-v)**(n-1)*mp.fsum(r[i]*r[0]**n*mp.exp(-v*t*r[0]) for r in T),[0,1],maxdegree=5)
  for t in (mp.mpf(1)/10,mp.mpf(1),mp.mpf(5)):
    Z=mp.fsum(x*mp.exp(-t*q) for q,x,y in T); R=mp.fsum(y*mp.exp(-t*q) for q,x,y in T)/Z
    for n in range(1,6):
      d=R-mp.fsum(p[m]*t**m for m in range(n)); r=(E(2,n,t)-mp.fsum(p[m]*t**m*E(1,n-m,t) for m in range(n)))/Z
      rel=abs(r-d)/abs(d); ok&=rel<mp.mpf(10)**-9; print(name,mp.nstr(t,3),n,"error/P(0)",mp.nstr(d/k[0]*z[0],5),"rel diff",mp.nstr(rel,3))
print("ALL BELOW 1e-9:",ok)
