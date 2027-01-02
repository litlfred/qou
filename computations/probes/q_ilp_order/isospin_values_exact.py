# q = 1: exact values of two nucleons (colour singlets, isospin 1/2 each), total isospin 0 and 1, for no swap, one, two
from fractions import Fraction as F
import itertools
def cyc(p):
    s=set();n=0
    for i in range(len(p)):
        if i in s: continue
        n+=1
        while i not in s: s.add(i); i=p[i]
    return n
mul=lambda a,b: tuple(a[i] for i in b)
def sg(p): return (-1)**(len(p)-cyc(p))
S3=list(itertools.permutations(range(3)))
def emb(a,b): return a+tuple(3+i for i in b)
# isospin chi_(21) projector on S3xS3: (2/6)^2 sum chi chi g ; total isospin via two-row characters
def chi2(p): return {3:2,2:0,1:-1}[cyc(p)]
def tworow(p):
    n=6; P=[1]
    s=set(); cs=[]
    for i in range(n):
        if i in s: continue
        c=0
        while i not in s: s.add(i); i=p[i]; c+=1
        cs.append(c)
    for c in cs:
        Q=P+[0]*c
        for i,a in enumerate(P): Q[i+c]+=a
        P=Q
    return [P[k]-(P[k-1] if k else 0) for k in range(4)]
def colour222(p): # chi_(222)=sgn*chi_(33)
    return sg(p)*tworow(p)[3]
for nm,x in (('apart',(0,1,2,3,4,5)),('one swap',(3,1,2,0,4,5)),('two swaps',(3,4,2,0,1,5))):
    col=F(0); I0=F(0); I1=F(0)
    for a in S3:
        for b in S3:
            g=mul(x,emb(a,b))
            col+=F(sg(a)*sg(b),36)*colour222(g)
            w=F(chi2(a)*chi2(b)*4,36); t=tworow(g); I0+=w*t[3]; I1+=w*t[2]
    print(nm,'colour',col,'I0',I0,'I1',I1,'products',col*I0,col*I1)
