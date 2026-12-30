import numpy as np, itertools
from math import factorial as f
G2=[np.array([[0,1],[1,0]],complex),np.array([[0,-1j],[1j,0]])]; sz=np.diag([1.,-1]).astype(complex); sx=G2[0]
G4=[np.kron(sx,a) for a in (*G2,sz)]
def currents(dims,G,K,m):
  D=len(dims); S=list(itertools.product(*map(range,dims))); ix={s:i for i,s in enumerate(S)}; e=np.eye(D,dtype=int); N=len(S); r=len(G[0])
  L=[(ix[s],ix[tuple(np.add(s,e[a]))],a) for s in S for a in range(D) if s[a]+1<dims[a]]
  par=list(range(N))
  def fd(a):
    while par[a]!=a:a=par[a]
    return a
  non=[]
  for k,(a,b,_) in enumerate(L):
    if fd(a)!=fd(b): par[fd(a)]=fd(b)
    else: non.append(k)
  lk={(a,b):k for k,(a,b,_) in enumerate(L)}; pl=[]
  for s in S:
    for a in range(D):
      for b in range(a+1,D):
        A,B=np.add(s,e[a]),np.add(s,e[b]); C=np.add(A,e[b])
        if tuple(C) in ix:
          v=np.zeros(len(L)); i=ix[s]; A,B,C=ix[tuple(A)],ix[tuple(B)],ix[tuple(C)]
          v[lk[i,A]]+=1; v[lk[A,C]]+=1; v[lk[B,C]]-=1; v[lk[i,B]]-=1; pl.append(v)
  d=np.array(pl)[:,non]; Cov=np.linalg.inv(d.T@d); n=len(non)
  F=np.array(list(itertools.product(range(K),repeat=n)))*2*np.pi/K; J=np.array(list(itertools.product(np.fft.fftfreq(K,1/K).astype(int),repeat=n)))
  M=np.zeros((len(F),N*r,N*r),complex); M[:,range(N*r),range(N*r)]=m+D; I=np.eye(r); pos={k:i for i,k in enumerate(non)}
  for k,(a,b,mu) in enumerate(L):
    ph=np.exp(1j*F[:,pos[k]]) if k in pos else np.ones(len(F))
    M[:,a*r:a*r+r,b*r:b*r+r]-=ph[:,None,None]*(I-G[mu])/2; M[:,b*r:b*r+r,a*r:a*r+r]-=ph.conj()[:,None,None]*(I+G[mu])/2
  c=(np.fft.fftn(np.linalg.det(M).reshape((K,)*n)).ravel()/K**n).real; c/=c.sum()
  return c,np.einsum('ij,jk,ik->i',J,Cov,J)/2,(J[:,0]**2).astype(float)
xg,wg=np.polynomial.legendre.leggauss(60); u=(xg+1)/2; wu=wg/2
def E(c,Q,n,t): return (-t)**n/f(n-1)*sum(w*(1-v)**(n-1)*(c*Q**n*np.exp(-v*t*Q)).sum() for v,w in zip(u,wu))
def coef(c,Q,a,n):
  k=[(-1)**m/f(m)*(c*a*Q**m).sum() for m in range(n)]; z=[(-1)**m/f(m)*(c*Q**m).sum() for m in range(n)]; p=[]
  for m in range(n): p.append((k[m]-sum(p[i]*z[m-i] for i in range(m)))/z[0])
  return p
def kappa(c,Q,a,n,t):
  w=c*np.exp(-t*Q); w/=w.sum(); q=Q-(w*Q).sum(); A=a-(w*a).sum(); mm=lambda k:(w*A*q**k).sum(); s2=(w*q*q).sum()
  return {1:mm(1),2:mm(2),3:mm(3)-3*mm(1)*s2}[n]
ok=True
for name,ar in (("3x3",currents((3,3),G2,3,.5)),("cube",currents((2,2,2),G4,5,.5))):
  c,Q,a=ar; P0=(c*a).sum()
  for t in (.1,1.,5.):
    Z=(c*np.exp(-t*Q)).sum(); P=(c*a*np.exp(-t*Q)).sum()/Z
    for n in range(1,6):
      p=coef(c,Q,a,n); d=P-sum(x*t**m for m,x in enumerate(p)); r=(E(c*a,Q,n,t)-sum(p[m]*t**m*E(c,Q,n-m,t) for m in range(n)))/Z
      res=[r]
      if n<4: res.append((-t)**n/f(n-1)*sum(w*(1-v)**(n-1)*kappa(c,Q,a,n,v*t) for v,w in zip(u,wu)))
      good=all(abs(x-d)<1e-9*abs(d) or abs(d)<1e-12*P0 for x in res); ok&=good
      print(name,t,n,f"error/P(0) {d/P0:+.3e}","worst rel diff %.1e"%max(abs(x-d)/abs(d) for x in res),good)
print("ALL PASS",ok)
# copies: size bound of the ratio formula, t=.1, n=2. |Z| moments of the product from the generating polynomial
c,Q,a=currents((3,3),G2,3,.5); t=.1; s=np.abs(c)
mom=lambda w,k:(w*Q**k).sum()
for N in (1,2,3):
  def conv(x,y): return [sum(f(k)//f(i)//f(k-i)*x[i]*y[k-i] for i in range(k+1)) for k in range(3)]
  z=[mom(c,k) for k in range(3)]; Z1=(c*np.exp(-t*Q)).sum(); sz_=[mom(s,k) for k in range(3)]; kk=[mom(c*a,k) for k in range(3)]; sk=[mom(s*a,k) for k in range(3)]
  Zc,Zs,Kc,Ks=z,sz_,kk,sk
  for _ in range(N-1): Zc,Zs,Kc,Ks=conv(Zc,z),conv(Zs,sz_),conv(Kc,z),conv(Ks,sz_)
  p0=Kc[0]/Zc[0]; p1=(-Kc[1]+p0*Zc[1])/Zc[0]
  print("copies",N,"p0,p1 %.6e %.6e"%(p0,p1),"size bound/P(0) %.3e"%((t*t/2*Ks[2]+abs(p0)*t*t/2*Zs[2]+abs(p1)*t*t*Zs[1])/Z1**N/p0))
