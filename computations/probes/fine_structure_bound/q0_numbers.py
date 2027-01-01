import numpy as np, sys
from math import lgamma,exp,log,pi
q=1.10997858275; m2=2*(q+1/q-2); br=lambda n:sum(q**(n-1-2*i) for i in range(n)); t=4*pi/(q*br(9)*br(10)); h=1/(m2+8)
print("m2 %.6f  t %.6f"%(m2,t))
rng=np.random.default_rng(1)
from numpy.fft import fftn
# propagator table on 64^4 torus corrected to infinite volume by the zero-mode subtraction plus matching to 1/(4 pi^2 r^2)
L=48; k=2*pi*np.arange(L)/L; s=4*np.sin(k/2)**2; D=s[:,None,None,None]+s[None,:,None,None]+s[None,None,:,None]+s[None,None,None,:]
inv=np.zeros_like(D); np.divide(1,D,out=inv,where=D>0); T=np.fft.ifftn(inv).real; T+=0.154933390231-T[0,0,0,0]; R=9; tab=T[:R,:R,:R,:R].copy()
r2=np.arange(R)**2; print("table edge vs 1/(4pi^2 r^2): %.6f %.6f"%(tab[8,0,0,0],1/(4*pi*pi*64)))
def G(d):
  a=np.abs(d); far=a.max(-1)>=R; r=(a*a).sum(-1); out=1/(4*pi*pi*np.maximum(r,1)); b=np.minimum(a,R-1); return np.where(far,out,tab[b[...,0],b[...,1],b[...,2],b[...,3]])
lg=np.array([lgamma(i+1) for i in range(5000)])
lC=lambda n,k:lg[n]-lg[k]-lg[n-k]
def logN(l): n=np.arange(l//2+1); w=lC(l,2*n)+2*lC(2*n,n)+2*lC(l-2*n,l//2-n); M=w.max(); return M+log(np.exp(w-M).sum()),np.exp(w-M)
def bridge(l,w):
  n=rng.choice(len(w),p=w/w.sum()); c=[]
  for N in (n,l//2-n):
    i=np.arange(N+1); v=2*lC(np.full(N+1,N),i); v=np.exp(v-v.max()); a=rng.choice(N+1,p=v/v.sum()); c+=[a,N-a]
  st=np.concatenate([np.repeat(mu,2*c[mu]) for mu in range(4)]); sg=np.concatenate([np.tile([1,-1],c[mu]) for mu in range(4)]); p=rng.permutation(l); return st[p],sg[p]
def sample(l,w):
  st,sg=bridge(l,w); e=np.zeros((l,4),int); e[np.arange(l),st]=sg; x=np.cumsum(e,0)-e
  A=x.T@e; A=(A-A.T)/2; ar=(A[np.triu_indices(4,1)]**2).mean(); J=0
  for mu in range(4):
    I=np.where(st==mu)[0]
    for ch in np.array_split(I,max(1,len(I)*len(I)//2_000_000)): 
      if len(ch): J+=(sg[ch][:,None]*sg[I][None]*G(x[ch][:,None]-x[I][None])).sum()
  return ar,J
ls=[4,6,8,10,12,16,20,26,34,44,58,76,100,130,170,220,290,380,500,660,860,1120,1460,1900,2500]
rows=[]
for l in ls:
  lN,w=logN(l); n=int(min(4000,max(60,3e6/l**2+60))); z=np.array([sample(l,w) for _ in range(n)]); a,J=z.T
  f=exp(lN+l*log(h))/l; v=np.array([a,a*J,a*J*J,a*l*h]); rows.append((f*v.mean(1),f*v.std(1)/n**.5))
ls=np.array(ls,float); Y=np.array([r[0] for r in rows]); Er=np.array([r[1] for r in rows])
full=np.arange(4,2501,2.); W=np.zeros((len(ls),))
# integrate by interpolating l*summand linearly in log l, linear in the data so errors propagate
B=np.array([np.interp(np.log(full),np.log(ls),np.eye(len(ls))[i])*ls[i]/full for i in range(len(ls))]).sum(1)
val=B@Y; err=np.sqrt((B**2)@Er**2); 
for nme,a,b in zip(("X","beta","delta","-dX/dm2"),val,err): print(nme,"%.5e +- %.1e"%(a,b))
X,be,de,dX=val; g=X; bd=t*t*(g**3+2.5*g*be+de/8)/(1-t*g)**2
print("tg %.3e; one loop X; first-order term t(beta/2+X^2) %.3e = %.3f X; two-order bound %.3e = %.3f X; beyond-one-loop bound t beta/2+t g^2/(1-tg) %.3e"%(t*g,t*(be/2+X*X),t*(be/2+X*X)/X,bd,bd/X,t*be/2+t*g*g/(1-t*g)))
# polarization on the grid, k along axis 0
P=1/(D+m2); p1=k[None,:,None,None]; tad=2*(np.cos(p1)*P).mean(); num=(2*np.sin(p1))**2*P
for j in (1,2,4,8,16,24): print("X(k) k=2pi*%d/48: %.5e"%(j,(tad-(num*np.roll(P,-j,0)).mean())/(4*np.sin(pi*j/L)**2)))
# self energy on shell
E=np.arccosh(1+m2/2); S=[]
for L in (24,32,48,64):
  k=2*pi*np.arange(L)/L; s=4*np.sin(k/2)**2; sp=s[:,None,None]+s[None,:,None]+s[None,None,:]; tot=0; g0=0
  for i,k0 in enumerate(k):
    ph=s[i]+sp; q0=2-2*np.cos(k0+1j*E); N=4*np.sin(1j*E+k0/2)**2+sp; 
    if i==0: ph=ph.copy(); ph[0,0,0]=np.inf
    den=m2+q0+sp
    if i==0: den=den.copy(); den[0,0,0]=1
    tot+=(N/ph/den).sum(); g0+=(1/ph).sum()
  S.append((g0*(np.cosh(E)+3)-tot).real/L**4); print("L",L,"S",S[-1])
Ls=np.array([24,32,48,64.]); c=np.polyfit(1/Ls,S,2); k1=c[-1]; print("S on shell, L to infinity %.5f; fit without L=24 linear %.5f"%(k1,np.polyfit(1/Ls[1:],S[1:],1)[-1]))
print("shift of m2 at first order t*S = %.5f, against m2 = %.5f"%(t*k1,m2))
print("first-order coefficient of the shift of 1/(4 pi t): bare gap fixed %.4e, observed gap fixed %.4e"%(-be/2,-be/2+k1*dX))
