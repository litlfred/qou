import sys,random
exec(open(__import__('os').path.join(__import__('os').path.dirname(__file__),'recoupling_reflection.py')).read().split("q=F(2)")[0])
p=F.p
r=pow(2,(p+1)//4,p)  # sqrt 2 since p%4==3
assert r*r%p==2
u=random.randrange(2,p); tt=F(u*u%p)
q=F(2); n=4
Cm=C(n,q,tt)
def norm(M,rev_r,rev_c):
    idx=lambda i,rv: n-i if rv else i
    return [[M[idx(j,rev_r)][idx(i,rev_c)]*M[idx(0,rev_r)][idx(0,rev_c)]/(M[idx(j,rev_r)][idx(0,rev_c)]*M[idx(0,rev_r)][idx(i,rev_c)]) for i in range(n+1)] for j in range(n+1)]
# express a field element as r^a u^e if possible
tab={}
for a in range(-40,41):
    for e in range(-12,13):
        tab[(pow(r,a,p) if a>=0 else pow(pow(r,-a,p),-1,p))*(pow(u,e,p) if e>=0 else pow(pow(u,-e,p),-1,p))%p]=(a,e)
for rr in (0,1):
  for rc in (0,1):
    for tr in (0,1):
        N=norm(Cm,rr,rc)
        if tr: N=[[N[i][j] for i in range(n+1)] for j in range(n+1)]
        for bexp in (1,-1,2,-2,4,-4):
            b=F(pow(r,bexp,p) if bexp>0 else pow(pow(r,-bexp,p),-1,p))
            # N[1][x]-1 = K (1-b^-x)(1-c b^(x+1)); solve c from x=1,2
            d1=N[1][1]-1; d2=N[1][2]-1
            # d2/d1 = (1-b^-2)(1-c b^3)/((1-b^-1)(1-c b^2)) => solve linear in c
            Rr=d2/d1; A=(1-b**(-2)); B=(1-b**(-1))
            # Rr*B*(1-c b^2) = A*(1-c b^3) -> c(A b^3 - Rr B b^2) = A - Rr B
            den=A*b**3-Rr*B*b**2
            if den.v==0: continue
            c=(A-Rr*B)/den; K=d1/((1-b**(-1))*(1-c*b**2))
            ok=all(N[1][x]-1==K*(1-b**(-x))*(1-c*b**(x+1)) for x in range(n+1))
            if ok: print('orient',rr,rc,tr,'base r^%d'%bexp,'c=gamma*delta=',tab.get(c.v),'K=',tab.get(K.v),flush=True)
