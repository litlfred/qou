import itertools, sys, sympy as sp, warnings; warnings.filterwarnings('ignore')
import snappy
from spherogram import Link
t=sp.Symbol('t'); t1,t2=sp.symbols('t1 t2')
def compose(p,q): return tuple(q[p[i]] for i in range(len(p)))
def inv(p):
    r=[0]*len(p)
    for i,x in enumerate(p): r[x]=i
    return tuple(r)
class Pres:
    def __init__(self,M):
        G=M.fundamental_group(); self.gens=G.generators(); self.rels=G.relators(); per=G.peripheral_curves()
        ab=lambda w:[sum((1 if ch.islower() else -1) for ch in w if ch.lower()==g) for g in self.gens]
        R=sp.Matrix([ab(r) for r in self.rels]); Mer=sp.Matrix([ab(p[0]) for p in per])
        N=sp.Matrix.hstack(*R.nullspace()); f=N*(Mer*N).inv()
        assert all(x.is_integer for x in f)
        self.h1={g: tuple(int(f[i,j]) for j in range(f.shape[1])) for i,g in enumerate(self.gens)}
def evalword(w,img,n):
    r=tuple(range(n))
    for ch in w:
        g=img[ch.lower()]; r=compose(r, g if ch.islower() else inv(g))
    return r
def homs(P,n,limit=None):
    G=list(itertools.permutations(range(n))); idn=tuple(range(n)); seen=set(); out=[]
    for imgs in itertools.product(G,repeat=len(P.gens)):
        img=dict(zip(P.gens,imgs))
        if not all(evalword(r,img,n)==idn for r in P.rels): continue
        if all(compose(x,y)==compose(y,x) for x in imgs for y in imgs): continue
        orb={0}; ch=True
        while ch:
            ch=False
            for x in imgs:
                for i in list(orb):
                    if x[i] not in orb: orb.add(x[i]); ch=True
        if len(orb)<n: continue
        key=min(tuple(compose(compose(inv(s),g),s) for g in imgs) for s in G)
        if key in seen: continue
        seen.add(key); out.append(img)
    return out
def std(p):
    n=len(p); Pm=sp.zeros(n,n)
    for i in range(n): Pm[p[i],i]=1
    B=sp.zeros(n,n-1)
    for i in range(n-1): B[i,i]=1; B[n-1,i]=-1
    return ((B.T*B).inv()*B.T*Pm*B).T
def span(p):
    p=sp.Poly(sp.expand(p),t); m=[e[0] for e in p.monoms()]; return max(m)-min(m)
def wada(P,img,phi):
    k=len(next(iter(img.values())))-1
    PH=lambda g: sum(a*b for a,b in zip(phi,P.h1[g]))
    cache={}
    def tw(ch):
        if ch not in cache:
            g=ch.lower(); M=t**PH(g)*std(img[g]); cache[ch]= M if ch.islower() else M.inv()
        return cache[ch]
    for r in P.rels:
        X=sp.eye(k)
        for ch in r: X=X*tw(ch)
        assert (X-sp.eye(k)).applyfunc(sp.simplify)==sp.zeros(k,k)
    def fox(w,x):
        res=sp.zeros(k,k); pref=sp.eye(k)
        for ch in w:
            if ch.islower():
                if ch==x: res+=pref
                pref=pref*tw(ch)
            else:
                pref=pref*tw(ch)
                if ch.lower()==x: res-=pref
        return res
    blocks=[[fox(r,x) for x in P.gens] for r in P.rels]
    for j,x in enumerate(P.gens):
        den=sp.expand((tw(x)-sp.eye(k)).det()*t**(10*k))
        if den==0: continue
        cols=[i for i in range(len(P.gens)) if i!=j]
        A=sp.Matrix(sp.BlockMatrix([[blocks[r][i] for i in cols] for r in range(len(P.rels))]))
        A=A.applyfunc(lambda e: sp.expand(e*t**40))
        num=sp.expand(A.det(method='berkowitz'))
        if num==0: return None
        return sp.Rational(span(num)-span(den),k)
    return 'nocol'
def run(name,M,ns,phis,quiet=False):
    P=Pres(M); best={ph:None for ph in phis}
    for n in ns:
        H=homs(P,n)
        for img in H:
            for ph in phis:
                v=wada(P,img,ph)
                if isinstance(v,sp.Rational) and (best[ph] is None or v>best[ph]): best[ph]=v
        print(name,'n',n,'#homs',len(H),'best lower bounds',{str(k):(str(v) if v is not None else None) for k,v in best.items()},flush=True)
    return P,best
if __name__=='__main__':
    PH=[(1,1),(1,-1),(1,0),(0,1)]
    which=sys.argv[1]; ns=[int(x) for x in sys.argv[2].split(',')]
    if which=='ctrl':
        run('T(2,4) braid',Link(braid_closure=[1,1,1,1]).exterior(),ns,PH)
        run('Whitehead L5a1',Link('L5a1').exterior(),ns,PH)
        run('L7n1',Link('L7n1').exterior(),ns,PH)
    else:
        P,b=run('L10n36',Link(braid_closure=[1,1,2,2,1,-3,-2,-2,-2,-3]).exterior(),ns,PH)
        print(P.gens,P.rels,P.h1)
