#!/usr/bin/env python3
"""Exact checks for docs/audits/2027-01-01-two-strands-mixing-and-koszul-complexes.md, part D.

Integer arithmetic modulo the prime P. No floating point. Runs in a few seconds.
"""
import numpy as np
P=1000003
inv=lambda a: pow(int(a)%P,P-2,P)
def mm(A,B): return (A@B)%P
def beta(k,q):
    M=np.zeros((k*k,k*k),dtype=np.int64); z=(q-inv(q))%P
    for i in range(k):
        for j in range(k):
            s=i*k+j
            if i==j: M[s,s]=q
            else:
                M[j*k+i,s]=1
                if i<j: M[s,s]=z
    return M
def rref(A):
    A=A.copy()%P; r=0; piv=[]
    for c in range(A.shape[1]):
        nz=np.nonzero(A[r:,c])[0]
        if len(nz)==0: continue
        p=r+nz[0]; A[[r,p]]=A[[p,r]]
        A[r]=A[r]*inv(A[r,c])%P
        idx=np.nonzero(A[:,c])[0]; idx=idx[idx!=r]
        A[idx]=(A[idx]-np.outer(A[idx,c],A[r]))%P
        piv.append(c); r+=1
        if r==A.shape[0]: break
    return A[:r],piv
def reduce(V,rows,piv): # V rows
    return (V-mm(V[:,piv],rows))%P if len(piv) else V
def pairop(k,l,A,B): # A on YY, B on Y'Y' -> on (YY')(YY')
    T=np.kron(A,B).reshape([k,k,l,l]*2).transpose(0,2,1,3,4,6,5,7)
    return T.reshape((k*l)**2,-1)%P
def at(O,i,n,N): return np.kron(np.kron(np.eye(N**i,dtype=np.int64),O),np.eye(N**(n-i-2),dtype=np.int64))
def dims(k,l,q,qq,nmax):
    b,c=beta(k,q),beta(l,qq); I=lambda m:np.eye(m,dtype=np.int64)
    # column images: S-part image of (b+1/q), L-part image of (b-q)
    S=(b+inv(q)*I(k*k))%P; L=(b-q*I(k*k))%P; S1=(c+inv(qq)*I(l*l))%P; L1=(c-qq*I(l*l))%P
    o=lambda A,B:pairop(k,l,A,B)
    SS,SL,LS,LL=o(S,S1),o(S,L1),o(L,S1),o(L,L1)
    out={}
    for name,rel in dict(segre=[SL,LS,LL],black=[SS],Sq=[SL,LS],Lq=[SS,LL]).items():
        R=rref(np.concatenate([x.T for x in rel]))[0]; N=k*l; d=[1,N]
        for n in range(2,nmax+1):
            rows=np.concatenate([np.kron(np.kron(I(N**i),R),I(N**(n-i-2))) for i in range(n-1)])
            d.append(N**n-len(rref(rows)[1]))
        out[name]=d
    return out
def run(k,l,n,q):
    N=k*l; D=N**n; I=np.eye(D,dtype=np.int64); qi=inv(q)
    b,c=beta(k,q),beta(l,q); I2=lambda m:np.eye(m,dtype=np.int64)
    ci=(c-(q-qi)*I2(l*l))%P
    B=pairop(k,l,b,ci); Ps=pairop(k,l,b,c); T1=pairop(k,l,b,I2(l*l)); T2=pairop(k,l,I2(k*k),c)
    Bi=[at(B,i,n,N) for i in range(n-1)]; Pi=[at(Ps,i,n,N) for i in range(n-1)]
    J=I.copy(); tot=I.copy()
    for i in range(n-1):
        t=at(T1,i,n,N); J=mm(mm(t,J),t); tot=(tot+J)%P
    # relations: S: im(B-1); Lam: ker(B-1)=im((B+q^2)(B+q^-2))
    relS=(B-I2(N*N))%P; relL=mm((B+q*q%P*I2(N*N))%P,(B+qi*qi%P*I2(N*N))%P)
    rs=rref(relS.T)[0]; rl=rref(relL.T)[0]
    def K(p):
        rows=[np.kron(np.kron(I2(N**i),rs if i+1<p else rl),I2(N**(n-i-2))) for i in range(n-1) if i+1!=p]
        return rref(np.concatenate(rows)) if rows else (np.zeros((0,D),dtype=np.int64),[])
    Ks=[K(p) for p in range(n+1)]
    def dop(p): # K(p)->K(p+1): strands p..n-1 : 1-B_p+B_pB_{p+1}...   (operators act on columns)
        s=I.copy(); cur=I.copy()
        for i in range(p,n-1): cur=(-mm(cur,Bi[i]))%P; s=(s+cur)%P
        return s
    def delop(p): # K(p+1)->K(p): strands 0..p
        s=I.copy(); cur=I.copy()
        for i in range(p-1,-1,-1): cur=mm(cur,Pi[i]); s=(s+cur)%P
        return s
    def zero(M,K): return not reduce((M.T)%P,*K).any()
    ok=[]
    d=[dop(p) for p in range(n)]; e=[delop(p) for p in range(n)]
    desc=all(not reduce(mm(Ks[p][0],d[p].T),*Ks[p+1]).any() for p in range(n)) , all(not reduce(mm(Ks[p+1][0],e[p].T),*Ks[p]).any() for p in range(n))
    dd=all(zero(mm(d[p+1],d[p]),Ks[p+2]) for p in range(n-1)), all(zero(mm(e[p],e[p+1]),Ks[p]) for p in range(n-1))
    h=[]
    for p in range(n+1):
        L=np.zeros((D,D),dtype=np.int64)
        if p>0: L=(L+mm(d[p-1],e[p-1]))%P
        if p<n: L=(L+mm(e[p],d[p]))%P
        h.append(zero((L-tot)%P,Ks[p]))
    print(k,l,n,"dims",[D-len(x[1]) for x in Ks],"descend",desc,"squares0",dd,"L=sum JM",h,flush=True)
if __name__=="__main__":
    q=12345
    for name,qq in (("q",q),("-q",-q%P),("1/q",inv(q)),("-1/q",-inv(q)%P),("q^2",q*q%P),("7q",7*q%P)):
        print("(2,2) q'=",name,dims(2,2,q,qq,4))
    for name,qq in (("q",q),("54321",54321)):
        print("(2,3) q'=",name,dims(2,3,q,qq,3))
    w=next(x for x in (pow(g,(P-1)//6,P) for g in range(2,99)) if pow(x,2,P)!=1 and pow(x,3,P)!=1)
    for case in ((2,2,2,q),(2,2,3,q),(2,2,4,q),(2,3,3,q),(2,2,3,1),(2,2,3,w)):
        run(*case)
