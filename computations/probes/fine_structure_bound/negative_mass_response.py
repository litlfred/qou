"""N2, N3, N5: electric response of spin 1/2 strands from the positive transfer matrix, two dimensions.
The photon's angle along time is integrated, which keeps total charge zero only."""
import numpy as np, itertools
def blocks(L,m):
    T=np.diag(np.ones(L-1),1); B=(m+2)*np.eye(L)-(T+T.T)/2; c=(T-T.T)/2; return B,c
def one(L,m):
    B,c=blocks(L,m); Bi=np.linalg.inv(B); return np.block([[Bi,-Bi@c],[-c.T@Bi,B+c.T@Bi@c]]),np.linalg.det(B)
def fock(H):  # second quantisation of exp-type one-particle matrix K -> Gamma(K), by minors, sector by sector
    n=len(H); out=[]
    for k in range(n+1):
        S=list(itertools.combinations(range(n),k)); A=np.array(S).reshape(len(S),k)
        G=np.array([np.linalg.det(H[a][:,A].transpose(1,0,2)) if k else np.ones(1) for a in A]); out.append((A,G))
    return out
def ops(L,m,t):
    H,dB=one(L,m); r=[]
    for A,G in fock(H):
        q=np.zeros((len(A),L))-1.
        for i,a in enumerate(A):
            for j in a: q[i,j%L]+=1
        r.append((q,G*dB))
    return r
def combine(o,t,nf):
    # nf equal strands: tensor product
    if nf==1: secs=o
    else: secs=[((qa[:,None]+qb[None]).reshape(-1,qa.shape[1]),np.kron(a,b)) for qa,a in o for qb,b in o]
    r=[]
    for q,S in secs:
        z=abs(q.sum(1))<.5          # total charge zero
        if not z.any(): continue
        q,S=q[z],S[np.ix_(z,z)]
        E=np.cumsum(q[:,::-1],1)[:,:-1]; C=np.exp(-t/4*(E**2).sum(1)); X=q@np.arange(q.shape[1])
        r.append((C[:,None]*S*C[None],X))
    return r
def response(secs,N,L):
    ev=[(np.linalg.eigh((T+T.T)/2),X) for T,X in secs]; Z=0; ks=2*np.pi*np.arange(1,N//2+1)/N; P=np.zeros(len(ks)); lo=0
    s=max(abs(e[0]).max() for e,_ in ev)
    for (w,V),X in ev:
        w=w/s; lo=min(lo,w.min()); Z+=(w**N).sum(); Y=abs(V.T@(X[:,None]*V))**2
        for n in range(N): P+=np.cos(ks*n)*((w**n)@Y@(w**(N-n)))
    return ks,P/Z/(L-1),lo,Z*s**N
def direct(L,N,m,t,K):
    # direct photon average, L=2: one flux per time step, and the angle phi along time.
    # det M is a trigonometric polynomial in each flux, of degree < K/2: its coefficients come exactly from K-th roots
    # of unity, and the Gaussian average multiplies the coefficient of e^{ijx} by exp(-t j^2/2)
    from itertools import product
    assert L==2
    x=2*np.pi*np.arange(K)/K; j=np.fft.fftfreq(K,1/K); g=(np.exp(-t*j**2/2)@np.exp(-1j*np.outer(j,x))).real/K; tot=0
    g0,g1=np.diag([1.,-1]),np.array([[0,1.],[1,0]]); I=np.eye(2); n=2*N*L
    for idx in product(range(K),repeat=N):
      for phi in 2*np.pi*np.arange(6)/6:
        M=np.zeros((n,n),complex); M[range(n),range(n)]=m+2; ix=lambda s,y:2*(s*L+y)
        for s in range(N):
            for y in range(L):
                i,j=ix(s,y),ix((s+1)%N,y); u=np.exp(1j*x[idx[s]]*y)*(-np.exp(1j*phi) if s==N-1 else 1)
                M[i:i+2,j:j+2]-=u*(I-g0)/2; M[j:j+2,i:i+2]-=np.conj(u)*(I+g0)/2
            i,j=ix(s,0),ix(s,1); M[i:i+2,j:j+2]-=(I-g1)/2; M[j:j+2,i:i+2]-=(I+g1)/2
        tot+=np.prod(g[list(idx)])*np.linalg.det(M)/6
    return tot
if __name__=="__main__":
    for m in (-.5,.3): 
        d=direct(2,3,m,.4,9); z=response(combine(ops(2,m,.4),.4,1),3,2)[3]; print("N3 m",m,"direct",d,"many-body",z)
    bad=tot=0
    for nf,Ls in ((1,(2,3,4,5)),(2,(2,3))):
        for L in Ls:
            for m in (-1.45,-1.2,-.95,-.7,-.5,-.3,-.1,0,.1,.5):
                o=ops(L,m,0)
                for t in (.01,.1,1.,5.):
                    c=combine(o,t,nf)
                    for N in (4,9,24):
                        k,P,lo,Z=response(c,N,L); e=1e-9*abs(P).max(); h=P*(2-2*np.cos(k))
                        ok=P.min()>-e and np.diff(P).max()<e and np.diff(h).min()>-e
                        if m>-1: tot+=1; bad+=not ok
                        if N==24 and t in (.1,1.): print(f"nf {nf} L {L} m {m} t {t} min eig T {lo:.1e} P(kmin) {P[0]:.4f} P(pi) {P[-1]:.4f} t*P(kmin) {t*P[0]:.4f} claims {'hold' if ok else 'FAIL'}{' (control)' if m<-1 else ''}")
    print("cases with m > -1:",tot,"violations:",bad)
