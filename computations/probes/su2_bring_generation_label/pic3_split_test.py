"""Preregistered: is Pic^0(Bring)[3] = H1(Sigma_4; F3) a SPLIT extension D+D of D = V_std(F3) (x) sgn?
Bring's curve = regular map {5,4} with S5 as orientation-preserving group (signature (2,4,5)):
darts = S5, vertices = g<b>, edges = g<a>, faces = g<ab>. 30 - 60 + 24 = -6 -> genus 4.
Prediction (preregistered): dim Hom_G(D, M) is 1 (non-split) OR 2 (split); no a priori claim.
Exact arithmetic mod 3, no empirical input."""
import itertools
S=list(itertools.permutations(range(5)))
def comp(p,q): return tuple(p[q[i]] for i in range(5))
def order(p):
    e=tuple(range(5));k=1;x=p
    while x!=e: x=comp(x,p);k+=1
    return k
def sign(p):
    s=1
    for i in range(5):
        for j in range(i+1,5):
            if p[i]>p[j]: s=-s
    return s
def gen(gs):
    seen={tuple(range(5))};fr=list(seen)
    while fr:
        n=[]
        for x in fr:
            for g in gs:
                y=comp(x,g)
                if y not in seen: seen.add(y);n.append(y)
        fr=n
    return seen
b=(1,2,3,0,4)
a=None
for c in S:
    if order(c)==2 and order(comp(c,b))==5 and len(gen([c,b]))==120: a=c;break
assert a is not None
ab=comp(a,b)
def cosets(h):
    H=gen([h]);out={};k=0
    for g in S:
        if g in out: continue
        for x in H: out[comp(g,x)]=k
        k+=1
    return out,k
vid,V=cosets(b); eid,E=cosets(a); fid,F=cosets(ab)
print("V,E,F =",V,E,F,"chi =",V-E+F)
# edge orientation: representative = smallest dart of the edge pair
edge_rep={}
for d in S:
    e=eid[d]
    if e not in edge_rep or d<edge_rep[e]: edge_rep[e]=d
def chain1(d):  # dart -> (edge index, sign)
    e=eid[d]
    return (e,1) if edge_rep[e]==d else (e,-1)
P=3
d1=[[0]*E for _ in range(V)]
for e in range(E):
    d=edge_rep[e]; d1[vid[comp(d,a)]][e]=(d1[vid[comp(d,a)]][e]+1)%P; d1[vid[d]][e]=(d1[vid[d]][e]-1)%P
d2=[[0]*F for _ in range(E)]
for f in range(F):
    d0=next(d for d in S if fid[d]==f); d=d0
    for _ in range(5):
        e,s=chain1(d); d2[e][f]=(d2[e][f]+s)%P; d=comp(d,ab)
# linear algebra mod 3
def rref(M):
    M=[r[:] for r in M]; piv=[];r=0
    for c in range(len(M[0]) if M else 0):
        p=next((i for i in range(r,len(M)) if M[i][c]%P),None)
        if p is None: continue
        M[r],M[p]=M[p],M[r]
        inv=pow(M[r][c],-1,P); M[r]=[(x*inv)%P for x in M[r]]
        for i in range(len(M)):
            if i!=r and M[i][c]%P:
                f=M[i][c]; M[i]=[(x-f*y)%P for x,y in zip(M[i],M[r])]
        piv.append(c); r+=1
    return M[:r],piv
def nullspace(M,n):  # vectors v with M v = 0, M list of rows length n
    R,piv=rref(M) if M else ([],[])
    free=[c for c in range(n) if c not in piv]; out=[]
    for fcol in free:
        v=[0]*n; v[fcol]=1
        for i,pc in enumerate(piv): v[pc]=(-R[i][fcol])%P
        out.append(v)
    return out
Z1=nullspace(d1,E)                      # cycles
cols=[[d2[e][f] for e in range(E)] for f in range(F)]   # images of faces
B1,_=rref(cols)                          # boundary space (row-reduced)
print("dim Z1,B1 =",len(Z1),len(B1),"-> H1 dim",len(Z1)-len(B1))
# basis of H1: extend B1 by cycles
basis=[r[:] for r in B1]; H=[]
def rank(rows): return len(rref(rows)[0]) if rows else 0
for z in Z1:
    if rank(basis+[z])>len(basis): basis.append(z);H.append(z)
assert len(H)==8
# coordinates of a cycle in terms of (B1 + H): solve
def coords(v):
    # solve sum c_i H_i + b = v, b in B1 ; use augmented system on columns
    allv=H+B1
    n=len(v); k=len(allv)
    A=[[allv[j][i] for j in range(k)]+[v[i]] for i in range(n)]
    R,piv=rref(A); assert k not in piv
    x=[0]*k
    for i,pc in enumerate(piv): x[pc]=R[i][k]
    return x[:8]
def act_chain(g,v):  # left mult on edges: edge e -> edge of g*d
    w=[0]*E
    for e in range(E):
        if v[e]%P:
            d=edge_rep[e]; gd=comp(g,d); e2,s=chain1(gd); w[e2]=(w[e2]+s*v[e])%P
    return w
def rho_M(g):
    cols=[coords(act_chain(g,h)) for h in H]
    return [[cols[j][i] for j in range(8)] for i in range(8)]   # matrix acting on column vectors
# D = V_std(F3) (x) sgn: basis of sum-zero vectors e_i - e_4
Dvec=[tuple((1 if j==i else (-1 if j==4 else 0))%P for j in range(5)) for i in range(4)]
def actD(g,v):
    w=[0]*5
    for i in range(5): w[g[i]]=v[i]
    s=sign(g); return [(s*x)%P for x in w]
def rho_D(g):
    # coordinates of g.e_i in basis Dvec: vector with sum zero, coord j = value at position j (j<4)
    M=[[0]*4 for _ in range(4)]
    for i,v in enumerate(Dvec):
        w=actD(g,v)
        for j in range(4): M[j][i]=w[j]
    return M
gens=[a,b]
# Hom_G(D,M): X (8x4) with rho_M(g) X = X rho_D(g)
def matmul(A,B): return [[sum(A[i][k]*B[k][j] for k in range(len(B)))%P for j in range(len(B[0]))] for i in range(len(A))]
rows=[]
for g in gens:
    RM=rho_M(g); RD=rho_D(g)
    # unknown X[i][j], index i*4+j ; equation (RM X - X RD)[i][j]=0
    for i in range(8):
        for j in range(4):
            r=[0]*32
            for k in range(8): r[k*4+j]=(r[k*4+j]+RM[i][k])%P
            for k in range(4): r[i*4+k]=(r[i*4+k]-RD[k][j])%P
            rows.append(r)
sol=nullspace(rows,32)
print("dim Hom_G(D,M) =",len(sol))
# sanity: composition: also check that M^{A4} (A4 = alternating subgroup of S4 fixing point 4) has dim 2
A4=[g for g in gen([(1,2,0,3,4),(1,0,3,2,4)]) ]
print("|A4 candidate|",len(A4))
rows=[]
for g in A4:
    R=rho_M(g)
    for i in range(8):
        rows.append([(R[i][j]-(1 if i==j else 0))%P for j in range(8)])
print("dim M^{A4} =",len(nullspace(rows,8)))
