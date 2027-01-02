# each sector's word in the two-dimensional block, exactly in Z[q]/Phi(q)
from math import acos,pi
class P:
    def __init__(s,phi): s.phi=phi; s.n=len(phi)-1
    def red(s,c):
        c=list(c)
        while len(c)>s.n:
            t=c.pop()
            for i in range(s.n): c[len(c)-s.n+i]-=t*s.phi[i]
        return tuple(c+[0]*(s.n-len(c)))
    def mul(s,a,b):
        r=[0]*(2*s.n)
        for i,x in enumerate(a):
            for j,y in enumerate(b): r[i+j]+=x*y
        return s.red(r)
    def pw(s,k):  # q^k
        r=s.red([1]); g=s.red([0,1])
        if k<0: k+=s.N
        for _ in range(k): r=s.mul(r,g)
        return r
import cmath
def run(name,phi,N):
    R=P(phi);R.N=N;z=R.red([0]);one=R.red([1]);neg=lambda a:tuple(-x for x in a);add=lambda a,b:tuple(x+y for x,y in zip(a,b))
    q,p=R.pw(1),R.pw(-1);h=add(q,neg(p))
    I=((one,z),(z,one))
    M=lambda a,b:tuple(tuple(add(R.mul(a[i][0],b[0][j]),R.mul(a[i][1],b[1][j])) for j in(0,1)) for i in(0,1))
    s0=((q,one),(z,neg(p)));s1=((neg(p),z),(one,q)); shift=lambda m:tuple(tuple(add(m[i][j],neg(h)) if i==j else m[i][j] for j in(0,1)) for i in(0,1))
    t0,t1=shift(s0),shift(s1); assert M(s0,t0)==I and M(s1,t1)==I and M(M(s0,s1),s0)==M(M(s1,s0),s1)
    def w(*l):
        r=I
        for x in l:r=M(r,x)
        return r
    V=w(s0,t1)
    W={'photon letter V':V,'Higgs mechanism V^2':w(V,V),'nucleon V^3':w(V,V,V),'electron':w(s0,s1,s0),'muon s0^4 s1^-1':w(*[s0]*4,t1),'tau s0^6 s1^-1':w(*[s0]*6,t1),'W s0^4':w(*[s0]*4),'Z s0^6':w(*[s0]*6),'Higgs boson s0^8':w(*[s0]*8)}
    zeta=cmath.exp(2j*pi/N); ev=lambda a:sum(c*zeta**i for i,c in enumerate(a))
    print(name)
    for k,m in W.items():
        sc=lambda x:x[0][1]==z and x[1][0]==z and x[0][0]==x[1][1]
        o=1;x=m
        while x!=I and o<200:x=M(x,m);o+=1
        po=1;x=m
        while not sc(x) and po<200:x=M(x,m);po+=1
        tr=add(m[0][0],m[1][1]);v=ev(tr)
        note=' = 1' if m==I else (' = -1' if sc(m) and m[0][0]==neg(one) else '')
        if m==tuple(tuple(neg(c) for c in r) for r in t1): note=' = -s1^-1'
        if m==tuple(tuple(neg(c) for c in r) for r in V): note=' = -V'
        print('  %-20s trace %s (%.4f%+.4fi) order %d, up to scalars %d%s'%(k,tr,v.real,v.imag,o,po,note))
run('Phi12 (FCC)',[1,0,-1,0,1],12)
run('Phi20 (Bring)',[1,0,-1,0,1,0,-1,0,1],20)
