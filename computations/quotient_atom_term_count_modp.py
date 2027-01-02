"""Term count of the quotient atom P_Z = P_{Z,Z} (conj:shell-closure-nf-term-count), exactly, for one Z at a time.

By the proof of prop:quotient-atom-almost-every-power, P_{k,n} has as many normal-form terms as the reduced
factor C_k in H_{m+2}(q) (k = 2m+1 or 2m+2), and the count is (m+2)! exactly when every basis element T_w,
w in S_{m+2}, has a non-zero coefficient in C_k. Each coefficient is an integer Laurent polynomial in q (after the
fixed factor ([2]_q q^n)^k). The script evaluates C_k at n = k, at a random q modulo the prime P, with the
multiplication rule T_w sigma_i = T_{w s_i} if l(w s_i) > l(w), else (q - q^{-1}) T_w + T_{w s_i}. A coefficient
that is non-zero modulo P at one q is a non-zero Laurent polynomial. So the output EQUAL proves the count for that
Z. (LESS would only say that the test failed at that q; it would not by itself refute the conjecture.)

Usage: python3 computations/quotient_atom_term_count_modp.py Zmin Zmax [seed]. Memory: 11! entries at Z = 19, 20.
"""
import numpy as np, itertools, sys, math, random
P=2147483629
def perms(M):
    return np.array(list(itertools.permutations(range(M))),dtype=np.int8)
def rank(A):
    # Lehmer rank in lexicographic order
    n,M=A.shape; r=np.zeros(n,dtype=np.int64)
    for i in range(M):
        smaller=(A[:,i+1:]<A[:,i:i+1]).sum(axis=1)
        r=r*(M-i)+smaller
    return r
def tables(M):
    A=perms(M); T=[];inc=[]
    for i in range(M-1):
        B=A.copy(); B[:,[i,i+1]]=B[:,[i+1,i]]
        T.append(rank(B).astype(np.int32)); inc.append(A[:,i]<A[:,i+1])
    return T,inc
def rmul(v,i,T,inc,h):
    # v * sigma_i ; T_w s = T_{ws} if up, else h T_w + T_{ws}
    out=np.zeros_like(v)
    np.add.at(out,T[i],v)   # T_{ws_i} gets v_w
    down=~inc[i]
    out[down]=(out[down]+h*v[down])%P
    return out%P
def run(k,q):
    m=(k-1)//2; M=m+2
    T,inc=tables(M)
    qi=pow(q,P-2,P); h=(q-qi)%P; two=(q+qi)%P; twoi=pow(two,P-2,P)
    n=k
    qn=pow(q,n,P); qmn=pow(qi,n,P); sg=1 if n%2==0 else P-1
    c=(qmn - sg*qn)%P*twoi%P
    d=(qmn*qi + sg*qn*q)%P*twoi%P
    v=np.zeros(math.factorial(M),dtype=np.int64); v[0]=1
    def N(v): return (c*rmul(v,0,T,inc,h)+d*v)%P
    j=0; mm=0
    while True:
        # odd electron 2mm+1
        for i in range(mm,0,-1): v=rmul(v,i,T,inc,h)
        v=N(v)
        for i in range(1,mm+1): v=rmul(v,i,T,inc,h)
        j+=1
        if j==k: break
        v=N(v)
        for i in range(1,mm+1): v=rmul(v,i,T,inc,h)
        j+=1
        if j==k: break
        mm+=1
    return int((v!=0).sum()), math.factorial(M)
if __name__=="__main__":
    random.seed(int(sys.argv[3]) if len(sys.argv)>3 else 1)
    for k in range(int(sys.argv[1]),int(sys.argv[2])+1):
        q=random.randrange(2,P-1)
        nz,tot=run(k,q); print(k,nz,tot,'EQUAL' if nz==tot else 'LESS',flush=True)
