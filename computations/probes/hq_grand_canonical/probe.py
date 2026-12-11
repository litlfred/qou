#!/usr/bin/env python3
"""Exact probe for PREREGISTRATION.md (hq_grand_canonical). sympy only; no floats."""
import sympy as sp
from sympy import Rational as R
q, s, t = sp.symbols('q s t')
ok = []
def check(name, cond):
    ok.append(bool(cond)); print(("PASS " if cond else "FAIL ") + name)
def qn(n): return sp.cancel(sum(q**(n-1-2*i) for i in range(n))) if n>0 else sp.Integer(0)
two = qn(2); h = q-1/q; o = sp.cancel(h/two); z = q**3/(q**2+1); zb = sp.cancel(z-h)
pp, pm = sp.cancel(q/two), sp.cancel(1/q/two)
def hsym(n): return sp.cancel(sum(pp**(n-i)*pm**i for i in range(n+1)))
def esym(k): return {0:1,1:pp+pm,2:pp*pm}.get(k,0)
# P1
y3,y21,y111=sp.symbols('y3 y21 y111')
sol=sp.solve([y3+2*y21+y111-1,q*y3+h*y21-y111/q-z,q**2*y3-y21+y111/q**2-z**2],[y3,y21,y111])
check("P1 y3=[4]/[2]^3", sp.cancel(sol[y3]-qn(4)/two**3)==0)
check("P1 y21=1/[2]^2", sp.cancel(sol[y21]-1/two**2)==0)
check("P1 y111=0", sp.cancel(sol[y111])==0)
# P2
check("P2 y_(n)=h_n(p) for n<=12", all(sp.cancel(qn(n+1)/two**n-hsym(n))==0 for n in range(13)))
check("P2 p+ + p- = 1", sp.cancel(pp+pm-1)==0)
def yD(n,k):  # shape (n-k,k), spin j=n-2k
    return qn(n-2*k+1)/two**n if 0<=2*k<=n else 0
def branch(n,k):
    kids=[yD(n+1,k)]+([yD(n+1,k+1)] if 2*(k+1)<=n+1 else [])
    return sp.cancel(yD(n,k)-sum(kids))
check("P2 Markov branching, all two-row shapes n<=10", all(branch(n,k)==0 for n in range(11) for k in range(n//2+1)))
check("P2 e_1=y_(1)=1, e_2=y_(11)=1/[2]^2", sp.cancel(esym(1)-1)==0 and sp.cancel(esym(2)-1/two**2)==0)
# P3
N=14
Y=sum(s**n*hsym(n) for n in range(N+1)); Z=1-s+s**2*pp*pm
prod=sp.expand(sp.cancel(sp.expand(Y*Z)))
check("P3 Y(s)*sum(-s)^k y_(1^k)=1 to order 14", all(sp.cancel(prod.coeff(s,k))==0 for k in range(1,N+1)))
# P4
Hq=1/(1+h+o**2)
Yc=1/(1-s+s**2*pp*pm)
check("P4 H_q=Y(-h)", sp.cancel(Yc.subs(s,-h)-Hq)==0)
check("P4 1/H_q = sum y_(1^k) h^k", sp.cancel(1/Hq-(1+h+pp*pm*h**2))==0)
check("P4 left twin Y(h)=1/(1-h+o^2)", sp.cancel(Yc.subs(s,h)-1/(1-h+o**2))==0)
# P5
check("P5 zb=z(1/q)", sp.cancel(zb-z.subs(q,1/q))==0)
check("P5 z=q(1+o)/2", sp.cancel(z-q*(1+o)/2)==0)
check("P5 1+o=2z/q", sp.cancel(1+o-2*z/q)==0)
check("P5 -o=(zb-z)/[2]", sp.cancel(-o-(zb-z)/two)==0)
check("P5 h=z(q)-z(1/q)", sp.cancel(h-(z-z.subs(q,1/q)))==0)
# P6
check("P6 y_(n+1)=p+ y_n + p-^(n+1)", all(sp.cancel(hsym(n+1)-pp*hsym(n)-pm**(n+1))==0 for n in range(12)))
# P7/P8
q2=R(2); ev=lambda e: sp.nsimplify(sp.cancel(e.subs(q,q2)))
Hq2=ev(Hq); gib=ev(1/(1+o)**2)
dec={'D6':1/(1+o*z),'D7':Yc.subs(s,-o),'D8':1+o+o**2*pp*pm,'D9':Yc.subs(s,h)}
for k,v in dec.items():
    check(f"P8 {k}={ev(v)} differs from H_q={Hq2} and (1+o)^-2={gib}", ev(v)!=Hq2 and ev(v)!=gib)
check("P7 stabilisation sum 1/(1-tz) differs from H_q at q=2", ev(1/(1+o*z))!=Hq2)
# P9
check("P9 Y(s)=1/((1-s p+)(1-s p-))", sp.cancel(Yc-1/((1-s*pp)*(1-s*pm)))==0)
print(f"{sum(ok)}/{len(ok)} pass")
