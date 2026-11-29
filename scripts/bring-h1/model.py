from itertools import permutations
from fractions import Fraction as Fr
P = [tuple(p) for p in permutations(range(5))]
def mul(g,h): return tuple(g[h[i]] for i in range(5))   # (g*h)(i)=g(h(i))
def inv(g):
    r=[0]*5
    for i,x in enumerate(g): r[x]=i
    return tuple(r)
def swap(a,b):
    t=list(range(5)); t[a]=b; t[b]=a; return tuple(t)
S = mul(mul(swap(1,2),swap(2,3)),swap(3,4))
A = swap(0,1)
F = mul(A,S)
I = tuple(range(5))
def code(g):
    a=[sum(1 for j in range(k+1,5) if g[j]<g[k]) for k in range(4)]
    return a[0]*24+a[1]*6+a[2]*2+a[3]
assert sorted(code(g) for g in P)==list(range(120))
D = sorted(P,key=code)  # D[i] = dec i
idx = {g:code(g) for g in P}
def orbit(g,x):
    o=[g]; h=mul(g,x)
    while h!=g: o.append(h); h=mul(h,x)
    return o
def classes(x):
    seen={}; cl=[]
    for g in D:
        if g not in seen:
            o=orbit(g,x)
            for h in o: seen[h]=len(cl)
            cl.append(o)
    return seen,cl
vtx,V = classes(S); edg,E = classes(A); fac,Fc = classes(F)
print(len(V),len(E),len(Fc), S, A, F)
