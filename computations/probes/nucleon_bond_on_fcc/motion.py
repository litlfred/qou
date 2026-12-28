"""Part 3 of PREREGISTRATION_2_spin_motion.md: moving nucleons with the exchange rule (total wave antisymmetric). Energies in units of K. Compiled by build.py."""
import ctypes as C, itertools, numpy as np, sys
from build import build; L=build('motion');P=np.ctypeslib.ndpointer(np.float64);PI=np.ctypeslib.ndpointer(np.int32)
L.setup.restype=C.c_long;L.setup.argtypes=[C.c_int]*3+[P];L.apply.argtypes=[C.c_double,P,P];L.start.argtypes=[C.c_int,PI,P,P];L.dot.restype=C.c_double;L.dot.argtypes=[P,P];L.step.argtypes=[C.c_double]*2+[P,P,C.c_void_p];L.project.argtypes=[C.c_int,PI,P,P,P];L.scale.argtypes=[C.c_double,P]
def spinrep(A,S2):
    """swaps of A spin-1/2 on the states with total spin S2/2 and highest projection"""
    k=(A-S2)//2; st=[sum(1<<i for i in c) for c in itertools.combinations(range(A),k)]; ix={s:i for i,s in enumerate(st)}   # k spins down
    lo=[sum(1<<i for i in c) for c in itertools.combinations(range(A),k-1)] if k else []; il={s:i for i,s in enumerate(lo)}
    if k:
        R=np.zeros((len(lo),len(st)))
        for s in st:
            for i in range(A):
                if s>>i&1: R[il[s^(1<<i)],ix[s]]=1
        U,w,Vt=np.linalg.svd(R); Q=Vt[np.sum(w>1e-9):].T
    else: Q=np.eye(1)
    D={}
    for i,j in itertools.combinations(range(A),2):
        M=np.zeros((len(st),)*2)
        for s in st: b=((s>>i)^(s>>j))&1; M[ix[s^(b<<i)^(b<<j)],ix[s]]=1
        D[i,j]=Q.T@M@Q
    return D
def rep(D,A):
    """all permutations g as (tuple, matrix, sign) from the swaps"""
    m=next(iter(D.values())).shape[0]; seen={tuple(range(A)):(np.eye(m),1)}; todo=list(seen)
    while todo:
        g=todo.pop()
        for (i,j),M in D.items():
            h=list(g);h[i],h[j]=h[j],h[i];h=tuple(h)
            if h not in seen: seen[h]=(seen[g][0]@M,-seen[g][1]);todo.append(h)
    return seen
def cells(w3,w4): C.c_double.in_dll(L,'W3').value=w3; C.c_double.in_dll(L,'W4').value=w4
def run(n,A,B,D,Vs,its=150):
    """D: swaps of the internal states, B: pair matrices. Lowest energy for each V in the antisymmetric sector"""
    m=next(iter(D.values())).shape[0]; pr=[(i,j) for i in range(A) for j in range(i)]
    BB=np.ascontiguousarray(np.array([B[j,i] for i,j in pr])); M=L.setup(n,A,m,BB); g=rep(D,A)
    pe=np.array(list(g),dtype=np.int32); W=np.ascontiguousarray(np.array([s*X for X,s in g.values()])); v0=np.zeros(M*m); L.start(len(g),pe,W,v0)
    # check: exchanging particles 0 and 1 (positions and internal states) gives -1
    if A>2:
        t=v0.reshape((n**3,)*(A-1)+(m,)); a=np.swapaxes(t,A-2,A-3)@D[0,1].T; assert np.allclose(a,-t),"not antisymmetric"
    nr=L.dot(v0,v0)**.5
    if nr<1e-9: return None
    L.scale(1/nr,v0); out=[]
    for V in Vs:
        q=v0.copy();pq=None;a=[];b=[];last=1e9;u=np.zeros_like(q);tmp=np.zeros_like(q);leak=0
        for k in range(its):
            L.apply(V,q,u); al=L.dot(q,u); L.step(al,b[-1] if b else 0,q,u,pq.ctypes.data if pq is not None else None); a.append(al); nb=L.dot(u,u)**.5
            if A>2 and k%(4 if A<5 else 10)==3:   # rounding lets other symmetries grow, so remove them
                L.project(len(g),pe,W,u,tmp); leak=max(leak,abs(L.dot(tmp,tmp)-L.dot(u,u))); u,tmp=tmp,u; nb=L.dot(u,u)**.5
            if k%5==4 or nb<1e-8:
                e=np.linalg.eigvalsh(np.diag(a)+np.diag(b,1)+np.diag(b,-1))[0]
                if abs(e-last)<1e-6 or nb<1e-8: break
                last=e
            b.append(nb); L.scale(1/nb,u); old=pq if pq is not None else np.zeros_like(q); pq=q;q=u;u=old
        out.append(float(np.linalg.eigvalsh(np.diag(a)+np.diag(b[:len(a)-1],1)+np.diag(b[:len(a)-1],-1))[0]))
    L.done(); return out
def model(A,S2,T2,x10,x01):
    s,t=spinrep(A,S2),spinrep(A,T2); D={};B={}
    for p in s:
        a=np.kron(t[p],np.eye(len(s[p])));b=np.kron(np.eye(len(t[p])),s[p]);one=np.eye(len(a)); D[p]=a@b
        B[p]=np.ascontiguousarray((x10*(one-a)@(one+b)+x01*(one+a)@(one-b))/4)
    return B,D
def sign_rep(A): return {p:-np.eye(1) for p in itertools.combinations(range(A),2)}
def five():
    """B3 for five nucleons: internal shape (2,1,1,1) = sign times the 4-dimensional representation"""
    Q=np.linalg.svd(np.ones((1,5)))[2][1:].T; D={}
    for i,j in itertools.combinations(range(5),2):
        M=np.eye(5);M[[i,j]]=M[[j,i]];D[i,j]=-Q.T@M@Q
    return {p:(np.eye(4)-X)/2 for p,X in D.items()},D
def b3(A): return {p:np.eye(1) for p in sign_rep(A)},sign_rep(A)
