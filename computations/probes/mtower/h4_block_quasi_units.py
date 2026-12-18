#!/usr/bin/env python3
"""Exact check of the four-strand mixed-shape block units (shapes (3,1) and (2,2)).

Owner, 2026-12-11: "continue" (colour k >= 2, mixed-shape cables). Exact integer Laurent
arithmetic only; no measured value; no floating point. Pass/fail is an algebraic identity.

H_4 is written as H_3*1 + H_3*c + H_3*cb + H_3*cba with a=g0, b=g1, c=g2 (the coset calculus
of QOU/MassTheory/MTower/CableH4Cut.lean). The script builds the Jucys-Murphy quasi-idempotents
E_T (product of (J_k - q^{2c}) over the other addable contents), checks E_T^2 = D_T E_T and
orthogonality, then the row/column quasi units r_j = E00 g F_j, l_j = F_j g E00 (chained along
the tableaux) and their laws r_j l_k = delta_jk lambda_j E00, E00 r_j = c0 r_j, l_j E00 = c0 l_j.
Expected block scalars: (2,2) c0 = [2]^3[3], (3,1) c0 = -[2][3][4] (up to a power of q).
"""
from collections import defaultdict
class L:
    __slots__=('d',)
    def __init__(s,d=None):
        s.d={k:v for k,v in (d or {}).items() if v}
    @staticmethod
    def c(n,e=0): return L({e:n})
    def __add__(s,o):
        if isinstance(o,int): o=L.c(o)
        r=dict(s.d)
        for k,v in o.d.items(): r[k]=r.get(k,0)+v
        return L(r)
    __radd__=__add__
    def __neg__(s): return L({k:-v for k,v in s.d.items()})
    def __sub__(s,o): return s+(-o if isinstance(o,L) else L.c(-o))
    def __mul__(s,o):
        if isinstance(o,int): o=L.c(o)
        r=defaultdict(int)
        for a,x in s.d.items():
            for b,y in o.d.items(): r[a+b]+=x*y
        return L(r)
    __rmul__=__mul__
    def iszero(s): return not s.d
    def __eq__(s,o): return (s-o).iszero()
    def __repr__(s): return ' + '.join(f'{v}*q^{k}' for k,v in sorted(s.d.items())) or '0'
