#!/usr/bin/env python3
"""General n: the Bruhat lower-cover map B trivialises the first-order part of the Hecke product.

Bean qou-533j. Checks, for every x in S_n and every simple reflection s (n = 2..7 by default), the
identity behind "2L - hB lies in Z_2 for every n" (gap audit, section "General n"):
    2 N(x, s) = (d_NC B)(x, s),
where N(x, s) = T_x if xs < x and 0 otherwise is the weight-1 part of T_x T_s divided by h, and
(d_NC B)(x, s) = x B(s) - B(xs) + B(x) s in the nil-Coxeter algebra, B(T_w) = sum of T_v over Bruhat
lower covers v of w. The general proof uses only the lifting property (Bjorner-Brenti, Prop. 2.2.7);
this script is a check, not the proof. Integer arithmetic only. Run: python3 <this> [nmax]  (~1 min)
"""
import itertools,sys
def inv(p): return sum(1 for i in range(len(p)) for j in range(i+1,len(p)) if p[i]>p[j])
def mul(p,q): return tuple(p[q[i]] for i in range(len(p)))   # (pq)(i)=p(q(i)); right mult by s permutes positions
for n in range(2, (int(sys.argv[1]) if len(sys.argv) > 1 else 7) + 1):
    W=list(itertools.permutations(range(n))); L={w:inv(w) for w in W}
    S=[]
    for i in range(n-1):
        s=list(range(n)); s[i],s[i+1]=s[i+1],s[i]; S.append(tuple(s))
    T=[]
    for i in range(n):
        for j in range(i+1,n):
            t=list(range(n)); t[i],t[j]=t[j],t[i]; T.append(tuple(t))
    covers={w:[mul(w,t) for t in T if L[mul(w,t)]==L[w]-1] for w in W}
    bad=0
    for x in W:
        for s in S:
            xs=mul(x,s)
            # N(x,s): weight-1 term of T_x T_s: T_x if xs<x
            N={x:1} if L[xs]<L[x] else {}
            # d_NC B (x,s) = x B(s) - B(x s) + B(x) s
            D={}
            D[x]=D.get(x,0)+1           # x*B(s)=T_x*T_e
            if L[xs]>L[x]:
                for u in covers[xs]: D[u]=D.get(u,0)-1
            for v in covers[x]:
                if L[mul(v,s)]>L[v]: D[mul(v,s)]=D.get(mul(v,s),0)+1
            D={k:c for k,c in D.items() if c}
            if {k:2*c for k,c in N.items()}!=D: bad+=1
    print(n,len(W),"bad",bad)
