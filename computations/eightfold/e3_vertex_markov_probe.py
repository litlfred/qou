# PREREGISTERED (before evaluation). Exact sympy, no floats, no measured values.
# E3 route 1 redone with Markov weighting and framing. H_3(q), generators sigma_i with eigenvalues q, -1/q
# realised as sigma_i = q * Burau_i(t=q^-2) (Burau = trivial(3) + (2,1)); chi_(3)(x)=q^{writhe(x)}, chi_(21)=Burau-trace-chi_(3).
# Markov trace tr_M = y3*chi_3 + y21*chi_21 with y_(111)=0 (convention-D two-row truncation), tr(1)=1, tr(sigma)=z:
#   y3+2*y21=1, y3*q + y21*(q-1/q) = z. z is then CHECKED against z_D=q^3/(q^2+1) from the Markov property, not assumed.
# Candidate vertices G (fixed): V=s0 s1^-1, V^-1, s0, s1, s0^-1, s1^-1, s0 s1, s1 s0, s0 s1 s0.
# Quantities: rho(G)=tr_M(s0^4 G)/tr_M(s0^2 G) times framing factor q^{k*(w4-w2)}, k in {-1,0,+1} (w=writhe=2 difference),
#   and rho'(G) with s0^6. Target 2[3][4]-1 is outside the span (ratios of traces only). Success: exact equality in q.
from sympy import symbols, Matrix, cancel, simplify, eye, Rational, solve
q=symbols('q',positive=True); t=q**-2
b0=Matrix([[1-t,t,0],[1,0,0],[0,0,1]]); b1=Matrix([[1,0,0],[0,1-t,t],[0,1,0]])
s0=(q*b0).applyfunc(cancel); s1=(q*b1).applyfunc(cancel)
# word helper: (matrix, writhe)
W=lambda m,w:(m.applyfunc(cancel),w)
S0=W(s0,1);S1=W(s1,1);S0i=W(s0.inv(),-1);S1i=W(s1.inv(),-1)
mul=lambda a,b:W(a[0]*b[0],a[1]+b[1])
pw=lambda a,n:(lambda M,w:W(M,w))((a[0]**n),a[1]*n)
y3,y21=symbols('y3 y21'); 
# Markov check: solve for z from the Markov property tr(x s2)=z tr(x) on x in {1,s1} using y3,y21 from tr(1)=1,tr(s)=z
z=symbols('z')
sol=solve([y3+2*y21-1,y3*q+y21*(q-1/q)-z],[y3,y21],dict=True)[0]
def tr(a):
    M,w=a; chi3=q**w; return sol[y3]*chi3+sol[y21]*(M.trace()-chi3)
cond=cancel(tr(mul(S1,S0))-z*tr(S0))      # Markov property with x=sigma_0, appended sigma_1
zs=solve(cond,z); print("z from Markov property:",[cancel(v) for v in zs],"  z_D:",cancel(q**3/(q**2+1)))
zD=cancel(q**3/(q**2+1)); sol={k:cancel(v.subs(z,zD)) for k,v in sol.items()}
V=mul(S0,S1i)
C={'V':V,'Vinv':W(V[0].inv(),-V[1]+0),'s0':S0,'s1':S1,'s0i':S0i,'s1i':S1i,'s0s1':mul(S0,S1),'s1s0':mul(S1,S0),'s0s1s0':mul(mul(S0,S1),S0)}
T=cancel(2*(q**3-q**-3)/(q-1/q)*(q**4-q**-4)/(q-1/q)-1)
hits=[];n=0
for k,G in C.items():
    for tag,(a,b) in {'4/2':(4,2),'6/2':(6,2)}.items():
        den=tr(mul(pw(S0,b),G)); 
        if cancel(den)==0: continue
        r=cancel(tr(mul(pw(S0,a),G))/den)
        for kk in (-1,0,1):
            n+=1
            f=cancel(r*q**(kk*(a-b)))
            if cancel(f-T)==0: hits.append((k,tag,kk))
print("forms tested:",n,"exact hits:",hits)
