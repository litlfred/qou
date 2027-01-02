# exact: colour factor and isospin-spin factor of exchange words on two nucleons, as functions of x = q^2.
# Input of QOU/Nuclear/ColourSeparatesPairs.lean. Isospin crosses by the word, spin by the mirror word. About 20 s.
# 1. 256 words with two crossings and 16 words s3 s2 s4 s3 with signs are sorted into kinds by their exact values at q = 111/100 (names of strands from 0 in the code).
# 2. each kind is interpolated from exact values at 46 values of q; more points than the degree needs, and the fit must be exact.
# 3. every word is compared with the formulas of its kind at q = 27/20, a value that was not used.
import os, sys, itertools, collections, random
H=os.path.dirname(os.path.abspath(__file__)); sys.path[:0]=[H,os.path.join(H,'..','q_ilp_exchange')]
from flint import fmpq, fmpq_mat, fmpq_poly
from inserted_crossings import Rep, words, ctype, perm
from isospin_values import idem, tr
def app(q,i,e,v):  # crossing i on vector of length 64
    h=q-1/q; out=[fmpq(0)]*64; s=5-i; b1=1<<s; b0=1<<(s-1)  # strand i bit = 5-i
    for k,x in enumerate(v):
        if x==0: continue
        a=(k>>s)&1; b=(k>>(s-1))&1
        if a==b: out[k]+= x*(q if e>0 else 1/q)
        else:
            out[k^b1^b0]+=x
            if a==1: 
                if e>0: out[k]+=x*h
            elif e<0: out[k]-=x*h
    return out
def setup(q):
    # coproduct: E = sum a^i E b^(n-1-i); choose by test
    def tot(q,n,tr,mode):
        K={0:q,1:1/q}; 
        def f(v):
            out=[fmpq(0)]*(1<<n)
            for k,x in enumerate(v):
                if x==0: continue
                for i in range(n):
                    bit=(k>>(n-1-i))&1
                    if bit!=(0 if tr else 1): continue
                    c=fmpq(1)
                    for j in range(n):
                        if (mode<2 and j<i) or (mode>=2 and j>i):
                            t=K[(k>>(n-1-j))&1]; c*= t if mode%2==0 else 1/t
                    out[k^(1<<(n-1-i))]+=c*x
            return out
        return f
    import random
    for mode in range(4):
        E=tot(q,6,False,mode); v=[fmpq(random.randint(-9,9)) for _ in range(64)]
        if all(app(q,i,1,E(v))==E(app(q,i,1,v)) for i in range(5)): break
    else: raise SystemExit('no')
    E3=tot(q,3,False,mode); F3=tot(q,3,True,mode); return E,E3,F3
def states(q):
    E,E3,F3=setup(q); up=[1,2,4]
    c=[E3([fmpq(int(k==u)) for k in range(8)])[0] for u in up]
    U=[]
    for v in ((c[1],-c[0],0),(0,c[2],-c[1])):
        x=[fmpq(0)]*8
        for u,y in zip(up,v): x[u]=fmpq(y)
        U.append(x)
    dot=lambda a,b: sum((x*y for x,y in zip(a,b)),fmpq(0))
    kr=lambda a,b:[x*y for x in a for y in b]
    g=fmpq_mat(2,2,[dot(a,b) for a in U for b in U]).inv()
    D=[F3(u) for u in U]; out={}
    for J in (1,0):
        B=[]
        for i in range(2):
            for j in range(2):
                if J: v=kr(U[i],U[j])
                else:
                    x=kr(U[i],D[j]); y=kr(D[i],U[j]); a,b=E(x),E(y); t=-dot(a,b)/dot(b,b); v=[m+t*n for m,n in zip(x,y)]; assert all(z==0 for z in E(v))
                B.append(v)
        out[J]=B
    G=fmpq_mat(4,4,[g[i,k]*g[j,l] for i in range(2) for j in range(2) for k in range(2) for l in range(2)])
    return dot,G,out
def comp(q,w,J,st):
    dot,G,B=st; R=[]
    for b in B[J]:
        for i,e in reversed(w): b=app(q,i,e,b)
        R.append([dot(a,b) for a in B[J]])
    return fmpq_mat(4,4,[R[j][i] for i in range(4) for j in range(4)])
def mean(q,w,S,I,st):
    G=st[1]; mw=[(i,-e) for i,e in w]
    A=comp(q,w,I,st); C=comp(q,mw,S,st); A0=comp(q,[],I,st); C0=comp(q,[],S,st)
    t=lambda A,C: sum(((G*A*G*C.transpose())[i,i] for i in range(4)),fmpq(0))
    return t(A,C)/t(A0,C0)
def rat(us,vs):
    # Newton interpolation + euclid (Cauchy)
    n=len(us); x=fmpq_poly([0,1]); M=fmpq_poly([1]); I=fmpq_poly([0])
    for u,v in zip(us,vs):
        c=(v-I(u))/M(u); I+=M*fmpq_poly([c]); M*=(x-fmpq_poly([u]))
    a,b=M,I; s,t=fmpq_poly([0]),fmpq_poly([1]); best=None
    while b!=0:
        d=b.degree()+t.degree()
        if best is None or d<best[0]: best=(d,b,t)
        k=a//b; a,b=b,a-k*b; s,t=t,s-k*t
    d,nu,de=best
    assert d<n-4,('no fit',d)
    l=de.leading_coefficient(); return nu/fmpq_poly([l]),de/fmpq_poly([l])

def setq(q):
    R=Rep(q); return R,idem(R,(2,2,2),0,1)[1]*idem(R,(2,2,2),3,4)[1],states(q)
def values(q,D,p):
    R,P,st=D; M=P; w=list(sum(p,()))
    for s in p: M=M*R.seg((2,2,2),s)
    return tr(M),mean(q,w,1,0,st),mean(q,w,0,1,st)
def show(p):
    c,f=p.numer().factor(); return f'({c}/{p.denom()})'+''.join(f'({g})^{e}' for g,e in f)
if __name__=="__main__":
    Q=[fmpq(k+12,10) for k in range(46)]; DD=[setq(q) for q in Q]; q0=fmpq(111,100); D0=setq(q0); q1=fmpq(27,20); D1=setq(q1)
    two=[p for p in words(2) if ctype(perm(sum(p,())))==(2,2)]
    four=[(tuple(zip((2,1,3,2),t)),) for t in itertools.product((1,-1),repeat=4)]
    for nm,W in (('two',two),('four',four)):
        K=collections.OrderedDict()
        for p in W: K.setdefault((sum(e for s in p for _,e in s),)+values(q0,D0,p),[]).append(p)
        print(nm,len(W),'words',len(K),'kinds')
        for i,(k,ps) in enumerate(K.items()):
            v=[values(q,D,ps[0]) for q,D in zip(Q,DD)]; f=[rat([q*q for q in Q],[z[j] for z in v]) for j in range(3)]
            x=q1*q1
            assert all(values(q1,D1,p)==tuple(a(x)/b(x) for a,b in f) for p in ps)
            print(f'kind {i} writhe {k[0]} words {len(ps)}'); [print('  ',n,show(a),'/',show(b)) for n,(a,b) in zip(('colour','deuteron kind','two neutrons'),f)]
