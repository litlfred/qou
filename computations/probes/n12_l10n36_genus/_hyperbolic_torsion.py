"""Exact hyperbolic torsion over Q(i): Gaussian-rational Laurent polynomials, no floats after rounding."""
import sys, itertools, warnings; warnings.filterwarnings('ignore')
import snappy
from fractions import Fraction as F
from spherogram import Link
class G:
    __slots__=('a','b')
    def __init__(s,a,b=0): s.a=F(a); s.b=F(b)
    def __add__(s,o): return G(s.a+o.a,s.b+o.b)
    def __sub__(s,o): return G(s.a-o.a,s.b-o.b)
    def __mul__(s,o): return G(s.a*o.a-s.b*o.b,s.a*o.b+s.b*o.a)
    def __neg__(s): return G(-s.a,-s.b)
    def inv(s): n=s.a*s.a+s.b*s.b; return G(s.a/n,-s.b/n)
    def __eq__(s,o): return s.a==o.a and s.b==o.b
    def nz(s): return s.a!=0 or s.b!=0
    def __repr__(s): return f"({s.a}{'+' if s.b>=0 else ''}{s.b}i)"
ZERO=G(0); ONE=G(1)
def rnd(z,den=60):
    c=complex(z); return G(F(c.real).limit_denominator(den),F(c.imag).limit_denominator(den))
def m2mul(A,B): return [[A[0][0]*B[0][0]+A[0][1]*B[1][0],A[0][0]*B[0][1]+A[0][1]*B[1][1]],[A[1][0]*B[0][0]+A[1][1]*B[1][0],A[1][0]*B[0][1]+A[1][1]*B[1][1]]]
def m2inv(A): return [[A[1][1],-A[0][1]],[-A[1][0],A[0][0]]]   # det 1
def m2det(A): return A[0][0]*A[1][1]-A[0][1]*A[1][0]
# Laurent polys: dict exp->G
def padd(x,y):
    r=dict(x)
    for e,c in y.items(): r[e]=r.get(e,ZERO)+c
    return {e:c for e,c in r.items() if c.nz()}
def pmul(x,y):
    r={}
    for e1,c1 in x.items():
        for e2,c2 in y.items(): r[e1+e2]=r.get(e1+e2,ZERO)+c1*c2
    return {e:c for e,c in r.items() if c.nz()}
def pneg(x): return {e:-c for e,c in x.items()}
def det(M):
    n=len(M)
    if n==1: return M[0][0]
    tot={}
    for j in range(n):
        if not M[0][j]: continue
        term=pmul(M[0][j],det([row[:j]+row[j+1:] for row in M[1:]]))
        tot=padd(tot, term if j%2==0 else pneg(term))
    return tot
def span(x): return max(x)-min(x)
def exact_rep(M):
    Gp=M.fundamental_group(); gens=Gp.generators(); rels=Gp.relators(); per=Gp.peripheral_curves()
    num={g:Gp.SL2C(g) for g in gens}
    s2=next(num[g][1,0] for g in gens if abs(complex(num[g][1,0]))>1e-6)
    ex={g:[[rnd(num[g][0,0]),rnd(num[g][0,1]*s2)],[rnd(num[g][1,0]/s2),rnd(num[g][1,1])]] for g in gens}
    for g in gens: assert m2det(ex[g])==ONE
    sign={}
    for r in rels:
        X=[[ONE,ZERO],[ZERO,ONE]]
        for ch in r: X=m2mul(X, ex[ch] if ch.islower() else m2inv(ex[ch.lower()]))
        if X==[[ONE,ZERO],[ZERO,ONE]]: sign[r]=1
        elif X==[[-ONE,ZERO],[ZERO,-ONE]]: sign[r]=-1
        else: raise AssertionError(('relator fails exactly',r,X))
    # abelianisation -> meridian coordinates
    import sympy as sp
    ab=lambda w:[sum((1 if ch.islower() else -1) for ch in w if ch.lower()==g) for g in gens]
    R=sp.Matrix([ab(r) for r in rels]); Mer=sp.Matrix([ab(p[0]) for p in per])
    N=sp.Matrix.hstack(*R.nullspace()); f=N*(Mer*N).inv()
    assert all(x.is_integer for x in f)
    h1={g: tuple(int(f[i,j]) for j in range(f.shape[1])) for i,g in enumerate(gens)}
    eps={g:1 for g in gens}
    if any(v==-1 for v in sign.values()):
        for ch in itertools.product([1,-1],repeat=len(gens)):
            e=dict(zip(gens,ch))
            if all((lambda r: __import__('math').prod(e[c.lower()] for c in r))(r)==sign[r] for r in rels): eps=e; break
        else: raise AssertionError('no SL2 lift by sign character')
    return gens,rels,ex,sign,h1,eps
def torsion(gens,rels,ex,h1,eps,phi):
    PH=lambda g: sum(a*b for a,b in zip(phi,h1[g]))
    def tw(ch):
        g=ch.lower(); e=PH(g); s=G(eps[g])
        A=ex[g] if ch.islower() else m2inv(ex[g])
        if not ch.islower(): e=-e
        return [[{e:A[i][j]*s} if A[i][j].nz() else {} for j in range(2)] for i in range(2)]
    def mm(X,Y): return [[padd(pmul(X[i][0],Y[0][j]),pmul(X[i][1],Y[1][j])) for j in range(2)] for i in range(2)]
    def ma(X,Y,sg=1): return [[padd(X[i][j], Y[i][j] if sg==1 else pneg(Y[i][j])) for j in range(2)] for i in range(2)]
    Id=[[{0:ONE},{}],[{},{0:ONE}]]; Z=[[{},{}],[{},{}]]
    for r in rels:
        X=Id
        for ch in r: X=mm(X,tw(ch))
        assert X==Id, 'not a rep'
    def fox(w,x):
        res=Z; pref=Id
        for ch in w:
            if ch.islower():
                if ch==x: res=ma(res,pref)
                pref=mm(pref,tw(ch))
            else:
                pref=mm(pref,tw(ch))
                if ch.lower()==x: res=ma(res,pref,-1)
        return res
    blocks=[[fox(r,x) for x in gens] for r in rels]
    for j,x in enumerate(gens):
        D=ma(tw(x),Id,-1); den=det(D)
        if not den: continue
        cols=[i for i in range(len(gens)) if i!=j]
        rows=[[blocks[r][i][a][b] for i in cols for b in range(2)] for r in range(len(rels)) for a in range(2)]
        num=det(rows)
        if not num: return {'zero':True}
        return {'deg':span(num)-span(den),'bound':F(span(num)-span(den),2),
                'num':{e:repr(c) for e,c in sorted(num.items())},'den':{e:repr(c) for e,c in sorted(den.items())},'col':x}
    return {'nocol':True}
def run(name,L,phis):
    gens,rels,ex,sign,h1,eps=exact_rep(L.exterior())
    res={'gens':gens,'rels':rels,'h1':{g:list(v) for g,v in h1.items()},'relator_signs':sign,'lift_eps':eps,
         'holonomy_ZI':{g:repr(ex[g]) for g in gens},'torsion':{}}
    for ph in phis:
        tr=torsion(gens,rels,ex,h1,eps,ph); res['torsion'][str(ph)]=tr
        print(name,ph,{k:v for k,v in tr.items() if k in ('deg','bound','zero','nocol')},flush=True)
    return res
if __name__=='__main__':
    PH=[(1,1),(1,-1),(1,0),(0,1)]
    run('Whitehead',Link('L5a1'),PH)
    run('L10n36',Link(braid_closure=[1,1,2,2,1,-3,-2,-2,-2,-3]),PH)
