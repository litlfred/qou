import mpmath as mp, sys
mp.mp.dps=60
def qp(a,b,m):
    r=mp.mpf(1)
    for k in range(m): r*=(1-a*b**k)
    return r
def R(n,y,x,q):
    b=q*q; al=b**(-n-1); s=mp.mpf(0)
    for m in range(min(x,y)+1):
        s+=qp(b**(-y),b,m)*qp(al*al*b**(y+1),b,m)*qp(b**(-x),b,m)*qp(al*al*b**(x+1),b,m)/(qp(al*b,b,m)*qp(al*al*b,b,m)*qp(al*b,b,m)*qp(b,b,m))*b**m
    return s
def block(n,q):
    E=[k for k in range(n+1) if k%2==0]; O=[k for k in range(n+1) if k%2]
    return mp.matrix([[R(n,j,i,q) for i in O] for j in E])
def f(n,q):
    M=block(n,q)
    return mp.det(M) if n%2 else mp.det(M.T*M)
N=int(sys.argv[2]) if len(sys.argv)>2 else 4000
for n in map(int,sys.argv[1].split(',')):
    qs=[1+mp.mpf(2)*(k+1)/N for k in range(N)]
    vals=[f(n,q) for q in qs]
    if n%2:
        roots=[]
        for a,b_,va,vb in zip(qs,qs[1:],vals,vals[1:]):
            if va*vb<0:
                lo,hi,vlo=a,b_,va
                for _ in range(60):
                    mid=(lo+hi)/2; vm=f(n,mid)
                    if vm*vlo<0: hi=mid
                    else: lo,vlo=mid,vm
                roots.append(mp.nstr((lo+hi)/2,10))
        print(n,'odd: real roots in (1,3]:',len(roots),roots,flush=True)
    else:
        m=min(abs(v) for v in vals); print(n,'even: min |det Gram| on grid',mp.nstr(m,5),flush=True)
