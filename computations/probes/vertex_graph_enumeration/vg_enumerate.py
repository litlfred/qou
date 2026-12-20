import itertools, json, sys
from math import factorial
def mmul(a,b): return ((a[0]*b[0]+a[1]*b[2],a[0]*b[1]+a[1]*b[3],a[2]*b[0]+a[3]*b[2],a[2]*b[1]+a[3]*b[3]))
I=(1,0,0,1)
S0=(1,1,0,1); S1=(1,0,-1,1)
S0i=(1,-1,0,1); S1i=(1,0,1,1)
# element = (matrix, exponent sum)
def mul(x,y): return (mmul(x[0],y[0]),x[1]+y[1])
E=(I,0); s0=(S0,1); s1=(S1,1); s0i=(S0i,-1); s1i=(S1i,-1)
V=mul(s0,s1i); Vi=mul(s1,s0i); Lp=mul(s0,s1); Lm=mul(s1,s0)
A1={'1':E,'s0':s0,'s1':s1,'V':V}
A2={'V':V,'Vinv':Vi,'L+':Lp,'L-':Lm}
def growth(A,K):
    out=[]
    layer={E}
    for k in range(1,K+1):
        layer={mul(x,a) for x in layer for a in A.values()}
        out.append(len(layer))
    return out
res={'Q1':{'A1_photon_monomials':growth(A1,8),'A2_gg_alphabet':growth(A2,8)}}
# Q2/Q3
def perms(n): return list(itertools.permutations(range(n)))
def length(p): return sum(1 for i in range(len(p)) for j in range(i+1,len(p)) if p[i]>p[j])
def rmul(p,i):
    q=list(p); q[i],q[i+1]=q[i+1],q[i]; return tuple(q)
def ctype(p):
    seen=set(); c=[]
    for i in range(len(p)):
        if i in seen: continue
        l=0;j=i
        while j not in seen: seen.add(j); j=p[j]; l+=1
        c.append(l)
    return tuple(sorted(c,reverse=True))
def flip(p):
    n=len(p); return tuple(n-1-p[n-1-i] for i in range(n))
Q2={}
for n in range(2,8):
    P=perms(n); edges=0; up=0; down=0
    types=set(); pairs=set(); orbits=set()
    for p in P:
        lp=length(p)
        for i in range(n-1):
            q=rmul(p,i); edges+=1
            if length(q)>lp: up+=1
            else: down+=1
            t=(ctype(p),ctype(q)); types.add(t)
            pairs.add((ctype(p),ctype(q),length(q)>lp))
            # canonical orbit rep under flip: compare (p,i) with (flip p, n-2-i)
    # edge orbits under flip and conjugation: invariants (ctype pair, up/down) under conjugation is coarse; report coarse count
    nb=len({ctype(p) for p in P})
    unordered={tuple(sorted((a,b))) for a,b in types}
    Q2[n]=dict(nodes=len(P),edges=edges,up=up,down_with_loop=down,blocks=nb,vertex_types_ordered=len(types),vertex_types_unordered=len(unordered),typed_by_direction=len(pairs))
    if n<=7 and n>=2:
        pass
res['Q2_Q3']=Q2
if __name__=='__main__': print(json.dumps(res,indent=1))
if __name__=='__main__': json.dump(res,open('results.json','w'),indent=1)
