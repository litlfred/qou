"""L1 to L7: the inequalities behind the comparison of the vacuum energy with one loop."""
import numpy as np, itertools, sys, os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
rng=np.random.default_rng(31)
sx=np.array([[0,1],[1,0]],complex); sy=np.array([[0,-1j],[1j,0]]); sz=np.diag([1.+0j,-1]); I2=np.eye(2)
SIG={1:[np.eye(1)],2:[np.kron(sz,sx),np.kron(sz,sy)],3:[sx,sy,sz]}                     # upper right blocks of the space gammas
def gammas(D):
    s=SIG[D-1]; k=len(s[0]); g=[np.diag([1.]*k+[-1.]*k).astype(complex)]
    return g+[np.block([[np.zeros((k,k)),a],[a.conj().T,np.zeros((k,k))]]) for a in s]
class Torus:
    def __init__(s,dims):
        s.dims=dims; D=len(dims); s.S=list(itertools.product(*map(range,dims))); ix={x:i for i,x in enumerate(s.S)}; s.V=len(s.S)
        s.to=np.zeros((D,s.V),int); s.wrap=np.ones((D,s.V))
        for i,x in enumerate(s.S):
            for mu in range(D):
                y=list(x); y[mu]=(y[mu]+1)%dims[mu]; s.to[mu,i]=ix[tuple(y)]; s.wrap[mu,i]=-1 if x[mu]==dims[mu]-1 else 1
    def F2(s,A):
        D=len(s.dims); return sum(((A[a]+A[b][s.to[a]]-A[a][s.to[b]]-A[b])**2).sum() for a in range(D) for b in range(a+1,D))
    def T(s,mu,A): M=np.zeros((s.V,s.V),complex); M[range(s.V),s.to[mu]]=s.wrap[mu]*np.exp(1j*A[mu]); return M
def wilson(X,A,m):
    D=len(X.dims); g=gammas(D); k=len(g[0]); I=np.eye(k); r=np.arange(X.V); M=np.zeros((X.V,X.V,k,k),complex); M[r,r]=(m+D)*I
    for mu in range(D):
        u=(X.wrap[mu]*np.exp(1j*A[mu]))[:,None,None]; M[r,X.to[mu]]-=u*(I-g[mu])/2; M[X.to[mu],r]-=u.conj()*(I+g[mu])/2
    return M.transpose(0,2,1,3).reshape(X.V*k,X.V*k)
def fields(X,n):
    D=len(X.dims); x=np.array(X.S)/np.array(X.dims)
    for j in range(n):
        if j%2: yield rng.normal(size=(D,X.V))*rng.choice([.05,.3,1.])
        else:                                                            # one long wave
            a,b=rng.permutation(D)[:2]; A=np.zeros((D,X.V)); A[a]=rng.choice([.2,1.,3.])*np.cos(2*np.pi*x[:,b]+rng.uniform(0,6)); yield A
def L1():
    for dims in ((6,6),(10,10),(16,16),(24,24),(4,4,4),(6,6,6),(8,8,8),(3,)*4,(4,)*4):
        X=Torus(dims); o=[]; fs=list(fields(X,12 if X.V<250 else 6)); f2=[X.F2(A) for A in fs]; Z=np.zeros((len(dims),X.V))
        for m in ((-.5,-.2,-.05,0,.05,.5) if X.V<500 else (-.2,0)):
            l0=np.linalg.slogdet(wilson(X,Z,m))[1]; o.append(f"{m}: {max((np.linalg.slogdet(wilson(X,A,m))[1]-l0)/f for A,f in zip(fs,f2)):.4f}")
        print("L1 box",dims,"largest ratio by m",*o,flush=True)
def slice_ops(X,A,m):
    d=len(X.dims); s=SIG[d]; k=len(s[0]); B=(m+d+1)*np.eye(X.V)+0j; c=np.zeros((X.V*k,)*2,complex)
    for i in range(d):
        T=X.T(i,A); B-=(T+T.conj().T)/2; c+=np.kron(T-T.conj().T,s[i])/2
    B=np.kron(B,np.eye(k)); Bi=np.linalg.inv(B); ch=c.conj().T
    return np.block([[Bi,-Bi@c],[-ch@Bi,B+ch@Bi@c]]),np.linalg.slogdet(B)[1]
def L23():
    for dims in ((8,),(16,),(32,),(4,4),(6,6),(8,8),(3,)*3,(4,)*3,(5,)*3):
        X=Torus(dims); k=len(SIG[len(dims)][0]); n=X.V*k; o=[]; dev=0
        for m in (-.5,-.1,0,.5):
            t0,b0=slice_ops(X,np.zeros((len(dims),X.V)),m); w,U=np.linalg.eigh(t0); P=U[:,w>1]; l0=b0+np.log(w[w>1]).sum(); r=0
            for A in fields_s(X,6):
                v=[]
                for a in (A,-A):
                    t,b=slice_ops(X,a,m); v.append(-b+np.linalg.slogdet(P.conj().T@np.linalg.inv(t)@P)[1]+l0)
                r=max(r,sum(v)/2/(A**2).sum()); w1,U1=np.linalg.eigh(t); Q=U1[:,w1>1]; q=(abs(Q)**2).sum(1); q=(q[:n]+q[n:]).reshape(X.V,k).sum(1); dev=max(dev,abs(q-k).max())
            o.append(f"{m}: {r:.3f}")
        print("L3 slice",dims,"largest ratio by m",*o,"| L2 deviation from half filling %.1e"%dev,flush=True)
