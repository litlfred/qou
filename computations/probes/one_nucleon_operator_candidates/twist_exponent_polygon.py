from fractions import Fraction as F
import itertools
NMAX=10
levels=[]
for N in range(NMAX+1):
    for l in range(N,-1,-2):
        for sg in (+1,-1):
            if l==0 and sg==-1: continue
            ls4 = 2*l if sg>0 else -2*(l+1)
            g = 2*l+2 if sg>0 else 2*l
            levels.append((N,l,sg,ls4,g))
def intr(N): return (N,N,+1)
sets=[]
for k,top in [(0,None),(1,None),(2,None)]:
    sets.append(lambda L,k=k: L[0]<=k)
for N in (3,4,5,6):
    sets.append(lambda L,N=N: L[0]<=N-1 or (L[0],L[1],L[2])==intr(N))
# inequalities: e(in) < e(out): (Nout-Nin) + D*(llout-llin) + C/4*(lsout-lsin) > 0
ineqs=set()
for S in sets:
    ins=[L for L in levels if S(L)]; outs=[L for L in levels if not S(L)]
    for a in ins:
        for b in outs:
            c0=b[0]-a[0]; cD=b[1]*(b[1]+1)-a[1]*(a[1]+1); cC=F(b[3]-a[3],4)
            ineqs.add((c0,cD,cC))
print(len(ineqs))
def ok(C,D): return all(c0+cD*D+cC*C>0 for c0,cD,cC in ineqs)
# check counts
for S in sets: print(sum(L[4] for L in levels if S(L)))
# corners: intersect pairs of lines
ineqs=list(ineqs)
pts=[]
for (a0,aD,aC),(b0,bD,bC) in itertools.combinations(ineqs,2):
    det=aD*bC-aC*bD
    if det==0: continue
    # aD D + aC C = -a0
    D=F(-a0*bC+b0*aC,1)/det; C=F(-aD*b0+bD*a0,1)/det
    if all(c0+cD*D+cC*C>=0 for c0,cD,cC in ineqs): pts.append((C,D))
pts=sorted(set(pts)); print("corners",[(str(c),str(d)) for c,d in pts])
import math
eps=math.log(1.1107) if False else None

ineqs=list(ineqs)
def okF(C,D): return all(c0+cD*D+cC*C>0 for c0,cD,cC in ineqs)
found=[]
for k in range(1,200):
    sols=[(a,b) for a in range(-k,k+1) for b in range(-k,k+1) if okF(F(2*b,k),F(a,k))]
    if sols: found.append((k,sols[:6])); 
    if len(found)>=6: break
print(found)
# minimal-size combos: also allow C from b*l.s with half-integer monodromy exponents (2b -> b)
