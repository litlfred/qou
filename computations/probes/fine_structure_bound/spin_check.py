import numpy as np, itertools
s0=np.eye(2);sx=np.array([[0,1],[1,0]],complex);sy=np.array([[0,-1j],[1j,0]]);sz=np.diag([1.,-1]).astype(complex)
G2=[sx,sy]; G4=[np.kron(sx,a) for a in (sx,sy,sz)]
def lattice(dims):
  S=list(itertools.product(*map(range,dims))); ix={s:i for i,s in enumerate(S)}
  L=[(ix[s],ix[tuple(np.add(s,np.eye(len(dims),dtype=int)[m]))],m) for s in S for m in range(len(dims)) if s[m]+1<dims[m]]
  par=list(range(len(S)))
  def f(a):
    while par[a]!=a:a=par[a]
    return a
  non=[]
  for k,(a,b,m) in enumerate(L):
    if f(a)!=f(b): par[f(a)]=f(b)
    else: non.append(k)
  lk={(a,b):k for k,(a,b,m) in enumerate(L)}; pl=[]
  for s in S:
    for m in range(len(dims)):
      for n in range(m+1,len(dims)):
        e=np.eye(len(dims),dtype=int); a=np.add(s,e[m]);b=np.add(s,e[n]);c=np.add(a,e[n])
        if tuple(c) in ix:
          v=np.zeros(len(L)); i=ix[s]
          v[lk[i,ix[tuple(a)]]]+=1; v[lk[ix[tuple(a)],ix[tuple(c)]]]+=1; v[lk[ix[tuple(b)],ix[tuple(c)]]]-=1; v[lk[i,ix[tuple(b)]]]-=1; pl.append(v)
  d=np.array(pl)[:,non]
  return len(S),L,non,np.linalg.inv(d.T@d)
def run(dims,G,K):
  N,L,non,Cov=lattice(dims); r=len(G[0]); n=len(non); D=len(dims)
  F=np.array(list(itertools.product(range(K),repeat=n)))*2*np.pi/K
  J=np.array(list(itertools.product(np.fft.fftfreq(K,1/K).astype(int),repeat=n)))
  Q=np.einsum('ij,jk,ik->i',J,Cov,J); pos={k:i for i,k in enumerate(non)}
  I=np.eye(r)
  def build(F,m):
    M=np.zeros((len(F),N*r,N*r),complex); M[:,range(N*r),range(N*r)]=m+D
    for k,(a,b,mu) in enumerate(L):
      ph=np.exp(1j*F[:,pos[k]]) if k in pos else np.ones(len(F))
      M[:,a*r:a*r+r,b*r:b*r+r]-=ph[:,None,None]*(I-G[mu])/2
      M[:,b*r:b*r+r,a*r:a*r+r]-=ph.conj()[:,None,None]*(I+G[mu])/2
    return M
  for m in (0.05,0.148,0.5,2.):
    det=np.concatenate([np.linalg.det(build(f,m)) for f in np.array_split(F,max(1,len(F)//2000))])
    c=np.fft.fftn(det.reshape((K,)*n)).ravel()/K**n; im=abs(c.imag).max()/c.real.max(); c=c.real
    def Pm(t):
      w=c*np.exp(-t*Q/2); return np.einsum('i,ij,ik->jk',w,J,J)/w.sum()
    X=Pm(0); sc=np.linalg.eigvalsh(X)[-1]
    out=[]
    for t in (.01,.1,1.,10.):
      R=Pm(t); out.append((t,np.linalg.eigvalsh(R)[0]/sc,np.linalg.eigvalsh(X-R)[0]/sc))
    rng=np.random.default_rng(1); worst=0
    Fr=rng.uniform(-np.pi,np.pi,(3000,n)); Fr[0]=0; Fr[1]=np.pi
    nzz=abs(c)>1e-14*c.max(); cc,JJ=c[nzz],J[nzz]
    for f in Fr:
      e=np.exp(1j*(JJ@f))*cc; Z=e.sum().real; g=(1j*e@JJ)/Z; H=(e[:,None]*JJ).T@JJ/Z+np.outer(g,g)
      worst=max(worst,np.linalg.eigvalsh(H.real)[-1]/sc)
    print(dims,"m",m,"minZ/max",f"{det.real.min()/det.real.max():.2e}","T1 min c/max %.1e"%(c.min()/c.max()),"imag %.0e"%im,"| T2/T3 (t, min eig P, min eig X-P):"," ".join(f"({t},{a:.1e},{b:.1e})" for t,a,b in out),"| T4 worst single field / one loop %.3f"%worst)
run((3,3),G2,3); run((2,9),G2,3); run((3,5),G2,3); run((4,4),G2,3); run((2,2,2),G4,5)
for ch in (1.05,1.5,2.5):
  x=np.linspace(-1,1,20001); print("ring c",ch,"max curvature / one loop",((1+ch*x)/(ch+x)**2).max()*(1+ch))
