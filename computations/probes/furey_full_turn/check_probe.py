import numpy as np, itertools
p=30011
def inv(a): return pow(a%p,p-2,p)
def R(n,q):                       # Hecke crossing, eigenvalues q, -1/q
    qi=inv(q);M=np.zeros((n*n,n*n),dtype=np.int64)
    for i in range(n):
        for j in range(n):
            if i==j:M[i*n+i,i*n+i]=q
            else:
                M[j*n+i,i*n+j]=1
                if i<j:M[i*n+j,i*n+j]=(q-qi)%p
    return M
def gens(n,N,q):
    r=R(n,q);return [np.kron(np.kron(np.eye(n**a,dtype=np.int64),r),np.eye(n**(N-a-2),dtype=np.int64))%p for a in range(N-1)]
def mul(*a):
    o=a[0]
    for x in a[1:]:o=o@x%p
    return o
def mpow(A,g,Ai):
    o=np.eye(len(A),dtype=np.int64)
    for _ in range(abs(g)):o=o@(A if g>0 else Ai)%p
    return o
def alt(s,lo,k,q,D):              # unnormalised antisymmetriser on strands lo..lo+k-1
    e=np.eye(D,dtype=np.int64);qi=inv(q)
    for m in range(1,k):          # multiply by 1 - q^-1.. coset sum
        t=np.eye(D,dtype=np.int64);w=np.eye(D,dtype=np.int64)
        for j in range(m-1,-1,-1):
            w=w@s[lo+j]%p*(-qi)%p;t=(t+w)%p
        e=e@t%p
    return e
def scalar(T,E):                  # T E = c E ?
    A=T@E%p;i=np.argwhere(E)[0];c=A[tuple(i)]*inv(int(E[tuple(i)]))%p
    return int(c) if ((A-c*E)%p==0).all() else None
def FT(s,lo,k,D):
    o=np.eye(D,dtype=np.int64)
    for _ in range(k):
        for j in range(k-1):o=o@s[lo+j]%p
    return o
def turn(s,a,b,D):                # first a strands once round next b
    fwd=[j for i in range(b) for j in range(a-1+i,i-1,-1)]
    back=[j for i in range(a) for j in range(b-1+i,i-1,-1)]
    o=np.eye(D,dtype=np.int64)
    for j in fwd+back:o=o@s[j]%p
    return o
for q in (2,7):
    for n in (2,3):
        for k in range(1,n+1):
            N=k+n;D=n**N
            if D>900:continue
            s=gens(n,N,q);E=alt(s,0,k,q,D)@alt(s,k,n,q,D)%p
            c=scalar(turn(s,k,n,D),E);c2=scalar(FT(s,0,k,D),alt(s,0,k,q,D)) if k>1 else 1
            print('q',q,'n',n,'k',k,'round det = q^2k:',c==pow(q,2*k,p),' own turn = q^-k(k-1):',c2==inv(pow(q,k*(k-1),p)))
        s=gens(n,2,q);print('  n',n,'strand round strand one number:',scalar(mul(s[0],s[0]),np.eye(n*n,dtype=np.int64)) is not None)
    n=2;s=gens(2,3,q);h=(q-inv(q))%p;I=np.eye(8,dtype=np.int64);si=[(x-h*I)%p for x in s]
    A=mul(s[0],s[0]);Ai=mul(si[0],si[0]);B=mul(s[0],s[1],s[1],si[0]);Bi=mul(s[0],si[1],si[1],si[0])
    for (X,Xi,Y,Yi,l) in ((A,Ai,B,Bi,'A,B'),(B,Bi,A,Ai,'B,A')):
        AB=mul(X,Y);ABi=mul(Yi,Xi)
        print('  strand law',l,[g for g in range(-6,7) if (mpow(AB,g,ABi)==mul(mpow(X,g,Xi),mpow(Y,g,Yi))).all()], 'reversed', [g for g in range(-6,7) if (mpow(AB,g,ABi)==mul(mpow(Y,g,Yi),mpow(X,g,Xi))).all()])
# charges: levels (i,j), j=1 split in two components
Q={}
for i in range(4):
    for j in range(3):
        for up in ({0:[0],1:[0,1],2:[1]}[j]):
            Q.setdefault((i,j),set()).add(-i+3*up)  # 3Q = -i + 3 n_up
print({k:sorted(v) for k,v in Q.items() if sum(k)%2==0})
