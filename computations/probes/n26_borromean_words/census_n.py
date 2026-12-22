import itertools, sys
from collections import Counter
def red(w):
    o=[]
    for g in w:
        if o and o[-1]==-g: o.pop()
        else: o.append(g)
    return o
def inv(w): return [-g for g in reversed(w)]
def sub(w,img):
    o=[]
    for g in w: o+= img[g] if g>0 else inv(img[-g])
    return red(o)
def sigma(n,i,e):
    img={k:[k] for k in range(1,n+1)}
    if e>0: img[i]=[i,i+1,-i]; img[i+1]=[i]
    else: img[i]=[i+1]; img[i+1]=[-(i+1),i,i+1]
    return img
def linking(n,word):
    pos=list(range(1,n+1)); L=Counter()
    for (i,e) in word:
        a,b=pos[i-1],pos[i]; L[tuple(sorted((a,b)))]+=e
        pos[i-1],pos[i]=b,a
    return L,pos==list(range(1,n+1))
def mus(n,word):
    cur={k:[k] for k in range(1,n+1)}
    for (i,e) in word:
        s=sigma(n,i,e); cur={k:sub(cur[k],s) for k in cur}
    out={}
    for k in range(1,n+1):
        w=cur[k]; m=len(w); h=m//2
        assert m%2==1 and w[h]==k and w[h+1:]==inv(w[:h])
        A=w[:h]; c1=Counter(); c12=Counter()
        for g in A:
            kk=abs(g); v=1 if g>0 else -1
            if g>0:
                for a in list(c1): c12[(a,kk)]+=c1[a]
            else:
                for a in list(c1): c12[(a,kk)]-=c1[a]
                c12[(kk,kk)]+=1  # (1-X+X^2): X^2 term; irrelevant for i<j triples
            c1[kk]+=v
        for i in range(1,n+1):
            for j in range(i+1,n+1):
                if k not in (i,j) and c12[(i,j)]: out[(i,j,k)]=c12[(i,j)]
    return out
for n in (3,4,5):
    letters=[(i,e) for i in range(1,n) for e in (1,-1)]
    zl=0; hits=[]; cnt=Counter()
    for w in itertools.product(letters,repeat=6):
        L,pure=linking(n,w)
        if not pure or any(L.values()): continue
        zl+=1; m=mus(n,w)
        if m: hits.append((w,m)); cnt[tuple(sorted(m.items()))]+=0
    print(f"n={n}: pure zero-linking length-6 words {zl}; with some mu!=0: {len(hits)}; |mu| values {sorted({abs(v) for _,m in hits for v in m.values()})}")
    print("  triples hit:",sorted({t for _,m in hits for t in m}))
    if n==3:
        for w,m in hits: print("  ",m," ".join(f"s{i}"+("" if e>0 else "^-1") for i,e in w))
