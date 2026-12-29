from itertools import product
from collections import Counter
# integer coordinates: layer coords (x,y,k), dist9 as in StackingFourStates
def nb(shift):
    def f(u):
        x,y,k=u;out=[]
        for dk in(-1,0,1):
            for dx in range(-3,4):
                for dy in range(-3,4):
                    if dx*dx+dx*dy+dy*dy+6*dk*dk==9 and (x+dx-shift(k+dk))%3==0 and (y+dy-shift(k+dk))%3==0: out.append((x+dx,y+dy,k+dk))
        return out
    return f
from functools import lru_cache
for name,sh in [('FCC',lambda k:k%3),('HCP',lambda k:k%2)]:
    f=lru_cache(None)(nb(sh)); o=(0,0,0); cur=Counter({o:1});L=[cur]
    for s in range(4):
        n=Counter()
        for u,c in cur.items():
            for v in f(u): n[v]+=c
        cur=n;L.append(cur)
    # closed walks length a+b = sum L_a * L_b (from same site; graph undirected)
    M=[sum(c*L[b][u] for u,c in L[a].items()) for a,b in [(1,1),(2,1),(2,2),(3,2),(3,3),(4,3),(4,4)]]
    st=sum(1 for v in f(o) if tuple(-t for t in v) in f(o))
    print(name,'contacts',len(f(o)),'with an opposite',st,'closed walks 2..8',M)
