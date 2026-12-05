"""Full SU(2)_4 (labels 0..4): linearised pentagon over Q(sqrt3), rank vs gauge rank. Sparse exact."""
import pickle, itertools, sympy as sp
from fractions import Fraction as Fr
k,L,Fs=pickle.load(open('F4.pkl','rb'))
s3=sp.sqrt(3)
def toQ3(v):
    v=sp.nsimplify(v); b=sp.nsimplify(sp.radsimp(v).coeff(s3)) if v.has(s3) else 0
    a=sp.nsimplify(v-b*s3)
    return (Fr(int(sp.Rational(a).p),int(sp.Rational(a).q)),Fr(int(sp.Rational(b).p),int(sp.Rational(b).q)))
Fv={t:toQ3(v) for t,v in Fs.items()}
for t,v in Fs.items(): assert sp.simplify(v-(sp.Rational(Fv[t][0].numerator,Fv[t][0].denominator)+sp.Rational(Fv[t][1].numerator,Fv[t][1].denominator)*s3))==0
Z=(Fr(0),Fr(0))
def mul(x,y): return (x[0]*y[0]+3*x[1]*y[1], x[0]*y[1]+x[1]*y[0])
def add(x,y): return (x[0]+y[0],x[1]+y[1])
def neg(x): return (-x[0],-x[1])
def inv(x):
    n=x[0]*x[0]-3*x[1]*x[1]; return (x[0]/n,-x[1]/n)
def isz(x): return x[0]==0 and x[1]==0
idx=sorted(Fv); pos={t:i for i,t in enumerate(idx)}; N=len(idx)
def F(t): return Fv.get(t,Z)
rows=[];inst=[]
for a,b,c,d,e,f,g,kk,l in itertools.product(L,repeat=9):
    row={}
    def addt(t,coef):
        if t in pos and not isz(coef): row[pos[t]]=add(row.get(pos[t],Z),coef)
    A=(f,c,d,e,g,l);B=(a,b,l,e,f,kk)
    addt(A,F(B)); addt(B,F(A))
    for h in L:
        X=(a,b,c,g,f,h);Y=(a,h,d,e,g,kk);Zt=(b,c,d,kk,h,l)
        addt(X,neg(mul(F(Y),F(Zt)))); addt(Y,neg(mul(F(X),F(Zt)))); addt(Zt,neg(mul(F(X),F(Y))))
    row={i:v for i,v in row.items() if not isz(v)}
    if row: rows.append(row);inst.append((a,b,c,d,e,f,g,kk,l))
print("rows",len(rows),"N",N)
def tri(a,b,c): return (a+b+c)%2==0 and abs(a-b)<=c<=a+b and a+b+c<=2*k
verts=[v for v in itertools.product(L,repeat=3) if tri(*v)]; vp={v:i for i,v in enumerate(verts)}
Gm=[[Z]*len(verts) for _ in range(N)]
for t in idx:
    j1,j2,j3,j,j12,j23=t
    for v,sg in (((j1,j2,j12),1),((j12,j3,j),1),((j2,j3,j23),-1),((j1,j23,j),-1)):
        Gm[pos[t]][vp[v]]=add(Gm[pos[t]][vp[v]], F(t) if sg>0 else neg(F(t)))
# check L G = 0
for r in rows:
    for c in range(len(verts)):
        acc=Z
        for i,v in r.items(): acc=add(acc,mul(v,Gm[i][c]))
        assert isz(acc)
print("LG=0 ok, verts",len(verts))
# sparse rank of L with provenance
basis={}  # pivot col -> (row dict normalized, provenance dict rowidx->coef)
indep=[]
for ri,r in enumerate(rows):
    r=dict(r); prov={ri:(Fr(1),Fr(0))}
    while r:
        p=min(r)
        if p not in basis: break
        br,bp=basis[p]; c=r[p]
        for i,v in br.items():
            nv=add(r.get(i,Z),neg(mul(c,v)))
            if isz(nv): r.pop(i,None)
            else: r[i]=nv
        for i,v in bp.items():
            nv=add(prov.get(i,Z),neg(mul(c,v)))
            if isz(nv): prov.pop(i,None)
            else: prov[i]=nv
    if r:
        p=min(r); ic=inv(r[p])
        basis[p]=({i:mul(v,ic) for i,v in r.items()},{i:mul(v,ic) for i,v in prov.items()})
        indep.append(ri)
print("rank L",len(basis))
pickle.dump((idx,Fv,inst,rows,verts,Gm,basis),open('full.pkl','wb'))
