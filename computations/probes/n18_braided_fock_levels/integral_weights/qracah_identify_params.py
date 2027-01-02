import sys,random,itertools
exec(open(__import__('os').path.join(__import__('os').path.dirname(__file__),'recoupling_reflection.py')).read().split("q=F(2)")[0])
p=F.p; r=pow(2,(p+1)//4,p)
def pw(x,e): return pow(x,e,p) if e>=0 else pow(pow(x,-e,p),-1,p)
for n in (4,5):
  u=random.randrange(2,p); tt=F(u*u%p); q=F(2)
  Cm=C(n,q,tt)
  N=[[ (Cm[j][i]*Cm[0][0]/(Cm[j][0]*Cm[0][i])).v for i in range(n+1)] for j in range(n+1)]
  b=pw(r,4); ga=pw(b,-n-1); c=pw(r,-8)*pw(u,-8)%p; de=c*pw(ga,-1)%p
  def qp(a,m):
    out=1
    for k in range(m): out=out*(1-a*pw(b,k))%p
    return out
  def Rv(y,x,al,be):
    s=0
    for m in range(min(x,y)+1):
        num=qp(pw(b,-y),m)*qp(al*be%p*pw(b,y+1),m)*qp(pw(b,-x),m)*qp(c*pw(b,x+1),m)
        den=qp(al*b,m)*qp(be*de%p*b,m)*qp(ga*b,m)*qp(b,m)
        if den%p==0: return None
        s=(s+num*pw(den,-1)*pw(b,m))%p
    return s
  found=0
  for a1,a2 in itertools.product(range(-12,13),repeat=2):
    for e1,e2 in itertools.product(range(-8,9),repeat=2):
        al=pw(r,a1)*pw(u,e1)%p; be=pw(r,a2)*pw(u,e2)%p
        if Rv(1,1,al,be)!=N[1][1]: continue
        if all(Rv(y,x,al,be)==N[y][x] for y in range(n+1) for x in range(n+1)):
            print('n',n,'HIT alpha=r^%d u^%d beta=r^%d u^%d'%(a1,e1,a2,e2),flush=True); found+=1
  print('n',n,'hits',found,flush=True)
