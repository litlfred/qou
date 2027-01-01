# size of the one-loop ceiling and of the crude lower side on A4*, as functions of q (no measured input but the column q0)
import numpy as np
from scipy.special import ive
from scipy.integrate import quad
f=lambda t,n: ive(n,2*t)
def avg(t):  # sum_n I_n(2t)^3 I_n'(2t)^2 e^{-10t}
  n=np.arange(-60,61) if t<60 else np.arange(-int(12*np.sqrt(t)+20),int(12*np.sqrt(t)+20)+1)
  I=f(t,n); D=(f(t,n-1)+f(t,n+1))/2
  return (I**3*D**2).sum()
u=np.linspace(np.log(1e-4),np.log(3e4),1500); T=np.exp(u); A=np.array([avg(t) for t in T])
def J(M,k=0): return np.trapezoid(T*T**k*np.exp(-T*M)*A*T,u)
for q in (1.02,1.05,1.10997858275,1.5,2,3):
  M=2*(q+1/q-2); pre=4*np.pi*np.sqrt(5)/3; C=pre*J(M); br=q*sum(q**(8-2*i) for i in range(9))*sum(q**(9-2*i) for i in range(10))
  al=1/br; x=al*C
  D=10+M
  d2=pre*(D*D*J(M,2)); d1=pre*D*J(M,1)
  print(f"q={q} M={M:.5f} bare {br:.4f} one-loop C={C:.5f}; most that all higher orders can add {C*x/(1-x):.3e}; <L>~{d1/C:.0f}; crude L^2 sum {d2:.3g}; paper alpha-coef [2]/8pi={(q+1/q)/8/np.pi:.4f} vs C^2 {C*C:.4f} vs (2/3pi)^2 {(2/3/np.pi)**2:.4f}")
