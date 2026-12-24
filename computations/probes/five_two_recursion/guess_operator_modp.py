import flint, random, sys
P=(1<<61)-1  # prime? 2^61-1 is a Mersenne prime
def J_list(q, M):
    qi=pow(q,P-2,P)
    # u_n = sum_k q^{k^2+k} [n,k]; via recursion u_{n+2}=(1+q-q^{n+2}+q^{2n+4})u_{n+1}-q(1-q^{n+1})u_n
    u=[1,(1+q*q)%P]
    for n in range(M):
        u.append(((1+q-pow(q,n+2,P)+pow(q,2*n+4,P))*u[n+1]-q*(1-pow(q,n+1,P))*u[n])%P)
    g=[pow(q,n*(n+3)//2,P)*u[n]%P for n in range(M+1)]
    out=[]
    for N in range(1,M+1):
        x=pow(q,N,P); xi=pow(x,P-2,P); s=0; C=1
        for n in range(N):
            if n>0: C=C*((pow(q,n,P)+pow(qi,n,P)-x-xi)%P)%P
            s=(s+g[n]*C)%P
        out.append((N,x,s))
    return out
def tryfit(q,r,D,Nmax):
    data=J_list(q,Nmax+r+1)
    rows=[]
    for idx in range(Nmax):
        N,x,_=data[idx]
        row=[]
        for i in range(r+1):
            Ji=data[idx+i][2]
            for d in range(D+1): row.append(pow(x,d,P)*Ji%P)
        for d in range(D+1): row.append(pow(x,d,P))
        rows.append(row)
    ncol=len(rows[0])
    M=flint.nmod_mat(len(rows),ncol,[v for rw in rows for v in rw],P)
    ns,nul=M.nullspace()
    return nul, ncol
if __name__=="__main__":
    # sanity: u recursion vs definition checked separately
    q=random.randrange(2,P)
    for r in (2,3,4):
        for D in range(4,40,2):
            nul,ncol=tryfit(q,r,D,(r+2)*(D+1)+20)
            if nul>0: print("r",r,"D",D,"nullity",nul); break
