"""U_q(su2) Clebsch-Gordan <j m; 2 0 | j m>_q, symmetric coproduct, real q (dn2m stage 17). Built by explicit highest-weight construction; checked at q = 1 against the classical CG."""
import mpmath as mp
def qcg_diag(j2x, qv):
    """CG <j m; 2 0 | j m> for j = j2x/2 under U_q(su2) with symmetric coproduct, real q; m = j..-j.
    Returns list over m (descending) built by explicit highest-weight construction."""
    one=mp.mpf(1)
    def qn(x):
        x=mp.mpf(x)
        return x if qv==1 else (qv**x-qv**(-x))/(qv-1/qv)
    def rep(tx):  # spin t=tx/2: basis m = t, t-1, ..., -t ; returns E,F,Kh (K^{1/2}) diag weights
        t=mp.mpf(tx)/2; d=tx+1; ms=[t-k for k in range(d)]
        E=mp.zeros(d,d); F=mp.zeros(d,d)
        for k,m in enumerate(ms):
            if k>0: E[k-1,k]=mp.sqrt(qn(t-m)*qn(t+m+1))
            if k<d-1: F[k+1,k]=mp.sqrt(qn(t+m)*qn(t-m+1))
        Kh=mp.diag([qv**(m/2) for m in ms])
        return E,F,Kh,ms
    def kron(A,B):
        r=mp.zeros(A.rows*B.rows,A.cols*B.cols)
        for i in range(A.rows):
            for j in range(A.cols):
                if A[i,j]!=0:
                    for k in range(B.rows):
                        for l in range(B.cols):
                            r[i*B.rows+k,j*B.cols+l]=A[i,j]*B[k,l]
        return r
    E1,F1,K1,m1=rep(j2x); E2,F2,K2,m2=rep(4)
    K1i=K1**-1; K2i=K2**-1
    DE=kron(E1,K2)+kron(K1i,E2); DF=kron(F1,K2)+kron(K1i,F2)
    j=mp.mpf(j2x)/2
    idx=[(a,b) for a in range(len(m1)) for b in range(len(m2))]
    W=[i for i,(a,b) in enumerate(idx) if m1[a]+m2[b]==j]
    # kernel of DE on weight-j subspace
    M=mp.matrix(DE.rows,len(W))
    for c,i in enumerate(W):
        for r in range(DE.rows): M[r,c]=DE[r,i]
    U,S,V=mp.svd_r(M)
    v=V[V.rows-1,:]
    vec=mp.zeros(DE.rows,1)
    for c,i in enumerate(W): vec[i]=v[c]
    # sign: component on |j j>|2 0> positive
    i0=[i for i,(a,b) in enumerate(idx) if m1[a]==j and m2[b]==0][0]
    if vec[i0]<0: vec=-vec
    vec=vec/mp.norm(vec)
    out=[]
    for k in range(j2x+1):
        m=j-k
        ia=[i for i,(a,b) in enumerate(idx) if m1[a]==m and m2[b]==0][0]
        out.append(vec[ia])
        vec=DF*vec; n=mp.norm(vec)
        if n>0: vec=vec/n
    return out
if __name__=="__main__":
    mp.mp.dps=40
    import sys
    for j2x in (3,5,13):
        c1=qcg_diag(j2x,1); cq=qcg_diag(j2x,mp.mpf('1.10998'))
        Om=(j2x+1)//2
        print(j2x, [mp.nstr(x,6) for x in c1])
        # classical factor for |m| = r+1/2
        cl=[ (3*(2*abs(mp.mpf(j2x)/2-k))**2-4*Om**2)/(4*Om**2-1) for k in range(j2x+1)]
        print('  ratio cl/c1', [mp.nstr(a/b,6) for a,b in zip(cl,c1)])
        print('  q/1', [mp.nstr(a/b,6) for a,b in zip(cq,c1)])
