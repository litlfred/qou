# exact eps-jet of 4_1 Kashaev invariant, coefficients in Q(sqrt3); pi set to 1 (eps=pi/N), h=2eps
from fractions import Fraction as Fr
import sys, math
from math import comb, factorial
class Q3:
    __slots__=('a','b')
    def __init__(s,a=0,b=0): s.a=Fr(a); s.b=Fr(b)
    def __add__(s,o): o=o if isinstance(o,Q3) else Q3(o); return Q3(s.a+o.a,s.b+o.b)
    __radd__=__add__
    def __neg__(s): return Q3(-s.a,-s.b)
    def __sub__(s,o): return s+(-(o if isinstance(o,Q3) else Q3(o)))
    def __mul__(s,o):
        if not isinstance(o,Q3): o=Q3(o)
        return Q3(s.a*o.a+3*s.b*o.b, s.a*o.b+s.b*o.a)
    __rmul__=__mul__
    def inv(s): d=s.a*s.a-3*s.b*s.b; return Q3(s.a/d,-s.b/d)
    def __truediv__(s,o): return s*(o if isinstance(o,Q3) else Q3(o)).inv()
    def iszero(s): return s.a==0 and s.b==0
    def f(s): return float(s.a)+float(s.b)*math.sqrt(3)
    def __repr__(s): return f"{s.a} + {s.b}*sqrt3"
K=int(sys.argv[1]); order=2*K
J=4*K+8
# P_j(c) polys (list coeffs in c): g^{(j)} = 2 P_j(c) (pi=1), P_0 handled separately
P=[None,[Fr(0),Fr(1)]]
for j in range(1,J):
    p=P[j]; d=[k*p[k] for k in range(1,len(p))]+[Fr(0)]
    # -(1+c^2) d
    q=[Fr(0)]*(len(d)+2)
    for k,v in enumerate(d): q[k]-=v; q[k+2]-=v
    P.append(q)
def ev(p,c):
    r=Q3(0); pw=Q3(1)
    for v in p: r=r+pw*v; pw=pw*c
    return r
c0=Q3(0,-1)  # cot(5pi/6)=-sqrt3
gd={0:Q3(0)}; gh={0:None}
for j in range(1,J): gd[j]=ev(P[j],c0)*2; gh[j]=ev(P[j],Q3(0))*2
# g(1/2)=log4 appears only in -log2+log2 cancellation; handle j=0 terms analytically (they cancel)
# series: dict t-power -> dict w-power -> Q3
def addterm(S,tp,wp,val):
    if tp>order or val.iszero(): return
    S.setdefault(tp,{}); S[tp][wp]=S[tp].get(wp,Q3(0))+val
B=lambda n: Fr(__import__('sympy').bernoulli(n))
S={}
for j in range(3,order+3): addterm(S,j-2,j,gd[j-1]/factorial(j))
for j in range(1,order+1): addterm(S,j,j,gd[j]/(2*factorial(j)))
m=1
while 4*m-2<=order:
    for j in range(0,order-(4*m-2)+1): addterm(S,4*m-2+j,j,gd[2*m-1+j]*(B(2*m)/factorial(2*m)/factorial(j)))
    m+=1
# minus F(1/2-eps/2), eps=t^2, skipping the log terms that cancel (j=1 of NG and j=0 of g/2)
for j in range(2,order+2): addterm(S,2*j-2,0,-(gh[j-1]*(Fr(-1,2)**j/factorial(j))))
for j in range(1,order+1): addterm(S,2*j,0,-(gh[j]*(Fr(-1,2)**j/(2*factorial(j)))))
m=1
while 2*(2*m-1)<=order:
    for j in range(0,order+1): addterm(S,2*(2*m-1)+2*j,0,-(gh[2*m-1+j]*(B(2*m)/factorial(2*m)*Fr(-1,2)**j/factorial(j))))
    m+=1
# exp of series: E' = S' E  (derivative in t)
def mul(A,Bs):
    R={}
    for ta,da in A.items():
        for tb,db in Bs.items():
            if ta+tb>order: continue
            for wa,va in da.items():
                for wb,vb in db.items(): addterm(R,ta+tb,wa+wb,va*vb)
    return R
E={0:{0:Q3(1)}}
dS={tp-1:{w:v*tp for w,v in d.items()} for tp,d in S.items() if tp>=1}
for n in range(1,order+1):
    # n E_n = sum_{k} (dS)_{k} E_{n-1-k}
    acc={}
    for k in range(0,n):
        if k in dS and (n-1-k) in E:
            for wa,va in dS[k].items():
                for wb,vb in E[n-1-k].items(): acc[wa+wb]=acc.get(wa+wb,Q3(0))+va*vb
    E[n]={w:v/n for w,v in acc.items() if not v.iszero()}
a=Q3(0,1) # sqrt3 (pi=1)
def mom(n):
    if n%2: return Q3(0)
    r=Q3(1)
    for i in range(n//2): r=r*Fr(2*i+1)/(a*2)
    return r
out=[]
for k in range(0,order+1,2):
    val=Q3(0)
    for wp,v in E.get(k,{}).items(): val=val+v*mom(wp)
    hk=val*Fr(1,2**(k//2))
    out.append(hk)
    print(k//2, hk, hk.f(), flush=True)
