#!/usr/bin/env python3
"""Solve for the q-Zeilberger certificate of the q-Schulten-Gordon recursion (Racah form).

Unknown R(u) = sum_{k=-K..K} c_k u^k (u = q^z), exact Gaussian elimination over Z[q,X,Y2..Y6]
(X = q^j, Yi = q^{ji}) with python-flint. Output: c_{+-1} = 0 and c_{-2}, c_0, c_2 with
16, 32, 16 monomials over a monomial denominator. These coefficients are copied into
QOU/MassTheory/RacahSchultenGordonProof.lean, where Lean checked the identity itself (retired
2026-12-23 to the Recycle Bin: `MathlibExt.QuantumSixJ.racahSum_three_term` is a shorter proof);
this script is only how they were found. Run: python3 q_zeilberger_certificate.py 2
"""
import flint, time, sys
names=['q','u','X','Y2','Y3','Y4','Y5','Y6','W']  # W = global multiplier for inverses handled via Laurent shift
ctx=flint.fmpz_mpoly_ctx.get(('q','u','X','Y2','Y3','Y4','Y5','Y6'),'lex')
q,u,X,Y2,Y3,Y4,Y5,Y6=ctx.gens()
# Laurent monomials: represent as (poly, shift-exponent vector) -> simpler: work with Laurent by multiplying by a big monomial at end.
# Use a class for Laurent polys: (poly, exps) meaning poly / mono(exps)
class L:
    def __init__(s,p,e=(0,)*8): s.p=p; s.e=tuple(e)
    @staticmethod
    def mono(e): 
        # e may be negative
        pos=tuple(max(x,0) for x in e); neg=tuple(max(-x,0) for x in e)
        return L(ctx.from_dict({pos:1}),neg)
    def align(a,b):
        e=tuple(max(x,y) for x,y in zip(a.e,b.e))
        da=tuple(x-y for x,y in zip(e,a.e)); db=tuple(x-y for x,y in zip(e,b.e))
        return a.p*ctx.from_dict({da:1}), b.p*ctx.from_dict({db:1}), e
    def __add__(a,b):
        if not isinstance(b,L): b=L(ctx.from_dict({(0,)*8:b}))
        x,y,e=L.align(a,b); return L(x+y,e)
    __radd__=__add__
    def __neg__(a): return L(-a.p,a.e)
    def __sub__(a,b): return a+(-b)
    def __mul__(a,b):
        if not isinstance(b,L): return L(a.p*b,a.e)
        return L(a.p*b.p,tuple(x+y for x,y in zip(a.e,b.e)))
    __rmul__=__mul__
def M(**kw):
    idx={'q':0,'u':1,'X':2,'Y2':3,'Y3':4,'Y4':5,'Y5':6,'Y6':7}
    e=[0]*8
    for k,v in kw.items(): e[idx[k]]=v
    return tuple(e)
def N(e): # M - M^{-1}
    return L.mono(e)-L.mono(tuple(-x for x in e))
def add(*es): return tuple(sum(x) for x in zip(*es))
def neg(e): return tuple(-x for x in e)
A1=M(X=1,Y2=1,Y3=1); A2=M(X=1,Y5=1,Y6=1); A3=M(Y2=1,Y4=1,Y6=1); A4=M(Y3=1,Y4=1,Y5=1)
B1=M(X=1,Y2=1,Y4=1,Y5=1); B2=M(X=1,Y3=1,Y4=1,Y6=1); B3=M(Y2=1,Y3=1,Y5=1,Y6=1)
U=M(u=1); Q1=M(q=1)
def qk(k): return M(q=k)
f=lambda A,k: N(add(U,neg(A),qk(k)))
g=lambda B,k: N(add(B,neg(U),qk(k)))
X2=M(X=2)
Cup=N(X2)*N(add(qk(1),M(X=1,Y2=1,Y3=-1)))*N(add(qk(1),M(X=1,Y3=1,Y2=-1)))*N(add(qk(1),M(X=1,Y5=1,Y6=-1)))*N(add(qk(1),M(X=1,Y6=1,Y5=-1)))
Cdn=N(add(qk(2),X2))*N(add(qk(1),M(Y2=1,Y3=1,X=-1)))*N(add(qk(1),M(Y2=1,Y3=1,X=1)))*N(add(qk(1),M(Y5=1,Y6=1,X=-1)))*N(add(qk(1),M(Y5=1,Y6=1,X=1)))
P=(N(X2)*N(add(qk(1),X2))*N(add(qk(2),X2))*N(add(qk(1),M(Y4=1,Y3=1,Y5=1)))*N(M(Y3=1,Y5=1,Y4=-1))
   - N(X2)*N(M(Y2=1,Y3=1,X=-1))*N(add(qk(1),M(Y2=1,X=1,Y3=-1)))*N(M(Y6=1,Y5=1,X=-1))*N(add(qk(1),M(Y6=1,X=1,Y5=-1)))
   - N(add(qk(2),X2))*N(add(qk(1),M(Y2=1,X=1,Y3=1)))*N(M(Y3=1,X=1,Y2=-1))*N(add(qk(1),M(Y6=1,Y5=1,X=1)))*N(M(Y5=1,X=1,Y6=-1)))
