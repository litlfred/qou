import mpmath as mp
mp.mp.dps=60
q0=mp.mpf('1.109978582751381')
def block_sv(n,q,lam):
    b=q**2
    al=be=b**(-lam-1); ga=b**(-n-1); de=b**(n-1-2*lam)
    def qp(a,m):
        r=mp.mpf(1)
        for k in range(m): r*=(1-a*b**k)
        return r
    def R(y,x):
        return mp.fsum(qp(b**(-y),m)*qp(al*be*b**(y+1),m)*qp(b**(-x),m)*qp(ga*de*b**(x+1),m)/(qp(al*b,m)*qp(be*de*b,m)*qp(ga*b,m)*qp(b,m))*b**m for m in range(min(x,y)+1))
    E=[k for k in range(n+1) if k%2==0]; O=[k for k in range(n+1) if k%2]
    M=mp.matrix([[R(j,i) for i in O] for j in E])
    full=mp.matrix([[R(j,i) for i in range(n+1)] for j in range(n+1)])
    s=mp.svd_r(M,compute_uv=False); sf=mp.svd_r(full,compute_uv=False)
    return min(s)/max(sf)
for q,name in ((q0,'q0'),(mp.mpf('1.5560302'),'q~1.556 (depth-5 root)')):
    print(name,[ (n, mp.nstr(block_sv(n,q,-1),5)) for n in range(1,24)],flush=True)
