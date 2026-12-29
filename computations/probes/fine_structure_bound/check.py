# 3x3 open grid, 4 plaquettes, one spinless charged field, Gaussian (non-compact) photon: exact.
import numpy as np, itertools
n=3; N=9; P=4
idx=lambda x,y:x*n+y
edges=[]
for x in range(n):
  for y in range(n):
    if y+1<n: edges.append((idx(x,y),idx(x,y+1),np.zeros(P)))
    if x+1<n:
      v=np.zeros(P)
      for yy in range(y): v[x*(n-1)+yy]=1      # axial gauge: phase = flux to the left
      edges.append((idx(x,y),idx(x+1,y),v))
def dets(F,delta):
  M=np.zeros((len(F),N,N),complex); M[:,range(N),range(N)]=delta
  for a,b,v in edges:
    ph=np.exp(1j*F@v); M[:,a,b]-=ph; M[:,b,a]-=ph.conj()
  return np.linalg.det(M).real
K=20
g=2*np.pi*np.arange(K)/K
F=np.array(list(itertools.product(g,repeat=P)))
J=np.array(list(itertools.product(np.fft.fftfreq(K,1/K),repeat=P)))
Q=(J**2).sum(1)
for delta in (4.2,5.0):
  c=np.concatenate([1/dets(f,delta) for f in np.array_split(F,20)]).reshape((K,)*P)
  c=np.fft.fftn(c).real.ravel()/K**P
  W=np.concatenate([-np.log(dets(f,delta)) for f in np.array_split(F,20)]).reshape((K,)*P)
  w=np.fft.fftn(W).real.ravel()/K**P
  nz=Q>0
  print("delta",delta,"min c_J/c_0",c.min()/c.max()," min loop weight",w[nz].min(), " max",w[nz].max())
  chi=np.einsum('i,ij,ik->jk',w*nz,J,J); gg=np.linalg.eigvalsh(chi)[-1]
  for name,f in (("one plaquette",np.array([1,0,0,0.])),("uniform",np.ones(4)/2)):
    a=(J@f)**2; X=f@chi@f; B=(w*a*Q)[nz].sum()
    for t in (0.1,0.5,2.0,10.):
      e=np.exp(-t*Q/2); Z=(c*e).sum(); Pi=(c*e*a).sum()/Z
      lo=X-t*B/2-(t*gg**2/(1-t*gg) if t*gg<1 else np.inf)
      K_=[(c*a*(-t*Q/2)**k).sum()/__import__('math').factorial(k) for k in range(5)]
      part=np.cumsum(K_); true=(c*e*a).sum()
      env=all((-1)**(m+1)*(true-part[m])>=-1e-12 and abs(true-part[m])<=abs(K_[m+1])+1e-12 for m in range(4))
      print(f"  {name:14s} t={t:5} lower {lo:9.5f} exact {Pi:9.5f} one-loop {X:9.5f} ok={lo<=Pi<=X} enveloping={env}  shift {Pi/(1-t*Pi):.5f} two-loop slope {(Pi/(1-t*Pi)-X)/t:.5f} vs -B/2 {-B/2:.5f}")
