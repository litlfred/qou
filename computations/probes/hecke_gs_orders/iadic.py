import sys, itertools
import numpy as np
P = 32003
def inv(a): return pow(int(a) % P, P-2, P)
def run(n, K):
    perms = list(itertools.permutations(range(n)))
    idx = {p:i for i,p in enumerate(perms)}
    d = len(perms)
    def length(p): return sum(1 for i in range(n) for j in range(i+1,n) if p[i]>p[j])
    def smul(i, p):  # s_i * p : swap values i,i+1
        return tuple(i+1 if x==i else i if x==i+1 else x for x in p)
    # series: array (K+1,d,d) mod P; exp coefficients
    fact = 1; expc=[1]
    for m in range(1,K+1):
        fact*=m; expc.append(inv(fact))
    hco = [ (expc[m]*(1-(-1)**m))%P for m in range(K+1)]  # q - q^-1
    def sig(i):
        M = np.zeros((K+1,d,d),dtype=np.int64)
        for p in perms:
            sp = smul(i,p); c = idx[p]
            M[0, idx[sp], c] += 1
            if length(sp) < length(p):
                for m in range(K+1): M[m, c, c] = (M[m, c, c] + hco[m]) % P
        return M % P
    def mul(A,B):
        C = np.zeros_like(A)
        for a in range(K+1):
            for b in range(K+1-a):
                C[a+b] = (C[a+b] + A[a] @ B[b]) % P
        return C
    I = np.zeros((K+1,d,d),dtype=np.int64); I[0]=np.eye(d,dtype=np.int64)
    H = np.zeros((K+1,d,d),dtype=np.int64)
    for m in range(K+1): H[m]=np.eye(d,dtype=np.int64)*hco[m]%P
    S = [sig(i) for i in range(n-1)]
    Sinv = [(S[i]-H)%P for i in range(n-1)]
    assert all((mul(S[i],Sinv[i])[0]==I[0]).all() and not mul(S[i],Sinv[i])[1:].any() for i in range(n-1))
    A = {}
    for i in range(n-1):
        for j in range(i+1,n):
            # A_{i,j} (0-based strands i<j): sigma_{j-1}..sigma_{i+1} sigma_i^2 sigma_{i+1}^-1..sigma_{j-1}^-1
            X = mul(S[i],S[i])
            for t in range(i+1,j):
                X = mul(mul(S[t],X),Sinv[t])
            A[(i,j)] = X
    gens = [(A[k]-I)%P for k in A]
    def rank(vs):
        M = np.array(vs,dtype=np.int64)%P
        if M.size==0: return 0
        r=0; rows,cols=M.shape
        for c in range(cols):
            piv=None
            for i in range(r,rows):
                if M[i,c]%P: piv=i;break
            if piv is None: continue
            M[[r,piv]]=M[[piv,r]]
            M[r]=(M[r]*inv(M[r,c]))%P
            for i in range(rows):
                if i!=r and M[i,c]: M[i]=(M[i]-M[i,c]*M[r])%P
            r+=1
            if r==rows: break
        return r
    out=[]
    layer=[I]
    for k in range(0,K+1):
        vecs=[]
        for X in layer:
            assert not X[:k].any(), "valuation < k"
            vecs.append(X[k].reshape(-1))
        # dedupe + rank
        out.append(rank(vecs) if k>0 else 1)
        if k==K: break
        # extend: reduce layer to a spanning set of series (keep full series, bound size)
        new=[mul(g,X) for X in layer for g in gens]
        # prune: keep series whose k+1 coefficient vectors are independent-ish
        seen=[];keep=[]
        for X in new:
            keep.append(X)
            if len(keep)>9000: break
        layer=keep
    return out
if __name__=="__main__":
    n=int(sys.argv[1]);K=int(sys.argv[2]); print(n,K,run(n,K))
