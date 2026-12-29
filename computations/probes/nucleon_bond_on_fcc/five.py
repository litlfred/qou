from motion import *
import time,sys
T0=time.time(); L.apply3.argtypes=[C.c_double,P,P];L.anti.argtypes=[P]
def run3(n,A,V,its=90,tol=1e-3):
    M=L.setup(n,A,1,np.zeros(100)); q=np.random.default_rng(3).random(M)
    x=np.arange(M); q+=2*np.sin(2*np.pi*((x%n)-(x//n**3%n))/n)
    z=np.ones(M); L.apply3(0.0,z,u:=np.zeros(M)); q[u==0]=q[u==0]*(z[u==0]*0+1)
    bad=np.zeros(M,bool); g=[x//n**(3*i)%n**3 for i in range(A-1)]+[np.zeros(M,dtype=int)]
    for i in range(A):
        for j in range(i): bad|=g[i]==g[j]
    q[bad]=0; del g,bad,z,x; L.anti(q); q/=L.dot(q,q)**.5; pq=None;a=[];b=[];last=9e9
    for k in range(its):
        L.apply3(V,q,u); al=L.dot(q,u); L.step(al,b[-1] if b else 0,q,u,pq.ctypes.data if pq is not None else None); L.anti(u); a.append(al); nb=L.dot(u,u)**.5
        if k%5==4:
            e=np.linalg.eigvalsh(np.diag(a)+np.diag(b,1)+np.diag(b,-1))[0]
            if abs(e-last)<tol: break
            last=e
        b.append(nb);L.scale(1/nb,u);old=pq if pq is not None else np.zeros(M);pq=q;q=u;u=old
    L.done(); return e,k+1
if __name__=="__main__":
  for n,A,V in [(3,5,8),(3,5,12),(4,5,8),(4,5,12),(4,5,7),(4,5,20)]: e,k=run3(n,A,V); print(f"A={A} B3 n={n} V/K={V} E/K={e:.4f} steps {k} [{time.time()-T0:.0f}s]",flush=True)
