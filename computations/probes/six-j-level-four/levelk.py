"""Exact SU(2)_k 6j-symbols (all spins) over K = Q(d), d = 2cos(pi/(k+2)), in the
square-root-free vertex gauge Delta(x,y,z)*sqrt([z+1]); pentagon check; linearised pentagon rank
vs gauge rank (H^3_DY). Usage: python3 levelk.py k"""
import sys, itertools, time
from fractions import Fraction as Fr
import sympy as sp
k=int(sys.argv[1])
x=sp.Symbol('x')
mp=sp.Poly(sp.minimal_polynomial(2*sp.cos(sp.pi/(k+2)),x),x)
c=[Fr(int(sp.Rational(a).p),int(sp.Rational(a).q)) for a in mp.all_coeffs()]
c=[a/c[0] for a in c]; D=len(c)-1   # x^D = -sum c[i] x^(D-i)
red=[-a for a in c[1:]]              # x^D = sum red[i] x^(D-1-i)
Z=tuple([Fr(0)]*D); ONE=tuple([Fr(1)]+[Fr(0)]*(D-1))
def add(a,b): return tuple(u+v for u,v in zip(a,b))
def neg(a): return tuple(-u for u in a)
def sub(a,b): return tuple(u-v for u,v in zip(a,b))
def mul(a,b):
    p=[Fr(0)]*(2*D-1)
    for i,u in enumerate(a):
        if u:
            for j,v in enumerate(b):
                if v: p[i+j]+=u*v
    for n in range(2*D-2,D-1,-1):   # reduce x^n (coefficient index = power)
        cn=p[n]
        if cn:
            p[n]=Fr(0)
            for i,r in enumerate(red): p[n-D+(D-1-i)]+=cn*r
    return tuple(p[:D])
def isz(a): return not any(a)
def inv(a):
    # solve a*y = 1 via multiplication matrix
    cols=[]
    for j in range(D):
        e=[Fr(0)]*D; e[j]=Fr(1); cols.append(mul(a,tuple(e)))
    M=[[cols[j][i] for j in range(D)]+[ONE[i]] for i in range(D)]
    for col in range(D):
        pr=next(i for i in range(col,D) if M[i][col]!=0)
        M[col],M[pr]=M[pr],M[col]; iv=1/M[col][col]; M[col]=[v*iv for v in M[col]]
        for i in range(D):
            if i!=col and M[i][col]!=0:
                f=M[i][col]; M[i]=[u-f*v for u,v in zip(M[i],M[col])]
    return tuple(M[i][D] for i in range(D))