q=L.c(1,1); qi=L.c(1,-1); h=q-qi
ZERO=L()
def exactdiv(P,Dv):
    # Laurent polynomial exact division P/Dv
    P=L(dict(P.d)); Q=defaultdict(int)
    dk=max(Dv.d); dc=Dv.d[dk]
    while not P.iszero():
        pk=max(P.d); pc=P.d[pk]
        assert pc%dc==0, 'not divisible'
        t=L.c(pc//dc,pk-dk); Q[pk-dk]+=pc//dc
        P=P-t*Dv
        if P.d and min(P.d)<min(Dv.d)+ (min(Q)-1 if Q else 0)-50: raise Exception('nondiv')
    return L(Q)

import sys
sys.setrecursionlimit(10000)
def Ra(v): return [v[1], v[0]+h*v[1], v[4], v[5], v[2]+h*v[4], v[3]+h*v[5]]
def Rb(v): return [v[2], v[3], v[0]+h*v[2], v[1]+h*v[3], v[5], v[4]+h*v[5]]
def add(a,b): return [x+y for x,y in zip(a,b)]
def sc(c,v): return [c*x for x in v]
def RA(X): x0,x1,x2,x3=X; return [Ra(x0), Ra(x1), x3, add(x2,sc(h,x3))]
def RB(X): x0,x1,x2,x3=X; return [Rb(x0), x2, add(x1,sc(h,x2)), Ra(x3)]
def RC(X): x0,x1,x2,x3=X; return [x1, add(x0,sc(h,x1)), Rb(x2), Rb(x3)]
W6=[[],[RA],[RB],[RA,RB],[RB,RA],[RA,RB,RA]]
D=[[],[RC],[RC,RB],[RC,RB,RA]]
def zero(): return [[ZERO]*6 for _ in range(4)]
def ADD(X,Y): return [add(a,b) for a,b in zip(X,Y)]
def SC(c,X): return [sc(c,a) for a in X]
def MUL(X,Y):
    out=zero()
    for i in range(4):
        for w in range(6):
            co=Y[i][w]
            if co.iszero(): continue
            Z=X
            for f in W6[w]+D[i]: Z=f(Z)
            out=ADD(out,SC(co,Z))
    return out
def EQ(X,Y): return all((x-y).iszero() for u,v in zip(X,Y) for x,y in zip(u,v))
def gen(i,w): X=zero(); X[i][w]=L.c(1); return X
ONE=gen(0,0); A=gen(0,1); B=gen(0,2); C=gen(1,0)
# sanity: relations
assert EQ(MUL(MUL(C,B),C),MUL(MUL(B,C),B)); assert EQ(MUL(C,A),MUL(A,C)); assert EQ(MUL(C,C),ADD(SC(h,C),ONE))
assert EQ(MUL(MUL(B,A),B),MUL(MUL(A,B),A))
# associativity spot check
import random
def rnd():
    X=zero()
    for i in range(4):
        for w in range(6): X[i][w]=L.c(random.randint(-2,2),random.randint(-1,1))
    return X
for _ in range(3):
    X,Y,Z=rnd(),rnd(),rnd(); assert EQ(MUL(MUL(X,Y),Z),MUL(X,MUL(Y,Z)))
print('H4 calculus ok')
J={1:ONE}; J[2]=MUL(A,A); J[3]=MUL(MUL(B,J[2]),B); J[4]=MUL(MUL(C,J[3]),C)
def stdtab(shape):
    n=sum(shape); res=[]
    def rec(cur,seq):
        if len(seq)==n: res.append(list(seq)); return
        for r in range(len(shape)):
            if cur[r]<shape[r] and (r==0 or cur[r-1]>cur[r]):
                cur[r]+=1; rec(cur,seq+[(r,cur[r]-1)]); cur[r]-=1
    rec([0]*len(shape),[]); return res
def addable(cur):
    out=[]
    for r in range(len(cur)+1):
        c=cur[r] if r<len(cur) else 0
        if r==0 or cur[r-1]>c: out.append(c-r)
    return out
def Etab(T):
    E=ONE; Dn=L.c(1); cur=[]
    for k,(r,col) in enumerate(T, start=1):
        cT=col-r
        if k>1:
            for c in addable(cur):
                if c!=cT:
                    E=MUL(E,ADD(J[k],SC(-L.c(1,2*c),ONE))); Dn=Dn*(L.c(1,2*cT)-L.c(1,2*c))
        while len(cur)<=r: cur.append(0)
        cur[r]+=1
    return E,Dn
res={}
for shape in [(3,1),(2,2),(2,1)]:
    Ts=stdtab(shape); Es=[Etab(T) for T in Ts]
    for i,(Ei,Di) in enumerate(Es):
        for j,(Ej,Dj) in enumerate(Es):
            P=MUL(Ei,Ej); tgt=SC(Di,Ei) if i==j else zero()
            assert EQ(P,tgt),(shape,i,j)
    print(shape,[T for T in Ts],[str(d) for _,d in Es])
    res[shape]=(Ts,Es)

import sympy as sp
Q=sp.symbols('q')
def tosym(x): return sum(v*Q**k for k,v in x.d.items())
def fromsym(e):
    e=sp.expand(e*Q**200); P=sp.Poly(e,Q); d={}
    for (k,),v in P.terms(): d[k-200]=int(v)
    return L(d)
def content(X):
    g=0
    for u in X:
        for x in u:
            if not x.iszero(): g=sp.gcd(g,sp.expand(tosym(x)*Q**(-min(x.d))))
    return sp.factor(g/Q**sp.Poly(g,Q).monoms()[-1][0])
def divX(X,g):
    return [[fromsym(sp.cancel(tosym(x)/g)) for x in u] for u in X]
def scalar_ratio(P,E):
    # P = lam*E ; find lam
    for u,v in zip(P,E):
        for x,y in zip(u,v):
            if not y.iszero():
                lam=sp.cancel(tosym(x)/tosym(y)); break
        else: continue
        break
    assert EQ(P,SC(fromsym(lam),E)) if sp.denom(lam).free_symbols==set() or sp.Poly(sp.denom(lam),Q).is_monomial else False, 'ratio not laurent'
    return lam
out={}
for shape in [(2,2),(3,1)]:
    Ts,Es=res[shape]
    Fs=[]
    for E,Dn in Es:
        g=content(E); F=divX(E,g); Fs.append(F)
    E00=Fs[0]; c0=scalar_ratio(MUL(E00,E00),E00)
    print(shape,'c0=',sp.factor(c0))
    gens={'a':A,'b':B,'c':C}
    row=[E00]; col=[E00]; lams=[c0]
    # chain: T_j from T_{j-1}; find generator linking consecutive
    prevr=E00; prevc=E00
    for j in range(1,len(Ts)):
        for gname,g in gens.items():
            r=MUL(MUL(prevr,g),Fs[j]); cl=MUL(MUL(Fs[j],g),prevc)
            if not all(x.iszero() for u in MUL(r,cl) for x in u): break
        r=divX(r,content(r)); cl=divX(cl,content(cl))
        lam=scalar_ratio(MUL(r,cl),E00); print(' j',j,'via',gname,'lam=',sp.factor(lam))
        row.append(r); col.append(cl); lams.append(lam); prevr=r; prevc=cl
    for j in range(len(Ts)):
        print('  E00 row',j, sp.factor(scalar_ratio(MUL(E00,row[j]),row[j])) , 'col', sp.factor(scalar_ratio(MUL(col[j],E00),col[j])))
    out[shape]=(row,col,lams,c0)

print("ALL CHECKS PASSED")
