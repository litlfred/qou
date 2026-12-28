# A=(-1,phi)/Z[phi]; elements 4 pairs (a,b)=a+b phi
import itertools
def m(x,y): a,b=x;c,d=y; return (a*c+b*d,a*d+b*c+b*d)
def s(*t): return (sum(x[0] for x in t),sum(x[1] for x in t))
def n(x): return (-x[0],-x[1])
P=(0,1)
def Q(p,q):
    a,b,c,d=p;e,f,g,h=q; ph=lambda x:m(P,x)
    # i^2=-1,j^2=phi,k=ij,k^2=phi ; ij=k ji=-k ; jk = j i j = -i phi ; kj= i phi ; ki = iji=-i i j= j ; ik=-j
    return (s(m(a,e),n(m(b,f)),ph(m(c,g)),ph(m(d,h))),
            s(m(a,f),m(b,e),n(ph(m(c,h))),ph(m(d,g))),
            s(m(a,g),m(c,e),n(m(b,h)),m(d,f)),
            s(m(a,h),m(d,e),m(b,g),n(m(c,f))))
bar=lambda p:(p[0],n(p[1]),n(p[2]),n(p[3]))
Z=(0,0);one=(1,0)
a=(P,one,one,Z); b=(P,P,one,one)
D={'a':a,'b':b,'A':bar(a),'B':bar(b)}
def W(w):
    r=(one,Z,Z,Z)
    for c in w: r=Q(r,D[c])
    return r
print('nrd a,b',W('aA'),W('bB'),'tr ab',W('ab')[0])
w='AbaB'; print('b w == w a ?',W('b'+w)==W(w+'a'), W('b'+w))
inv=lambda w:''.join(c.swapcase() for c in reversed(w))
central=lambda q:q[1:]==(Z,Z,Z)
wt=w[::-1]
for nm,l in (('wt w',wt+w),('w wt',w+wt),('wt^-1 w',inv(wt)+w),('wt W',wt+inv(w)),('W wt',inv(w)+wt)):
    c=W(l+'a')==W('a'+l); print(nm,l,'commutes with a',c,[ (k,W(('a'*k if k>0 else 'A'*-k)+l)) for k in (2,-2) if central(W(('a'*k if k>0 else 'A'*-k)+l))])
# image orders: x of order 2,4,5 in Delta(2,4,5)
for L in range(1,7):
    for t in itertools.product('abAB',repeat=L):
        q=W(t); t=''.join(t)
        if inv(t[-1:])==t[0:1] and L>1: continue
        if central(Q(q,q)) and not central(q): print('order2',t); break
def order(w):
    q=W(w)
    for k in range(1,11):
        if central(W(w*k)): return k
from collections import defaultdict
od=defaultdict(list)
for L in range(1,6):
    for t in itertools.product('abAB',repeat=L):
        t=''.join(t); o=order(t)
        if o and o>1 and len(od[o])<6: od[o].append(t)
print(dict(od))
el=[t for L in range(1,6) for t in map(''.join,itertools.product('abAB',repeat=L))]
o4=[t for t in el if order(t)==4][:200]; o5=[t for t in el if order(t)==5][:200]
hit=[(x,y,x+y) for x in o4 for y in o5 if order(x+y)==2]; print(hit[:5])
