import sympy as sp
from itertools import product
q=sp.symbols('q',positive=True)
def content(p): return sum(j-i for i,r in enumerate(p) for j in range(r))
def partitions(n,maxp=None):
    if maxp is None: maxp=n
    if n==0: yield (); return
    for k in range(min(n,maxp),0,-1):
        for r in partitions(n-k,k): yield (k,)+r
def lr(lam,mu,nu):
    # number of LR tableaux of shape lam/mu with content nu
    if sum(lam)!=sum(mu)+sum(nu) or len(mu)>len(lam): return 0
    mu=list(mu)+[0]*(len(lam)-len(mu))
    if any(mu[i]>lam[i] for i in range(len(lam))): return 0
    cells=[(i,j) for i in range(len(lam)) for j in range(mu[i],lam[i])]
    # reading order: rows top to bottom, right to left
    order=sorted(cells,key=lambda c:(c[0],-c[1]))
    cnt=0
    L=len(nu)
    def rec(idx,T,counts):
        nonlocal cnt
        if idx==len(order):
            if tuple(counts)==tuple(nu): cnt+=1
            return
        i,j=order[idx]
        for v in range(1,L+1):
            if counts[v-1]+1>nu[v-1]: continue
            if v>1 and counts[v-1]+1>counts[v-2]: continue  # lattice word
            # row weakly increasing left->right: right neighbour already placed (reading right to left) must be >= v
            if (i,j+1) in T and T[(i,j+1)]<v: continue
            # column strictly increasing downward: cell above must be < v
            if (i-1,j) in T and T[(i-1,j)]>=v: continue
            T[(i,j)]=v;counts[v-1]+=1
            rec(idx+1,T,counts)
            counts[v-1]-=1;del T[(i,j)]
    rec(0,{},[0]*L)
    return cnt
def channels(m,k):
    out=[]
    for mu in partitions(m):
        for nu in partitions(k):
            for lam in partitions(m+k):
                c=lr(lam,mu,nu)
                if c:
                    e=2*(content(lam)-content(mu)-content(nu))
                    out.append((mu,nu,lam,c,e))
    return out
parts={'quark/antiquark/neutrino (unknot strand)':1,'W (sigma0^4)':2,'electron/positron (B3 word)':3,'photon (H3 element)':3,'proton/neutron (Borromean B3)':3}
names=list(parts)
print('strand counts',parts)
for a,b in [(x,y) for i,x in enumerate(names) for y in names[i:]]:
    m,k=parts[a],parts[b]
    ch=channels(m,k)
    exps=sorted({e for *_,e in ch})
    kind='TRIVIAL' if exps==[0] else ('single non-trivial value' if len(exps)==1 else ('handed (both signs)' if min(exps)<0<max(exps) else 'mixed'))
    print(f'{a} x {b}: (m,k)=({m},{k}) channel exponents of q: {exps} -> {kind}')
print('\nchannel detail (1,1):',channels(1,1))
print('(1,2):',channels(1,2))
# weights layer on V(x)V
h=q-1/q
s=sp.Matrix([[q,0,0,0],[0,0,1,0],[0,1,h,0],[0,0,0,q]])
print('sigma^2 on uu,ud,du,dd:',sp.simplify(s*s))
print('diag <ud|s^2|ud> =',sp.simplify((s*s)[1,1]),'  <ud|s^2|du> =',sp.simplify((s*s)[1,2]))
print('Hecke check',sp.simplify(s*s-h*s-sp.eye(4)))
# q0 = the substrate q quoted to 12 significant digits (qou_substrate.constants.q_at),
# kept as an exact decimal string; q^2 and h are then exact rationals.
q0=sp.Rational('1.10997858275')
print('at q0: q^2',sp.N(q0**2,17),'h',sp.N(q0-1/q0,16))
