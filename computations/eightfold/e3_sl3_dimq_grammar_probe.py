# PREREGISTERED (before evaluation). Exact sympy, no floats, no measured values.
# E3 backup routes: (R-gen) rank-3 generation factor via U_q(sl3) quantum dimensions; (R-eul) euler operator q d/dq (SM-36 rows 30-35).
# Fixed grammar G0: base set B = {dim_q(a,b) = [a+1][b+1][a+b+2]/[2] : (a,b) in (1,0),(2,0),(1,1),(3,0),(2,1),(2,2),(3,1)}
#   plus [2],[3],[4]. Forms: x, 2x-1, x-1, x+1, 2x, x/y, x-y, x*y for x,y in B (y != x).
# Success (Conditional only): form == 2[3][4]-1 identically in q.  Weak: equality at q=1 (23), reported not credited.
# Euler route: E^k f = (q d/dq)^k f for f in B and forms x*y; success: E^2 f == target, or value at q=1 equal to 23 reported.
from sympy import symbols, cancel, simplify, diff, Rational, limit
import itertools
q=symbols('q',positive=True)
qn=lambda n:(q**n-q**-n)/(q-q**-1)
dq=lambda a,b:cancel(qn(a+1)*qn(b+1)*qn(a+b+2)/qn(2))
B={'d3':dq(1,0),'d6':dq(2,0),'d8':dq(1,1),'d10':dq(3,0),'d15':dq(2,1),'d27':dq(2,2),'d24':dq(3,1),'[2]':qn(2),'[3]':qn(3),'[4]':qn(4)}
T=cancel(2*qn(3)*qn(4)-1)
forms={}
for k,x in B.items():
    for n,f in {'x':x,'2x-1':2*x-1,'x-1':x-1,'x+1':x+1,'2x':2*x}.items(): forms[n+'('+k+')']=f
for (k,x),(l,y) in itertools.permutations(B.items(),2):
    forms[k+'/'+l]=x/y; forms[k+'-'+l]=x-y; forms[k+'*'+l]=x*y
exact=[];weak=[]
for n,f in forms.items():
    f=cancel(f)
    if cancel(f-T)==0: exact.append(n)
    elif cancel(f).subs(q,1)==23: weak.append(n)
print("forms tested:",len(forms)); print("exact:",exact); print("q=1 only:",weak)
E=lambda f:cancel(q*diff(f,q))
ex=[]
for n,f in list(B.items())+[(k+'*'+l,x*y) for (k,x),(l,y) in itertools.permutations(B.items(),2)]:
    g=cancel(f)
    for k in (1,2,3):
        g=E(g)
        if cancel(g-T)==0: ex.append((n,k))
        elif cancel(g).subs(q,1)==23: print("euler q=1 only:",n,"k=",k)
print("euler exact:",ex)
