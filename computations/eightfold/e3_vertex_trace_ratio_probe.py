# PREREGISTERED (written before evaluation). Exact sympy, no floats, no measured values.
# Route 1 of E3: generation-changing vertex G between rungs s0^{2g} on the 3-dim Burau module (t=q^2).
# Candidate set C (fixed here): V=s0 s1^-1, V^-1, s0, s1, s0^-1, s1^-1, s0 s1, s1 s0, s0 s1 s0.
# Functional: rho(G) = tr(s0^{4} G)/tr(s0^{2} G)  (generation 2 vs 1 rung), also rho'(G)=tr(s0^{6}G)/tr(s0^{2}G).
# Success (Conditional only): rho(G) == 2[3]_q[4]_q - 1 as a rational function of q, [n]=(q^n-q^-n)/(q-q^-1).
# Weaker: equality at q=1 (value 23). Anything else is a scope-(a) negative.
from sympy import Matrix, symbols, simplify, cancel, limit, Rational
q=symbols('q',positive=True); t=q**2
s0=Matrix([[1-t,t,0],[1,0,0],[0,0,1]]); s1=Matrix([[1,0,0],[0,1-t,t],[0,1,0]])
qn=lambda n:(q**n-q**-n)/(q-q**-1)
target=cancel(2*qn(3)*qn(4)-1)
V=(s0*s1.inv())
C={'V':V,'Vinv':V.inv(),'s0':s0,'s1':s1,'s0inv':s0.inv(),'s1inv':s1.inv(),'s0s1':s0*s1,'s1s0':s1*s0,'s0s1s0':s0*s1*s0}
print("target at q=1:", limit(target,q,1))
for k,G in C.items():
    for a,(n,d) in {'rho':(4,2),'rho6':(6,2)}.items():
        num=((s0**n)*G).trace(); den=((s0**d)*G).trace()
        if simplify(den)==0: print(k,a,"den=0"); continue
        r=cancel(simplify(num/den))
        print(k,a,"exact match:",simplify(r-target)==0,"| q=1:",simplify(r.subs(q,1)) )
