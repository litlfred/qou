import itertools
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
def sigma(i,e):
    # Artin action on x1,x2,x3 (generators 1..3); sigma_i^{+1}
    img={1:[1],2:[2],3:[3]}
    if e>0: img[i]=[i,i+1,-i]; img[i+1]=[i]
    else: img[i]=[i+1]; img[i+1]=[-(i+1),i,i+1]
    return img
def autom(word):
    # image of each x_k under composite; apply letters left to right: beta = s_a1 then s_a2 ...
    cur={k:[k] for k in (1,2,3)}
    for (i,e) in word:
        s=sigma(i,e)
        cur={k:sub(cur[k],s) for k in cur}
    return cur
def magnus2(w):
    # coefficient of X1X2 (noncomm) in product of (1+X) / (1-X+X^2)
    # track (c0, c1[i], c12 = coef X1X2)
    c0=1; c1={1:0,2:0,3:0}; c12=0
    for g in w:
        k=abs(g)
        if g>0: d0,d1=1,{k:1}; dxx={}
        else: d0,d1=1,{k:-1}
        # new c12 = c12 + c1[1]*d1[2] + d(X1X2 term of letter)
        c12 += c1[1]*(d1.get(2,0))
        for kk,v in d1.items(): c1[kk]+=v
    return c1,c12
def mu(word):
    cur=autom(word)
    perm_ok=True
    A={}
    for k in (1,2,3):
        w=cur[k]; n=len(w)
        if n%2==0: return None
        h=n//2; a=w[:h]; core=w[h]; b=w[h+1:]
        if b!=inv(a) or abs(core)!=k: return None
        if core!=k: return None
        A[k]=a
    return magnus2(A[3])
def linking(word):
    pos=[1,2,3]  # strand at position
    L={(1,2):0,(1,3):0,(2,3):0}
    for (i,e) in word:
        a,b=pos[i-1],pos[i]
        L[tuple(sorted((a,b)))]+=e
        pos[i-1],pos[i]=b,a
    return L,pos==[1,2,3]
cal=[(1,1),(2,-1)]*3
print("calibration (s1 s2^-1)^3:",mu(cal))
letters=[(i,e) for i in (1,2) for e in (1,-1)]
cnt=0; zl=0; hits=[]
for w in itertools.product(letters,repeat=6):
    L,pure=linking(w)
    if not pure or any(L.values()): continue
    r=mu(w)
    if r is None: continue
    zl+=1
    c1,c12=r
    assert c1[1]==0 and c1[2]==0  # c1[3] is the framing ambiguity A->A x3^m, which leaves the X1X2 coefficient unchanged
    if c12!=0: hits.append((w,c12))
print("pure zero-linking length-6 words (reduced or not):",zl)
print("with mu!=0:",len(hits))
from collections import Counter
print(Counter(c for _,c in hits))
for w,c in hits: print(c," ".join(("s%d"%i)+("" if e>0 else "^-1") for i,e in w))
