"""Ceiling U(M) of the observed gap from Jensen with a free reference mass; sigma from the first-order on-shell formula (numerical)."""
import numpy as np
t=0.091844
def S(E,L):
  m2=2*np.cosh(E)-2; k=2*np.pi*np.arange(L)/L; s=4*np.sin(k/2)**2; sp=s[:,None,None]+s[None,:,None]+s[None,None,:]; tot=0; g=0
  for i,k0 in enumerate(k):
    ph=s[i]+sp; den=m2+2-2*np.cos(k0+1j*E)+sp; N=4*np.sin(1j*E+k0/2)**2+sp
    if i==0: ph[0,0,0]=np.inf; den[0,0,0]=1
    tot+=(N/ph/den).sum(); g+=(1/ph).sum()
  return (g*(np.cosh(E)+3)-tot).real/L**4
E=np.linspace(.05,.6,23); s1=np.array([S(e,24) for e in E]); s2=np.array([S(e,40) for e in E]); Sv=s2+(s2-s1)*24/16   # 1/L extrapolation
f=np.linspace(.05,.6,2000); Sf=np.interp(f,E,Sv); mp=2*np.cosh(f)-2
for name,m2 in (("bare m2 = 0",0),("bare m2 at q0",.0217937)):
  U=f-(8+mp)/(2*np.sinh(f))*np.log((8+mp)/(8+m2))+t*Sf/(2*np.sinh(f)); i=U.argmin()
  M=np.arccosh(1+m2/2); print(name,"reference M' %.3f"%f[i],"ceiling of observed m2 %.4f"%(2*np.cosh(U[i])-2))
print("S at M' = .05, .2, .6:",Sv[0],np.interp(.2,E,Sv),Sv[-1])
