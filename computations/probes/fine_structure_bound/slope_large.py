import sys,os,numpy as np,time
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from uniform_check import geo,G2,G4,s1,s2,nm
G4d=[np.kron(s1,a) for a in (s1,s2,np.diag([1.,-1]).astype(complex))]+[np.kron(s2,np.eye(2))]
def slope(dims,m):
  G={2:G2,3:G4,4:G4d}[len(dims)]; N,D,L,non,R=geo(dims); r=len(G[0]); I=np.eye(r)
  a=np.array([l[0] for l in L]); b=np.array([l[1] for l in L]); mu=np.array([l[2] for l in L]); nl=np.array(non)
  P=np.array([(I-G[k])/2 for k in range(D)])[mu]; Q=np.array([(I+G[k])/2 for k in range(D)])[mu]
  x,y=a[nl],b[nl]; p,q=P[nl],Q[nl]
  def hess(A):
    M=np.zeros((N,r,N,r),complex); i=np.arange(N); M[i,:,i,:]=(m+D)*I; ph=np.ones(len(L),complex); ph[nl]=np.exp(1j*A)
    M[a,:,b,:]=-ph[:,None,None]*P; M[b,:,a,:]=-ph.conj()[:,None,None]*Q
    S=np.linalg.inv(M.reshape(N*r,N*r)).reshape(N,r,N,r).transpose(0,2,1,3); z=ph[nl]
    U=-1j*z[:,None,None]*p; W=1j*z.conj()[:,None,None]*q   # dM at (x,y) and (y,x)
    h=0
    for (r1,c1,X) in ((x,y,U),(y,x,W)):
      for (r2,c2,Y) in ((x,y,U),(y,x,W)):
        # tr S[c2,r1] X S[c1,r2] Y
        A1=np.einsum('abij,ajk->abik',S[np.ix_(c2,r1)].transpose(1,0,2,3),X,optimize=True); A2=np.einsum('abij,bjk->abik',S[np.ix_(c1,r2)],Y,optimize=True)
        h=h+np.einsum('abij,abji->ab',A1,A2)
    d=np.einsum('aij,aji->a',S[y,x],z[:,None,None]*p)+np.einsum('aij,aji->a',S[x,y],z.conj()[:,None,None]*q)
    # d2M = +ph P at (x,y), +conj Q at (y,x)
    h=h-np.diag(d); return R.T@h.real@R
  n=len(non); H0=hess(np.zeros(n)); e=.05; Lp=np.zeros((n,n))
  for i in range(n):   # V is even in A, so Hess(A)=Hess(-A)
    Lp+=(-2*hess(2*e*R[:,i])+32*hess(e*R[:,i])-30*H0)/(12*e*e)
  T=-Lp/2+H0@H0; ev=np.linalg.eigvalsh((T+T.T)/2); s=nm(H0); return ev[0]/s,ev[-1]/s,s,np.linalg.eigvalsh(H0)[0]
if __name__=="__main__":
  dims=tuple(map(int,sys.argv[1].split("x")))
  for m in (.01,.1,.5,2):
    t0=time.time(); v=slope(dims,m); print(sys.argv[1],"m",m,"min slope/|H0| %.5e max %.4f |H0| %.4e minH0 %.3e  %.0fs"%(*v,time.time()-t0),flush=True)
