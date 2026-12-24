import itertools
p=5
def mm(a,b): return tuple(tuple(sum(a[i][k]*b[k][j] for k in range(2))%p for j in range(2)) for i in range(2))
pts=[(1,x) for x in range(p)]+[(0,1)]
def norm(v):
    a,b=v
    if a%p: inv=pow(a,-1,p); return (1,(b*inv)%p)
    return (0,1)
def perm(m): return tuple(pts.index(norm(((m[0][0]*a+m[0][1]*b)%p,(m[1][0]*a+m[1][1]*b)%p))) for a,b in pts)
def pc(a,b): return tuple(a[b[i]] for i in range(6))  # a after b
def parity(t):
    s=0
    for i in range(6):
        for j in range(i+1,6):
            if t[i]>t[j]: s+=1
    return s%2
def order(t):
    e=tuple(range(6)); x=t; n=1
    while x!=e: x=pc(t,x); n+=1
    return n
s0=((1,1),(0,1)); s1=((1,0),(4,1)); J=((1,0),(0,4))
P0,P1,PJ=perm(s0),perm(s1),perm(J)
c=pc(P0,P1); K=pc(P0,PJ)
e=tuple(range(6)); cinv=pc(c,c)
print("order c",order(c),"order K",order(K),"parity K",parity(K),"parity J",parity(PJ))
# all PGL2(F5) elements
G={perm(((a,b),(c_,d))) for a in range(p) for b in range(p) for c_ in range(p) for d in range(p) if (a*d-b*c_)%p}
print("|PGL2(F5)|",len(G))
def inv(t): 
    r=[0]*6
    for i,x in enumerate(t): r[x]=i
    return tuple(r)
inverters=[g for g in G if pc(pc(g,c),inv(g))==cinv]
print("inverters of c:",len(inverters),"even:",sum(parity(g)==0 for g in inverters),"odd:",sum(parity(g)==1 for g in inverters))
H={e}; fr=[e]
while fr:
    x=fr.pop()
    for g in (c,K):
        y=pc(x,g)
        if y not in H: H.add(y); fr.append(y)
print("|<c,K>|",len(H),"contained in A5:",all(parity(h)==0 for h in H))
