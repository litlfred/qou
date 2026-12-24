"""Find a vertex gauge phi(x,y;z) = sqrt3^n(x,y,z) making every level-4 F-symbol rational.
Each F entry is r or r*sqrt3; we need n(v1)+n(v2)-n(v3)-n(v4) = e(t) mod 2 (GF(2) system)."""
import pickle, sympy as sp, itertools
k,L,Fs=pickle.load(open('F4.pkl','rb'))
s3=sp.sqrt(3)
def tri(a,b,c): return (a+b+c)%2==0 and abs(a-b)<=c<=a+b and a+b+c<=2*k
verts=[v for v in itertools.product(L,repeat=3) if tri(*v)]
vp={v:i for i,v in enumerate(verts)}
rows=[];rhs=[]
for t,v in Fs.items():
    if v==0: continue
    r=sp.nsimplify(v/s3)
    e=1 if r.is_rational else 0
    if not e: assert sp.nsimplify(v).is_rational, v
    j1,j2,j3,j,a,b=t
    row=[0]*len(verts)
    for vv in ((j1,j2,a),(a,j3,j),(j2,j3,b),(j1,b,j)): row[vp[vv]]^=1
    rows.append(row);rhs.append(e)
# GF(2) elimination
M=[r+[b] for r,b in zip(rows,rhs)];n=len(verts);piv=[];R=0
for c in range(n):
    p=next((i for i in range(R,len(M)) if M[i][c]),None)
    if p is None: continue
    M[R],M[p]=M[p],M[R]
    for i in range(len(M)):
        if i!=R and M[i][c]: M[i]=[x^y for x,y in zip(M[i],M[R])]
    piv.append(c);R+=1
ok=all(any(r[:n]) or not r[n] for r in M)
print("verts",n,"consistent",ok)
if ok:
    sol=[0]*n
    for i,c in enumerate(piv): sol[c]=M[i][n]
    # apply gauge: F' = F * phi(v1)phi(v2)/(phi(v3)phi(v4)) with phi = sqrt3^n
    Fn={}
    for t,v in Fs.items():
        j1,j2,j3,j,a,b=t
        ex=sol[vp[(j1,j2,a)]]+sol[vp[(a,j3,j)]]-sol[vp[(j2,j3,b)]]-sol[vp[(j1,b,j)]]
        Fn[t]=sp.nsimplify(sp.radsimp(v*s3**ex))
    assert all(x.is_rational for x in Fn.values())
    print(sorted(set(Fn.values())))
    def G(*x): return Fn.get(x,0)
    bad=0
    for a,b,c,d,e,f,g,kk,l in itertools.product(L,repeat=9):
        lhs=G(f,c,d,e,g,l)*G(a,b,l,e,f,kk)
        rhs=sum(G(a,b,c,g,f,h)*G(a,h,d,e,g,kk)*G(b,c,d,kk,h,l) for h in L)
        if lhs!=rhs: bad+=1
    print("pentagon bad",bad)
    pickle.dump((k,L,Fn),open('F4full.pkl','wb'))