RHS=Cup*f(A1,0)*f(A1,1)*f(A2,0)*f(A2,1)+P*f(A1,1)*f(A2,1)*g(B1,1)*g(B2,1)+Cdn*g(B1,0)*g(B1,1)*g(B2,0)*g(B2,1)
Lu=-1*(N(add(qk(2),U))*g(B1,1)*g(B2,1)*g(B3,0))   # multiplies Qt(q u)
Ld=-1*(f(A1,1)*f(A2,1)*f(A3,0)*f(A4,0))           # multiplies Qt(u)
K=int(sys.argv[1]) if len(sys.argv)>1 else 2
ks=list(range(-K,K+1))
# equation: sum_k c_k [ Lu * q^k u^k + Ld * u^k ] = RHS
cols=[]
for k in ks:
    cols.append(Lu*L.mono(M(q=k,u=k)) + Ld*L.mono(M(u=k)))
# bring all to common Laurent shift
allL=cols+[RHS]
e=tuple(max(x) for x in zip(*[a.e for a in allL]))
def lift(a):
    d=tuple(x-y for x,y in zip(e,a.e)); return a.p*ctx.from_dict({d:1})
colsP=[lift(c) for c in cols]; rhsP=lift(RHS)
# split by u-degree: coefficient polys in other vars
def by_u(p):
    out={}
    for exps,cf in zip(p.monoms(),p.coeffs()):
        ee=list(exps); du=ee[1]; ee[1]=0
        out.setdefault(du,{})[tuple(ee)]=cf
    return {k:ctx.from_dict(v) for k,v in out.items()}
cu=[by_u(c) for c in colsP]; ru=by_u(rhsP)
degs=sorted(set().union(*[set(c) for c in cu],set(ru)))
rows=[[c.get(d,ctx.from_dict({})) for c in cu]+[ru.get(d,ctx.from_dict({}))] for d in degs]
print("rows",len(rows),"unknowns",len(ks)); sys.stdout.flush()
# fraction-free Gaussian elimination (Bareiss-like with gcd reduction)
n=len(ks); R=[r[:] for r in rows]
piv=[]; ri=0
zero=ctx.from_dict({})
for ci in range(n):
    pr=None
    for r in range(ri,len(R)):
        if R[r][ci]!=0: pr=r;break
    if pr is None: print("no pivot",ci); continue
    R[ri],R[pr]=R[pr],R[ri]
    for r in range(len(R)):
        if r!=ri and R[r][ci]!=0:
            a=R[ri][ci]; b=R[r][ci]; gd=a.gcd(b); a2=a/gd; b2=b/gd
            R[r]=[x*a2 - y*b2 for x,y in zip(R[r],R[ri])]
            # reduce row by content gcd
            gg=zero
            for x in R[r]:
                if x!=0: gg = x if gg==0 else gg.gcd(x)
            if gg!=0 and gg!=1: R[r]=[x/gg for x in R[r]]
    piv.append((ri,ci)); ri+=1
    print("pivot",ci,time.time()); sys.stdout.flush()
incons=[r for r in R[ri:] if r[-1]!=0]
print("inconsistent rows:",len(incons))
sol={}
for (r,ci) in piv:
    num=R[r][-1]; den=R[r][ci]; gd=num.gcd(den) if num!=0 else den
    sol[ks[ci]]=(num/gd, den/gd)
    print("c[%d]: num terms %d, den terms %d"%(ks[ci],len((num/gd).coeffs()) if num!=0 else 0,len((den/gd).coeffs())))
for k,(a,b) in sorted(sol.items()): print('c[%d] =' % k, a, '/', b)
print("shift e",e)
