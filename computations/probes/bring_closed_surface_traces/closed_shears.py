"""Exact shears of Bring's closed surface on the triangulation with vertices at the 24 pentagon centres.
Sides of the {4,5} quads: shear X = zeta (primitive 5th root of 1); one diagonal per quad: shear 1.
Checks: combinatorics, trivial holonomy at all 24 vertices, traces of closed words in Z[phi] at level sqrt5,
the flip of all 30 diagonals, rank of the exchange matrix. Integers in Z[zeta5] throughout, no floats."""
import itertools
from collections import Counter
def red(r5): return tuple(r5[i]-r5[4] for i in range(4))
def zm(a,b):
    r=[0]*5
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b): r[(i+j)%5]+=x*y
    return red(r)
def za(a,b): return tuple(x+y for x,y in zip(a,b))
def gal(a,k):
    r=[0]*5
    for i,x in enumerate(a): r[i*k%5]+=x
    return red(r)
O,U,mU=(0,)*4,(1,0,0,0),(-1,0,0,0); Zt=(0,1,0,0); pw=[U]
for _ in range(4): pw.append(zm(pw[-1],Zt))
def mm(A,B): return (za(zm(A[0],B[0]),zm(A[1],B[2])),za(zm(A[0],B[1]),zm(A[1],B[3])),za(zm(A[2],B[0]),zm(A[3],B[2])),za(zm(A[2],B[1]),zm(A[3],B[3])))
Id=(U,O,O,U); Rot=(U,U,mU,O); cross=lambda X:(O,X,mU,O)   # det Rot = 1, det cross(X) = X
S5=list(itertools.permutations(range(5))); e=tuple(range(5))
mul=lambda a,b: tuple(a[i] for i in b)
def order(a):
    n,x=1,a
    while x!=e: x=mul(x,a); n+=1
    return n
sgn=lambda a:(-1)**sum(a[i]>a[j] for i in range(5) for j in range(i+1,5))
def span(*gs):
    G={e}; F=[e]
    while F:
        F=[y for y in {mul(x,s) for x in F for s in gs} if y not in G]; G|=set(F)
    return G
def coset(g,h,n):
    out=[g]
    for _ in range(n-1): out.append(mul(out[-1],h))
    return out
r=(1,2,3,4,0); v=next(x for x in S5 if order(x)==4 and order(mul(r,x))==2 and len(span(r,x))==120)
t=mul(r,v); f=mul(t,r); opp=lambda g: mul(g,t)
V={g:min(coset(g,r,5)) for g in S5}
print('V, E, F of {4,5}:',len(set(V.values())),len(S5)//2,len({min(coset(g,f,4)) for g in S5}))
half={V[a] for a in S5 if sgn(a)==1}; R=lambda g: V[g] in half
print('the 24 centres split',len(half),'+',24-len(half),'under A5; every side joins the two halves:',all(R(g)!=R(opp(g)) for g in S5))
tri={}
for g in S5:
    q=coset(g,f,4)
    if g!=min(q): continue
    if not R(q[0]): q=q[1:]+q[:1]
    a,b,c,d=q; assert R(a) and R(c)
    for T in ((('s',a),('s',b),('d',a)),(('s',c),('s',d),('d',c))):
        for i,k in enumerate(T): tri[k]=(T,i)
pair={k:(('s',opp(k[1])) if k[0]=='s' else ('d',mul(k[1],mul(f,f)))) for k in tri}
assert all(pair[pair[k]]==k and pair[k] in tri for k in tri)
nx=lambda k: tri[k][0][(tri[k][1]+1)%3]
print('triangles',len(tri)//3,'edges',len(tri)//2,'chi',24-len(tri)//2+len(tri)//3)
A5=[a for a in S5 if sgn(a)==1]; act=lambda a,k:(k[0],mul(a,k[1]))
print('A5 permutes the triangles:',all(act(a,k) in tri and pair[act(a,k)]==act(a,pair[k]) and act(a,nx(k))==nx(act(a,k)) for a in A5 for k in tri))
print('an odd element moves every diagonal to the other one:',all(act(a,k) not in tri for a in S5 if sgn(a)==-1 for k in tri if k[0]=='d'))
def punctures(Xs):
    res=Counter()
    for k in tri:
        A,s,n=Id,k,0
        while True:
            A=mm(mm(A,cross(Xs if s[0]=='s' else U)),Rot); s=nx(pair[s]); n+=1
            if s==k: break
        res[(n,A[1]==O==A[2] and A[0]==A[3])]+=1
    return dict(res)
for nm,X in (('zeta',Zt),('zeta^2',pw[2]),('1 (control)',U)): print('side shear',nm,': (triangles at the vertex, holonomy scalar):',punctures(X))
# traces of closed dual walks: (tr^2, exponent of det)
def words(depth,cap=0):
    base=next(k for k in tri if k[0]=='d'); layer={(base,Id,0):1}; out=set()
    for n in range(depth):
        new={}
        for (s,A,d) in layer:
            side=s[0]=='s'; B0=mm(A,cross(Zt if side else U)); s0=pair[s]; d2=(d+side)%5
            for turn in (1,2):
                B0=mm(B0,Rot); s0=nx(s0); new[(s0,B0,d2)]=1
                if s0==base:
                    tr=za(B0[0],B0[3]); out.add(zm(zm(tr,tr),pw[-d2%5]))
        layer=new
    return out
phi=tuple(-x for x in za(pw[2],pw[3])); sq={}
for c in range(-60,61):
    for b in range(0,61):
        y=za((c,0,0,0),tuple(b*x for x in phi)); sq[zm(y,y)]=(c,b)
W=words(15); T=sorted(sq[x] for x in W if x in sq)
print('distinct tr^2:',len(W),'all squares in Z[phi]:',len(T)==len(W)); print('traces c + b phi (up to sign):',T)
print('trace = +-2 mod sqrt5 (phi = 3 there):',all((c+3*b)%5 in (2,3) for c,b in T))
# exchange matrix
edge={};
for k in tri: edge.setdefault(min(k,pair[k]),len(edge))
E=lambda k: edge[min(k,pair[k])]; n=len(edge); M=[[0]*n for _ in range(n)]
for k in tri:
    a,b=E(k),E(nx(k)); M[a][b]+=1; M[b][a]-=1
p=1000003; A=[[x%p for x in row] for row in M]; rk=0
for c in range(n):
    q=next((i for i in range(rk,n) if A[i][c]),None)
    if q is None: continue
    A[rk],A[q]=A[q],A[rk]; iv=pow(A[rk][c],-1,p); A[rk]=[x*iv%p for x in A[rk]]
    for i in range(n):
        if i!=rk and A[i][c]: m=A[i][c]; A[i]=[(x-m*y)%p for x,y in zip(A[i],A[rk])]
    rk+=1
print('exchange matrix: size',n,'rank >=',rk,'= 90 - 24; rank/2 =',rk//2,'= 3g - 3 + n')
nb=Counter()
for k in tri:
    if k[0]=='d': nb[E(nx(k))]+=1; nb[E(nx(nx(k)))]-=1
print('flip at shear 1: each side meets one factor (1+1) and one 1/(1+1):',all(nb[i]==0 for k,i in edge.items() if k[0]=='s'))