dd=tuple([Fr(0),Fr(1)]+[Fr(0)]*(D-2)) if D>1 else (Fr(int(sp.Rational(sp.nsimplify(2*sp.cos(sp.pi/(k+2)))))),)
QI={0:Z,1:ONE}
for n in range(2,2*k+6): QI[n]=sub(mul(dd,QI[n-1]),QI[n-2])
assert isz(QI[k+2]) and not any(isz(QI[n]) for n in range(1,k+2))
QF={0:ONE}
for n in range(1,2*k+6): QF[n]=mul(QF[n-1],QI[n])
L=list(range(k+1))
def tri(a,b,c): return (a+b+c)%2==0 and abs(a-b)<=c<=a+b and a+b+c<=2*k
def delta2(a,b,c): return mul(mul(mul(QF[(a+b-c)//2],QF[(a-b+c)//2]),QF[(-a+b+c)//2]),inv(QF[(a+b+c)//2+1]))
def S(a,b,e,d,c,f):
    t1=(a+b+e)//2;t2=(a+c+f)//2;t3=(b+d+f)//2;t4=(d+c+e)//2
    p1=(a+b+c+d)//2;p2=(a+d+e+f)//2;p3=(b+c+e+f)//2
    tot=Z
    for z in range(max(t1,t2,t3,t4),min(p1,p2,p3)+1):
        den=ONE
        for m in (z-t1,z-t2,z-t3,z-t4,p1-z,p2-z,p3-z): den=mul(den,QF[m])
        term=mul(QF[z+1],inv(den))
        tot=add(tot,term if z%2==0 else neg(term))
    return tot
t0=time.time()
Fv={}
for j1,j2,j3,j,a,b in itertools.product(L,repeat=6):
    if tri(j1,j2,a) and tri(a,j3,j) and tri(j2,j3,b) and tri(j1,b,j):
        ph=1 if ((j1+j2+j3+j)//2)%2==0 else -1
        v=mul(mul(mul(QI[b+1],delta2(j2,j3,b)),delta2(j1,b,j)),S(j1,j2,a,j3,j,b))
        Fv[(j1,j2,j3,j,a,b)]=v if ph>0 else neg(v)
idx=sorted(Fv); pos={t:i for i,t in enumerate(idx)}; N=len(idx)
print(f"k={k} field degree {D} minpoly {mp.as_expr()}; admissible entries {N}; {time.time()-t0:.1f}s",flush=True)
def F(t): return Fv.get(t,Z)
adj={}  # for each nonzero-able pentagon instance; iterate over admissible outer configurations only
cnt=bad=0; rows=[]
for a,b,f in itertools.product(L,repeat=3):
    if not tri(a,b,f): continue
    for cc,g in itertools.product(L,repeat=2):
        if not tri(f,cc,g): continue
        for d,e in itertools.product(L,repeat=2):
            if not tri(g,d,e): continue
            for l in L:
                if not tri(cc,d,l): continue
                for kk in L:
                    if not (tri(b,l,kk) and tri(a,kk,e)): continue
                    A=(f,cc,d,e,g,l);B=(a,b,l,e,f,kk)
                    lhs=mul(F(A),F(B)); rhs=Z; row={}
                    def addt(t,co):
                        if t in pos and not isz(co): row[pos[t]]=add(row.get(pos[t],Z),co)
                    addt(A,F(B)); addt(B,F(A))
                    for h in L:
                        X=(a,b,cc,g,f,h);Y=(a,h,d,e,g,kk);Zt=(b,cc,d,kk,h,l)
                        rhs=add(rhs,mul(mul(F(X),F(Y)),F(Zt)))
                        addt(X,neg(mul(F(Y),F(Zt)))); addt(Y,neg(mul(F(X),F(Zt)))); addt(Zt,neg(mul(F(X),F(Y))))
                    cnt+=1
                    if not isz(sub(lhs,rhs)): bad+=1
                    row={i:v for i,v in row.items() if not isz(v)}
                    if row: rows.append(row)
print(f"pentagon instances (admissible outer) {cnt}, failures {bad}; rows {len(rows)}; {time.time()-t0:.1f}s",flush=True)
assert bad==0
# sparse rank over K
basis={}
for r in rows:
    r=dict(r)
    while r:
        p=min(r)
        if p not in basis: break
        br=basis[p]; cf=r[p]
        for i,v in br.items():
            nv=sub(r.get(i,Z),mul(cf,v))
            if isz(nv): r.pop(i,None)
            else: r[i]=nv
    if r:
        p=min(r); ic=inv(r[p]); basis[p]={i:mul(v,ic) for i,v in r.items()}
rankL=len(basis)
verts=[v for v in itertools.product(L,repeat=3) if tri(*v)]; vp={v:i for i,v in enumerate(verts)}
# gauge rank: rows = entries, cols = vertices
gb={}
for t in idx:
    j1,j2,j3,j,j12,j23=t; r={}
    for v,sg in (((j1,j2,j12),1),((j12,j3,j),1),((j2,j3,j23),-1),((j1,j23,j),-1)):
        r[vp[v]]=add(r.get(vp[v],Z),F(t) if sg>0 else neg(F(t)))
    r={i:v for i,v in r.items() if not isz(v)}
    while r:
        p=min(r)
        if p not in gb: break
        br=gb[p]; cf=r[p]
        for i,v in br.items():
            nv=sub(r.get(i,Z),mul(cf,v))
            if isz(nv): r.pop(i,None)
            else: r[i]=nv
    if r:
        p=min(r); ic=inv(r[p]); gb[p]={i:mul(v,ic) for i,v in r.items()}
rankG=len(gb)
print(f"k={k}: entries {N}, rank linearised pentagon {rankL}, vertices {len(verts)}, gauge rank {rankG}, "
      f"N - rankL = {N-rankL}; H3_DY = {N-rankL-rankG} ; {time.time()-t0:.1f}s")
