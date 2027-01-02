# numeric (double precision): mean value of a word on two nucleons, isospin crossing by the word and spin by its mirror word
import numpy as np, itertools, sys
def setup(q,n):
    h=q-1/q; R=np.zeros((4,4)); R[0,0]=R[3,3]=q; R[1,2]=R[2,1]=1; R[2,2]=h
    Ri=R-h*np.eye(4); K=np.diag([q,1/q]); I=np.eye(2); E=np.array([[0,1.],[0,0]])
    def kron(L):
        M=np.eye(1)
        for x in L: M=np.kron(M,x)
        return M
    G={}
    for i in range(n-1):
        for e,X in ((1,R),(-1,Ri)): G[i,e]=kron([I]*i+[X]+[I]*(n-2-i))
    def tot(X,a,b): return sum(kron([a]*i+[X]+[b]*(n-1-i)) for i in range(n))
    Kh=np.linalg.inv(K)
    for a,b in ((I,K),(K,I),(I,Kh),(Kh,I)):
        Et=tot(E,a,b)
        if max(abs(Et@G[i,1]-G[i,1]@Et).max() for i in range(n-1))<1e-10: return G,Et,tot(E.T,a,b) if False else Et.T
    raise SystemExit('no coproduct')
def states(q):
    G3,E3,F3=setup(q,3); G,E,F=setup(q,6)
    up=[1,2,4] # one strand down: weight +1/2
    A=E3[:,up]; _,s,V=np.linalg.svd(A); U=np.zeros((8,2)); U[up]=V[1:].T  # orthonormal highest weight vectors
    D=F3@U; D/=np.linalg.norm(D[:,0])
    out={}
    for J in (1,0):
        B={}
        for i in range(2):
            for j in range(2):
                if J: v=np.kron(U[:,i],U[:,j])
                else:
                    x=np.kron(U[:,i],D[:,j]); y=np.kron(D[:,i],U[:,j]); a,b=E@x,E@y; c=-(a@b)/(b@b); v=x+c*y; assert np.linalg.norm(E@v)<1e-9
                B[i,j]=v/np.linalg.norm(v)
        out[J]=B
    return G,out
def mean(q,w,S,I,st):
    G,B=st; P=sum(np.outer(B[I][i,j],B[S][i,j]) for i in range(2) for j in range(2)) # isospin x spin
    Q=P
    for i,e in reversed(w): Q=G[i,e]@Q@G[i,-e].T
    return (P*Q).sum()/(P*P).sum()
mir=lambda w:[(i,-e) for i,e in w]
if __name__=="__main__":
    q=1.11; st=states(q)
    core=[(0,1),(1,-1)]*3+[(3,1),(4,-1)]*3
    W={'cores':core}
    for s in (1,-1): W[f'single crossing {s:+d}']=[(2,s)]
    for a,b in ((2,3),(3,2),(1,2),(2,1)):
        W[f'bond (s{a} s{b}^-1)^3']=[(a,1),(b,-1)]*3
    for t in itertools.product((1,-1),repeat=4): W['four crossings '+''.join('+' if x>0 else '-' for x in t)]=list(zip((2,1,3,2),t))
    nine=[2,1,0,3,2,1,4,3,2]
    for s in (1,-1): W[f'whole nucleons {s:+d}']=[(i,s) for i in nine]
    for k,w in W.items():
        d,n=mean(q,w,1,0,st),mean(q,w,0,1,st); dm,nm=mean(q,mir(w),1,0,st),mean(q,mir(w),0,1,st)
        print(f'{k:24s} deuteron kind {d:+.5f} two neutrons {n:+.5f} difference {d-n:+.5f} | mirror: difference {dm-nm:+.5f} | other kinds {mean(q,w,1,1,st):+.4f} {mean(q,w,0,0,st):+.4f}')
