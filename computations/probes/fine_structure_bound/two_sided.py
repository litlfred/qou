# Two-sided check around the dressed one-loop value X_nu (bean qou-afb6).
# Same exact 3x3 grid as check.py: 9 sites, 4 plaquettes, one spinless strand, Gaussian photon (C = 1 on
# plaquette fluxes), averaged exactly through the Fourier series of 1/det.
#   P      exact response  = E_c[a^2]
#   X_nu   dressed one loop = sum_i w_i a_i^2 rho_i,  rho_i = <cos l_i>_nu   (upper side, ChargedLoopTwoSided.dressed_ceiling)
#   lo_r   from X_nu <= P + r sqrt(P), r^2 = E_c[G^2] exact            (screening_lower + sqrt_lower)
#   lo_R   same with r replaced by the dressed bound R_nu = sum |w a| e^{tQ/2} sqrt((rho(2J)-e^{-2tQ})/2)
# Float64 numerics: a sanity check of the Lean statements, not a witness and not a scored value.
import numpy as np, itertools
n=3; N=9; P=4
idx=lambda x,y:x*n+y
edges=[]
for x in range(n):
  for y in range(n):
    if y+1<n: edges.append((idx(x,y),idx(x,y+1),np.zeros(P)))
    if x+1<n:
      v=np.zeros(P)
      for yy in range(y): v[x*(n-1)+yy]=1
      edges.append((idx(x,y),idx(x+1,y),v))
def dets(F,delta):
  M=np.zeros((len(F),N,N),complex); M[:,range(N),range(N)]=delta
  for a,b,v in edges:
    ph=np.exp(1j*F@v); M[:,a,b]-=ph; M[:,b,a]-=ph.conj()
  return np.linalg.det(M).real
K=20
g=2*np.pi*np.arange(K)/K
F=np.array(list(itertools.product(g,repeat=P)))
J=np.array(list(itertools.product(np.fft.fftfreq(K,1/K).astype(int),repeat=P)))
Q=(J**2).sum(1)
ok_all=True
for delta in (4.2,5.0):
  c=np.fft.fftn(np.concatenate([1/dets(f,delta) for f in np.array_split(F,20)]).reshape((K,)*P)).real.ravel()/K**P
  w=np.fft.fftn(np.concatenate([-np.log(dets(f,delta)) for f in np.array_split(F,20)]).reshape((K,)*P)).real.ravel()/K**P
  nz=(Q>0)&(np.abs(w)>1e-13)
  big=np.abs(2*J).max(1)<K//2
  for name,f in (("one plaquette",np.array([1,0,0,0.])),("uniform",np.ones(4)/2)):
    a=J@f
    for t in (0.01,0.1,0.5,1.0,2.0):
      e=np.exp(-t*Q/2); Z=(c*e).sum(); Pi=(c*e*a*a).sum()/Z
      rho=np.fft.ifftn(np.fft.fftn(c.reshape((K,)*P))*np.fft.fftn(e.reshape((K,)*P))).real.ravel()/Z
      rho2=rho.reshape((K,)*P)[tuple(((2*J)%K).T)]
      X=(w*a*a)[nz].sum(); Xn=(w*a*a*rho)[nz].sum()
      G=-(np.sinh(t*(J@J[nz].T))*(w[nz]*e[nz]*a[nz])).sum(1)
      r=np.sqrt((c*e*G*G).sum()/Z)
      R=(np.abs(w*a)*np.exp(t*Q/2)*np.sqrt(np.maximum(rho2-np.exp(-2*t*Q),0)/2))[nz&big].sum()
      lo=lambda rr:((np.sqrt(rr*rr+4*Xn)-rr)/2)**2
      ok=lo(R)<=Pi*(1+1e-9) and lo(r)<=Pi*(1+1e-9) and Pi<=Xn*(1+1e-9) and np.all(rho[nz]>=e[nz]-1e-12)
      ok_all&=ok
      print(f"delta {delta} {name:13s} t={t:4}  lo_R {lo(R):.6f}  lo_r {lo(r):.6f}  P {Pi:.6f}  X_nu {Xn:.6f}  X {X:.6f}  ok={ok}")
print("all ok:",ok_all)
