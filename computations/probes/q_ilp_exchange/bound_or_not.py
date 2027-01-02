# Bound or not, for two cores with up to two inserted crossings of different nucleons (any place for the second).
# A closed braid that splits into separate pieces has det(1 - Burau) = 0. The reduced Burau matrix of w at t = q^-2 is
# q^(-writhe) times the (5,1) block. So a determinant that is not 0 proves that the closed braid does not split.
# Then (loops of three on the coarser grid 104, 108, ...): for which q do all rows stay nonnegative. Exact rationals.
import itertools,collections,os,sys
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from inserted_crossings import A,B,Rep,ctype,perm,words
from flint import fmpq,fmpq_mat
def second():
    for ra,rb,x,y,i,s,t in itertools.product(range(2),range(2),range(7),range(7),range(5),(1,-1),(1,-1)):
        AA=(A*2)[ra:ra+6]; BB=(B*2)[rb:rb+6]
        p=(((2,s),),tuple(AA[:x]),tuple(BB[:y]),((i,t),),tuple(AA[x:]),tuple(BB[y:])); h=[0,0,0,1,1,1]
        for j,_ in sum(p[:3],()): h[j],h[j+1]=h[j+1],h[j]
        if h[i]!=h[i+1]: yield p
W=list(words(0))+list(words(1))+list(second()); q=fmpq(111,100); R=Rep(q); cl=collections.defaultdict(list); split=collections.Counter()
for p in W:
    w=sum(p,()); s=sum(e for _,e in w); k=(len(w)-12,ctype(perm(w)),s)
    M=R.seg((5,1),()) 
    for a in p: M=M*R.seg((5,1),a)
    d=(R.seg((5,1),())-q**(-s)*M).det(); split[k,'det 0' if d==0 else 'does not split']+=1
    cl[k].append(p)
for k in sorted(split,key=str): print(k,split[k])
grid=[fmpq(a,100) for a in range(102,154,2)]; n={k:[] for k in cl}
for r in grid:
    R=Rep(r)
    for k in cl:
        if k[1]!=(3,) or round(100*int(r.p)/int(r.q))%4==0: n[k].append(sum(min(R.chars(p))>=0 for p in cl[k]))
print('q*100',[int(100*int(r.p)/int(r.q)+.5) for r in grid])
for k in n: print(k,'of',len(cl[k]),'pass',n[k])
# The words with determinant 0 and two swaps. Delete one of the two strands that do not move, by turns: if both remaining
# links (each holds both moved components) have determinant not 0, neither splits, so the whole closed braid does not split.
from inserted_crossings import gens,inv
G=gens((4,1),q); L={(i,1):g for i,g in enumerate(G)}; L.update({(i,-1):inv(g,q) for i,g in enumerate(G)})
I=fmpq_mat(4,4,[int(i==j) for i in range(4) for j in range(4)])
def delete(w,p):
    o=[]
    for i,e in w:
        if p==i: p=i+1
        elif p==i+1: p=i
        else: o.append((i-(i>p),e))
    return o
def det5(w):
    M=I
    for a in w: M=M*L[a]
    return (I-q**(-sum(e for _,e in w))*M).det()
res=collections.Counter()
for k in cl:
    if k[1]==(2,2) and k[2]==0 or k==(2,(),0):
        for p in cl[k]:
            w=sum(p,()); pm=perm(w); fx=[i for i in range(6) if pm[i]==i]
            res[k,tuple(det5(delete(w,f))!=0 for f in fx)]+=1
for a in res: print(a,res[a])
