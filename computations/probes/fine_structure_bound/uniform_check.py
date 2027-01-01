import numpy as np, itertools
s1=np.array([[0,1],[1,0]],complex); s2=np.array([[0,-1j],[1j,0]]); s3=np.diag([1.,-1]).astype(complex)
G2=[s1,s2]; G4=[np.kron(s1,a) for a in (s1,s2,s3)]
def geo(dims):
  D=len(dims); S=list(itertools.product(*map(range,dims))); ix={s:i for i,s in enumerate(S)}; e=np.eye(D,dtype=int)
  L=[(ix[s],ix[tuple(np.add(s,e[a]))],a) for s in S for a in range(D) if s[a]+1<dims[a]]
  par=list(range(len(S)))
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
  d=np.array(pl)[:,non]; return len(S),D,L,non,np.linalg.cholesky(np.linalg.inv(d.T@d))
def dets(dims,G,K,m):
  N,D,L,non,R=geo(dims); n=len(non); r=1 if G is None else len(G[0])
  F=np.array(list(itertools.product(range(K),repeat=n)))*2*np.pi/K
  J=np.array(list(itertools.product(np.fft.fftfreq(K,1/K).astype(int),repeat=n)))@R
  pos={k:i for i,k in enumerate(non)}; I=np.eye(r); out=[]
  for f in np.array_split(F,max(1,len(F)*(N*r)**2//4_000_000)):
    M=np.zeros((len(f),N*r,N*r),complex); M[:,range(N*r),range(N*r)]=(m+2*D if G is None else m+D)
    for k,(a,b,mu) in enumerate(L):
      ph=np.exp(1j*f[:,pos[k]]) if k in pos else np.ones(len(f)); P,Q=(I,I) if G is None else ((I-G[mu])/2,(I+G[mu])/2)
      M[:,a*r:a*r+r,b*r:b*r+r]-=ph[:,None,None]*P; M[:,b*r:b*r+r,a*r:a*r+r]-=ph.conj()[:,None,None]*Q
    out.append(np.linalg.det(M).real)
  return np.concatenate(out),J,n
def four(x,n,K): return np.fft.fftn(x.reshape((K,)*n)).ravel().real/K**n
def H(c,J,q,t,extra=0):
  w=c*np.exp(-t*q/2); w=w/w.sum(); h=(J*w[:,None]).T@J
  if not extra: return h
  return h, -((J*(w*q/2)[:,None]).T@J-h*(w*q/2).sum())
nm=lambda M:np.abs(np.linalg.eigvalsh(M)).max()
if __name__=="__main__":
  bad=0; print("TEST 1")
  for spin,G in (("spinless",None),("spin1/2",G2)):
    for dims in ((2,2),(2,3),(2,4),(2,5),(3,3)):
      for m in (.5,1.5):
        n=(dims[0]-1)*(dims[1]-1); K={1:64,2:32,3:20,4:12}[n]; d,J,n=dets(dims,G,K,m); q=(J*J).sum(1)
        assert d.min()>0
        lw=np.log(d/d.mean()); w=four(lw if G is not None else -lw,n,K); w[0]=0; wa=np.abs(w)
        g,be,de=(nm((J*(wa*q**k)[:,None]).T@J) for k in (0,1,2)); c=four(d if G is not None else d.mean()/d,n,K); H0,H1=H(c,J,q,0,1)
        for tg in (.05,.2,.5):
          t=tg/g; e=nm(H(c,J,q,t)-H0-t*H1); b=t*t*(g**3+2.5*g*be+de/8)/(1-tg)**2; bad+=e>b
          print(spin,dims,m,f"g {g:.4f} beta {be:.4f} delta {de:.4f} tg {tg} error {e:.3e} bound {b:.3e} ratio {e/b:.3f}",e<=b)
  print("violations",bad); print("TEST 2"); cnt=0
  for dims,G,K in (((2,2),G2,3),((2,3),G2,3),((2,4),G2,3),((2,5),G2,3),((3,3),G2,3),((3,4),G2,3),((2,2,2),G4,5)):
    for m in (.01,.1,.5,1,2):
      d,J,n=dets(dims,G,K,m); q=(J*J).sum(1); c=four(d,n,K); c/=c.sum(); H0,H1=H(c,J,q,0,1); s=nm(H0)
      r=[np.linalg.eigvalsh(-H1)[0]/s]+[np.linalg.eigvalsh(H0-H(c,J,q,t))[0]/s for t in (.1,1,5,20)]; cnt+=min(r)<-1e-10
      print(dims,m,"min c %.1e"%c.min(),"rel min eig: slope %.3e, t=.1 %.3e, 1 %.3e, 5 %.3e, 20 %.3e"%tuple(r))
  print("lattice/mass pairs with a counterexample:",cnt)
