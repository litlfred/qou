"""Exact Temperley-Lieb diagram algebra TL_n over Q[q, 1/q] with loop value d = q + 1/q.

Letters (as in bond_word_cupcap_probe.py): S = sigma = q - e, I = sigma^-1 = 1/q - e,
A = sigma - h/2 = d/2 - e, E = e. Markov trace tau(D) = d^(loops(closure) - n). Pure Python,
no floats: coefficients are Laurent polynomials {exponent: Fraction}."""
from collections import defaultdict
from fractions import Fraction
# Laurent poly: dict exp->int
def padd(a,b,s=1):
    r=dict(a)
    for k,v in b.items():
        r[k]=r.get(k,0)+s*v
        if r[k]==0: del r[k]
    return r
def pmul(a,b):
    r=defaultdict(int)
    for i,x in a.items():
        for j,y in b.items(): r[i+j]+=x*y
    return {k:v for k,v in r.items() if v}
D={1:1,-1:1}
def dpow(k):
    r={0:1}
    for _ in range(k): r=pmul(r,D)
    return r
class TL:
    def __init__(s,n): s.n=n
    def ident(s):
        return tuple(list(range(s.n,2*s.n))+list(range(s.n)))  # top i <-> bottom n+i
    def egen(s,g):
        n=s.n; m=list(s.ident())
        a,b=g,g+1
        m[a]=b; m[b]=a; m[n+a]=n+b; m[n+b]=n+a
        return tuple(m)
    def compose(s,X,Y):
        """X above Y: X's bottom glued to Y's top. returns (diagram, loops)."""
        n=s.n
        # points: X top 0..n-1 ('T',i), middle ('M',i), Y bottom ('B',i)
        def nbrX(p):  # in X: p in 0..2n-1
            return X[p]
        def nbrY(p): return Y[p]
        res=[None]*(2*n); loops=0; seenmid=[False]*n
        def walk(start_side,start):
            # start at outer endpoint; return outer endpoint reached
            if start_side=='T':
                p=X[start]; side='X'
            else:
                p=Y[n+start]; side='Y'
            while True:
                if side=='X':
                    if p<n: return ('T',p)
                    i=p-n; seenmid[i]=True; p=Y[i]; side='Y'
                else:
                    if p>=n: return ('B',p-n)
                    i=p; seenmid[i]=True; p=X[n+i]; side='X'
        for i in range(n):
            for side,off in (('T',0),('B',n)):
                if res[off+i] is None:
                    sd,j=walk(side,i)
                    a=off+i; b=(0 if sd=='T' else n)+j
                    res[a]=b; res[b]=a
        # loops among middle
        for i in range(n):
            if not seenmid[i]:
                loops+=1; p=i; side='Y'
                # traverse: middle i -> via Y to middle -> via X ...
                cur=i
                while True:
                    seenmid[cur]=True
                    j=Y[cur]  # must be middle (<n)
                    seenmid[j]=True
                    k=X[n+j]-n
                    if k==i: break
                    cur=k
        return tuple(res),loops
    def closure_loops(s,X):
        n=s.n; seen=[False]*(2*n); c=0
        for st in range(2*n):
            if seen[st]: continue
            c+=1; p=st
            while not seen[p]:
                seen[p]=True; q2=X[p]; seen[q2]=True
                p=q2+n if q2<n else q2-n   # top i closes to bottom i
        return c
    def mul(s,A,B):
        r=defaultdict(dict)
        out={}
        for x,a in A.items():
            for y,b in B.items():
                z,l=s.compose(x,y)
                c=pmul(pmul(a,b),dpow(l))
                out[z]=padd(out.get(z,{}),c)
                if not out[z]: del out[z]
        return out
    def letter(s,kind,g):
        I=s.ident(); E=s.egen(g)
        if kind=="S": return {I:{1:1},E:{0:-1}}
        if kind=="I": return {I:{-1:1},E:{0:-1}}
        if kind=="E": return {E:{0:1}}
        if kind=="A": return {I:{1:Fraction(1,2),-1:Fraction(1,2)},E:{0:-1}}
        raise ValueError(kind)
    def word(s,w):
        acc={s.ident():{0:1}}
        for k,g in w: acc=s.mul(acc,s.letter(k,g))
        return acc
    def trace(s,A):
        """returns (numerator Laurent poly, denominator power): tau = num / d^n"""
        num={}
        for x,a in A.items(): num=padd(num,pmul(a,dpow(s.closure_loops(x))))
        return num

def partial_close(n, X, keep):
    """close every strand not in keep (Markov partial trace); return (diagram on len(keep) strands, loops)."""
    keep=list(keep); m=len(keep); pos={s:i for i,s in enumerate(keep)}
    closed=set(range(n))-set(keep)
    # outer endpoints: top s (s in keep) -> new top pos[s]; bottom s -> new bottom m+pos[s]
    def outer(p):
        s = p if p<n else p-n
        if s in pos: return pos[s] if p<n else m+pos[s]
        return None
    seen=set(); res=[None]*(2*m); loops=0
    def step(p):
        # from endpoint p follow the arc, then if landing on a closed strand's end, jump via closure
        r=X[p]; seen.add(p); seen.add(r)
        if outer(r) is not None: return r, True
        s = r if r<n else r-n
        nxt = s+n if r<n else s   # top s closes to bottom s
        return nxt, False
    for s in keep:
        for p in (s, s+n):
            if p in seen: continue
            cur=p
            while True:
                r,done=step(cur)
                if done: break
                cur=r
            a,b=outer(p),outer(r); res[a]=b; res[b]=a
    for p in range(2*n):
        if p in seen: continue
        # remaining arcs form closed loops through closed strands
        loops+=1; cur=p
        while cur not in seen:
            r,_=step(cur); cur=r
    return tuple(res),loops
