import itertools
from fractions import Fraction as Fr
from collections import Counter
h=Fr(1,2)
def mul(a,b):
    a0,a1,a2,a3=a;b0,b1,b2,b3=b
    return (a0*b0-a1*b1-a2*b2-a3*b3,a0*b1+a1*b0+a2*b3-a3*b2,a0*b2-a1*b3+a2*b0+a3*b1,a0*b3+a1*b2-a2*b1+a3*b0)
H=[tuple(Fr(s) if i==j else Fr(0) for j in range(4)) for i in range(4) for s in(1,-1)]+[tuple(h*s for s in t) for t in itertools.product((1,-1),repeat=4)]
print('Hurwitz units',len(H),'traces',Counter(str(2*x[0]) for x in H))
dot=lambda a,b:sum(x*y for x,y in zip(a,b))
S=[x for x in H if dot(x,(1,1,0,0))==0]
print('units perp to 1+i',len(S),'inner products from one',sorted(Counter(str(dot(S[0],y)) for y in S).items()))
# FCC contact graph: each has 4 neighbours inside shell at 60deg, 2T+2O pattern = cuboctahedron
print('each shell point touches',{sum(dot(x,y)==h for y in S) for x in S},'others; antipodal',all(tuple(-c for c in x) in S for x in S))
# same integral span = FCC: Gram rank 3 lattice det
import sympy as sp
b=[S[0]]
for x in S:
    if sp.Matrix(b+[x]).rank()>len(b): b.append(x)
best=min(abs(sp.Matrix(3,3,lambda i,j:2*dot(t[i],t[j])).det()) for t in itertools.combinations(S,3) if sp.Matrix(t).rank()==3)
print('min det (A3 with roots norm2 has 4):',best)
print('square plane inside:',[x for x in S if x[0]==0]); 
w=S[0];hexa=[(x,y) for x in S for y in S if dot(x,y)==h]; x,y=hexa[0];print('hexagonal plane: x,y,y-x in shell',tuple(p-q for p,q in zip(y,x)) in S)
# icosians as pairs a+b*sqrt5 -> use sympy-free: represent a+b phi
class G(tuple):
    def __new__(c,a,b=0): return tuple.__new__(c,(Fr(a),Fr(b)))
    def __add__(s,o): return G(s[0]+o[0],s[1]+o[1])
    def __sub__(s,o): return G(s[0]-o[0],s[1]-o[1])
    def __mul__(s,o): return G(s[0]*o[0]+s[1]*o[1],s[0]*o[1]+s[1]*o[0]+s[1]*o[1])
    def __neg__(s): return G(-s[0],-s[1])
def perm_even(p): return sum(p[i]>p[j] for i in range(4) for j in range(i))%2==0
base=[G(0),G(h),G(0,h),G(-h,h)] # 0,1/2,phi/2,(phi-1)/2
I=set(tuple(G(c) for c in x) for x in H)
for p in itertools.permutations(range(4)):
    if perm_even(p):
        for s in itertools.product((1,-1),repeat=3):
            v=[base[0],base[1]*G(s[0]),base[2]*G(s[1]),base[3]*G(s[2])]; I.add(tuple(v[p[i]] for i in range(4)))
I=list(I);print('icosians',len(I),'closed',all(mul(a,b) in set(I) for a in I[:20] for b in I))
print('traces a+b*phi',Counter((str(2*x[0][0]),str(2*x[0][1])) for x in I))
HH=[tuple(G(c) for c in x) for x in H]; seen={};cos=[]
for x in I:
    if x not in seen:
        c=[mul(x,y) for y in HH];
        for z in c: seen[z]=len(cos)
        cos.append(c)
print('left cosets of the 24 Hurwitz units',len(cos))
perms=set(tuple(seen[mul(g,c[0])] for c in cos) for g in I)
print('permutations of cosets by left mult',len(perms),'all even',all(sum(p[i]>p[j] for j in range(5) for i in range(j))%2==0 for p in perms))
gd=lambda a,b:sum((x*y for x,y in zip(a,b)),G(0))
nn=[x for x in I if x[0]==G(0,h)];print('nearest neighbours of 1',len(nn),'colours',Counter(seen[x] for x in nn),'colour of 1',seen[tuple(G(c) for c in H[0])])
