# Size of the explicit 1/N-cut error (stage 4c) relative to the leading term, vs N.
# Not part of any proof: evaluates the closed-form bounds of the Lean statements.
import sympy as sp, mpmath as mp
mp.mp.dps=30
import sys
CRUDE=len(sys.argv)>1
X,a,e=sp.symbols('X a e',positive=True)
s3=sp.sqrt(3)
coef={0:1-s3/6*e,1:-s3*e,2:-e**2/2,3:-sp.Rational(4,3)*e**2,4:2*s3/3*e**3,6:sp.Rational(8,9)*e**4}
p=sum(c*X**i for i,c in coef.items())
D=lambda q: sp.expand(sp.diff(q,X)-2*a*X*q)
def B(av,i):
    k=i//2
    if i%2==0: return mp.factorial(k)/av**k
    return (mp.factorial(k)/av**k+mp.factorial(k+1)/av**(k+1)*av)/(2*mp.sqrt(av))
def const(q,av,ev,half=False):
    P=sp.Poly(q.subs({a:av,e:ev}),X)
    return sum(abs(mp.mpf(str(sp.N(c,30))))*B(av/2 if half else av,i) for (i,),c in P.terms())
def run(N,W):
    ev=mp.pi/N; av=mp.sqrt(3)*ev
    c=mp.mpf(5*N)/6; k0=(5*N)//6
    al=(k0-W)-c; be=al+2*W
    q1=D(p); q4=D(D(D(q1)))
    em=2*W*const(q4,av,ev)/720+(const(p,av,ev,True)/2+const(q1,av,ev,True)/12)*(mp.e**(-av*al**2/2)+mp.e**(-av*be**2/2))
    # moment errs
    def merr(i):
        if i==0: return mp.e**(-av*be**2)/(av*be)+mp.e**(-av*al**2)/(av*(-al))
        if i==1: return (mp.e**(-av*be**2)+mp.e**(-av*al**2))/(2*av)
        return (i-1)/(2*av)*merr(i-2)+(abs(be)**(i-1)*mp.e**(-av*be**2)+abs(al)**(i-1)*mp.e**(-av*al**2))/(2*av)
    me=sum(abs(mp.mpf(str(sp.N(coef[i].subs(e,ev),30))))*merr(i) for i in coef)
    # term errors with Eb from 4a: logKashaevErr + (2N/pi)M5|x|^5/120 + M3|x|^3/6 + (pi/6N)M|x|
    th_lo=(k0-W)*mp.pi/N; th_hi=(k0+W)*mp.pi/N
    ths=[th_lo+(th_hi-th_lo)*t/200 for t in range(201)]+[5*mp.pi/6]
    M5=mp.mpf(1536) if CRUDE else max(abs(2*(mp.sin(t)**2+3*mp.cos(t)**2)/mp.sin(t)**4) for t in ths)
    M3,M=(mp.mpf(128),mp.mpf(16)) if CRUDE else (max(abs(2*mp.cos(t)/mp.sin(t)**3) for t in ths), max(1/mp.sin(t)**2 for t in ths))
    tot=0; maxEb=0; maxR=0
    for k in range(k0-W,k0+W+1):
        d=k-c; x=ev*d; th=k*mp.pi/N
        lke=2*(1/(144*mp.mpf(k)**2)+mp.mpf(7)/12*ev**2+ev**2/(12*mp.sin(th)**2))
        Eb=lke+(2*N/mp.pi)*M5*abs(x)**5/120+M3*abs(x)**3/6+(mp.pi/(6*N))*M*abs(x)
        R1=-(mp.sqrt(3)*ev*d)-mp.mpf(4)/3*ev**2*d**3
        R2=-(2*mp.sqrt(3)/3*ev**3*d**4)-2*ev**2*d**2-mp.sqrt(3)/6*ev
        maxEb=max(maxEb,Eb); maxR=max(maxR,abs(R1+R2))
        tot+=mp.e**(-av*d**2)*(mp.e*2*Eb+mp.mpf(2)/9*abs(R1+R2)**3+abs(R1)*abs(R2)+R2**2/2)
    lead=mp.sqrt(mp.pi/av)
    return (tot+em+me)/lead, maxEb, maxR, 11*mp.sqrt(3)/108*ev
for N in [10**3,10**4,10**5,10**6]:
    best=None
    for W in [int(N**0.5*f) for f in (1.5,2,3,4,5)]:
        r=run(N,W)
        if best is None or r[0]<best[1][0]: best=(W,r)
    W,(rel,Eb,R,w1)=best
    print(f"N={N} W={W} rel.err={mp.nstr(rel,4)} omega1*eps={mp.nstr(w1,4)} rel*N^1.5={mp.nstr(rel*N**1.5,4)} maxEb={mp.nstr(Eb,3)} max|R|={mp.nstr(R,3)}")
