"""Exact twisted (Wada/Reidemeister) torsion of the figure-eight knot exterior
for rho_N = Sym^{N-1} o hol, N even, over Q(omega), omega = exp(2 pi i/3).
Fox calculus on <x,y | w x w^-1 y^-1>, w = x^-1 y x y^-1, regenerated as <x,z>, z = x y
(z loxodromic), torsion = det Phi(dr/dx) / det(Phi(z) - 1).
Output: exact values (as a + b*omega with rationals) and |T_N| to 60 digits.
"""
from fractions import Fraction as F
import sys, json, mpmath
mpmath.mp.dps = 80

class W:  # a + b*omega, omega^2 = -1 - omega
    __slots__=("a","b")
    def __init__(s,a,b=0): s.a=F(a); s.b=F(b)
    def __add__(s,o): o=o if isinstance(o,W) else W(o); return W(s.a+o.a,s.b+o.b)
    __radd__=__add__
    def __neg__(s): return W(-s.a,-s.b)
    def __sub__(s,o): o=o if isinstance(o,W) else W(o); return W(s.a-o.a,s.b-o.b)
    def __mul__(s,o):
        o=o if isinstance(o,W) else W(o)
        # (a+bw)(c+dw)=ac+(ad+bc)w+bd w^2 = ac-bd + (ad+bc-bd) w
        return W(s.a*o.a-s.b*o.b, s.a*o.b+s.b*o.a-s.b*o.b)
    __rmul__=__mul__
    def conj(s): # omega -> omega^2 = -1-omega
        return W(s.a-s.b,-s.b)
    def norm(s): # a^2 - ab + b^2
        return s.a*s.a-s.a*s.b+s.b*s.b
    def inv(s):
        n=s.norm(); c=s.conj(); return W(c.a/n,c.b/n)
    def __truediv__(s,o): return s*o.inv()
    def iszero(s): return s.a==0 and s.b==0
    def __repr__(s): return f"({s.a})+({s.b})w"
    def c(s):
        w=mpmath.exp(2j*mpmath.pi/3); return s.a+s.b*w

ZERO=W(0); ONE=W(1); OM=W(0,1)

def mm(A,B):
    n=len(A); m=len(B[0]); k=len(B)
    return [[sum((A[i][l]*B[l][j] for l in range(k)),ZERO) for j in range(m)] for i in range(n)]
def ident(n): return [[ONE if i==j else ZERO for j in range(n)] for i in range(n)]
def madd(A,B): return [[A[i][j]+B[i][j] for j in range(len(A))] for i in range(len(A))]
def msub(A,B): return [[A[i][j]-B[i][j] for j in range(len(A))] for i in range(len(A))]

def det(M):
    M=[row[:] for row in M]; n=len(M); d=ONE
    for i in range(n):
        p=next((r for r in range(i,n) if not M[r][i].iszero()),None)
        if p is None: return ZERO
        if p!=i: M[i],M[p]=M[p],M[i]; d=-d
        d=d*M[i][i]; inv=M[i][i].inv()
        for r in range(i+1,n):
            if M[r][i].iszero(): continue
            f=M[r][i]*inv
            for cc in range(i,n): M[r][cc]=M[r][cc]-f*M[i][cc]
    return d

def polymul(P,Q):  # polys in X with coefficient lists (deg in Y implied)
    R=[ZERO]*(len(P)+len(Q)-1)
    for i,a in enumerate(P):
        if a.iszero(): continue
        for j,b in enumerate(Q): R[i+j]=R[i+j]+a*b
    return R
def sym(g,d):
    """Sym^d of 2x2 g acting on basis e_i = X^{d-i} Y^i via X->pX+rY, Y->qX+sY.
    Encode homogeneous poly by coeff list indexed by power of Y."""
    (p,q),(r,s)=g
    imX=[p,r]; imY=[q,s]
    M=[[ZERO]*(d+1) for _ in range(d+1)]
    powX=[[ONE]]; powY=[[ONE]]
    for k in range(d): powX.append(polymul(powX[-1],imX)); powY.append(polymul(powY[-1],imY))
    for i in range(d+1):
        col=polymul(powX[d-i],powY[i])
        for j in range(d+1): M[j][i]=col[j]
    return M

def inv2(g):
    (p,q),(r,s)=g; return [[s,-q],[-r,p]]
def m2(A,B): return mm(A,B)

def reduce(word):
    out=[]
    for l in word:
        if out and out[-1]==(l[0],-l[1]): out.pop()
        else: out.append(l)
    return out

def fox(word, gen, rep, n):
    """Fox derivative d word / d gen mapped by rep (dict letter->(mat,inv)). Returns n x n."""
    acc=[[ZERO]*n for _ in range(n)]; pref=ident(n)
    for (g,e) in word:
        M,Mi=rep[g]
        if g==gen:
            if e==1: acc=madd(acc,pref)
            else: acc=msub(acc,mm(pref,Mi))
        pref=mm(pref, M if e==1 else Mi)
    return acc, pref

def main(Nmax, u, sign):
    X=[[ONE,ONE],[ZERO,ONE]]; Y=[[ONE,ZERO],[u,ONE]]
    # check relation w x = y w, w = x^-1 y x y^-1
    Wm=m2(m2(m2(inv2(X),Y),X),inv2(Y))
    assert all((m2(Wm,X)[i][j]-m2(Y,Wm)[i][j]).iszero() for i in range(2) for j in range(2)), "relation fails"
    # word r = w x w^-1 y^-1 in x,y ; substitute y = x^-1 z
    xw=[('x',-1),('y',1),('x',1),('y',-1)]
    winv=[(g,-e) for (g,e) in reversed(xw)]
    r=xw+[('x',1)]+winv+[('y',-1)]
    sub=[]
    for g,e in r:
        if g=='y': sub+= [('x',-1),('z',1)] if e==1 else [('z',-1),('x',1)]
        else: sub.append((g,e))
    r2=reduce(sub)
    Z=m2(X,Y)
    res={}
    for N in range(2,Nmax+1,2):
        d=N-1
        sx=sym(X,d); sz=sym(Z,d)
        if sign<0:  # other spin lift: meridian x -> -x ; z = xy has abelianization 2 -> +
            sx=[[-e for e in row] for row in sx]
        rep={'x':(sx,sym(inv2(X),d) if sign>0 else [[-e for e in row] for row in sym(inv2(X),d)]),
             'z':(sz,sym(inv2(Z),d))}
        A,full=fox(r2,'x',rep,N)
        assert all((full[i][j]-(ONE if i==j else ZERO)).iszero() for i in range(N) for j in range(N))
        num=det(A); den=det(msub(sz,ident(N)))
        T=num/den
        absT=mpmath.sqrt(mpmath.mpf(T.norm().numerator)/mpmath.mpf(T.norm().denominator))
        res[N]=dict(a=str(T.a),b=str(T.b),abs=mpmath.nstr(absT,60),L=mpmath.nstr(-mpmath.log(absT),60))
        print(N, mpmath.nstr(-mpmath.log(absT),30), flush=True)
    return res, r2

if __name__=="__main__":
    Nmax=int(sys.argv[1]); which=sys.argv[2]; sign=int(sys.argv[3]); out=sys.argv[4]
    u={'w':OM,'-w':-OM,'w2':W(-1,-1),'-w2':W(1,1)}[which]
    try:
        res,r2=main(Nmax,u,sign)
    except AssertionError as e:
        print("FAIL",e); sys.exit(1)
    json.dump(dict(u=which,sign=sign,word=r2,data=res),open(out,'w'),indent=1)