def fields_s(X,n):
    d=len(X.dims); x=np.array(X.S)/np.array(X.dims)
    for j in range(n): yield rng.normal(size=(d,X.V))*rng.choice([.05,.3,1.]) if j%2 else np.array([rng.choice([.1,.5])*np.cos(2*np.pi*x[:,(i+1)%d]+j) for i in range(d)])
def L4():
    from negative_mass_response import ops
    bad=0; tot=0; worst=0
    for L in (2,3,4,5):
        for m in (-.95,-.6,-.3,-.1,0,.3):
            q,S=[(q,S) for q,S in ops(L,m,0) if abs(q.sum(1)[0])<.5][0]; w,V=np.linalg.eigh(S); f=V[:,-1]; E=np.cumsum(q[:,::-1],1)[:,:-1]; e=(E**2).sum(1)
            for t in (.01,.1,1.,5.):
                C=np.exp(-t/4*e); lt=np.linalg.eigvalsh(C[:,None]*S*C[None])[-1]; a=-np.log(lt/w[-1]); b=t/2*(f**2@e); tot+=1; bad+=a>b*(1+1e-9); worst=max(worst,a/b)
    print("L4 cases",tot,"violations",bad,"largest ratio to the bound %.4f"%worst)
def wave(X,a): A=np.zeros((len(X.dims),X.V)); A[1]=a*np.cos(2*np.pi*np.array(X.S)[:,-1]/X.dims[-1]); return A
def L5():
    for dims in ((6,6),(12,12),(18,18),(4,4,4),(6,6,6)):
        X=Torus(dims); o=[]
        for m in (-.5,-.2,.2):
            for a in (.3,1.):
                b=wave(X,a); M=wilson(X,b,m); l=np.linalg.slogdet(M)[1]; gap=np.linalg.svd(M,compute_uv=False)[-1]
                r=max((sum(np.linalg.slogdet(wilson(X,b+q*A,m))[1] for q in (1,-1))/2-l)/X.F2(A) for A in fields(X,8)); o.append(f"m {m} b {a}: {r:.4f} (gap {gap:.2f})")
        print("L5 box",dims,*o,flush=True)
def L6():
    for dims,n in (((4,)*3,1200),((6,)*3,80)):
        X=Torus(dims); D=3; k=np.array(np.meshgrid(*[2*np.pi*np.fft.fftfreq(L) for L in dims],indexing="ij",sparse=False)); d=np.exp(1j*k)-1; l=(abs(d)**2).sum(0); l[0,0,0]=np.inf
        for m in (float(sys.argv[2]),):
            for t in (.1,.4):
                b=wave(X,1.); z=np.zeros_like(b); l0=np.linalg.slogdet(wilson(X,z,m))[1]; lb=np.linalg.slogdet(wilson(X,b,m))[1]; v=[]
                for _ in range(n//2):
                    G=np.fft.fftn(rng.normal(size=(3,)+dims),axes=(1,2,3)); G=G-d*(d.conj()*G).sum(0)/l; A=np.fft.ifftn(G/np.sqrt(l),axes=(1,2,3)).real.reshape(3,-1)*t**.5   # transverse, covariance t/l
                    A[0]+=rng.uniform(0,2*np.pi)/dims[0]
                    u=[np.linalg.slogdet(wilson(X,q*A+c,m)) for c in (b,z) for q in (1,-1)]; v.append([sum((g.real*np.exp(h-e)) for g,h in u[i:i+2])/2 for i,e in ((0,lb),(2,l0))])
                v=np.array(v); M=v.mean(0); r=v/M; dl=-np.log(M[0]/M[1]); er=(r[:,0]-r[:,1]).std()/len(v)**.5
                print(f"L6 box {dims} m {m} t {t}: one loop {-(lb-l0)/X.F2(b)*2:.4f} = 2 dE0/|b|^2, delta/(t V) {dl/t/X.V:.5f} +- {er/t/X.V:.5f}, E_t(0)-E_0(0) per tV {-np.log(M[1])/t/X.V:.4f}, relative error of Z {(r[:,1].std()/len(v)**.5):.2f}",flush=True)
def L7():
    n=0; a1=a2=np.inf
    for dims in ((4,4),(5,4),(3,7),(8,3),(3,3,3),(4,3,3),(3,4,4)):
        X=Torus(dims); N=dims[0]; Vs=X.V//N
        for m in (-.95,-.7,-.4,-.1,0,.5):
            l0=np.linalg.slogdet(wilson(X,np.zeros((len(dims),X.V)),m))[1]
            for j in range(12):
                A=rng.normal(size=(len(dims),X.V))*rng.choice([.1,.5,1,3]); l=np.linalg.slogdet(wilson(X,A,m))[1]; h=0
                for s in range(N):
                    B=np.tile(A.reshape(len(dims),N,Vs)[:,s],(1,N)); B[0]=0; h+=np.linalg.slogdet(wilson(X,B,m))[1]/N
                n+=1; a1=min(a1,h-l); a2=min(a2,l0-h)
    print(f"L7 cases {n}: smallest log(static product / |det M(A)|) {a1:.4f}, smallest log(det M(0) / static product) {a2:.4f}")
if __name__=="__main__": {"L7":L7,"L1":L1,"L23":L23,"L4":L4,"L5":L5,"L6":L6}[sys.argv[1]]()
