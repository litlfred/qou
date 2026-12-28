import sys,random
exec(open(__import__('os').path.join(__import__('os').path.dirname(__file__),'recoupling_reflection.py')).read().split("q=F(2)")[0])
p=F.p
def pw(x,e): return pow(x,e,p) if e>=0 else pow(pow(x,-e,p),-1,p)
for qv in (2,3):
  for n in (2,3,4,5,6,7,8):
    tt=random.randrange(2,p); q=F(qv); Cm=C(n,q,F(tt))
    N=[[ (Cm[j][i]*Cm[0][0]/(Cm[j][0]*Cm[0][i])).v for i in range(n+1)] for j in range(n+1)]
    b=qv*qv%p; ti=pw(tt,-1)
    al=be=pw(b,-1)*ti*ti%p; ga=pw(b,-n-1); de=pw(b,n-1)*pw(ti,4)%p
    def qp(a,m):
        o=1
        for k in range(m): o=o*(1-a*pw(b,k))%p
        return o
    def Rv(y,x):
        s=0
        for m in range(min(x,y)+1):
            num=qp(pw(b,-y),m)*qp(al*be*pw(b,y+1),m)*qp(pw(b,-x),m)*qp(ga*de*pw(b,x+1),m)
            den=qp(al*b,m)*qp(be*de*b,m)*qp(ga*b,m)*qp(b,m)
            s=(s+num*pw(den%p,-1)*pw(b,m))%p
        return s
    print('q',qv,'n',n,'q-Racah form holds:',all(Rv(y,x)==N[y][x] for y in range(n+1) for x in range(n+1)),flush=True)
